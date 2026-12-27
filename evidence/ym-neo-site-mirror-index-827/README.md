# Actual Neo index equivalence: rejected proof and exact diagnostic

Author: Uncle Ted.

Actual saved Dojo GPU and Neo dispatch receipt SHA256 6049efa952d16aeb23a25b78e88bf910c6fa5ab36ab7020ded27571e9dfe522b. Actual model-selected grind score 4.619748650891185. Exact verified prior premises mechanically supplied: `finiteSiteMirrorPositive_side`, `finiteSiteMirrorNegative_side`, `finiteSiteRawReflection_involutive`. Native independent check of exact source rejected exit1, line1586:2, sorryAx in failed declaration. Aggregate context grind111ms, native wall45.61s. Independent diagnostic-only +verbose, same exact action, rejected exit1, aggregate context grind167ms, wall108.94s. These wall times include imports and earlier proof context, not a 10s proof search stall.

Actual first diagnostic `case grind`: k:Fin 3→ℕ, t:ℕ, h asserts every equivalence between the nested positive and negative subtype has an input where the raw output does not match reflected raw input, and goal False. The native diagnostic shows all three graph premises as E-matching patterns, then reports failure to create an E-match local theorem for universal-existential h. It does not produce an equivalence witness or prove any inverse. The cutsat assignments are abstract tactic constraints, not a mathematical counterexample. Full literal residual in archived exact verbose log.

Proposed proof-led child *statements* for actual Dojo review only (not a learned choice or solution):

- Existence of f:Positive→Negative with exact raw projection identity.
- Existence of g:Negative→Positive with exact raw projection identity.
- For arbitrary f,g satisfying both raw identities, the two inverse equations, Function.LeftInverse g f and Function.RightInverse g f. These should be checked separately; then existence of a typed Equiv is still a parent packaging obligation.

No proof or witness has been authored for these. No canonical root or dependency status altered; canonical 827 root remains exactly verified. No physical gap or reflection positivity claimed. Exact rejected source and diagnostics are research evidence only.
