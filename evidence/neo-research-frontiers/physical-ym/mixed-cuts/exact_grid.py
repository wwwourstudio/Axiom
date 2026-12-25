#!/usr/bin/env python3
"""Uncle Ted. Exact integer grid sanity check, not a Wilson simulation/proof."""
import json

count = negative = tight = 0
min_slack = None
for a in range(1, 101):
    for e in range(1, 101):
        for t in range(100):
            # α=a/100, ε=e/100, x=t/100, y=1-x.
            # g=10,000*max(αx, εy-x+2αx).
            g = max(a*t, e*(100-t)-100*t+2*a*t)
            # q=100*(1+ε-α); both denominators positive.
            q = 100+e-a
            # Exact sign after clearing denominators in
            # max(...) >= min(ε, αε/(1+ε-α)).
            slack = g*q-100*min(e*q, a*e)
            count += 1
            negative += slack < 0
            tight += slack == 0
            min_slack = slack if min_slack is None else min(min_slack, slack)
out = {"checks": count, "negative": negative, "tight": tight,
       "minimum_integer_slack": min_slack,
       "warning": "Finite exact arithmetic sanity grid only; not Wilson data and not proof."}
print(json.dumps(out, indent=2))
assert count == 1_000_000 and negative == 0 and tight == 5_978

