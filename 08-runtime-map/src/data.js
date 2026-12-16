/* data.js — the runtime graph, recovered from the symbol table.
   Every name below is a real recovered symbol from language_server (Jetski). */

window.RT = window.RT || {};

RT.groups = {
  cascade: { name: 'CASCADE', color: '#9E4F31', deep: '#6E3320', light: '#C97A52',
             desc: 'conversation + execution manager · 291 methods' },
  cortex:  { name: 'CORTEX',  color: '#2F5468', deep: '#1E3A4A', light: '#6C93A8',
             desc: 'step loop · vetting · egress' },
  battle:  { name: 'BATTLE MODE', color: '#7C3F53', deep: '#572838', light: '#B06C81',
             desc: 'best-of-N forked worktrees' },
  tools:   { name: 'SWARM', color: '#4C5B2E', deep: '#333E1D', light: '#7E8C55',
             desc: 'subagents · command surface' },
  admin:   { name: 'ADMIN', color: '#43434A', deep: '#2A2A30', light: '#7C7C86',
             desc: 'enterprise override' },
};

const DEG = Math.PI / 180;

RT.nodes = [];
RT.byId = {};

function N(id, o) {
  const n = Object.assign({ id, kind: 'pod', r: 0.30, group: 'cortex' }, o);
  RT.nodes.push(n);
  RT.byId[id] = n;
  return n;
}

/* ---------- CASCADE — the turn loop, a ring of ten phases ---------- */
const RING = { cx: 0, cy: 4.6, cz: 0, R: 5.25 };

const ringPhases = [
  ['handle_user', 'HandleUserInteraction',  'turn intake',            0.58],
  ['send_msg',    'SendUserCascadeMessage', 'cascade message',        0.46],
  ['resolve_cfg', 'ResolveRequestAgentConfig', 'config resolution',   0.54],
  ['uss_cfg',     'getUSSCascadeConfig',    'unified state sync',     0.44],
  ['create_exec', 'createExecutor',         'executor + workspace',   0.48],
  ['execute_one', 'executeOne',             'dispatch to cortex',     0.64],
  ['save_traj',   'SaveTrajectory',         'revertible audit',       0.56],
  ['revert',      'RevertToStep',           'snapshot revert',        0.44],
  ['stream',      'StreamAgentStateUpdates','state out',              0.46],
  ['summary',     'ConversationSummary',    'turn close',             0.46],
];

ringPhases.forEach(([id, label, sub, r], i) => {
  const a = (180 + i * 36) * DEG;
  N(id, {
    label, sub, r, group: 'cascade', kind: 'pod',
    pos: [RING.cx + RING.R * Math.cos(a), RING.cy, RING.cz + RING.R * Math.sin(a)],
    ringIndex: i,
    out: [Math.cos(a), 0.34, Math.sin(a)],
  });
});

/* Cascade satellites */
N('admin_override', {
  label: 'OverrideCascadeConfig', sub: 'admin_controls',
  group: 'admin', r: 0.58, kind: 'hub', pos: [0.4, 7.5, -3.9], out: [0, 1, -0.3],
});
N('fork_conv', {
  label: 'ForkConversation', sub: 'workspace clone',
  group: 'cascade', r: 0.40, pos: [-7.9, 3.6, -2.1], out: [-1, 0.25, -0.35],
});
N('sensitivity', {
  label: 'PersistSensitivityLevel', sub: 'inherited data class',
  group: 'cascade', r: 0.34, pos: [-7.4, 2.5, 3.3], out: [-1, 0.15, 0.6],
});
N('cost', {
  label: 'CostAggregator', sub: 'subagent cost', group: 'cascade', r: 0.24,
  pos: [2.35, 1.55, 2.55], out: [0.7, -0.15, 0.85],
});

/* ---------- CORTEX — the engine column ---------- */
N('step_loop', {
  label: 'Cortex step loop', sub: 'cortex · 544 symbols',
  group: 'cortex', r: 0.80, kind: 'hub', pos: [0, 2.72, 0], out: [0, 0.9, 0.35],
});

/* deterministic vetting ring — policyguardian/fastpath */
const FAST = { y: 0.98, R: 2.95 };
[
  ['classifyShell', 'shell classifier'],
  ['destructionCheck', 'file-write veto'],
  ['dataFlowCheck', 'taint + provenance'],
  ['dependencyCheck', 'supply chain'],
  ['scriptExecCheck', 'script exec'],
  ['hasDownloadedCodeExec', 'downloaded exec'],
  ['remyFastPath', 'remy policy'],
  ['ReadOnly', 'read-only path'],
  ['Sandboxed', 'sandbox path'],
].forEach(([label, sub], i) => {
  const a = (90 + i * 40) * DEG;
  N('fp_' + i, {
    label, sub, group: 'cortex', r: 0.34, kind: 'pod', tag: 'fastpath',
    pos: [FAST.R * Math.cos(a), FAST.y, FAST.R * Math.sin(a)],
    out: [Math.cos(a), 0.12, Math.sin(a)],
  });
});

/* agent_monitoring — three stages, three monitors each */
const MON = { y: -1.62, R: 2.2 };
const stages = [
  ['mon_pre', 'monitoring_pre_tool', 90, ['acsv_monitor', 'tool_safety_monitor', 'embedding_monitor']],
  ['mon_post', 'monitoring_post_tool', 210, ['logprob_monitor', 'llm_monitor', 'introspection_verdicts']],
  ['mon_inv', 'monitoring_post_invocation', 330, ['fail_closed_budget', 'gcloud_domain_check', 'compaction']],
];
stages.forEach(([id, label, deg, kids], si) => {
  const a = deg * DEG;
  N(id, {
    label, sub: 'gdm agi_control', group: 'cortex', r: 0.50, kind: 'pod', tag: 'stage',
    pos: [MON.R * Math.cos(a), MON.y, MON.R * Math.sin(a)],
    out: [Math.cos(a), 0.06, Math.sin(a)],
  });
  kids.forEach((k, ki) => {
    const aa = (deg + (ki - 1) * 26) * DEG;
    const rr = 3.85;
    N(id + '_' + ki, {
      label: k, sub: si === 0 ? 'pre' : si === 1 ? 'post' : 'invocation',
      group: 'cortex', r: 0.28,
      pos: [rr * Math.cos(aa), MON.y + (ki - 1) * 0.16, rr * Math.sin(aa)],
      out: [Math.cos(aa), 0.1, Math.sin(aa)],
    });
  });
});

/* egress — model_api/backends */
N('model_api', {
  label: 'model_api/backends', sub: 'egress',
  group: 'cortex', r: 0.58, kind: 'hub', pos: [0, -4.15, 0], out: [0, -0.9, 0.3],
});
[
  ['geminiapi', 'Gemini API'],
  ['vertex', 'Vertex AI'],
  ['continuation', 'stream resume'],
  ['genairequest', 'wire marshal'],
  ['websearch', 'search tool'],
].forEach(([label, sub], i) => {
  const a = (90 + i * 72) * DEG;
  N('be_' + i, {
    label, sub, group: 'cortex', r: 0.34,
    pos: [3.0 * Math.cos(a), -4.15, 3.0 * Math.sin(a)],
    out: [Math.cos(a), 0, Math.sin(a)],
  });
});

/* providers — MergedModelProvider over five sources */
[
  ['StaticModelProvider', 'compiled catalog'],
  ['GatewayModelProvider', 'enterprise gateway'],
  ['CCPAModelProvider', 'aicode backend'],
  ['GeminiModelProvider', 'direct gemini'],
  ['BeyondModelProvider', 'hosted execution'],
].forEach(([label, sub], i) => {
  const a = (90 + i * 72) * DEG;
  N('pv_' + i, {
    label, sub, group: 'cortex', r: 0.31,
    pos: [2.25 * Math.cos(a), -5.95, 2.25 * Math.sin(a)],
    out: [Math.cos(a), -0.3, Math.sin(a)],
  });
});

/* ---------- BATTLE MODE — five racing arms, receding in depth ---------- */
N('battle_start', {
  label: 'StartBattleMode', sub: 'best-of-N', group: 'battle', r: 0.56,
  pos: [6.6, 5.05, -0.5], out: [0.2, 0.9, -0.3],
});
N('battle_pre', {
  label: 'EnsureBattleModePreconditions', sub: 'validate + isolate', group: 'battle', r: 0.34,
  pos: [7.75, 5.7, -1.3], out: [0.3, 0.85, -0.4],
});
N('battle_forks', {
  label: 'prepareBattleModeForks', sub: 'N forked worktrees', group: 'battle', r: 0.50,
  pos: [8.85, 5.9, -2.1], out: [0.1, 0.95, -0.2],
});
N('battle_pin', {
  label: 'BattleModePinnedModel', sub: 'custom agents off', group: 'battle', r: 0.27,
  pos: [8.9, 7.0, -1.3], out: [0.15, 0.9, 0.35],
});

const ARM_Z = [-2.35, -1.18, 0, 1.18, 2.35];
ARM_Z.forEach((dz, i) => {
  const z = -2.1 + dz;
  N('arm_fork_' + i, {
    label: i === 0 ? 'cloneForkWorkspace' : '', sub: 'arm ' + (i + 1), group: 'battle', r: 0.29,
    pos: [10.05, 5.72 - i * 0.03, z], out: [0.15, 0.4, dz > 0 ? 0.9 : -0.9],
  });
  N('arm_run_' + i, {
    label: i === 2 ? 'arm cascade' : '', sub: '', group: 'battle',
    r: 0.40, kind: 'torus', pos: [11.1, 5.62 - i * 0.03, z],
    out: [0.3, 0.5, dz > 0 ? 0.8 : -0.8], winner: i === 2,
  });
  if (i !== 2) {
    N('arm_kill_' + i, {
      label: i === 0 ? 'EliminateBattleModeArm' : '', sub: i === 0 ? 'losers ×4' : '',
      group: 'battle', r: 0.21, kind: 'dead',
      pos: [11.1, 3.95, z * 0.94], out: [0, -0.9, dz > 0 ? 0.5 : -0.5],
    });
  }
});

N('battle_merge', {
  label: 'mergeBattleModeWorkspaces', sub: 'partition + merge', group: 'battle', r: 0.48,
  pos: [12.05, 5.0, -2.2], out: [0.8, 0.5, -0.2],
});
N('battle_merge_conv', {
  label: 'mergeBattleModeConversation', sub: 'winner trajectory', group: 'battle', r: 0.31,
  pos: [12.95, 4.15, -2.1], out: [0.85, 0.3, -0.1],
});
N('battle_winner', {
  label: 'applyBattleModeWinner', sub: 'promote worktree', group: 'battle', r: 0.54, kind: 'hub',
  pos: [13.7, 3.25, -2.0], out: [0.7, 0.6, 0],
});
N('battle_promote', {
  label: 'promoteBattleModeWorktree', sub: 'remount overlays', group: 'battle', r: 0.31,
  pos: [14.35, 2.35, -1.9], out: [0.7, 0.5, 0],
});
N('battle_final', {
  label: 'finalizeBattleModeMetadata', sub: 'telemetry', group: 'battle', r: 0.26,
  pos: [14.7, 1.45, -1.8], out: [0.8, 0.3, 0],
});

/* ---------- SWARM / tools — the left branch ---------- */
N('invoke_sub', {
  label: 'invoke_subagent', sub: 'SubagentSpec', group: 'tools', r: 0.46,
  pos: [-3.55, 1.6, 0.9], out: [-0.4, 0.5, 0.6],
});
N('define_sub', {
  label: 'define_subagent', sub: 'reusable type', group: 'tools', r: 0.30,
  pos: [-5.4, 2.85, 1.7], out: [-0.6, 0.6, 0.5],
});
N('send_message', {
  label: 'send_message', sub: '@children', group: 'tools', r: 0.29,
  pos: [-5.65, 1.15, -0.15], out: [-0.7, 0.2, -0.5],
});
N('manage_sub', {
  label: 'ManageSubagents', sub: 'list · kill · kill_all', group: 'tools', r: 0.37,
  pos: [-7.05, 0.25, 1.0], out: [-0.9, 0.1, 0.3],
});
N('swarm_board', {
  label: 'native_swarm board', sub: 'quota-aware', group: 'tools', r: 0.32,
  pos: [-5.05, -0.65, 2.15], out: [-0.5, -0.4, 0.8],
});
N('run_command', {
  label: 'run_command', sub: 'sandboxproxy', group: 'tools', r: 0.29,
  pos: [-7.35, 2.05, -1.0], out: [-0.8, 0.4, -0.4],
});

/* ---------- edges ---------- */
RT.edges = [];
function E(a, b, o) { RT.edges.push(Object.assign({ a, b, bend: 0.22, kind: 'flow' }, o)); }

for (let i = 0; i < 10; i++) E(ringPhases[i][0], ringPhases[(i + 1) % 10][0], { kind: 'loop', bend: 0.05 });

E('execute_one', 'step_loop', { kind: 'spine', bend: 0.16 });
E('step_loop', 'save_traj', { kind: 'spine', bend: 0.18 });
E('step_loop', 'mon_pre', { kind: 'spine', bend: 0.1 });
E('step_loop', 'cost', { bend: 0.3 });

E('admin_override', 'resolve_cfg', { kind: 'admin', bend: 0.14 });
E('admin_override', 'uss_cfg', { kind: 'admin', bend: 0.18 });
E('admin_override', 'step_loop', { kind: 'admin', bend: 0.24 });

E('fork_conv', 'handle_user', { bend: 0.24 });
E('sensitivity', 'summary', { bend: 0.24 });

E('step_loop', 'fp_0', { kind: 'spine', bend: 0.1 });
for (let i = 0; i < 9; i++) E('fp_' + i, 'fp_' + ((i + 1) % 9), { kind: 'loop', bend: 0.04 });

E('fp_2', 'mon_pre', { kind: 'spine', bend: 0.1 });
E('fp_5', 'mon_post', { kind: 'spine', bend: 0.12 });
E('fp_8', 'mon_inv', { kind: 'spine', bend: 0.12 });
stages.forEach(([id]) => {
  for (let k = 0; k < 3; k++) E(id, id + '_' + k, { bend: 0.16 });
});

E('mon_pre', 'model_api', { kind: 'spine', bend: 0.1 });
E('mon_post', 'model_api', { kind: 'spine', bend: 0.12 });
E('mon_inv', 'model_api', { kind: 'spine', bend: 0.12 });
E('mon_inv_0', 'model_api', { kind: 'deny', bend: 0.3 });

for (let i = 0; i < 5; i++) {
  E('model_api', 'be_' + i, { bend: 0.1 });
  E('be_' + i, 'pv_' + i, { bend: 0.06 });
}

E('step_loop', 'invoke_sub', { kind: 'spine', bend: 0.18 });
E('invoke_sub', 'define_sub', { bend: 0.2 });
E('invoke_sub', 'send_message', { bend: 0.2 });
E('invoke_sub', 'manage_sub', { bend: 0.22 });
E('invoke_sub', 'swarm_board', { bend: 0.26 });
E('manage_sub', 'run_command', { bend: 0.2 });
E('swarm_board', 'manage_sub', { bend: 0.2 });

E('execute_one', 'battle_start', { kind: 'spine', bend: 0.12 });
E('battle_start', 'battle_pre', { bend: 0.18 });
E('battle_pre', 'battle_forks', { bend: 0.16 });
E('battle_forks', 'battle_pin', { kind: 'admin', bend: 0.2 });
ARM_Z.forEach((z, i) => {
  E('battle_forks', 'arm_fork_' + i, { kind: 'spine', bend: 0.13 });
  E('arm_fork_' + i, 'arm_run_' + i, { bend: 0.09 });
  if (i !== 2) E('arm_run_' + i, 'arm_kill_' + i, { kind: 'deny', bend: 0.08 });
  else E('arm_run_' + i, 'battle_merge', { kind: 'win', bend: 0.12 });
});
E('battle_merge', 'battle_merge_conv', { bend: 0.14 });
E('battle_merge_conv', 'battle_winner', { kind: 'win', bend: 0.12 });
E('battle_winner', 'battle_promote', { bend: 0.14 });
E('battle_promote', 'battle_final', { bend: 0.12 });
E('battle_winner', 'summary', { kind: 'return', bend: 0.34 });
E('battle_final', 'summary', { kind: 'return', bend: 0.4 });

RT.stats = { symbols: '196,670', rpcs: '975', cascadeMethods: '291' };
