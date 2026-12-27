"""Build the Phase 10 bridge in a fresh mini project. Does not publish or change any source."""
from pathlib import Path
import os, hashlib, sys, argparse, shutil, subprocess, re

here=Path(__file__).resolve().parent
ap=argparse.ArgumentParser(description=__doc__)
ap.add_argument('phase10',type=Path,help='Z15_Phase10 directory with optional/')
ap.add_argument('oleans',type=Path,help='Fresh Phase 10 work-all/olean directory')
ap.add_argument('out',type=Path,help='New, empty output directory')
ap.add_argument('--conditional-only',action='store_true', help='Use the two hypotheses explicitly to check the implications without proving the bounds')
ap.add_argument('--propagate',action='store_true',help='Also verify the deletion argument and the bounds it implies for larger boards')
ap.add_argument('--mathlib-cache',type=Path, help='Directory containing .lake/build/lib/lean and .lake/packages/*/.lake/build/lib/lean')
a=ap.parse_args()
pkg=a.phase10.resolve()
proof=a.oleans.resolve()
out=a.out.resolve()
if out.exists(): raise SystemExit('Use a new output directory to avoid stale objects.')
if not (proof/'Common.olean').is_file(): raise SystemExit('Common.olean missing')
if not a.conditional_only and not (proof/'Exact15.olean').is_file():raise SystemExit('Exact15.olean missing')
out.mkdir(parents=True)
for t in ('lakefile.toml','lake-manifest.json','lean-toolchain'):shutil.copyfile(here/t,out/t)
paths={'LeapsInBounds/Statements/Zarankiewicz.lean':(pkg/'optional/Statements/Zarankiewicz.lean','310c3a6ed4de4ec0868e881f0d77ad22c26361030f2d19326f2d9cc4e66a3bca'),
       'OfficialDefs.lean':(pkg/'optional/OfficialDefs.lean','eb35b5b754f9949b57fab11c3d9da0a59fc897a913c8e90c5ef527977f06bce5')}
if a.conditional_only:
    paths['Conditional10.lean']=(here/'Conditional10.lean',None)
else:
    paths['Official10.lean']=(pkg/'optional/Official10.lean','bad5e535db25aa971142e3333b01d424ac36a4101a5f19bade1eba18cee23fb2')
    paths['Expected10.lean']=(here/'Expected10.lean',None)
if a.propagate:
    paths['Propagation.lean']=(here/'Propagation.lean',None)
    if not a.conditional_only:
        paths['ApplyPropagation.lean']=(here/'ApplyPropagation.lean',None)
env=os.environ.copy()
env.pop('LEAN_PATH',None)
env.update(LEAN_NUM_THREADS='1')
version=subprocess.check_output(['lean','--version'],cwd=out,env=env,text=True).strip()
print(version, flush=True)
if 'version 4.36.0,' not in version:raise SystemExit('Require Lean 4.36.0')
if a.mathlib_cache:
    cache=a.mathlib_cache.resolve()
    libs=[cache/'.lake/build/lib/lean',*sorted(cache.glob('.lake/packages/*/.lake/build/lib/lean'))]
else:
    subprocess.run(['lake','exe','cache','get','Mathlib.Data.Finset.Card','Mathlib.Data.Fintype.Prod','Mathlib.Data.Fintype.BigOperators'],cwd=out,env=env,check=True)
    libtxt=subprocess.check_output(['lake','env','printenv','LEAN_PATH'],cwd=out,env=env,text=True)
    libs=[(out/l).resolve() for l in libtxt.strip().splitlines()[-1].split(os.pathsep) if l]
env['LEAN_PATH']=os.pathsep.join(map(str,[out,proof,*libs]))
for dst,(src,expected) in paths.items():
    target=out/dst
    content=src.read_bytes()
    digest=hashlib.sha256(content).hexdigest()
    if expected and digest!=expected:raise SystemExit('Input mismatch '+dst)
    print('SHA256',digest,dst,flush=True)
    target.parent.mkdir(exist_ok=True,parents=True)
    target.write_bytes(content)
# Lean selects one directory per top-level module name. Keep the board
# statement and the imported Z14129 proof accessible under the same root.
proofs = proof / "LeapsInBounds" / "Proofs"
if proofs.is_dir() and not a.conditional_only:
    mount = out / "LeapsInBounds" / "Proofs"
    try:
        mount.symlink_to(proofs, target_is_directory=True)
    except OSError:
        shutil.copytree(proofs, mount)
for dst in paths:
    print('Building',dst,flush=True)
    cmd=['lean','-j1','-s262144','-DwarningAsError=true','-o',str(Path(dst).with_suffix('.olean')),dst]
    proc=subprocess.run(cmd,cwd=out,env=env,stdout=subprocess.PIPE,stderr=subprocess.STDOUT,text=True)
    log=proc.stdout
    print(log,end='',flush=True)
    if proc.returncode:sys.exit(proc.returncode)
    audit={
        'Expected10.lean':['Zarankiewicz15.official_lower145','Zarankiewicz15.official_upper145','Z15BridgeAudit.certified'],
        'Conditional10.lean':['Z15BridgeAudit.conditional_upper145','Z15BridgeAudit.conditional_lower145'],
        'Propagation.lean':['Z15Propagation.bound16','Z15Propagation.bound17'],
        'ApplyPropagation.lean':['Z15Propagation.upper15x16','Z15Propagation.upper16','Z15Propagation.upper16x17','Z15Propagation.upper17'],
    }
    for name in audit.get(dst,[]):
        found=re.search("'"+re.escape(name)+r"' depends on axioms:\s*\[([^\]]*)\]",log)
        if not found or set(n.strip() for n in found[1].split(','))-{'Classical.choice','Quot.sound','propext'}:
            raise SystemExit('Axiom audit failed for '+name)
if a.propagate:
    print('PASS conditional deletion bounds' if a.conditional_only else 'PASS applied deletion bounds')
print('PASS conditional conversion only' if a.conditional_only else 'PASS Official10 and Z15BridgeAudit.certified')
