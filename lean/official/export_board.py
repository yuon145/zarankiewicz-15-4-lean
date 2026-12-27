"""Run after check_bridge.py --propagate on the fresh objects."""
import argparse,sys,os,subprocess as sp,hashlib,shutil,time,tempfile,resource
from pathlib import Path
here=Path(__file__).resolve().parent
ap=argparse.ArgumentParser()
ap.add_argument('oleans',type=Path)
ap.add_argument('board',type=Path)
ap.add_argument('--mathlib-cache',type=Path)
ap.add_argument('--replay',action='store_true')
args=ap.parse_args()
out=args.board.resolve(); oleans=args.oleans.resolve()
def sha(f):
 with f.open('rb') as s:return hashlib.file_digest(s,'sha256').hexdigest()
if not __debug__:raise RuntimeError('Enable assertions')
assert sha(out/'LeapsInBounds/Statements/Zarankiewicz.lean')=='310c3a6ed4de4ec0868e881f0d77ad22c26361030f2d19326f2d9cc4e66a3bca'
assert sha(out/'Official10.lean')=='bad5e535db25aa971142e3333b01d424ac36a4101a5f19bade1eba18cee23fb2'
assert sha(out/'OfficialDefs.lean')=='eb35b5b754f9949b57fab11c3d9da0a59fc897a913c8e90c5ef527977f06bce5'
env=os.environ.copy()
env.pop('LEAN_PATH',None)
env.update(LEAN_NUM_THREADS='1',MALLOC_ARENA_MAX='2')
if args.mathlib_cache:
 cache=args.mathlib_cache.resolve()
 libs=[cache/'.lake/build/lib/lean',*sorted(cache.glob('.lake/packages/*/.lake/build/lib/lean'))]
else:
 txt=sp.check_output(['lake','env','printenv','LEAN_PATH'],cwd=out,env=env,text=True)
 libs=[(out/l).resolve() for l in txt.strip().splitlines()[-1].split(os.pathsep) if l]
env['LEAN_PATH']=os.pathsep.join(map(str,[out,oleans,*libs]))
print(sp.check_output(['lean','--version'],cwd=out,env=env,text=True).strip(),flush=True)
shutil.copyfile(here/'DirectType10.lean',out/'DirectType10.lean')
sp.run(['lean','-j1','-s262144','-DwarningAsError=true','-o','DirectType10.olean','DirectType10.lean'],cwd=out,env=env,check=True)
roots=['Zarankiewicz15.'+n for n in ('exact145','rectangle','z15_4_4','by_injections','official_upper145','official_lower145')]+['Deletion.rect_iff','Deletion.raw_eq_ones','Deletion.bound_iff','Z15BridgeAudit.certified','Z15BridgeAudit.checkedUpper','Z15BridgeAudit.checkedLower']+['Z15Propagation.'+n for n in ('upper15x16','upper16','upper16x17','upper17')]
proof=out/'Board15.ndjson'
if proof.exists():raise FileExistsError(proof)
print('Targets',*roots,flush=True)
with tempfile.TemporaryDirectory(dir=out) as d:
 tmp=Path(d)/proof.name
 with tmp.open('xb') as fp:sp.run(['leanexport','DirectType10','--',*roots],cwd=out,env=env,stdout=fp,check=True)
 tmp.replace(proof)
print('BOARD EXPORT',proof.name,proof.stat().st_size,sha(proof),flush=True)
if args.replay:
 lim=resource.getrlimit(resource.RLIMIT_STACK)
 if lim[1]==resource.RLIM_INFINITY or lim[1]>=2**28:resource.setrlimit(resource.RLIMIT_STACK,(2**28,lim[1]))
 env.pop('LEAN_PATH',None)
 start=time.monotonic()
 print('leanchecker --from-export Board15.ndjson',flush=True)
 p=sp.Popen(['leanchecker','--from-export',proof],cwd=out,env=env,stdout=sp.PIPE,stderr=sp.STDOUT,text=True)
 try:
    while True:
        try:res=p.communicate(timeout=10)[0];break
        except sp.TimeoutExpired:
            try:
                base=Path('/proc')/str(p.pid)
                mem=(base/'status').read_text().split('VmRSS:')[1].split()[0]
                cpu=sum(map(int,(base/'stat').read_text().split()[13:15]))/os.sysconf('SC_CLK_TCK')
                print(round(time.monotonic()-start,1),'s RSS',mem,'kB cpu(s)',cpu,flush=True)
            except (OSError,ValueError,IndexError):pass
 finally:
    if p.poll() is None:p.terminate()
 print(res,flush=True)
 print('exit',p.returncode,'elapsed seconds',round(time.monotonic()-start,2),flush=True)
 if p.returncode==0 and 'Lean default kernel accepts the solution' in res:print('PASS Board15 leanchecker',flush=True)
 else:sys.exit(1)
