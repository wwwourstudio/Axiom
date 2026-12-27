# Next-ranked simp alternative: exact remaining equation

Author: Uncle Ted.

Fresh actual Neo rerun receipt SHA256 bab844a0a189cf278d9bc80e392a95d1b819fcab66aa610aa4304ed0f013fa07. Model top remains grind; deterministic compatibility chose next untried model-ranked simp after exact failed grind, left score -1.05265978547701/right -1.0515825758615849. Exact cached leaf attempts registered only listed verified premise finiteSiteRawReflection_involutive and local hf,hg. Both native exit1 with unsolved goal and failed declaration sorryAx. Actual simp19.2ms/18ms, wall15.45s/11.02s, no prior context re-elaboration. Both print exact same residual:

```lean
⊢ finiteReflectRawLink k t (finiteTimeReflectSite t)
    (finiteReflectRawLink k t (finiteTimeReflectSite t) ↑↑l) = ↑↑l
```

Lean warns finiteSiteRawReflection_involutive is unused; hf/hg did reduce the arbitrary composition to the raw double-reflect equality. Prior native import-only #check exact signature: `MassGapArchive.ConstructedDomain.finiteSiteRawReflection_involutive (k : Fin 3 → ℕ) (t : ℕ) : Function.Involutive (finiteReflectRawLink k t (finiteTimeReflectSite t))`. This is the existing proven involutive relation; the residual is its pointwise specialization, not a new mathematical bottleneck or a physical counterexample. Current simp registration treated whole Involutive statement rather than pointwise application. Next exact typed specialization target can be submitted to actual Dojo/Neo or an independently qualified native theorem-search action. No manually authored proof or specialization. Canonical root/graph unchanged 827, C03 open.
