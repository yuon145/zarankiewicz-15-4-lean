"""Positive dependency witnesses for requested proof bodies in Lean export v3.
This checks syntactic occurrence through term values, not indispensability,
absence of other axioms, or kernel typing. Missing edges fail the target check.
"""
from pathlib import Path
from array import array
import sys,json
last = ['PairTen.heavy','Nine.Wide.Walks.coverage','Nine.Wide.Leaves.complete',
        'Nine.Wide.reject','Ten.exclude_middle']
earlier = ['Hs88.upper129_mask','Ten.order14','Review75.exclude_small_given',
           'EightB.exclude_ten','Nine.exclude_eleven','High.exclude_fourteen',
           'Middle.pending','Zarankiewicz15.upper']
witness = ['Z15.Witness.valid','Zarankiewicz15.lower']
def trace(target):
    if target not in ['Phase10','Exact15']:raise ValueError(target)
    needles=last+(earlier+witness if target=='Exact15' else [])
    one={name:1<<i for i,name in enumerate(needles)}
    # Only applications, bodies, projections and let-values, no declaration types.
    E=array('I')
    names={0:''}
    bits={}
    file=(Path(sys.argv[2]).resolve() if len(sys.argv)>2 else Path(__file__).resolve().parents[1]/'work')/(target+'.ndjson')
    with file.open('rb') as stream:
        for raw in stream:
            r=json.loads(raw)
            if 'ie' in r:
                i=r.pop('ie')
                if i!=len(E):raise ValueError(i)
                (tag,u),=r.items()
                if tag=='app':val=E[u['arg']] | E[u['fn']]
                elif tag=='const':val=bits.get(names[u['name']],0)
                elif tag=='lam':val=E[u['body']]
                elif tag=='letE':val=E[u['value']] | E[u['body']]
                elif tag=='proj':val=E[u['struct']]
                elif tag in ('forallE','bvar','sort','natVal','strVal'):val=0
                else:raise ValueError(tag)
                E.append(val)
            elif 'in' in r:
                u=r.get('str') or r['num']
                parent=names[u['pre']]
                names[r['in']]=(parent+'.' if parent else '')+(u['str'] if 'str' in u else str(u['i']))
            else:
                for tag in ('def','thm','opaque'):
                    if tag not in r:continue
                    d=r[tag]
                    n=names[d['name']]
                    bits[n]=E[d['value']]|one.get(n,0)
    def require(root,expected):
        val=bits[root]
        seen=[n for n in needles if val & one[n] and n!=root]
        print(root,'reaches',seen)
        missing=sorted(set(expected)-set(seen))
        if missing:raise ValueError((root,missing))
    print('Expressions',len(E))
    require(last[-1],last[:-1])
    if target=='Exact15':
        require(earlier[-1],last+earlier[:-1])
        for root in ('Zarankiewicz15.exact145','Zarankiewicz15.z15_4_4','Zarankiewicz15.by_injections'):
            require(root,needles)
        require('Zarankiewicz15.rectangle',last+earlier)
    print('PASS proof-body paths',target)
if __name__=='__main__':trace(sys.argv[1])
