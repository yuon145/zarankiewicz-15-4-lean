"""Compare the stored YAML certificate, the 15 Lean masks, and all row/column choices."""
from pathlib import Path
from itertools import combinations
import math,re
root=Path(__file__).resolve().parents[1]/'ten'
data=(root/'zarankiewicz-15-4-lower-145.yml').read_text()
L=[x.strip()for x in data.splitlines()if re.fullmatch('[01]{15}',x.strip())]
masks=[int(s,2)for s in re.findall(r'0b([01]{15})',(root/'Witness.lean').read_text())]
assert len(L)==15 and masks==[int(r[::-1],2)for r in L]
assert sum(r.count('1')for r in L)==145
cols=[sum(2**i for i in c)for c in combinations(range(15),4)]
trials=0
for a,b,c,d in combinations(masks,4):
    common=a&b&c&d
    for q in cols:
        if common&q==q:raise ValueError((a,b,c,d,q))
        trials+=1
assert trials==math.comb(15,4)**2
print('PASS 225 entries match, 145 ones,',trials,'submatrices, 0 forbidden.')
