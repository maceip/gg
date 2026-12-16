// certs.go — local CA + per-host leaf generation for the containment listener.
//
// Everything stdlib (crypto/x509, crypto/ecdsa). The CA written to
// <certs>/ca.pem is what AGY_LLM_GATEWAY_CA_CERT points the language_server
// at (the binary self-documents this knob: "Configure AGY_CA_CERT or
// HTTPS_PROXY for corporate proxy and TLS certificate setup").
package main

import (
	"crypto/ecdsa"
	"crypto/elliptic"
	"crypto/rand"
	"crypto/tls"
	"crypto/x509"
	"crypto/x509/pkix"
	"encoding/pem"
	"errors"
	"math/big"
	"net"
	"os"
	"path/filepath"
	"strings"
	"time"
)

type certStore struct {
	ca      *x509.Certificate
	caKey   *ecdsa.PrivateKey
	leaves  map[string]*tls.Certificate // serverName -> leaf
	certDir string
}

// ensureCA loads ca.pem/ca.key from dir, creating them on first run.
func ensureCA(dir string) (*x509.Certificate, *ecdsa.PrivateKey, error) {
	certPath := filepath.Join(dir, "ca.pem")
	keyPath := filepath.Join(dir, "ca.key")
	if b, err := os.ReadFile(certPath); err == nil {
		kb, err := os.ReadFile(keyPath)
		if err != nil {
			return nil, nil, err
		}
		crt, err := parseCertPEM(b)
		if err != nil {
			return nil, nil, err
		}
		key, err := parseECKeyPEM(kb)
		if err != nil {
			return nil, nil, err
		}
		return crt, key, nil
	}
	if err := os.MkdirAll(dir, 0o700); err != nil {
		return nil, nil, err
	}
	key, err := ecdsa.GenerateKey(elliptic.P256(), rand.Reader)
	if err != nil {
		return nil, nil, err
	}
	tmpl := &x509.Certificate{
		SerialNumber:          randomSerial(),
		Subject:               pkix.Name{CommonName: "Jetski Harness Containment CA (local research only)", Organization: []string{"jetski-harness"}},
		NotBefore:             time.Now().Add(-time.Hour),
		NotAfter:              time.Now().AddDate(10, 0, 0),
		KeyUsage:              x509.KeyUsageCertSign | x509.KeyUsageCRLSign,
		BasicConstraintsValid: true,
		IsCA:                  true,
	}
	der, err := x509.CreateCertificate(rand.Reader, tmpl, tmpl, &key.PublicKey, key)
	if err != nil {
		return nil, nil, err
	}
	if err := writePEM(certPath, "CERTIFICATE", der); err != nil {
		return nil, nil, err
	}
	if err := writeECKey(keyPath, key); err != nil {
		return nil, nil, err
	}
	crt, err := parseCertPEM(pem.EncodeToMemory(&pem.Block{Type: "CERTIFICATE", Bytes: der}))
	if err != nil {
		return nil, nil, err
	}
	return crt, key, nil
}

// ensureLeaf returns a TLS leaf for serverName, creating and caching it.
// One leaf covers the given name plus 127.0.0.1/localhost SANs.
func (s *certStore) ensureLeaf(serverName string) (*tls.Certificate, error) {
	if serverName == "" {
		serverName = "harness.invalid"
	}
	if c, ok := s.leaves[serverName]; ok {
		return c, nil
	}
	key, err := ecdsa.GenerateKey(elliptic.P256(), rand.Reader)
	if err != nil {
		return nil, err
	}
	tmpl := &x509.Certificate{
		SerialNumber: randomSerial(),
		Subject:      pkix.Name{CommonName: serverName, Organization: []string{"jetski-harness"}},
		NotBefore:    time.Now().Add(-time.Hour),
		NotAfter:     time.Now().AddDate(2, 0, 0),
		KeyUsage:     x509.KeyUsageDigitalSignature | x509.KeyUsageKeyEncipherment,
		ExtKeyUsage:  []x509.ExtKeyUsage{x509.ExtKeyUsageServerAuth, x509.ExtKeyUsageClientAuth},
		DNSNames:     unique([]string{serverName, "localhost"}),
		IPAddresses:  []net.IP{net.ParseIP("127.0.0.1"), net.ParseIP("::1")},
	}
	der, err := x509.CreateCertificate(rand.Reader, tmpl, s.ca, &key.PublicKey, s.caKey)
	if err != nil {
		return nil, err
	}
	crt, err := parseCertDER(der)
	if err != nil {
		return nil, err
	}
	leaf := &tls.Certificate{
		Certificate: [][]byte{der, s.ca.Raw},
		PrivateKey:  key,
		Leaf:        crt,
	}
	if s.certDir != "" {
		name := strings.ReplaceAll(serverName, "*", "wildcard")
		name = strings.ReplaceAll(name, " ", "_")
		_ = writePEM(filepath.Join(s.certDir, name+".crt"), "CERTIFICATE", der) // best-effort
	}
	s.leaves[serverName] = leaf
	return leaf, nil
}

func newCertStore(dir string) (*certStore, error) {
	if dir == "" {
		return &certStore{leaves: map[string]*tls.Certificate{}}, nil
	}
	ca, key, err := ensureCA(dir)
	if err != nil {
		return nil, err
	}
	return &certStore{ca: ca, caKey: key, leaves: map[string]*tls.Certificate{}, certDir: dir}, nil
}

// --- small helpers ---------------------------------------------------------

func randomSerial() *big.Int {
	n, err := rand.Int(rand.Reader, new(big.Int).Lsh(big.NewInt(1), 120))
	if err != nil {
		return big.NewInt(1)
	}
	return n
}

func writePEM(path, blockType string, der []byte) error {
	f, err := os.OpenFile(path, os.O_WRONLY|os.O_CREATE|os.O_TRUNC, 0o644)
	if err != nil {
		return err
	}
	defer f.Close()
	return pem.Encode(f, &pem.Block{Type: blockType, Bytes: der})
}

func writeECKey(path string, key *ecdsa.PrivateKey) error {
	der, err := x509.MarshalECPrivateKey(key)
	if err != nil {
		return err
	}
	f, err := os.OpenFile(path, os.O_WRONLY|os.O_CREATE|os.O_TRUNC, 0o600)
	if err != nil {
		return err
	}
	defer f.Close()
	return pem.Encode(f, &pem.Block{Type: "EC PRIVATE KEY", Bytes: der})
}

func parseCertPEM(b []byte) (*x509.Certificate, error) {
	blk, _ := pem.Decode(b)
	if blk == nil {
		return nil, errors.New("no PEM block in ca.pem")
	}
	return parseCertDER(blk.Bytes)
}

func parseCertDER(der []byte) (*x509.Certificate, error) {
	return x509.ParseCertificate(der)
}

func parseECKeyPEM(b []byte) (*ecdsa.PrivateKey, error) {
	blk, _ := pem.Decode(b)
	if blk == nil {
		return nil, errors.New("no PEM block in ca.key")
	}
	return x509.ParseECPrivateKey(blk.Bytes)
}

func unique(ss []string) []string {
	seen := map[string]bool{}
	out := []string{}
	for _, s := range ss {
		if !seen[s] {
			seen[s] = true
			out = append(out, s)
		}
	}
	return out
}
