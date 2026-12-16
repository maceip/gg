# The sandbox escape route — "trusted CLI" → dedicated BOX

What it is, who is allowed through, and where the allowlist lives.

Everything is **[OBS]** from `language_server` unless marked.

---

## 1. What it actually is

Not a vulnerability — a **designed, allowlisted escalation** so that a small set of
tools (which cannot function inside a sandbox: credential helpers, CLIs needing
the user's real home, git/gcloud auth) can run on the host instead.

The log strings state the whole policy:

```
[trusted-cli-escape] escape wired: escapeDir=%s grantsFile=%s controlDir=%s
[trusted-cli-escape] escapable binaries=%v
[trusted-cli-escape] no escapable binaries; escape wiring skipped
[trusted-cli-escape] Check: %q allowed; rewriting to multicall
[trusted-cli-escape] Check: routing %q to dedicated BOX
[trusted-cli-escape] Check: %q not allowed to escape (allowed=%v)
failed to resolve executable for trusted CLI escape: %w
```

**Note the fail-closed default:** if the allowlist resolves to zero entries, the
escape server is never wired at all (`no escapable binaries; escape wiring
skipped`). There is no open escape by default.

---

## 2. The moving parts

| Component | Package | Role |
|---|---|---|
| `trustedCLIsRegistry` | `cortex/shared` | holds the allowlist: `EscapableBinaries`, `EscapableCLIsByBinary`, `forEachEscapableBinary` |
| `ParseGrantString`, `ParseCLIGrantString`, `parseCustomGrant`, `customGrantMetadata` | `cortex/shared` | parse grant strings |
| `PermissionGrant` | `cortex/shared` | `.GrantString`, `.CLIGrantString`, `.Covers`, `.ToProto`, `.GrantAction.IsCommand` |
| `trustedCLIEscapePolicy` | `cortex/command` | `.Check` (the decision), `.resolveEscapeBox`, `.controlDirFor`, `.newControlFile`, `.composeEscapeEnv` |
| `writeTrustedCLIGrantsFile`, `writeTrustedCLIControlFile` | `cortex/command` | materialise the grants + control files at wiring time |
| `rewriteEscapeCmd` | `cortex/command` | rewrites an allowed command to **multicall** form |
| `multicall.parseGrant`, `multicall.parseGrantEnvelope` | `language_server/multicall` | grant envelope parsing |
| `discoverConnectdSocket`, `validateConnectdSocket`, `forwardConnectdSocket`, `wireConnectdProxy` | `cortex/command` (`connectd_socket.go`) | the socket the sandbox uses to reach the host box |
| `escapeServer` / `escapeConn` / `EscapeCmd` / `escapeExec` / `escapeRun` | `devtools/ai/sandbox/exebox` | the **host-side** box that actually executes |
| `Box.{Start, initProfile, privateTmpRoot, startLocalProxy, writeProxyCert, validateCgroup, validateHostLoopbackPorts}` | `devtools/ai/sandbox/exebox` | the ordinary sandbox (the thing being escaped *from*) |

---

## 3. Who gets to run in the dedicated BOX

**A command runs outside the sandbox only if its binary is in
`trustedCLIsRegistry.EscalableBinaries`.** That list is built from grants.

### 3.1 Grant sources (the decision labels recovered)

| Label | Meaning |
|---|---|
| `hardcoded_grant:<name>(<...>)` | a grant compiled into the build |
| `hook_prior_grant_allow` | a grant previously allowed by a pre-tool hook |
| `workspace_path_allowed` | allowed because the target path sits inside the workspace |
| `trusted_cli_gated_path` | a path specifically gated for trusted CLIs |

### 3.2 Plugin-attributed grants

Custom grants must be of a fixed shape (verbatim):

> `custom grant %q must be of the form custom({"pluginID":...})(<grant>)`

So **a plugin can request a trusted-CLI grant, and the grant is attributed to that
plugin's ID.** `IsLegacyPreToolHookCustomTarget` and `IsValidGrantAction` gate it.

### 3.3 The decision

```
trustedCLIEscapePolicy.Check(cmd):
  binary in EscapableBinaries ?  ->  YES: rewriteEscapeCmd -> multicall
                                    ->  escapeServer.hostBox
                                    ->  log "routing %q to dedicated BOX"
                        :  NO:  ->  log "%q not allowed to escape (allowed=%v)"
                                    ->  stays sandboxed
```

### 3.4 The transport

The sandboxed process does not get root; it dials a `connectd` socket and asks the
host-side `escapeServer` to run the command in `hostBox`:

```
sandboxed Cmd -> discoverConnectdSocket -> validateConnectdSocket
   -> wireConnectdProxy / forwardConnectdSocket
   -> escapeConn.Start / escapeExec / escapeRun
   -> escapeServer.hostBox   (the dedicated BOX)
```

`validateConnectdSocket` checks socket ownership before use:
> `connectd socket %s is not owned by uid %d (owner is %d)`

Environment is filtered on the way through: `escapeEnv`, `composeEscapeEnv`,
`finalizeEscapeEnv`, `passthroughEnv`, `selectEnvByName`, `dedupEnvLastWins`,
`envOrDefault`, `DefaultInfraEnvVars`, `escapeMountPaths`, `MkdirEscape`.

---

## 4. What is recorded about it (from the proto)

`exa.cortex.core.tools.RunCommand` **[OBS]** — decoded from the embedded descriptor:

```
RunCommand {
  1 optional int32   exit_code
  2 optional bool    timed_out
  3 optional message sandbox_details       -> SandboxDetails { ran_in_sandbox, sandbox_errors }
  4 optional bool    is_trusted_cli
  5 optional string  shell_name
  6 optional string  command_line
  7 optional string  cwd
  8 optional bool    exit_code_unknown
  9 repeated message trusted_cli_control_outputs   -> TrustedCLIControlOutput
  ...  combined_output, combined_output_snapshot
  21 optional bool   used_ide_terminal
  33 optional bool   is_trusted_cli
  34 optional bool   ran_in_sandbox
  35 optional bool   sandbox_bypass_disabled
  36 optional string sandboxed_trusted_cli
  37 optional bool   timed_out
}
```

So every command run records **`is_trusted_cli`, `ran_in_sandbox`,
`sandbox_bypass_disabled`, `sandboxed_trusted_cli`, `sandbox_errors`, and
`trusted_cli_control_outputs`** — the escape is fully visible in the trajectory
and therefore in the telemetry that ships (`RecordCortexTrajectoryStep`,
`cortex_trajectory_step`).

Note `sandbox_bypass_disabled` is a first-class field: the bypass can be turned
off and the fact is recorded.

---

## 5. Diagram

```mermaid
flowchart LR
  A["Agent issues run_command"] --> B{"trustedCLIEscapePolicy.Check"}
  B -->|"binary in EscapableBinaries"| C["rewriteEscapeCmd<br/>→ multicall form"]
  B -->|"not in allowlist"| S["stays in sandbox<br/>exebox.Box"]
  C --> D["escapeEnv / composeEscapeEnv"]
  D --> E["dial connectd socket<br/>validateConnectdSocket"]
  E --> F["escapeServer.hostBox<br/>= dedicated BOX (host-side)"]
  F --> G["escapeExec / escapeRun"]
  G --> H["RunCommand result:<br/>is_trusted_cli=true,<br/>ran_in_sandbox=false"]
  S --> I["RunCommand result:<br/>ran_in_sandbox=true"]
```

---

## 6. What IT should do

1. **Read the grants file** at wiring time. The log line prints all three paths:
   `escape wired: escapeDir=%s grantsFile=%s controlDir=%s`. `writeTrustedCLIGrantsFile`
   materialises it — that file *is* the answer to "who escapes".
2. **`[trusted-cli-escape] escapable binaries=%v`** prints the resolved list at
   startup. Capture it from logs.
3. **Audit plugin grants.** Anything of the form
   `custom({"pluginID":...})(<grant>)` is a plugin asking to run outside the
   sandbox. `admincontrols.IsPluginsDisabled` / `pluginControls` /
   `PluginKillSwitch` can stop them.
4. **Verify `sandbox_bypass_disabled`** is set if you want the escape off.
5. **`validateConnectdSocket` ownership check** is the boundary: the socket is
   uid-validated, and `connectd socket %s is not owned by uid %d` is the failure
   mode. Confirm the socket path is not world-writable.
6. **It is observable**: `is_trusted_cli` / `sandboxed_trusted_cli` appear in the
   trajectory, so it can be audited from the recorded runs.

---

## 7. Honest limits

- I have **not** found a hardcoded list of binary names (`gh`, `git`, `gcloud`, …)
  in the binary. The allowlist is data — resolved at runtime from `grantsFile` +
  plugin grants + `hardcoded_grant` entries. The *shape* of the mechanism is
  fully mapped; the concrete contents of a given deployment's grants file are not
  in the binary and must be read off the host.
- `resolveEscapeBox` implies there can be **more than one** box; how boxes are
  chosen is not yet resolved.
- `sandboxed_trusted_cli` (a string field) suggests a third state beyond
  plain sandboxed/escaped; its value set is not yet known.
