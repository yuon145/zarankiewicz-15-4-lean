"""Compare the whole extended export with the earlier one and identify exported claims."""
from pathlib import Path
import json,hashlib,sys,collections
if not __debug__:raise RuntimeError('Enable assertions')
path=Path(sys.argv[1])
n=365484775
digest=hashlib.sha256()
old='8f2b866a4d1f35558a639375b58354c8fc5bd774324d1efd44649b4fe5545e27'
with path.open('rb') as f:
 while n:
    chunk=f.read(min(1048576,n))
    if not chunk:raise ValueError('short proof')
    digest.update(chunk)
    n-=len(chunk)
 print('Exact15 prefix matches the audited export',digest.hexdigest()==old)
 for chunk in iter(lambda:f.read(1048576),b''):digest.update(chunk)
print('Board15',path.stat().st_size,digest.hexdigest(),flush=True)
names={0:''}; decls={}; axioms=set(); counts=collections.Counter(); indices=0
oldroots=['Zarankiewicz15.'+s for s in ('z15_4_4','exact145','rectangle','by_injections')]
newroots=['Zarankiewicz15.official_upper145','Zarankiewicz15.official_lower145','Z15BridgeAudit.certified','Z15BridgeAudit.checkedLower','Z15BridgeAudit.checkedUpper','Deletion.rect_iff','Deletion.raw_eq_ones','Deletion.bound_iff']+['Z15Propagation.'+s for s in ('upper15x16','upper16','upper16x17','upper17')]
with path.open('rb') as f:
 for raw in f:
    if b'"ie":' in raw:indices+=1;continue
    rec=json.loads(raw)
    if 'in' in rec:
        part=rec.get('str') or rec['num']
        root=names[part['pre']]
        names[rec['in']]=(root+'.' if root else '')+str(part.get('str',part.get('i')))
    for tag in ['thm','def','axiom','inductive','opaque','quot']:
        if tag not in rec: continue
        counts[tag]+=1
        if tag in ('inductive','quot'):continue
        de=rec[tag];name=names[de['name']]
        if tag=='axiom':axioms.add(name)
        if tag=='thm' and name in oldroots+newroots:
            assert name not in decls and not de['levelParams']
            decls[name]=de['type']
assert set(decls)==set(oldroots+newroots)
print('expressions',indices,'records',dict(counts))
print('axioms',sorted(axioms));assert axioms=={'propext','Classical.choice','Quot.sound'}
for r in oldroots+newroots:print(r,'type index',decls[r])
assert decls['Zarankiewicz15.official_upper145']==decls['Z15BridgeAudit.checkedUpper']
assert decls['Zarankiewicz15.official_lower145']==decls['Z15BridgeAudit.checkedLower']
print('PASS Board15 16 targets, both equal type indices and 3 standard axioms. Replay is separate.')
