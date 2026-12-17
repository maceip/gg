import asyncio
import pytest
from armory.errors import ArmoryError
from armory.sandbox import Sandbox


def test_catalog_composition_and_no_host_primitives():
    sandbox = Sandbox()
    result = sandbox.run(
        'const matches = await armory.catalog.search("nuclei"); '
        'return {ids: matches, host: {process: typeof process, require: typeof require, fetch: typeof fetch, web: typeof WebSocket}};',
        {'catalog.search': lambda arguments: ['result']},
    )
    assert result['ok'], result
    assert result['result'] == {
        'ids': ['result'],
        'host': {'process': 'undefined', 'require': 'undefined', 'fetch': 'undefined', 'web': 'undefined'},
    }


def test_guest_exception_returns_structured_failure():
    result = Sandbox().run('throw new Error("intentional test error")', {})
    assert result['ok'] is False
    assert 'intentional test error' in result['error']


def test_timeout_and_recovery():
    sandbox = Sandbox(timeout=.05)
    first = sandbox.run('while(true){}', {})
    second = sandbox.run('return {recovered:true};', {})
    assert first['ok'] is False
    assert 'exceeded' in first['error']
    assert second == {'ok': True, 'result': {'recovered': True}, 'operations': 0}


def test_host_call_budget():
    result = Sandbox(max_calls=2).run(
        'for(let i=0;i<10;i++){ await armory.catalog.search(); } return 1;',
        {'catalog.search': lambda arguments: {}}
    )
    assert result['ok'] is False
    assert 'budget' in result['error']


async def test_offline_job_through_service(service):
    code = (
        'const job = await armory.capabilities.call("argus.validate_manifest", {manifest: "{}"}); '
        'let current = await armory.jobs.get(job.job_id); '
        'for(let i=0;i<70 && (current.status === "queued" || current.status === "running");i++){ current = await armory.jobs.get(job.job_id); } '
        'return current;'
    )
    result = await service.execute('test', code)
    assert result['ok'], result
    assert result['result']['status'] == 'succeeded'
    assert result['result']['result']['valid'] is False


def test_local_signature_search(arsenal):
    from pathlib import Path
    from armory.adapters.offline import LocalSignatureSearch
    search = LocalSignatureSearch(arsenal)
    assert search({'log': 'nothing here'}, Path('.'))['matches'] == []
    matched = search({'log': 'User-Agent: @mixedbread-ai/unstructured\nGET /doesnotexist_probe HTTP/1.1'}, Path('.'))
    assert matched['match_count'] >= 2
    assert matched['dataset']['total_rules_loaded'] == 452
    assert any(m['signature_id'] == 'IOC-001' for m in matched['matches'])


def test_nuclei_command_is_bounded_argv():
    from armory.adapters.nuclei import NucleiWeb
    argv = NucleiWeb.command({'template_ids': ['test-safe'], 'target': 'https://example.invalid', 'max_requests': 2})
    assert len(argv) <= 32
    assert '-no-interactive' in argv
    assert '-follow-redirects=false' in argv
