# Axiom district capacity projection
Author: Uncle Ted. Dec 24 2026 UTC.

Hypothetical 12 cohorts, 1,000 seeds per scenario, nine scenarios; no actual agents, school replication, proof exams, JEPA training, or spend. Start with one 20-seat school and two assumed certified professors. New schools have 25 seats and three qualified professors, open only with three consecutive modeled qualifying cohort outcomes and available instructor reserve, cap eight schools (sensitivity cap four). Existing school upgrades from 20 to 25 with another professor. Initial graduation chance .67 is assumed, not measured. Teacher learning adds 0/.015/.03 to probability per cohort, max .90; school setup subtracts .03; independent teamwork pass chance .90 assumed. Non-doctorate students are potential certified professors with probability .28 (sensitivity .08). Half of modeled doctorates are eligible parent candidates (sensitivity all), one certificate consumed per subsequent descendant slot, no reusable certificate; remainder fresh students. Hypothetical inherited benefit .02 (sensitivity 0); this does not prove inheritance. Teacher certification and graduate thresholds are modeled, not evaluated actual skills. No live cap changes or actual replication without approval.

|Scenario|Total simulated doctors|p10–p90|Schools after cohort 12|Docs in last cohort|Total student seats consumed|Parent-derived candidates|
|---|---:|---:|---:|---:|---:|---:|
|fixed one|162.1|153–172|1.00|13.5|240.0|74.4|
|fixed one learning|182.1|174–191|1.00|16.9|240.0|82.7|
|grow no learning|399.9|235–564|4.31|61.0|609.4|169.6|
|grow moderate learning|576.4|351–791|6.38|110.5|755.3|233.0|
|grow faster learning|682.8|425–921|6.70|133.3|797.4|274.8|
|grow moderate low teacher supply|315.8|212–470|2.66|48.3|412.0|133.7|
|grow moderate cap four|507.2|351–621|3.88|76.8|665.2|215.2|
|grow moderate no inherited benefit|565.6|345–783|6.33|108.1|747.2|228.8|
|grow moderate all doctorate eligible|590.2|360–805|6.48|113.8|767.3|476.5|

Moderate expansion yields ~576 simulated doctorates, compared with 162 in fixed school, but 755 vs 240 student seats consumed. Qualification ratio about .763 vs .675, not a 3.55× compute efficiency improvement. With weak professor supply only 316 average doctorates. No inherited advantage gives ~566, illustrating teaching/capacity assumptions dominate. Cohorts are not elapsed days; actual school duration unknown. A 25-slot class is a target, not 25 guaranteed elite-parent offspring, because one-time parent certificates may be lacking. No real model promotion. 50 additional simulation invariant checks: count ceilings, nonnegative reserve, descendants ≤ doctorate count and total ≤ student seats. Reproduce `node experiments/district-growth.mjs`; code 36ccbb498c2ed52343fe0445f1f3f7b0f2bd5470. Next actual math exams and teacher evaluation, keep 24 active research cap until further approval. 
