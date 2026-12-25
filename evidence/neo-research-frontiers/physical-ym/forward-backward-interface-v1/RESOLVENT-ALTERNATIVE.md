# Weaker observed-score resolvent criterion (conditional alternative)
Author: Uncle Ted.

This does not change the frozen 10-family curriculum or prove any new Wilson physical estimate. Use the exact same stationary raw retained-source marginal ν_B, product metric, source/target conditional kernel and score as HANDSHAKE.md. On finite compact smooth positive-density raw product, let L_B≥0 be the actual reversible weighted diffusion generator, with centered inverse on a dense domain (at a fixed cutoff existence of a finite Poincaré constant suffices, not a uniform one). For real centered f(A) and Tf(B)=E[f(A)|B], let g=L_B^{-1}Tf where defined; extend from an appropriate smooth/dense core using the actual closed form. Directional conditional score s_B(A,B) is centered over A|B. For scalar directional ∇g(B), define Q_obs(g)=E_B E_{A|B} |⟨∇g(B),s_B(A,B)⟩|². This is the observed score covariance form, not simply the larger pointwise fine score bound.

Assume a new uniform physical estimate Q_obs(g)≤θ||L_B g||²_2 for centered g in the generator domain, θ<∞ independent of volume/cutoff on compatible scales. Then by exact score differentiation and weighted integration by parts,

 W=||Tf||²=⟨Tf,L_B g⟩=E ⟨∇Tf,∇g⟩
 = E[(f(A)−Tf(B))⟨∇g(B),s_B(A,B)⟩]
 ≤ [D Q_obs(g)]^{1/2} ≤ [θ D W]^{1/2},

where D=E Var(f|B). If W=0 conclusion trivial, otherwise W≤θ D. Since V=W+D, squared maximal correlation r²≤θ/(1+θ). This provides a retained channel bound without demanding a separately uniform global source gradient PI and pointwise score covariance. A sufficient but stronger condition is pointwise covariance ≤K I and uniform source PI C_B, because ||∇g||²≤C_B||L_B g||² on the centered domain. No proof of actual uniform θ is supplied. No boundary claims for arbitrary reflected cells, hidden OS complement, continuum recovery, or alternate thick maps. Exact sufficient threshold for physical retained coefficient uses r≤sqrt(θ/(1+θ)), not squared correlation directly.