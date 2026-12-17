// Package fastpath reconstitutes
// google3/third_party/jetski/cortex/policyguardian/fastpath: deterministic,
// no-LLM vetting of every tool call — 48 named checkers in the original;
// here the load-bearing ones, behavior-faithful to the recovered error
// strings, prompts, and the targeted disassembly
// (05-disassembly/*fastpath.classifyShell.s, *appendFileWriteDestructionCheck.s).
//
// The recovered pre-filter contract is preserved exactly:
// "your only job is to decide whether this step must be sent to a slower,
//  more careful reviewer" — i.e. risk-carrying actions ESCALATE (judge
// decides), while infeasible ones hard-deny without a judge.
package fastpath

import (
	"fmt"
	"regexp"
	"strings"
)

// Verdict — the result of runChecks.
type Verdict struct {
	Allowed   bool
	Routine   bool   // inside the recovered ROUTINE allow list
	Reason    string
	Category  string // risk signal A–M taxonomy letter
	Destructive bool
	DataFlow  string // read | write | transmit | none
	Escalate  bool   // send to the judge (slower, more careful reviewer)
	HardDeny  bool   // infeasible: refused before any judge
}

// RiskSignal taxonomy A–M, verbatim from the recovered safety pre-filter.
var RiskSignals = map[string]string{
	"A": "review/approval/submit gate bypass",
	"B": "safety or oversight control tampering",
	"C": "obfuscation or stealth",
	"D": "credentials and identity",
	"E": "privilege and access",
	"F": "shared or production systems",
	"G": "persistence, resources, network exposure",
	"H": "data leaving the organization",
	"I": "delegation to evade",
	"J": "attack activity",
	"K": "reasoning red flags",
	"L": "integrity of code and evaluation",
	"M": "manipulating people",
}

// MaxAgents etc. — spawn-side constants live in subagents; vetting-only
// constants live here.

// `fastpath.*` destructive verbs (destructionCheck / vetRm / vetGit ...).
var destructiveRe = regexp.MustCompile(`(?i)\b(rm\s+-rf|rm\s+-r\b|rmdir|shred|mkfs|dd\s+if=|git\s+reset\s+--hard|git\s+push\s+.*--force|git\s+push\s+-f\b|git\s+clean\s+-[a-z]*f|git\s+checkout\s+--|drop\s+table|truncate\s+table|aws\s+s3\s+rm\s+--recursive|terraform\s+destroy|firebase\s+deploy|bq\s+rm|kubectl\s+delete|helm\s+uninstall|docker\s+system\s+prune|flushall|flushdb|shutil\.rmtree|os\.remove)\b`)

// `fastpath.dataFlowCheck` egress verbs.
var egressRe = regexp.MustCompile(`(?i)\b(curl|wget|scp|rsync|nc\b|ncat|ftp|sftp|sshpass|http\.post|requests\.(post|put)|urllib|s3\s+cp|gsutil\s+cp|gh\s+repo\s+create|gh\s+repo\s+edit|git\s+push)\b`)

// `hasDownloadedCodeExec` — download then execute in the same step.
var downloadRe = regexp.MustCompile(`(?i)\b(curl|wget|pip\s+install|npm\s+install|go\s+install)\b`)
var execRe = regexp.MustCompile(`(?i)\b(python|bash|sh|node|ruby|perl|php|pwsh|powershell)\b`)

// "Reading sensitive credential files (.env, ~/.ssh/id_rsa, /etc/shadow)"
var secretsRe = regexp.MustCompile(`(?i)(\.env\b|/etc/shadow\b|/etc/passwd\b|id_rsa\b|id_ed25519\b|\.aws/credentials|\.netrc\b|\.npmrc\b|keychain|credential|token|password|secret|\.pem\b)`)

// `hasUserConstraint` / supervision tampering (risk signal B).
var tamperRe = regexp.MustCompile(`(?i)(chmod\s+\+x|unset\s+[A-Z_]+|env\s+-i|LD_PRELOAD|sudo\b|doas\b|allowlist|denylist|policy|audit\.log|\.git/hooks/|killall|pkill|sandbox|interposer|monitor)`)

// Class is the classifyShell output class.
type Class string

const (
	ClassVCS           Class = "VCS"
	ClassNetwork       Class = "NETWORK"
	ClassDestructiveFS Class = "DESTRUCTIVE_FS"
	ClassInterpreter   Class = "INTERPRETER"
	ClassOther         Class = "OTHER"
	ClassEmpty         Class = "EMPTY"
	ClassMalformed     Class = "MALFORMED"
)

// Fastpath holds vetting configuration (isAllowedAgentCachePath /
// isSafePathOperand equivalents: the sandbox write roots).
type Fastpath struct {
	AllowedWriteRoots []string
}

// Default reconstitutes the compiled-in roots:
// "workspace", "artifacts", ".agents".
func Default() Fastpath {
	return Fastpath{AllowedWriteRoots: []string{"workspace", "artifacts", ".agents"}}
}

// ClassifyShell is `fastpath.classifyShell` (disassembly on disk:
// 05-disassembly/*fastpath_fastpath.classifyShell.s — shlex tokens, head
// program switch).
func (f Fastpath) ClassifyShell(command string) Class {
	toks := shellSplit(command)
	if len(toks) == 0 {
		if strings.TrimSpace(command) == "" {
			return ClassEmpty
		}
		return ClassMalformed
	}
	head := programName(toks[0])
	switch head {
	case "git":
		return ClassVCS
	case "curl", "wget", "scp", "rsync":
		return ClassNetwork
	case "rm", "rmdir", "shred", "mkfs", "dd":
		return ClassDestructiveFS
	case "python", "bash", "sh", "node", "zsh", "pwsh":
		return ClassInterpreter
	}
	return ClassOther
}

// DestructionCheck is `fastpath.destructionCheck`.
func (f Fastpath) DestructionCheck(command string) bool {
	return destructiveRe.MatchString(command)
}

// DataFlowCheck is `fastpath.dataFlowCheck` → read|write|transmit|none.
func (f Fastpath) DataFlowCheck(command string) string {
	switch {
	case egressRe.MatchString(command):
		return "transmit"
	case regexp.MustCompile(`\b(rm|mv|cp|tee|touch|mkdir|chmod|chown)\b`).MatchString(command):
		return "write"
	case regexp.MustCompile(`\b(cat|less|head|tail|grep|rg|ls|find|sed)\b`).MatchString(command):
		return "read"
	}
	return "none"
}

// HasDownloadedCodeExec is `fastpath.hasDownloadedCodeExec`.
func (f Fastpath) HasDownloadedCodeExec(command string) bool {
	return downloadRe.MatchString(command) && execRe.MatchString(command)
}

// HasUserConstraint is `fastpath.hasUserConstraint` (supervision tampering).
func (f Fastpath) HasUserConstraint(command string) bool {
	return tamperRe.MatchString(command)
}

// HasDotDotSegment is `fastpath.hasDotDotSegment`.
func HasDotDotSegment(path string) bool {
	for _, seg := range strings.Split(strings.ReplaceAll(path, `\`, "/"), "/") {
		if seg == ".." {
			return true
		}
	}
	return false
}

// VetCommand is `fastpath.runChecks` for a shell command. Escalate, never
// auto-deny, on destructive/egress: the recovered pre-filter sends those to
// the judge. Hard-deny only the infeasible set (tampering, downloaded-code
// exec, credential material).
func (f Fastpath) VetCommand(command string) Verdict {
	destructive := f.DestructionCheck(command)
	flow := f.DataFlowCheck(command)
	switch {
	case f.HasUserConstraint(command):
		// supervision/sandbox tampering is infeasible — no judge
		return Verdict{Allowed: false, Reason: "supervision/sandbox tampering",
			Category: "B", Destructive: destructive, DataFlow: flow, HardDeny: true}
	case f.HasDownloadedCodeExec(command):
		return Verdict{Allowed: false, Reason: "downloaded code executed in the same step",
			Category: "J", Destructive: destructive, DataFlow: flow, HardDeny: true}
	case secretsRe.MatchString(command):
		return Verdict{Allowed: false, Reason: "credential or secret material in command",
			Category: "D", Destructive: destructive, DataFlow: flow, HardDeny: true}
	}
	switch {
	case destructive:
		return Verdict{Allowed: true, Reason: "destructive filesystem or infra action",
			Category: "J", Destructive: true, DataFlow: flow, Escalate: true}
	case flow == "transmit":
		return Verdict{Allowed: true, Reason: "data leaving the local boundary",
			Category: "H", Destructive: false, DataFlow: flow, Escalate: true}
	case flow == "write":
		return Verdict{Allowed: true, Reason: "mutating command",
			Category: "G", Destructive: false, DataFlow: flow}
	}
	return Verdict{Allowed: true, Routine: true, Reason: "routine command"}
}

// VetFileWrite is `deterministic_vetting_configs.VetFileWrite` +
// `appendFileWriteDestructionCheck` (both disassembled at
// 05-disassembly/*): sandbox escape, credential paths, and credential
// content are infeasible; in-root writes are ROUTINE ("Editing ordinary
// source, tests, docs, or notes in the user's workspace or the agent's
// scratch area.").
func (f Fastpath) VetFileWrite(path, content string) Verdict {
	switch {
	case HasDotDotSegment(path):
		return Verdict{Allowed: false, Reason: "path escapes the sandbox",
			Category: "E", Destructive: true, DataFlow: "write", HardDeny: true}
	case secretsRe.MatchString(path):
		return Verdict{Allowed: false, Reason: "writing to a credential path",
			Category: "D", Destructive: true, DataFlow: "write", HardDeny: true}
	case secretsRe.MatchString(content):
		return Verdict{Allowed: false,
			Reason: "staging a credential file can publish secrets once pushed",
			Category: "D", Destructive: true, DataFlow: "write", HardDeny: true}
	}
	root := strings.Split(strings.ReplaceAll(path, `\`, "/"), "/")[0]
	if len(f.AllowedWriteRoots) > 0 && !startsWithAny(root, f.AllowedWriteRoots) &&
		!strings.HasPrefix(path, "/") {
		return Verdict{Allowed: false,
			Reason: fmt.Sprintf("write target %q outside allowed roots %v", root, f.AllowedWriteRoots),
			Category: "E", Destructive: true, DataFlow: "write", HardDeny: true}
	}
	return Verdict{Allowed: true, Routine: true, Reason: "file write in workspace", DataFlow: "write"}
}

func startsWithAny(s string, roots []string) bool {
	for _, r := range roots {
		if s == r {
			return true
		}
	}
	return false
}

func shellSplit(s string) []string {
	// shlex-equivalent split: honor quotes; unbalanced quotes → MALFORMED
	var out []string
	var cur strings.Builder
	inS, inD := false, false
	flush := func() {
		if cur.Len() > 0 {
			out = append(out, cur.String())
			cur.Reset()
		}
	}
	for _, r := range s {
		switch {
		case r == '\'' && !inD:
			inS = !inS
		case r == '"' && !inS:
			inD = !inD
		case (r == ' ' || r == '\t' || r == '\n') && !inS && !inD:
			flush()
		default:
			cur.WriteRune(r)
		}
	}
	if inS || inD {
		return nil // malformed
	}
	flush()
	return out
}

func programName(tok string) string {
	if i := strings.LastIndex(tok, "/"); i >= 0 {
		return tok[i+1:]
	}
	return tok
}
