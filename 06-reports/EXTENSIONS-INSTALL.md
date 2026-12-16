# Extensions / plugins / customizations — install & provenance

Where extensions come from, how they are installed, where they land, and what
trust checks apply. Static analysis of `language_server` (**[OBS]** unless noted).

---

## 1. Five sources

| # | Source | Evidence |
|---|---|---|
| 1 | **Google-hosted marketplaces** | `https://www.gstatic.com/antigravity/plugins/marketplace.json` (official)<br/>`https://www.gstatic.com/antigravity/plugins-partners/marketplace.json` (partners)<br/>bundled `plugins/marketplace.json` |
| 2 | **npm registry tarballs** | `https://registry.npmjs.org/chrome-devtools-mcp/-/chrome-devtools-mcp-1.12.0.tgz` |
| 3 | **External schema registry** | `https://agent-plugins.org/schemas/1.0.0/plugin.schema.json`<br/>`https://agent-plugins.org/schemas/1.0.0/mcp.schema.json` |
| 4 | **Compiled-in builtins** | `assets/shared/plugins/swarm/**`, `assets/shared/skills/**`, `assets/external/skills/agy-customizations/docs/{hooks,rules,skills,plugins,mcp_servers,json_configs}.md`, `customizations/builtin/**` |
| 5 | **Local filesystem discovery** | workspace `.agents/`, `~/.gemini/config/plugins/`, `.antigravity-plugin/plugin.json` |

Also: changelogs from `https://exafunction.github.io` (Exafunction = Codeium's
corporate name — matches `x-codeium-csrf-token`).

---

## 2. Install path (marketplace → disk)

```
GetMarketplaceBundles / getMarketplaceBundles
  └─ bundleMemberList                     (a zip bundle: "Failed to open zip bundle")
       └─ fetch registry.json             ("failed to fetch registry.json")
            └─ parse registry.json        ("failed to parse registry.json")
                 └─ UnmarshalPlugin / ReadPluginManifest  (plugin.json)
                      ├─ SanitizeHTTPSUR      (author URL sanitised)
                      ├─ isValidPluginDir / unsafe_install_dir_name
                      ├─ PluginAuthorJSON
                      └─ write provenance
                           └─ on failure: "Failed to roll back install of %q
                                            after its provenance write failed"
                                └─ else: "Plugin installed successfully"
                                         "marketplace_install_completed"
```

Manifest files recognised: `plugin.json`, `plugin.json.disabled`, `config.json`,
`registry.json`, `metadata.json`. Marker dir: `.antigravity-plugin/`.
Error strings: `Invalid plugin manifest`, `Invalid plugin manifest`,
`malformedSpecMcp`, `unsafe_install_dir_name`, `already_exists_conflict`.

**Provenance is written as part of install and is load-bearing** — if the
provenance write fails, the install is rolled back. Later,
`policyguardian.(*State).reconcileProvenance` and `vetting.provenanceForPrompt`
feed it into the safety judge, and `shouldPopulateForkProvenance` /
`WithForkProvenance` carry it across forks.

**Auto-upgrade:** `checkAndUpgradeMarketplacePlugins`, `installMarketplacePluginForMigration`,
`upgrade_attempted_count`, `upgrade_succeeded_count`, `failed to prune marketplace
plugin cache`, `pruneStaleAssets`, `SweepOrphanPlugins`.

**Skills** are installed separately: `GenerateSkillInstallationCL` (generates an
install CLI), `ParseSkillMetadata`, `ProcessSkills`, `hashSkillDir`,
`skillContentDigest`, `GetSkillMarketplaceLink`, `ResolveSkillLog`.

---

## 3. Where they land

| Location | Evidence |
|---|---|
| `~/.gemini/config/plugins/` | recovered path |
| `PLUGIN_ROOT`, `PLUGIN_DATA` | env vars |
| `pluginInstallRoot`, `GlobalPluginDir`, `PluginDataPath`, `EnsurePluginData`, `GetStandaloneDir`, `MigrateConfigDir` | accessors |
| `~/.gemini/jetski/sidecars/<slug>/sidecar.json` | sidecar manifests |
| `<workspace>/.agents/skills/<name>/SKILL.md`, `.agents/skills.json` | workspace skills |
| `plugin-secrets.json` | secrets file |
| `antigravity.plugins` (keychain) | `"keychain get %s: %w"`, `"keychain set %s: %w"` |
| `install_dir`, `customizationDir`, `DefinedAgentsDir` | dirs |

Builtin mounts: `customizations/builtin/builtin.{GetBuiltinDir, MountedNames,
SetMountedNames, PopulateBuiltins, writeBuiltinFile, removeBuiltinFile}`.

---

## 4. What a plugin can carry

Recovered from `cortex/customizations` + `cortex/customization/hooks`:

| Capability | Symbols |
|---|---|
| **MCP servers** | `PluginMcpServer`, `readSpecMcpServers`, `ParseSpecMcpServer`, `mergeJetskiMcpFile`, `sanitizeMcpName`, `PluginSubprocess`, `populateAuthProviders` |
| **Hooks** | `jsonhook.{ParseHooks, HookHandler, execute, JSONHook}`; `NewPreToolHook…`, `NewPostToolHook…`, `NewSessionStartHook`, `NewStopHook`, `NewPreInvocationHook`, `NewPostInvocationHook`, `InjectSteps` |
| **Sidecars** | `discoverPluginSidecars`, `loadPluginSidecars`, `LoadSidecarConfig`, `SidecarID`, `SidecarNeedsPermission` |
| **Agents** | `loadMDAgent`, `loadJSONAgent`, `ParseAgentScript`, `FormatAgentScript`, `DefinedAgentsDir`, `saveMDAgent` |
| **Skills** | `ParseSkillMetadata`, `ProcessSkills`, `skillContentDigest` |
| **Rules / workflows / context providers** | `sortRules`, `BudgetedRules`, `ParseWorkflowManifest`, `convertWorkflow`, `ContextProvider`, `invalidContextProvider` |
| **CLI tools** | `plugins.CLITool`, `plugins.Plugin`, `plugins.DataFlowVetter`, `plugins.Register`, `defaults.Registrations` |
| **Auth** | `populateAuthProviders`, `StartLocalPluginSignIn`, `CompleteLocalPluginSignIn`, `SignOutPluginAuthProvider`, `SetPluginAuthAccountLabel`, `plugin-secrets.json` |
| **Logo / branding** | `ResolveLogo`, `logoFile` |

---

## 5. Trust and confinement

| Control | Symbols |
|---|---|
| Workspace trust | `workspace_trust.go`, `ResolveTrustedWorkspace`, `trustPolicyAction`, `gateKinds`, `kindEnabled` |
| Path confinement | `isPathWithin`, `filterConfined`, `shouldConfineAgent`, `arePathsUnconfined`, `localDirContain`, `isLocalSubpath`, `canonicalLocalPath` |
| Depot / Google paths | `ResolveDepotPath`, `isDepotPathConfined`, `isGoogleDepotLocal`, `isBlazeRunfiles`, `isGoogleOwnedHook` |
| Blocking | `recordBlocked`, `blockedPathItem`, `recordRestricted`, `workspace_files_outcome` |
| URL sanitisation | `SanitizeHTTPSURL`, `isValidPluginDir`, `unsafe_install_dir_name` |
| Symlink handling | `withSymlinkCache`, `getSymlinkMap`, `resolveSymlinkCache`, `pinnedEvalSymlink`, `pinDepotHeadSymlink`, `hasDotDot` |
| Gated builtins | `RegisterGated`, `Gate` |

---

## 6. Kill switches (what IT can use)

| Lever | Effect |
|---|---|
| `admincontrols.IsMarketplaceDisabled` | no marketplace at all |
| `admincontrols.IsPluginsDisabled` | no plugins |
| `admincontrols.pluginControls` | granular plugin controls |
| `admincontrols.disablePluginKind` | disable a whole plugin *kind* |
| `PluginKillSwitch` / `parsePluginKillSwitch` / `compilePluginKillSwitch` / `checkPluginKillSwitch` | remote kill switch, **version-regex scoped**: `Ignoring invalid version_regex %q in plugin-kill-switch for %s/%s` |
| `plugin_kill_switch_flag` | flag-driven |
| `admincontrols.IsMcpEnabled` / `GetMcpAllowlist` / `GetMcpSettings` | MCP gate |
| `kill_switched`, `kill_switch_proto_parse_error` | state |

---

## 7. Builtin extension families (compiled in, not downloaded)

From `customizations/builtin/`:

- **`owl/`** — `deepcoder`, `deepinvestigator`
- **`teamwork/`** — the full multi-agent roster: `pipeline_conductor`, `pipeline_sentinel`, `pipeline_blackboard_updater`, `swarm_orchestrator`, `swarm_blackboard`, `swarm_follower`, `swarm_synthesizer`, `layer_orchestrator`, `colosseum`, `colosseum_pro`, `swe_light/{impl,orc,rev}`, `document_review`, `document_ingest`, `explorer`, `explore_aggregator`, `reviewer_critic`, `armed_worker`, `armed_critic`, `knowledge_curator`, `forensic_audit`, `lemma_{decomposition,informal,proof_v,proof_w}`, `victory_audit`, `stellar_orchestrator`, `spec_miner`, `test_writer`, `revision_decomposer`, `section_verifier`, `surgical_review`, `gate_{aggregator,reviewer}`, `interviewer`, `empirical_check`, `problem_decomposer`, `subproblem_{aggregator,falsifier,solver}`, `verify_aggregator`, `revise_aggregator`, `decompose_aggregator`, `strategy_explorer`, `dependency_audit`, `exploration_f…`
- **`agents/`** — `browser`, `browser_eval`, `computer`, `image_generator`, `research`, `self`
- **`browser/`**, **`search/`** hooks

---

## 8. What IT should check

1. **Which marketplaces are reachable** — the two `gstatic.com` JSON endpoints and
   `agent-plugins.org` schemas. Block if you want a closed install.
2. **npm is a supply path** — `registry.npmjs.org` tarballs are fetched. If your
   policy disallows npm at the endpoint, this matters.
3. **`registry.json` + `plugin.json` per plugin** — read `pluginInstallRoot` and
   the provenance records.
4. **Plugin MCP servers and hooks** are the highest-privilege surface
   (`PluginSubprocess`, `jsonhook.execute`, `InjectSteps`).
5. **`plugin-secrets.json` + the `antigravity.plugins` keychain entry** hold
   plugin credentials.
6. **Kill switches exist and are version-scoped** — `PluginKillSwitch` with a
   `version_regex` per plugin. Confirm they are deployed via
   `/etc/antigravity/admin_settings.json`.

---

## 9. Open items

- The **concrete schema** of `plugin.json` / `registry.json` is defined at
  `agent-plugins.org/schemas/1.0.0/plugin.schema.json` (fetched at runtime), not
  embedded — so the authoritative field list is on that host, not in the binary.
- Whether marketplace bundles are signature-verified is **not** established: I
  see `provenance` written and rolled back on failure, and `SanitizeHTTPSURL`,
  but no signature-verification symbol. `[INF]` provenance is likely a record,
  not a cryptographic attestation — worth asking.
- Whether `checkAndUpgradeMarketplacePlugins` auto-updates without consent.
