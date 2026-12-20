//go:build windows

package mcpclient

import (
	"fmt"
	"os/exec"
	"unsafe"

	"golang.org/x/sys/windows"
)

func configureProcessGroup(cmd *exec.Cmd) {
	// Windows process-tree ownership is handled by a Job Object after start.
}

func terminateProcessTree(cmd *exec.Cmd, signal func() error) error {
	if cmd == nil || cmd.Process == nil {
		return nil
	}
	if signal != nil {
		_ = signal()
	}
	return cmd.Process.Kill()
}

// attachProcessJob assigns the child to a kill-on-close Job Object. If the
// assignment fails, the caller fails the launch rather than silently accepting
// leader-only termination.
func attachProcessJob(cmd *exec.Cmd) (func() error, error) {
	if cmd == nil || cmd.Process == nil {
		return nil, fmt.Errorf("mcpclient: process is not started")
	}
	job, err := windows.CreateJobObject(nil, nil)
	if err != nil {
		return nil, fmt.Errorf("mcpclient: CreateJobObject: %w", err)
	}
	info := windows.JOBOBJECT_EXTENDED_LIMIT_INFORMATION{}
	info.BasicLimitInformation.LimitFlags = windows.JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE
	if _, err := windows.SetInformationJobObject(
		job,
		windows.JobObjectExtendedLimitInformation,
		uintptr(unsafe.Pointer(&info)),
		uint32(unsafe.Sizeof(info)),
	); err != nil {
		_ = windows.CloseHandle(job)
		return nil, fmt.Errorf("mcpclient: SetInformationJobObject: %w", err)
	}
	handle, err := windows.OpenProcess(windows.PROCESS_SET_QUOTA|windows.PROCESS_TERMINATE, false, uint32(cmd.Process.Pid))
	if err != nil {
		_ = windows.CloseHandle(job)
		return nil, fmt.Errorf("mcpclient: OpenProcess: %w", err)
	}
	defer windows.CloseHandle(handle)
	if err := windows.AssignProcessToJobObject(job, handle); err != nil {
		_ = windows.CloseHandle(job)
		return nil, fmt.Errorf("mcpclient: AssignProcessToJobObject: %w", err)
	}
	return func() error { return windows.CloseHandle(job) }, nil
}
