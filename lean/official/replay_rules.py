"""Replay only the general mathematical conversion and propagation rules."""
from pathlib import Path
import argparse,sys,tempfile,subprocess as sp,hashlib,os,json,resource
p=argparse.ArgumentParser()
p.add_argument('oleans',type=Path)
p.add_argument('board',type=Path)
p.add_argument('--mathlib-cache',type=Path)
a=p.parse_args()
if not __debug__:raise RuntimeError('Enable assertions')
out=a.board.resolve()
oleans=a.oleans.resolve()
env=os.environ.copy()
env.pop('LEAN_PATH',None)
env['LEAN_NUM_THREADS']='1'
if a.mathlib_cache:
 cache=a.mathlib_cache.resolve()
 libs=[cache/'.lake/build/lib/lean',*sorted(cache.glob('.lake/packages/*/.lake/build/lib/lean'))]
else:
 txt=sp.check_output(['lake','env','printenv','LEAN_PATH'],cwd=out,env=env,text=True)
 libs=[(out/l).resolve() for l in txt.strip().splitlines()[-1].split(os.pathsep) if l]
env['LEAN_PATH']=os.pathsep.join(map(str,[out,oleans,*libs]))
roots=['Deletion.rect_iff','Deletion.raw_eq_ones','Deletion.bound_iff','Z15Propagation.square','Z15Propagation.grow','Z15Propagation.bound15x16','Z15Propagation.bound16','Z15Propagation.bound16x17','Z15Propagation.bound17']
f=out/'BoardRules.ndjson'
print('Target general rules',*roots,flush=True)
if f.exists():raise FileExistsError(f)
with f.open('xb') as fp:sp.run(['leanexport','OfficialDefs','Propagation','--',*roots],cwd=out,env=env,stdout=fp,check=True)
print('Export bytes',f.stat().st_size,hashlib.sha256(f.read_bytes()).hexdigest(),flush=True)
lim=resource.getrlimit(resource.RLIMIT_STACK)
if lim[1]==resource.RLIM_INFINITY or lim[1]>=2**28:resource.setrlimit(resource.RLIMIT_STACK,(2**28,lim[1]))
env.pop('LEAN_PATH',None)
def check(cmd,success):
 r=sp.run(cmd,env=env,cwd=out,stdout=sp.PIPE,stderr=sp.STDOUT,text=True)
 print(r.stdout,flush=True)
 print(cmd[0],'returncode',r.returncode,flush=True)
 assert r.returncode==0 and success in r.stdout
check(['leanchecker','--from-export',f],'Lean default kernel accepts the solution')
cfg={'export_file_path':str(f),'num_threads':1,'permitted_axioms':['Classical.choice','Quot.sound','propext'],'unpermitted_axiom_hard_error':True,'pp_to_stdout':True,'print_success_message':True,'nat_extension':True,'string_extension':True}
with tempfile.TemporaryDirectory() as d:
 path=Path(d)/'cfg.json';path.write_text(json.dumps(cfg))
 check(['nanoda_bin',path],'declarations with no errors')
print('PASS general conversion and propagation only, no use of the actual 145 proof')
