"""Package child: no filesystem or networking exposed to guest JavaScript."""
from __future__ import annotations

import json
import sys

MAX_LINE_BYTES = 1_100_000

BOOT = r"""
(() => {
  const hostCall = globalThis.__armory_host_call;
  const hostFinish = globalThis.__armory_finish;
  const getSource = globalThis.__armory_get_source;
  delete globalThis.__armory_host_call;
  delete globalThis.__armory_finish;
  delete globalThis.__armory_get_source;

  const jsonStringify = JSON.stringify;
  const jsonParse = JSON.parse;
  const safeString = String;
  const ErrorCtor = Error;
  const objectFreeze = Object.freeze;
  const objectCreate = Object.create;
  const AsyncFunction = Object.getPrototypeOf(async function () {}).constructor;

  const makeEnvelope = (ok, key, val) => {
    const obj = objectCreate(null);
    obj.ok = ok;
    obj[key] = val;
    return obj;
  };

  const call = (name, value) => {
    const raw = hostCall(name, jsonStringify(value === undefined ? {} : value));
    const reply = jsonParse(raw);
    if (!reply || !reply.ok) {
      throw new ErrorCtor(reply && reply.error ? safeString(reply.error) : 'Host binding error');
    }
    return jsonParse(reply.payload);
  };

  const isArray = Array.isArray;
  const armory = objectFreeze({
    catalog: objectFreeze({
      search: (queryOrFilters = '', kind = null, limit = 50, offset = 0) => {
        if (queryOrFilters && typeof queryOrFilters === 'object' && !isArray(queryOrFilters)) {
          return call('catalog.search', queryOrFilters);
        }
        return call('catalog.search', { query: queryOrFilters, kind, limit, offset });
      },
      get: (project) => call('catalog.get', { project }),
      manifest: () => call('catalog.manifest', {}),
    }),
    docs: objectFreeze({
      get: (project, offset = 0, length = 12000) => call('docs.get', { project, offset, length }),
    }),
    capabilities: objectFreeze({
      list: (filters = {}) => call('capabilities.list', filters === undefined || filters === null ? {} : filters),
      get: (capability) => call('capabilities.get', { capability }),
      describe: (capability) => call('capabilities.describe', { capability }),
      call: (capability, args) => call('capabilities.call', { capability, args }),
    }),
    skills: objectFreeze({
      search: (queryOrFilters = '') => {
        if (queryOrFilters && typeof queryOrFilters === 'object' && !isArray(queryOrFilters)) {
          return call('skills.search', queryOrFilters);
        }
        return call('skills.search', { query: queryOrFilters });
      },
    }),
    jobs: objectFreeze({
      get: (job_id) => call('jobs.get', { job_id }),
      cancel: (job_id) => call('jobs.cancel', { job_id }),
    }),
    artifacts: objectFreeze({
      read: (job_id, name = 'result.json', offset = 0, length = 65536) => call('artifacts.read', { job_id, name, offset, length }),
    }),
  });

  const userSource = getSource();

  (async () => {
    try {
      const guestFn = new AsyncFunction('armory', userSource);
      const value = await guestFn(armory);
      let serialized;
      try {
        serialized = jsonStringify(makeEnvelope(true, 'value', value === undefined ? null : value));
      } catch (_serErr) {
        serialized = jsonStringify(makeEnvelope(false, 'error', 'Guest return value is not JSON-serializable'));
      }
      hostFinish(serialized);
    } catch (error) {
      let message = 'Guest exception';
      try {
        message = safeString(error && error.message ? error.message : error);
      } catch (_strErr) {
        message = 'Guest exception';
      }
      hostFinish(jsonStringify(makeEnvelope(false, 'error', message)));
    }
  })();
})();
"""


def send(message: dict) -> None:
    sys.stdout.write(json.dumps(message, separators=(",", ":")) + "\n")
    sys.stdout.flush()


def _read_bounded_line() -> str | None:
    line = sys.stdin.readline(MAX_LINE_BYTES + 1)
    if not line:
        return None
    if len(line) > MAX_LINE_BYTES or (len(line) == MAX_LINE_BYTES + 1 and not line.endswith("\n")):
        raise ValueError("Host message exceeded size limit")
    if not line.endswith("\n") and len(line) >= MAX_LINE_BYTES:
        raise ValueError("Host message exceeded size limit")
    return line


def _run_once(quickjs_module, user_source: str) -> None:
    """Evaluate one guest script in a fresh QuickJS context."""
    context = quickjs_module.Context()
    context.set_memory_limit(64 * 1024 * 1024)
    context.set_max_stack_size(256 * 1024)

    source_consumed = False
    finished = False

    def get_source() -> str:
        nonlocal source_consumed
        if source_consumed:
            return ""
        source_consumed = True
        return user_source

    def host_call(name: str, payload: str) -> str:
        if not isinstance(name, str) or name.startswith("__"):
            return json.dumps({"ok": False, "error": "Reserved or invalid host binding name"})
        if not isinstance(payload, str):
            return json.dumps({"ok": False, "error": "Host binding payload must be JSON text"})
        send({"type": "request", "name": name, "payload": payload})
        resp_line = _read_bounded_line()
        if resp_line is None:
            return json.dumps({"ok": False, "error": "Host closed sandbox channel"})
        try:
            data = json.loads(resp_line)
        except json.JSONDecodeError:
            return json.dumps({"ok": False, "error": "Malformed host response"})
        if not isinstance(data, dict):
            return json.dumps({"ok": False, "error": "Malformed host response"})
        if data.get("error"):
            return json.dumps({"ok": False, "error": str(data["error"])})
        return json.dumps({"ok": True, "payload": str(data.get("payload", "null"))})

    def host_finish(payload: str) -> None:
        nonlocal finished
        if finished:
            return
        finished = True
        send({"type": "request", "name": "__result", "payload": str(payload)})

    context.add_callable("__armory_get_source", get_source)
    context.add_callable("__armory_host_call", host_call)
    context.add_callable("__armory_finish", host_finish)
    context.eval(BOOT)
    while context.execute_pending_job():
        pass


def run(expected_handshake: str | None = None) -> None:
    try:
        if expected_handshake is not None and expected_handshake not in sys.argv:
            send({"type": "request", "name": "__fatal", "payload": "Private worker handshake missing"})
            return
        import quickjs

        # One worker process serves many calls; each call gets a fresh
        # QuickJS context so guest state never leaks between calls.
        while True:
            raw_line = _read_bounded_line()
            if raw_line is None:
                return
            try:
                request = json.loads(raw_line)
            except json.JSONDecodeError as exc:
                send({"type": "request", "name": "__fatal", "payload": f"Malformed request payload ({type(exc).__name__})"})
                return
            if isinstance(request, dict) and request.get("op") == "shutdown":
                return
            if not isinstance(request, dict) or not isinstance(request.get("code"), str):
                send({"type": "request", "name": "__fatal", "payload": "Malformed initial code payload"})
                return
            _run_once(quickjs, request["code"])
    except Exception as exc:
        # Never leak raw host stack traces or filesystem paths through __fatal.
        try:
            send({"type": "request", "name": "__fatal", "payload": f"Code runner error ({type(exc).__name__})"})
        except OSError:
            pass


if __name__ == "__main__":
    run(expected_handshake=sys.argv[1] if len(sys.argv) > 1 else None)
