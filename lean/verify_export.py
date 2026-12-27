"""Replay the combined export or recover exactly the earlier Exact15 prefix."""
from pathlib import Path
import argparse,hashlib,subprocess as sp,tempfile,sys,os,resource,json
if not __debug__:raise RuntimeError('Enable assertions')
here=Path(__file__).resolve().parent
os.chdir(here)
p=argparse.ArgumentParser()
p.add_argument('action',choices=['inspect','leanchecker','nanoda','prefix'])
p.add_argument('--work',type=Path,default=Path('prefix'))
a=p.parse_args()
f=here/'proof/Board15.ndjson'
with f.open('rb') as s:
 assert hashlib.file_digest(s,'sha256').hexdigest()=='e2c9722af6d6d9c0a327edb82514589786ca130c41693d15649be9e6e597a462', 'Digest mismatch'
if a.action=='prefix':
 a.work.mkdir(parents=True,exist_ok=True)
 dest=a.work/'Exact15.ndjson'
 length=365484775
 h=hashlib.sha256()
 with f.open('rb') as src,dest.open('xb') as dst:
    while length:
        block=src.read(min(1048576,length))
        if not block:raise ValueError('short export')
        h.update(block);dst.write(block);length-=len(block)
 assert h.hexdigest()=='8f2b866a4d1f35558a639375b58354c8fc5bd774324d1efd44649b4fe5545e27'
 print('Recovered byte-identical Exact15',dest,h.hexdigest())
elif a.action=='inspect':
 sp.run([sys.executable,'-B','official/inspect_board.py',f],check=True)
else:
 env=os.environ.copy()
 env.update(LEAN_NUM_THREADS='1',MALLOC_ARENA_MAX='2')
 env.pop('LEAN_PATH',None)
 def run(cmd,expected):
    q=sp.run(cmd,env=env,stdout=sp.PIPE,stderr=sp.STDOUT,text=True)
    print(q.stdout)
    if q.returncode or expected not in q.stdout:raise SystemExit('Checker did not accept')
 if a.action=='leanchecker':
    lim=resource.getrlimit(resource.RLIMIT_STACK)
    if lim[1]==resource.RLIM_INFINITY or lim[1]>=2**28:resource.setrlimit(resource.RLIMIT_STACK,(2**28,lim[1]))
    run(['leanchecker','--from-export',f],'Lean default kernel accepts the solution')
 else:
    cfg=dict(export_file_path=str(f),num_threads=1,permitted_axioms=['Classical.choice','Quot.sound','propext'],unpermitted_axiom_hard_error=True,pp_to_stdout=True,print_success_message=True,nat_extension=True,string_extension=True)
    with tempfile.TemporaryDirectory() as d:
        j=Path(d)/'check.json';j.write_text(json.dumps(cfg))
        run(['nanoda_bin',j],'declarations with no errors')
