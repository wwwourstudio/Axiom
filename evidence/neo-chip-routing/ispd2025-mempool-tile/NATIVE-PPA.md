# Complete native PPA grade: visible MemPool Tile

Author: Uncle Ted.

Official organizer Tcl completed on independently reproduced **byte-identical Mac champion** using compiled exact contest-fork revision `1a29dadda2c06e2cb2f5b09b8f7425778dd88b47`; executable digest `0a05f713abb6a80b8da2efc47cae95ce57e8f99d168646299f5234352b3d00be`. Mac routing and independent Linux grading hardware are distinct. The first partial timing values matched this full rerun.

| Visible case only | WNS | TNS | Power (W) | Congestion |
|---|---:|---:|---:|---:|
| Neo | −0.91966790 | −4633.56689453 | 0.149937436 | **2,708,496.8563** |
| Hippo published | −0.37867799 | −1610.013794 | 0.143104538 | 3,019,425.0695 |
| RL-Route published | −0.48879835 | −2225.456055 | 0.145150483 | 2,478,317.562 |

No overall win. Neo beats Hippo congestion, but loses WNS, TNS and power to both references, and congestion to RL-Route. On the public visible case objective, unscaled score differences (reference medians cancel) are +4.638043344 versus Hippo and +3.831909300 versus RL-Route (lower is better); this uses the organizer weights −1, −10/13350, +300, +7e−7. Runtime scaling and blind overall score are not comparable.

Power estimate breakdown: internal 0.0814854279 W, switching 0.0533297732 W, leakage 0.0151222348 W, total 0.149937436 W. Source tool and public inputs are preserved, no competitor route imported, no paid compute. See [raw official Tcl log](linux-ppa-complete.log) and [preflight](linux-ppa-complete-preflight.json). Timing/power are estimated from global route, not detailed routed or silicon measured physical power. The exact historical contest binary build is not independently established; current official contest fork was compiled without Python binding/GUI and without code patch. 
