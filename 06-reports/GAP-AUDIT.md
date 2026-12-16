# Antigravity / Jetski — Gap Audit: what the earlier passes missed

An honest self-audit. The previous reports were broad but several areas were
asserted thinly or not examined at all. This document records (a) where I was
shallow, (b) what digging found, and (c) what remains genuinely open.

Everything here is **[OBS]** from the binary/bundle unless marked **[INF]**.

---

## 1. Areas I had not examined at all

### 1.1 The two sibling binaries — never opened
I named `cable_ble_scanner` and `webm_encoder` in the first report and then
never analysed them. Both are real Mach-O arm64 executables.

**`cable_ble_scanner` (114,624 B)** — a genuine CoreBluetooth BLE scanner:
`CentralManager`, `CentralManagerDelegate`, `centralManagerDidUpdateState`,
`scanForPeripheralsWithServices`, `advertisementData`, `Peripheral`.
So the product ships a **Bluetooth Low Energy peripheral scanner**.

**`webm_encoder` (12,663,184 B)** — the name understates it. It contains both
video-encoding types (`Encoder`, `Frame`, `FrameArgs`, `encoderState`) **and a
full Chrome DevTools Protocol client**, including the CDP domains
`bluetoothemulation` (`CentralState`, `ManufacturerData`, `domainClient`),
`webauthn`, `dom`, `page`, `debugger`, `emulation`, `performance`.
So it is a capture/encode **and device-emulation** binary, not merely an encoder.

Together with `app.asar`'s `deviceChooser.js` (15,929 B), the picture is
**Bluetooth device discovery + selection** as a shipped capability. `[INF]` the
product name "Cable" (`cablev2.js`, 82,064 B) is a device-linking feature.

### 1.2 `app.asar` — the entire UI layer, untouched
5,656,861 B. Directory listing (excerpt) shows a substantial **guest-isolation
boundary** I had not seen:

```
beyondcorpPac.js              13,393   BeyondCorp proxy auto-config
browserEngine/cdpPipe.js       4,166   CDP transport
browserEngine/chromeDiscovery.js 3,374
cablev2.js                    82,064   device linking
catcherChannels.js  catcherPreload.js  "catcher" telemetry
deviceChooser.js             15,929   Bluetooth device chooser
guestAgentControl.js           2,476
guestCrossSiteCredentials.js  14,110   cross-site credential handling
guestDebugger.js               1,669
guestDialogController.js      38,133
guestFileAttachment.js        22,548
guestFileChooserController.js 17,327
guestFrameBridge.js           20,069
guestFramePolicy.js           13,300
guestNetworkController.js     16,792
guestNetworkSanitizer.js      16,075   network sanitisation for guest content
guestPermissionPolicy.js       2,660
guestPromptController.js      12,121
guestRequestHeaders.js         1,995
guestWebMcpController.js      17,969
```

`beyondcorpPac.js` means the app installs a **BeyondCorp (zero-trust) proxy
auto-config**. The `guest*` family is a real sandbox around untrusted web
content, including a network sanitizer and cross-site credential handling.

---

## 2. Areas I asserted but had not developed

### 2.1 Remote control / remote agent — under-covered, and large
I listed `JetskiRemoteAgentProxyService` (117 RPCs) but did not dig into the
local half. There are **nine dedicated source files** I never opened:

```
code_assist_client/remote_agent.go
code_assist_client/remote_agent_annotations.go
code_assist_client/remote_agent_cancel.go
code_assist_client/remote_agent_permissions.go
code_assist_client/remote_agent_projects.go
code_assist_client/remote_agent_resources.go
code_assist_client/remote_agent_revert.go
code_assist_client/remote_agent_terminals.go
code_assist_client/remote_agent_user_data.go
```

Local surface **[OBS]**:
`isRemoteControlEnabled`, `isRemoteControlV2`, `IsSessionScopedRemoteControl`,
`isCLIRemoteControlInstance`, `isJetskiRemoteControlSurface`,
`startRemoteControlConnectionLocked`, `stopRemoteControlConnectionAfterLogout`,
`SetRemoteControlSessionActive`, `RemoteControlSessionStatus`, `GetRemoteControlInfo`,
`getRemoteControlSilenceTimeout`, `remoteControlDisplayHostname`,
`defaultRemoteControlHostnameUpdate`, `reconcileRemoteControl`,
`watchRemoteControlFlags`, `readRemoteControlFlags`,
`deleteRemoteControlInstanceBestEffort`, `WithRemoteControlDetails`,
`RecordRemoteControlEvent`.

Transport: WebRTC/TURN (`pion/turn`, `pion/webrtc`), signaling polling
(`PollSignalingMessages`), `authorized_key` bundles, `remote-control-proxy-server-url`,
`FASTPUSH` (`fastpush DNS lookup`, `remote_agent_fastpush_override`,
`https://jetski-autopush.corp.google.com`).

**Why it matters:** `remote_agent_user_data.go`, `remote_agent_permissions.go`,
`remote_agent_terminals.go`, `remote_agent_revert.go` mean a remote party can
reach **user data, permission grants, terminals, and revert** — a genuine remote
drive channel into the workstation. This deserves more scrutiny than I gave it.

### 2.2 The swarm board can be cloud Spanner, with pluggable backends
I reported `board.jsonl` as local. The binary also says **[OBS]**:
```
`join` makes this conversation a worker of an existing swarm on the Spanner board.
cannot create the board in Spanner: %w
this swarm is not on the Spanner board, or this LS has no node id
cannot join: the Spanner board is not ready: %s: %w
spanner boards are not supported in this build: %w
unknown board backend %q, from a newer version: %w
```
So multi-host swarms ride a **cloud Spanner board**, the board backend is
**pluggable** (`unknown board backend %q, from a newer version` implies more than
one), and this particular build has Spanner boards compiled but not enabled.
Correction to earlier work: the board is not purely local.

### 2.3 Remotely-polled behaviour flags and a plugin kill switch
`experiments.MendelStateCache` **[OBS]**: `Poll`, `RefreshAndWait`,
`SetLocalOverrides`, `GetEffectiveFlags`, `GetEffectiveExperimentIDs`,
`AddUpdateListener`, `Start`, `Stop`, `WaitForReady`, `finishPollLocked`.
Plus `experiments.MendelAdapter.{GetBool,GetInt,GetString,GetProto,IsEnabled}` and
`getMendelConfig` inside the **safety monitor** package.

And a **remote plugin kill switch** **[OBS]**:
`customizations.(*PluginKillSwitch).Check`, `ParsePluginKillSwitch`,
`compilePluginKillSwitch`, `checkPluginKillSwitch`, `pluginKillSwitch`,
`admincontrols.disablePluginKind`.
Also string: `Ignoring invalid version_regex %q in plugin-kill-switch for %s/%s`.

**Why it matters:** behaviour is not static. Flags are polled from the network
(`Poll`/`RefreshAndWait`), and plugins can be disabled remotely. `SetLocalOverrides`
is the developer escape (`Applying %d developer Mendel flag overrides`).

### 2.4 A real sandbox, and a "trusted CLI escape" out of it
`devtools/ai/sandbox/exebox` **[OBS]**: `Box.{Start, buildEnv, initProfile,
privateTmpRoot, startLocalProxy, ensureConnectdProxy, writeProxyCert, validate,
validateCgroup, validateHostLoopbackPorts, fileTree}`, `Cmd.{SandboxErrors, Kill,
Signal, Resize}`, `sbox.MountFallback`, `sbox.MountFallback.String`.

But there is also an escape hatch **[OBS]**:
```
is_trusted_cli                      (a proto field)
[trusted-cli-escape] escape wired: escapeDir=%s grantsFile=%s controlDir=%s
[trusted-cli-escape] Check: routing %q to dedicated BOX
failed to resolve executable for trusted CLI escape: %w
trusted_cli_gated_path · hook_prior_grant_allow · workspace_path_allowed
hardcoded_grant:%s(%s)
```
Certain executables are routed **out of** the sandbox into a "dedicated BOX",
gated by a grants file and a control directory, with `hardcoded_grant` entries.
That is a designed sandbox-escape path — legitimate, but IT should know the
allowlist lives in `grantsFile`/`controlDir`.

### 2.5 Trawler — server-side web-fetch cache
`JetskiService.FetchFromTrawlerCache{Request,Response}`, `GetTrawlerCacheError`
**[OBS]**. Combined with `ReadUrlContentMetadata{trawler_fetch, trawler_cache_error,
trawler_live_error}`: fetched web pages go through a **server-side crawler/cache
("Trawler")**, and the page body is recorded. I had only reported "web content is
recorded"; the cache service was not identified.

---

## 3. Bundle-level facts I had not checked

### 3.1 Code signature
```
Identifier=com.google.antigravity
Authority=Developer ID Application: Google LLC (EQHXZ8M8AV)
Authority=Developer ID Certification Authority
Authority=Apple Root CA
TeamIdentifier=EQHXZ8M8AV
CodeDirectory flags=0x10000(runtime)     ← hardened runtime
Timestamp=13. Nov 2026 at 14:29:07
```
Signed by Google LLC, hardened runtime enabled. `[INF]` supply chain is
therefore Google's, not a third-party repack.

### 3.2 Auto-update channel — Cloud Run, not a Google domain
`Contents/Resources/app-update.yml` **[OBS]**:
```
provider: generic
url: https://antigravity-hub-auto-updater-974169037036.us-central1.run.app/manifest/
updaterCacheDirName: com.google.antigravity
```
Updates are pulled from a **Google Cloud Run** instance
(`*.run.app`), not `*.google.com`. For egress allowlisting and supply-chain
review that is a distinct, non-obvious destination.

### 3.3 `NSAppTransportSecurity` — global opt-out
`Info.plist` **[OBS]**:
```
NSAllowsArbitraryLoads = true          ← ATS disabled app-wide
NSAllowsLocalNetworking = true
NSExceptionDomains: 127.0.0.1, localhost
    NSTemporaryExceptionAllowsInsecureHTTPLoads = true
    NSTemporaryExceptionMinimumTLSVersion = "1.0"
    NSTemporaryExceptionRequiresForwardSecrecy = false
```
**App Transport Security is switched off globally**, and localhost is permitted
over insecure HTTP down to TLS 1.0 without forward secrecy. This is a real
hardening gap on the Mac build and was not reported earlier.

---

## 4. Things I claimed that needed correcting

| Earlier claim | Correction |
|---|---|
| "the swarm board is local `board.jsonl`" | Also a **cloud Spanner board**, pluggable backends; disabled in this build |
| "`webm_encoder` (screen capture encode)" | Also a **CDP client incl. `bluetoothemulation` and `webauthn`** |
| "`cable_ble_scanner` (BLE device discovery)" | Correct but unexamined — it is a full CoreBluetooth central scanner, paired with `deviceChooser.js` |
| "telemetry is redacted" | Redaction is **partial** (`RedactionInfo.last_retained_step_index`), not all-or-nothing |
| "web content is recorded" | Goes through **Trawler**, a server-side fetch cache; page **body** is recorded |
| Behaviour is config-driven | Partly **remotely polled** (Mendel) and remotely kill-switchable (plugins) |

---

## 5. Genuinely still open (not yet resolved)

1. **`policy://gemini_default` → `claude-opus-4-6@default`.** Strongly inferred
   as a judge binding from string adjacency; never schema-confirmed. Still open.
2. **What the privacy protos actually contain.** `essential_only_mode`,
   `ptoken`, `purpose`, `pii_and_content_sanitization`, `classification`,
   `processing_type`, `production_infrastructure` decoded with **zero messages** —
   their descriptors were truncated by the extraction window. I can see they
   exist; I cannot yet say what fields they carry. Only
   `AllowedLocations{source, semantic_context, locations}` and
   `DataResidencyLocationRestriction{locations}` came through.
3. **`app.asar` is un-analysed beyond its directory listing.** 5.6 MB of UI
   logic including the whole `guest*` isolation layer, `beyondcorpPac.js`,
   `guestNetworkSanitizer.js`. Nothing in it has been read.
4. **The remote-agent file bodies.** Nine files identified, none decompiled —
   so "a remote party can reach user data / permissions / terminals / revert" is
   inferred from **file names**, not from reading the code.
5. **CCPA acronym.** Still not spelled out in the binary.
6. **Which board backends exist** besides Spanner/native.
7. **`SENSITIVITY_{LOW,HIGH}`** enum confirmed; the *effect* of each level on
   what is transmitted is not established.
8. **`guestCrossSiteCredentials.js`** — cross-site credential handling in the
   guest layer is a name I can see and nothing more.

---

## 6. Revised priorities for IT

Ranked by what this pass changed:

1. **Remote control / remote-agent** (`remote_agent_user_data.go`,
   `_permissions.go`, `_terminals.go`, `_revert.go`) — a remote drive channel.
   Highest-scrutiny item now.
2. **`NSAllowsArbitraryLoads = true`** — a concrete, verifiable hardening gap.
3. **Mendel polling + plugin kill switch** — remotely mutable behaviour.
4. **Trusted-CLI escape** (`grantsFile`, `controlDir`, `hardcoded_grant`) —
   know what is allowlisted out of the sandbox.
5. **Update channel** `*.run.app` + **BeyondCorp PAC** — distinct egress.
6. **Bluetooth scanning/emulation** (`cable_ble_scanner`, `webm_encoder`
   `bluetoothemulation`, `deviceChooser.js`) — decide if BLE is acceptable.
7. **Spanner swarm board** — confirm disabled for your fleet.
8. **Trawler** — server-side cache of fetched web pages.
