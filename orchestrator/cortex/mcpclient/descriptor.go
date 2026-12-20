package mcpclient

import (
	"crypto/sha256"
	"encoding/hex"
	"encoding/json"
	"fmt"
	"io"
	"os"
	"path/filepath"
	"strings"
	"time"
)

const (
	ContractName          = "armory.mcp-stdio-child"
	SupportedContractVer  = 1
	DefaultMaxMessage     = 1 << 20
	DefaultMaxResult      = 64 << 10
	DefaultMaxStderr      = 64 << 10
	DefaultInitializeWait = 10 * time.Second
	DefaultCallWait       = 180 * time.Second
	DefaultCancelGrace    = 2 * time.Second
	DefaultShutdownGrace  = 2 * time.Second
)

type launchDescriptorJSON struct {
	Contract      string            `json:"contract"`
	ContractVer   int               `json:"contractVersion"`
	ServerID      string            `json:"serverId"`
	BinaryVersion string            `json:"binaryVersion"`
	CorpusVersion string            `json:"corpusVersion"`
	Executable    string            `json:"executable"`
	SHA256        string            `json:"sha256"`
	Args          []string          `json:"args"`
	Cwd           string            `json:"cwd"`
	Env           map[string]string `json:"env"`
	SensitiveKeys []string          `json:"sensitiveEnvKeys"`
	TimeoutsMs    struct {
		Initialize  int `json:"initialize"`
		Call        int `json:"call"`
		CancelGrace int `json:"cancelGrace"`
		Shutdown    int `json:"shutdownGrace"`
	} `json:"timeoutsMs"`
	IdleTimeoutMs   int `json:"idleTimeoutMs"`
	MaxMessageBytes int `json:"maxMessageBytes"`
	MaxResultBytes  int `json:"maxResultBytes"`
	MaxStderrBytes  int `json:"maxStderrBytes"`
}

// LoadDescriptor parses the armory.mcp-stdio-child/v1 descriptor and applies
// the trusted workspace/principal identity supplied by the GG host.
func LoadDescriptor(path, workspace, principal string) (Descriptor, error) {
	raw, err := os.ReadFile(path)
	if err != nil {
		return Descriptor{}, fmt.Errorf("mcpclient: read descriptor: %w", err)
	}
	var wire launchDescriptorJSON
	if err := json.Unmarshal(raw, &wire); err != nil {
		return Descriptor{}, fmt.Errorf("mcpclient: parse descriptor: %w", err)
	}
	if wire.Contract != ContractName {
		return Descriptor{}, fmt.Errorf("mcpclient: unsupported contract %q", wire.Contract)
	}
	if wire.ContractVer != SupportedContractVer {
		return Descriptor{}, fmt.Errorf("mcpclient: unsupported contractVersion %d", wire.ContractVer)
	}
	if wire.Executable == "" || !filepath.IsAbs(wire.Executable) {
		return Descriptor{}, fmt.Errorf("mcpclient: descriptor executable must be absolute")
	}
	if wire.Cwd != "" && !filepath.IsAbs(wire.Cwd) {
		return Descriptor{}, fmt.Errorf("mcpclient: descriptor cwd must be absolute")
	}
	if len(wire.Args) == 0 {
		return Descriptor{}, fmt.Errorf("mcpclient: descriptor args are empty")
	}
	digest := strings.TrimSpace(wire.SHA256)
	if len(digest) != 64 {
		return Descriptor{}, fmt.Errorf("mcpclient: descriptor sha256 must be a 64-character digest")
	}
	if _, err := hex.DecodeString(digest); err != nil {
		return Descriptor{}, fmt.Errorf("mcpclient: descriptor sha256 is not hex")
	}
	d := Descriptor{
		Executable:        wire.Executable,
		Args:              append([]string(nil), wire.Args...),
		WorkspaceID:       workspace,
		PrincipalID:       principal,
		Cwd:               wire.Cwd,
		Env:               wire.Env,
		SHA256:            strings.ToLower(digest),
		RequireDigest:     true,
		ContractVersion:   wire.ContractVer,
		BinaryVersion:     wire.BinaryVersion,
		CorpusVersion:     wire.CorpusVersion,
		MaxMessageBytes:   wire.MaxMessageBytes,
		MaxResultBytes:    wire.MaxResultBytes,
		MaxStderrBytes:    wire.MaxStderrBytes,
		InitializeTimeout: msDuration(wire.TimeoutsMs.Initialize, DefaultInitializeWait),
		CallTimeout:       msDuration(wire.TimeoutsMs.Call, DefaultCallWait),
		CancelGrace:       msDuration(wire.TimeoutsMs.CancelGrace, DefaultCancelGrace),
		ShutdownGrace:     msDuration(wire.TimeoutsMs.Shutdown, DefaultShutdownGrace),
		IdleTimeout:       time.Duration(wire.IdleTimeoutMs) * time.Millisecond,
	}
	if d.Cwd == "" {
		d.Cwd = workspace
	}
	if err := d.Validate(); err != nil {
		return Descriptor{}, err
	}
	return d, nil
}

func msDuration(ms int, fallback time.Duration) time.Duration {
	if ms <= 0 {
		return fallback
	}
	return time.Duration(ms) * time.Millisecond
}

// Validate checks descriptor values without starting the process.
func (d Descriptor) Validate() error {
	if d.Executable == "" {
		return fmt.Errorf("mcpclient: executable path is required")
	}
	if !filepath.IsAbs(d.Executable) {
		return fmt.Errorf("mcpclient: executable path must be absolute: %q", d.Executable)
	}
	info, err := os.Stat(d.Executable)
	if err != nil || info.IsDir() {
		return fmt.Errorf("mcpclient: executable not readable: %s", d.Executable)
	}
	if d.Cwd != "" && !filepath.IsAbs(d.Cwd) {
		return fmt.Errorf("mcpclient: cwd must be absolute: %q", d.Cwd)
	}
	if d.MaxMessageBytes < 0 || d.MaxResultBytes < 0 || d.MaxStderrBytes < 0 {
		return fmt.Errorf("mcpclient: descriptor limits must not be negative")
	}
	if d.RequireDigest {
		if d.SHA256 == "" || len(d.SHA256) != 64 {
			return fmt.Errorf("mcpclient: digest is required in packaged mode")
		}
		sum, err := fileSHA256(d.Executable)
		if err != nil {
			return fmt.Errorf("mcpclient: digest read: %w", err)
		}
		if !strings.EqualFold(sum, d.SHA256) {
			return fmt.Errorf("mcpclient: executable digest mismatch (want %s, got %s)", d.SHA256, sum)
		}
	}
	return nil
}

func (d Descriptor) normalized() Descriptor {
	if d.MaxMessageBytes == 0 {
		d.MaxMessageBytes = DefaultMaxMessage
	}
	if d.MaxResultBytes == 0 {
		d.MaxResultBytes = DefaultMaxResult
	}
	if d.MaxStderrBytes == 0 {
		d.MaxStderrBytes = DefaultMaxStderr
	}
	if d.InitializeTimeout <= 0 {
		d.InitializeTimeout = DefaultInitializeWait
	}
	if d.CallTimeout <= 0 {
		d.CallTimeout = DefaultCallWait
	}
	if d.CancelGrace <= 0 {
		d.CancelGrace = DefaultCancelGrace
	}
	if d.ShutdownGrace <= 0 {
		d.ShutdownGrace = DefaultShutdownGrace
	}
	return d
}

func fileSHA256(path string) (string, error) {
	f, err := os.Open(path)
	if err != nil {
		return "", err
	}
	defer f.Close()
	h := sha256.New()
	if _, err := io.Copy(h, f); err != nil {
		return "", err
	}
	return hex.EncodeToString(h.Sum(nil)), nil
}
