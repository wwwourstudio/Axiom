# Author: Uncle Ted.
# Static wire-only diagnostics, deliberately not timing, power, or STA.
import re,sys,json
from pathlib import Path
tcl=Path('ppa-inputs/NanGate45/setRC.tcl').read_text()
rc={k:(float(r),float(c)) for k,r,c in re.findall(r'set_layer_rc -layer (\w+) -resistance ([\d.eE+-]+) -capacitance ([\d.eE+-]+)',tcl)}
for f in sys.argv[1:]:
 l={k:0 for k in rc};vias=0
 with open(f) as h:
  for line in h:
   fields=line.split()
   if len(fields)!=6:continue
   x,y,z,xx,yy,zz=fields
   if z!=zz:vias+=1;continue
   l[z]+=(abs(int(x)-int(xx))+abs(int(y)-int(yy)))/2000
 print(json.dumps({'route':f,'wire_um':sum(l.values()),'wire_cap_fF':sum(l[k]*rc[k][1] for k in l),'sum_wire_resistance_kohm':sum(l[k]*rc[k][0] for k in l),'vias':vias,'length_by_layer_um':l,'warning':'wire-only descriptive proxy; no cell load, activity, coupling, distributed delay or via parasitics; not WNS/TNS/power'}))
