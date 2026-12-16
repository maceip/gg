// tls.go — the operator's trust model for the model endpoint. The original
// binary documented the levers as "Configure AGY_CA_CERT or HTTPS_PROXY for
// corporate proxy and TLS certificate setup" (AGY_LLM_GATEWAY_CA_CERT env
// family); this reconstitution exposes them on the gateway client:
//
//   - a custom CA cert (PEM) for gateways with self-signed or corporate
//     certificates;
//   - insecure-skip-verify, strictly for local development endpoints;
//   - any host shape the operator owns — an IP address, localhost, or a
//     domain name. Nothing pins a hostname: the harness-era TLS/SNI
//     machine existed only to redirect the binary's hardcoded Google
//     endpoints, and none of that survives here.
package gateway

import (
	"crypto/tls"
	"crypto/x509"
	"fmt"
	"net/http"
	"os"
	"strings"
	"time"
)

// TLS envs — JETSKI_ primary, the recovered AGY_ spellings honored.
const (
	envCACert  = "JETSKI_GATEWAY_CA_CERT"
	envInsecure = "JETSKI_GATEWAY_INSECURE"
)

// ConfigureTLS installs the trust model onto the client's transport:
// caCertPath adds a PEM certificate authority to the root pool (it may be
// "" when only insecure is set); insecure skips certificate verification —
// a local dev endpoint's self-signed cert, never a production API.
func (m *HTTPModel) ConfigureTLS(caCertPath string, insecure bool) error {
	cfg := &tls.Config{InsecureSkipVerify: insecure} //nolint:gosec — explicit operator opt-in
	if caCertPath != "" {
		pem, err := os.ReadFile(caCertPath)
		if err != nil {
			return fmt.Errorf("gateway tls: reading CA cert: %w", err)
		}
		pool := x509.NewCertPool()
		if !pool.AppendCertsFromPEM(pem) {
			return fmt.Errorf("gateway tls: %s contains no PEM certificates", caCertPath)
		}
		cfg.RootCAs = pool
	}
	m.Client = &http.Client{
		Timeout:   10 * time.Minute,
		Transport: &http.Transport{TLSClientConfig: cfg},
	}
	return nil
}

// TLSFromEnv applies the environment configuration, reporting whether any
// trust option was set (so callers can log it once).
func (m *HTTPModel) TLSFromEnv() (bool, error) {
	ca := strings.TrimSpace(os.Getenv(envCACert))
	if ca == "" {
		ca = strings.TrimSpace(os.Getenv("AGY_LLM_GATEWAY_CA_CERT"))
	}
	insecure := strings.EqualFold(strings.TrimSpace(os.Getenv(envInsecure)), "true") ||
		strings.EqualFold(strings.TrimSpace(os.Getenv(envInsecure)), "1")
	if ca == "" && !insecure {
		return false, nil
	}
	if err := m.ConfigureTLS(ca, insecure); err != nil {
		return true, err
	}
	return true, nil
}
