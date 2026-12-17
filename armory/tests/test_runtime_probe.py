from pathlib import Path
import os, socket, subprocess, sys, tempfile
from armory.sandbox import Sandbox


def test_debug_child_startup():
    parent,child=socket.socketpair()
    command=[sys.executable,"-I","-E","-m","armory.quickjs_worker"]
    worker=subprocess.Popen(command,stdin=subprocess.PIPE,stderr=subprocess.PIPE,text=True,env={"PATH":"","ARMORY_HOST_FD":str(child.fileno())},pass_fds=(child.fileno(),))
    child.close()
    worker.stdin.write('{"code":"return 1;"}');worker.stdin.close()
    parent.recv(4096)
    worker.kill()
    with tempfile.TemporaryDirectory() as recorded:
        path=Path(recorded)/'stderr'
        path.write_text(worker.stderr.read())
        assert path.read_text() == "", path.read_text()
