//go:build !windows

package mcpclient

import (
	"os/exec"
	"syscall"
)

func configureProcessGroup(cmd *exec.Cmd) {
	cmd.SysProcAttr = &syscall.SysProcAttr{Setpgid: true}
}

func terminateProcessTree(cmd *exec.Cmd, signal func() error) error {
	if cmd == nil || cmd.Process == nil {
		return nil
	}
	if signal != nil {
		_ = signal()
	}
	// Kill the entire process group, not only the leader.
	_ = syscall.Kill(-cmd.Process.Pid, syscall.SIGKILL)
	return nil
}

func attachProcessJob(cmd *exec.Cmd) (func() error, error) {
	return nil, nil
}
