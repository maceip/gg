"""Small native-safety primitives shared by the broker and private workers.

The development path historically used POSIX chmod/O_NOFOLLOW/process-group
semantics directly.  This module keeps those behaviors on macOS while giving
Windows an explicit, non-shell implementation boundary.
"""
from __future__ import annotations

import os
from pathlib import Path
import signal
import stat
import subprocess
from typing import Any

from .errors import ArmoryError

_IS_WINDOWS = os.name == "nt"


def is_windows() -> bool:
    return _IS_WINDOWS


def safe_nofollow_flag() -> int:
    return int(getattr(os, "O_NOFOLLOW", 0))


def secure_directory(path: Path) -> None:
    """Create a private directory without mutating unrelated parent permissions."""
    path.mkdir(parents=True, exist_ok=True)
    if _IS_WINDOWS:
        # Windows ACLs, not POSIX mode bits, are the security boundary.  Use
        # the built-in icacls utility with direct argv; failure is not hidden.
        try:
            import getpass

            user = getpass.getuser()
            subprocess.run(
                ["icacls", str(path), "/inheritance:r", "/grant:r", f"{user}:(OI)(CI)F"],
                check=True,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
                timeout=10,
            )
        except (OSError, subprocess.SubprocessError) as exc:  # pragma: no cover - Windows only
            raise ArmoryError(f"Cannot secure directory ACL: {exc}") from exc
    else:
        os.chmod(path, 0o700)


def secure_fd(fd: int, path: Path | None = None) -> None:
    """Apply private ownership where the platform supports it."""
    if _IS_WINDOWS:
        if path is not None:
            try:
                import getpass

                user = getpass.getuser()
                subprocess.run(
                    ["icacls", str(path), "/inheritance:r", "/grant:r", f"{user}:F"],
                    check=True,
                    stdout=subprocess.DEVNULL,
                    stderr=subprocess.DEVNULL,
                    timeout=10,
                )
            except (OSError, subprocess.SubprocessError) as exc:  # pragma: no cover - Windows only
                raise ArmoryError(f"Cannot secure file ACL: {exc}") from exc
        return
    try:
        os.fchmod(fd, 0o600)
    except (AttributeError, OSError):
        # Some filesystems do not support fchmod; path-level permissions are
        # still enforced at creation for the supported platforms.
        if path is not None:
            try:
                os.chmod(path, 0o600)
            except OSError:
                pass


def secure_path(path: Path) -> None:
    if _IS_WINDOWS:
        try:
            import getpass

            user = getpass.getuser()
            subprocess.run(
                ["icacls", str(path), "/inheritance:r", "/grant:r", f"{user}:F"],
                check=True,
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
                timeout=10,
            )
        except (OSError, subprocess.SubprocessError) as exc:  # pragma: no cover - Windows only
            raise ArmoryError(f"Cannot secure file ACL: {exc}") from exc
    else:
        os.chmod(path, 0o600)


def lstat_regular(path: Path) -> os.stat_result:
    try:
        st = os.lstat(path)
    except OSError as exc:
        raise ArmoryError("Target file cannot be accessed") from exc
    if stat.S_ISLNK(st.st_mode) or not stat.S_ISREG(st.st_mode):
        raise ArmoryError("Target must be a regular file, not a symlink")
    return st


def open_regular_readonly(path: Path) -> int:
    """Open a regular file for reading while rejecting symlinks where supported."""
    if path.is_symlink():
        raise ArmoryError("Target file cannot be a symlink")
    try:
        fd = os.open(path, os.O_RDONLY | safe_nofollow_flag())
    except FileNotFoundError as exc:
        raise ArmoryError(f"File not found: {path.name}") from exc
    except OSError as exc:
        raise ArmoryError("File cannot be safely opened") from exc
    try:
        st = os.fstat(fd)
        if not stat.S_ISREG(st.st_mode):
            raise ArmoryError("Target must be a regular file")
    except Exception:
        os.close(fd)
        raise
    return fd


def atomic_write_bytes(path: Path, data: bytes, *, mode: int = 0o600) -> None:
    """Publish a file atomically without following an existing symlink."""
    parent = path.parent
    parent.mkdir(parents=True, exist_ok=True)
    temp = parent / f".{path.name}.{os.getpid()}.tmp"
    flags = os.O_WRONLY | os.O_CREAT | os.O_EXCL | safe_nofollow_flag()
    fd = os.open(temp, flags, mode)
    try:
        with os.fdopen(fd, "wb") as handle:
            fd = -1
            handle.write(data)
            handle.flush()
            try:
                os.fsync(handle.fileno())
            except OSError:
                pass
        secure_path(temp)
        if path.exists() or path.is_symlink():
            raise ArmoryError(f"Refusing to replace existing path: {path.name}")
        os.replace(temp, path)
    finally:
        if fd != -1:
            os.close(fd)
        try:
            if temp.exists():
                temp.unlink()
        except OSError:
            pass


def terminate_process_tree(process: subprocess.Popen[Any]) -> None:
    """Kill a one-shot worker and its descendants, preserving POSIX tests."""
    try:
        if process.poll() is not None:
            return
    except OSError:
        return
    if _IS_WINDOWS:  # pragma: no cover - Windows only
        try:
            subprocess.run(
                ["taskkill", "/PID", str(process.pid), "/T", "/F"],
                stdout=subprocess.DEVNULL,
                stderr=subprocess.DEVNULL,
                timeout=5,
                check=False,
            )
        except (OSError, subprocess.SubprocessError):
            try:
                process.kill()
            except OSError:
                pass
        _reap(process)
        return
    try:
        os.killpg(process.pid, signal.SIGKILL)
    except (ProcessLookupError, PermissionError, OSError, AttributeError):
        pass
    _reap(process)


def _reap(process: subprocess.Popen[Any]) -> None:
    """Wait for a killed worker so it cannot linger as a zombie or orphan."""
    try:
        process.wait(timeout=5)
    except (subprocess.TimeoutExpired, OSError, AttributeError):
        try:
            process.kill()
        except OSError:
            pass


def close_process_pipes(process: subprocess.Popen[Any]) -> None:
    for stream in (process.stdin, process.stdout, process.stderr):
        if stream is not None:
            try:
                stream.close()
            except OSError:
                pass


def new_process_group_kwargs() -> dict[str, Any]:
    """Native process-group flags without implying POSIX emulation on Windows."""
    if _IS_WINDOWS:  # pragma: no cover - Windows only
        return {"creationflags": getattr(subprocess, "CREATE_NEW_PROCESS_GROUP", 0)}
    return {"start_new_session": True}


class WindowsJobObject:  # pragma: no cover - exercised only on Windows
    """Native kill-on-close Job Object for a private worker tree."""

    def __init__(self) -> None:
        if not _IS_WINDOWS:
            self.handle = None
            return
        import ctypes
        from ctypes import wintypes

        kernel32 = ctypes.WinDLL("kernel32", use_last_error=True)
        kernel32.CreateJobObjectW.restype = wintypes.HANDLE
        kernel32.CreateJobObjectW.argtypes = [wintypes.LPVOID, wintypes.LPCWSTR]
        self._kernel32 = kernel32
        self.handle = kernel32.CreateJobObjectW(None, None)
        if not self.handle:
            raise OSError(ctypes.get_last_error(), "CreateJobObjectW failed")

        # Configure JOB_OBJECT_LIMIT_KILL_ON_JOB_CLOSE (0x2000).
        class IO_COUNTERS(ctypes.Structure):
            _fields_ = [
                ("ReadOperationCount", ctypes.c_ulonglong),
                ("WriteOperationCount", ctypes.c_ulonglong),
                ("OtherOperationCount", ctypes.c_ulonglong),
                ("ReadTransferCount", ctypes.c_ulonglong),
                ("WriteTransferCount", ctypes.c_ulonglong),
                ("OtherTransferCount", ctypes.c_ulonglong),
            ]

        class JOBOBJECT_BASIC_LIMIT_INFORMATION(ctypes.Structure):
            _fields_ = [
                ("PerProcessUserTimeLimit", ctypes.c_longlong),
                ("PerJobUserTimeLimit", ctypes.c_longlong),
                ("LimitFlags", wintypes.DWORD),
                ("MinimumWorkingSetSize", ctypes.c_size_t),
                ("MaximumWorkingSetSize", ctypes.c_size_t),
                ("ActiveProcessLimit", wintypes.DWORD),
                ("Affinity", ctypes.c_size_t),
                ("PriorityClass", wintypes.DWORD),
                ("SchedulingClass", wintypes.DWORD),
            ]

        class JOBOBJECT_EXTENDED_LIMIT_INFORMATION(ctypes.Structure):
            _fields_ = [
                ("BasicLimitInformation", JOBOBJECT_BASIC_LIMIT_INFORMATION),
                ("IoInfo", IO_COUNTERS),
                ("ProcessMemoryLimit", ctypes.c_size_t),
                ("JobMemoryLimit", ctypes.c_size_t),
                ("PeakProcessMemoryUsed", ctypes.c_size_t),
                ("PeakJobMemoryUsed", ctypes.c_size_t),
            ]

        info = JOBOBJECT_EXTENDED_LIMIT_INFORMATION()
        info.BasicLimitInformation.LimitFlags = 0x2000
        kernel32.SetInformationJobObject.argtypes = [
            wintypes.HANDLE,
            ctypes.c_int,
            ctypes.c_void_p,
            wintypes.DWORD,
        ]
        if not kernel32.SetInformationJobObject(
            self.handle, 9, ctypes.byref(info), ctypes.sizeof(info)
        ):
            self.close()
            raise OSError(ctypes.get_last_error(), "SetInformationJobObject failed")

    def assign(self, process: Any) -> bool:
        if not self.handle:
            return False
        try:
            return bool(self._kernel32.AssignProcessToJobObject(self.handle, int(process._handle)))
        except (AttributeError, OSError):
            return False

    def close(self) -> None:
        if self.handle:
            try:
                self._kernel32.CloseHandle(self.handle)
            finally:
                self.handle = None


def attach_worker_job(process: Any) -> WindowsJobObject | None:
    """Attach a worker to a kill-on-close Job Object on Windows."""
    if not _IS_WINDOWS:  # pragma: no cover - POSIX/macOS path
        return None
    try:
        job = WindowsJobObject()
    except OSError:
        return None
    if job.assign(process):
        return job
    job.close()
    return None
