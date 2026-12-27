"""Local test of the original upstream check and disallowedAxioms functions, with controls."""
from pathlib import Path
import argparse,subprocess as sp,hashlib,json,os,tempfile
here=Path(__file__).resolve().parent
p=argparse.ArgumentParser()
p.add_argument('oleans',type=Path)
p.add_argument('board',type=Path)
p.add_argument('--mathlib-cache',type=Path)
p.add_argument('--full-script', action='store_true',help='Also attempt the full repository-layout script on the local source layout')
a=p.parse_args()
assert __debug__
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
f=here/'check_lean.lean'
digest=hashlib.sha256(f.read_bytes()).hexdigest()
assert digest=='671b5b0594e0d254be960607d185eff8048f878e5aa616d1b549fec0649978dd'
assert hashlib.sha256((out/'LeapsInBounds/Statements/Zarankiewicz.lean').read_bytes()).hexdigest()=='310c3a6ed4de4ec0868e881f0d77ad22c26361030f2d19326f2d9cc4e66a3bca'
print('Upstream checker',digest,flush=True)
claims=[dict(id='zarankiewicz-15-4-'+k+'-145',statementModule='LeapsInBounds.Statements.Zarankiewicz',statement='LeapsInBounds.Zarankiewicz.'+k.title()+'Bound',args=[15,4,145],proofModule='Official10',theorem='Zarankiewicz15.official_'+k+'145')for k in ['upper','lower']]
with tempfile.TemporaryDirectory() as temp:
 driver=Path(temp)/'CheckTypes.lean'
 data=Path(temp)/'test.json'
 data.write_text(json.dumps(claims))
 driver.write_text(f.read_text().split('\ndef main (args : List String)')[0]+(here/'selected.lean.txt').read_text())
 cmd=['lean','-j1','-s262144','--run']
 sp.run([*cmd,driver,data],env=env,cwd=out,check=True)
 if a.full_script:
    q=sp.run([*cmd,f,data],env=env,cwd=out,capture_output=True,text=True,check=True)
    print('Repository script on this local layout',q.stdout[:1500],q.stderr[:400],flush=True)
    assert json.loads(q.stdout)=={}
