#!/usr/bin/env python3
"""One live Jet Ski/ABB endurance run. No model doubles or process restarts."""
import argparse
import json
import os
from pathlib import Path
import secrets
import socket
import subprocess
import tempfile
import time
import urllib.request

ROOT = Path(__file__).resolve().parents[1]
SERVICE = '/exa.language_server_pb.LanguageServerService/'


def port():
    with socket.socket() as s:
        s.bind(('127.0.0.1', 0))
        return s.getsockname()[1]


def request(url, body=None, headers=None, timeout=3):
    data = None if body is None else json.dumps(body).encode()
    req = urllib.request.Request(url, data=data, headers=headers or {})
    with urllib.request.urlopen(req, timeout=timeout) as response:
        return json.load(response)


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument('--gateway', default=os.getenv('JETSKI_GATEWAY_URL'))
    p.add_argument('--model', default=os.getenv('JETSKI_MODEL'))
    p.add_argument('--seconds', type=int, default=60)
    p.add_argument('--source', type=Path, default=ROOT)
    p.add_argument('--abb-source', type=Path, default=Path.home() / 'abb')
    p.add_argument('--abb-bin', type=Path, help='Use an explicitly selected existing ABB binary')
    p.add_argument('--output', type=Path, help='Save the run summary JSON here')
    a = p.parse_args()
    if not a.gateway or not a.model or a.seconds < 30:
        p.error('explicit live --gateway and --model required; --seconds must be >= 30')
    if 'demo-agent-model' in a.model:
        p.error('the scripted demo model is not a live endpoint')
    work = Path(tempfile.mkdtemp(prefix='jetski-endurance-'))
    print(f'Private run directory: {work}', flush=True)
    env = os.environ.copy()
    for key in list(env):
        if key.startswith(('JETSKI_', 'AGY_LLM_GATEWAY_', 'ANTIGRAVITY_')) and key not in (
            'JETSKI_GATEWAY_KEY', 'JETSKI_GATEWAY_CA_CERT', 'AGY_LLM_GATEWAY_CA_CERT'):
            env.pop(key)
    if not env.get('JETSKI_GATEWAY_KEY') and a.gateway.rstrip('/') == 'https://api.openai.com':
        env['JETSKI_GATEWAY_KEY'] = env.get('OPENAI_API_KEY', '')
    for key in list(env):
        if key.endswith('_API_KEY') or key == 'OPENAI_API_KEY':
            env.pop(key)
    # Explicitly isolated board and members. No inherited board credentials.
    jb = work / 'jetskictl'
    ab = a.abb_bin.resolve() if a.abb_bin else work / 'abb'
    subprocess.run(['go', 'build', '-o', str(jb), './cmd/jetskictl'], cwd=a.source, check=True)
    if not a.abb_bin:
        subprocess.run(['go', 'build', '-o', str(ab), '.'], cwd=a.abb_source, check=True)
    processes = {}
    logs = {}
    tokens = {}
    tasks = {}
    snapshots = []
    failures = []
    start = None
    csrf = secrets.token_hex(16)
    bp, lp = port(), port()
    board = f'http://127.0.0.1:{bp}'
    lead = f'http://127.0.0.1:{lp}'
    headers = {'Content-Type': 'application/json', 'x-codeium-csrf-token': csrf}
    fixture = work / 'workspace'
    fixture.mkdir()
    for i in range(4):
        tokens[i] = 'RUN-' + secrets.token_hex(6).upper()
        (fixture / f'finding-{i}.txt').write_text(f'Inventory record {i}: {tokens[i]}\n')

    def launch(name, args):
        path = work / f'{name}.log'
        with path.open('w') as log:
            processes[name] = subprocess.Popen([str(x) for x in args], cwd=work, env=env,
                                                stdout=log, stderr=subprocess.STDOUT)
        logs[name] = path

    def rpc(method, body):
        return request(lead + SERVICE + method, body, headers)

    def ready(check):
        end = time.monotonic() + 20
        while time.monotonic() < end:
            if any(proc.poll() is not None for proc in processes.values()):
                raise RuntimeError('process exited during startup')
            try:
                if check():
                    return
            except (OSError, ValueError):
                pass
            time.sleep(.2)
        raise RuntimeError('startup readiness timed out')

    def dispatch(indices):
        specs = [{'role': f'Inventory Reader {i}', 'workspace': 'inherit', 'modelOption': 'inherit',
                  'systemPrompt': f'Read finding-{i}.txt using read_file. Return its exact RUN marker '
                                  'in one short sentence. Do not modify files or call other tools.'} for i in indices]
        out = rpc('InvokeSubagent', {'subagents': specs})
        for sid, i in zip(out['subagents'], indices):
            tasks[out['tasks'][sid]] = i
        if len(out['subagents']) != len(indices):
            raise RuntimeError('dispatch returned incomplete batch')

    common = ['--gateway', a.gateway, '--model', a.model, '--workspace', fixture,
              '--allow-commands=false']
    final_rows = []
    late = False
    try:
        launch('abb', [ab, '-addr', f'127.0.0.1:{bp}', '-db', work / 'abb.db'])
        def board_ready():
            with urllib.request.urlopen(board + '/', timeout=3) as response:
                return response.status == 200
        ready(board_ready)
        launch('lead', [jb, 'serve', '--addr', f'127.0.0.1:{lp}', '--csrf', csrf,
                        '--board-backend', 'abb', '--board-url', board, '--board-state', work / 'lead.json',
                        '--data-root', work / 'lead-data', '--remote-workers', *common])
        ready(lambda: request(lead + '/healthz'))
        for i in range(3):
            name = f'member-{i}'
            invite = rpc('InviteMember', {'name': name})['invite']
            launch(name, [jb, 'member', '--name', name, '--board-invite', invite, '--board-url', board,
                          '--state', work / f'{name}.json', '--data-root', work / f'{name}-data',
                          '--idle-wait', '10s', '--lease-ttl', '45s', *common])
        ready(lambda: all('— claiming tasks' in logs[f'member-{i}'].read_text() for i in range(3)))
        start = time.monotonic()
        print(f'Started: lead, ABB, 3 joined members; {a.seconds}s observation window', flush=True)
        dispatch(range(3))
        while time.monotonic() - start < a.seconds:
            t = time.monotonic() - start
            alive = {name: proc.poll() is None for name, proc in processes.items()}
            if not all(alive.values()):
                failures.append(f'Process exit at {t:.1f}s: {alive}')
                break
            if t >= a.seconds / 2 and not late:
                dispatch([3])
                late = True
                print(f'{t:.1f}s: submitted late assignment', flush=True)
            try:
                final_rows = rpc('ManageSubagents', {'action': 'list'})
                states = {r.get('taskId'): r.get('taskState', 'unknown') for r in final_rows}
                snapshot = {'elapsed_s': round(t, 1), 'alive': alive, 'tasks': states}
                if not snapshots or snapshot['tasks'] != snapshots[-1]['tasks'] or int(t) % 10 < 2:
                    print(json.dumps(snapshot), flush=True)
                snapshots.append(snapshot)
            except (OSError, ValueError) as exc:
                failures.append(f'Board/lead read failed at {t:.1f}s: {exc}')
            time.sleep(min(2, max(0, a.seconds - (time.monotonic() - start))))
        if all(proc.poll() is None for proc in processes.values()):
            final_rows = rpc('ManageSubagents', {'action': 'list'})
    except Exception as exc:
        failures.append(str(exc))
    finally:
        elapsed = round(time.monotonic() - start, 2) if start is not None else 0
        end_alive = {name: proc.poll() is None for name, proc in processes.items()}
        results = {r.get('taskId'): {'state': r.get('taskState'), 'result': r.get('result', '')}
                   for r in final_rows if r.get('taskId') in tasks}
        matched = [tid for tid, i in tasks.items() if results.get(tid, {}).get('state') == 'done'
                   and tokens[i] in results[tid]['result']]
        member_activity = {name: {'claimed': log.read_text().count('member: claimed '),
                                  'done': log.read_text().count('member: done ')}
                           for name, log in logs.items() if name.startswith('member-')}
        survival = elapsed >= a.seconds and len(end_alive) == 5 and all(end_alive.values())
        passed = survival and late and len(tasks) == len(matched) == 4 and not failures
        summary = {'passed': passed, 'survival_passed': survival, 'seconds_requested': a.seconds,
                   'elapsed_seconds': elapsed, 'alive_before_shutdown': end_alive, 'late_dispatched': late,
                   'task_results': results, 'matching_file_evidence': matched, 'member_activity': member_activity,
                   'failures': failures, 'observations': snapshots, 'model': a.model, 'run_dir': str(work)}
        print(json.dumps(summary, indent=2), flush=True)
        if a.output:
            a.output.write_text(json.dumps(summary, indent=2) + '\n')
        # Only intentionally stop children after measuring liveness.
        for proc in reversed(list(processes.values())):
            if proc.poll() is None:
                proc.terminate()
        for proc in processes.values():
            try:
                proc.wait(timeout=5)
            except subprocess.TimeoutExpired:
                proc.kill()
                proc.wait()
    return 0 if passed else 1


if __name__ == '__main__':
    raise SystemExit(main())
