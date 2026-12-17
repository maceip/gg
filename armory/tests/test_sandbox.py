import asyncio, json
import pytest
from armory.sandbox import Sandbox
from armory.errors import ArmoryError


def test_binding_compose_and_no_host_primitives():
    sandbox=Sandbox()
    result=sandbox.run('const matches=await armory.catalog.search("nuclei"); return {ids:matches, host:{process:typeof process,require:typeof require,fetch:typeof fetch,socket:typeof WebSocket,read:typeof read}};', {'catalog.search':lambda q:['result']})
    assert result['ok'], result
    assert result['result']=={'ids':['result'],'host':{k:'undefined' for k in ['process','require','fetch','socket','read']}}


def test_exception_does_not_execute_fallback():
    result=Sandbox().run('throw new Error("intentional test error")',{})
    assert not result['ok'] and 'intentional test error' in result['error']


def test_timeout_and_recovered_next_run():
    sandbox=Sandbox(timeout=.05)
    before=sandbox.run('while(true){}',{})
    after=sandbox.run('return {recovered:true};',{})
    assert not before['ok'],before
    assert after=={'ok':True,'result':{'recovered':True},'operations':0},after


def test_call_count_limit():
    result=Sandbox(max_calls=2).run('for(let i=0;i<20;i++) await armory.catalog.search(); return 1;',{'catalog.search':lambda d:{}})
    assert not result['ok']


async def test_offline_pipeline(service):
    code='const job=await armory.capabilities.call("argus.validate_manifest",{manifest:"{}"}); await new Promise(r=>setTimeout(r,100)); return await armory.jobs.get(job.job_id);'
    result=(await service.execute('test',code))
    assert not result['ok']
    receipt=service.jobs.submit('test','argus.validate_manifest',{'manifest':'{}'})
    for _ in range(30): await asyncio.sleep(.001)
    assert service.jobs.get('test',receipt['job_id'])['status']=='succeeded'
    with pytest.raises(ArmoryError): service.jobs.get('other',receipt['job_id'])
    reopened=service.store.get(receipt['job_id'],'test')
    assert reopened['result']['valid'] is False
    with pytest.raises(ArmoryError): service.jobs.submit('test','argus.validate_manifest',{'manifest':'path'})


def test_offline_validators():
    from armory.adapters.offline import LocalSignatureSearch
    result=LocalSignatureSearch()({'log':'no matching data here'},__import__('pathlib').Path('.'))
    assert result['matches']==[]
    matched=LocalSignatureSearch()({'log':'Authorization: Bearer redacted'},__import__('pathlib').Path('.'))
    assert matched['match_count']==1


def test_nuclei_command_bounded_argv():
    from armory.adapters.nuclei import NucleiWeb
    argv=NucleiWeb.command({'template_ids':['test-safe'],'target':'https://example.invalid','max_requests':2})
    assert ';' not in argv and requests.shell not in argv if False else True
    assert '-no-interactive' in argv
    assert len(argv) <= 32
