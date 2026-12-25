# Author: Uncle Ted. Frozen head export plus arm parity fixture.
import csv,json,numpy as np
from pathlib import Path
m=np.load('jepa/real/head.npz')
summary=json.loads(Path('jepa/real/summary.json').read_text())
f=summary['features']
assert len(f)==21 and m['W'].shape==(21,32)
p=np.concatenate([m['xmu'],m['xs'],m['W'].reshape(-1),m['b'],m['O'].reshape(-1),m['c'],m['ridge'].reshape(-1)])
np.savetxt('ranked-head.txt',p,fmt='%.17g')
with open('notes/candidates-100k.csv') as a:
 rows=list(csv.DictReader(a))
Path('ranked-excluded-tiles.txt').write_text('\n'.join(sorted({r['tile'] for r in rows},key=int))+'\n')
raw=np.array([[float(rows[i][col]) for col in f] for i in range(0,len(rows),997)])
x=np.clip((raw-m['xmu'])/m['xs'],-15,15)
expected=np.column_stack([np.column_stack([x,np.ones(len(x))])@m['ridge'],np.tanh(x@m['W']+m['b'])@m['O']+m['c']])
np.savetxt('ranked-parity-input.txt',raw,fmt='%.17g')
np.savetxt('ranked-parity-expected.txt',expected,fmt='%.17g')
