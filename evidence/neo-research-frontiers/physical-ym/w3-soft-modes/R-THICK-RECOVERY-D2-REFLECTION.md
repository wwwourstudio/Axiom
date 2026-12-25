# Model-routed R-THICK-RECOVERY-D2: nonlinear reflection-hidden center-neutral thick-label sector
Author: Uncle Ted.

Dispatch: user-authorized doubled saved-model instance R-THICK-RECOVERY-D2; checkpoint SHA 835165a7088de4a6236f6bb8d33e7ccd11458e2a3d8f59a9ea30bdeeb4f89d81; compatible rank3 action ID106 C8 invisible-mode support obstruction, score 8.229987556280921. Inherited actual note eb575a7, evidence/ym-j18-transfer-comparison/R-THICK-CARDINALITY-FREE-RECOVERY.md. Frozen constrained proxy dispatch selected this task; following proof is independent worker reasoning, not model-authored proof or new Lean verification.

## Scope and exact sparse thick observation

Consider standard finite periodic cubic SU(2) spatial lattice with at least four vertices in normal direction x1 and enough tangent vertices to form disjoint small loops. Use actual stationary three-slice Wilson law at times −a,0,+a from normalized positive physical transfer, with temporal connectors if not in temporal gauge. Ground-state transformed time-zero measure π=Ω² dHaar, Ω>0; actual physical Hilbert gauge-invariant.

Let R be lattice reflection x1→−x1 (periodic coordinates), leaving x2,x3 and time unchanged. Reflection acts on link fields by graph automorphism, reversing orientation when needed, leaves Wilson action invariant (plaquette reversal does not change real trace), respects Haar, commutes with spatial gauge action in the appropriate relabeling sense and with normalized physical transfer. Unique positive vacuum is reflection invariant by symmetry. Actual stationary multi-time measure is R-invariant. These are exact finite periodic Wilson symmetries.

Choose an allowed **sparse** thick-label observation Z of the inherited class:
- retain temporal staple labels H_e only for tangent spatial links e on the fixed plane x1=0 (or any subset thereof);
- their raw temporal staples use neighboring Y±1 tangent links and temporal connectors at plane vertices, all pointwise fixed by R;
- if using exterior common-frame canonicalization, choose root in plane, future spanning tree whose root paths to selected plane vertices lie entirely in plane (extend a plane tree to full lattice if desired), and choose the two nonparallel reference loop holonomies from tangent loops in plane. Such two edge-disjoint rooted loops exist on nondegenerate tangent torus; generic nonparallel imaginary vectors a.e. due Haar-equivalent exterior law. Every input actually used in each retained Ĥ_e is then on the fixed plane. Any canonicalization fallback on its null degeneracies may be chosen measurably from these same data. All finite bin labels are functions of the same reflection-fixed data.
- optional retained raw X links, if any, also tangent in the fixed plane.

Then Z(Rω)=Z(ω) exactly, not merely a permutation of labels. This is a legitimate sparse subclass of the thick observation construction. It is an example, not a statement about arbitrary sparse layouts; selecting off-plane reflection-asymmetric data can remove this particular symmetry.

## 1. Genuine nonlinear invisible center-neutral observable

Choose elementary spatial tangent plaquette p in plane x1=k distinct from reflection-fixed planes (e.g. k=1 in period >=4), with reflected plaquette Rp disjoint in link support. Let
f(X)=Re tr U_p(X)−Re tr U_{Rp}(X)
with normalized SU2 trace. This is a nonlinear gauge-invariant function on actual time-zero configurations. It is R-odd exactly. It is also neutral under every periodic center involution because contractible plaquettes meet any dual center plane in zero or two links. Under product Haar the two disjoint plaquette trace variables are independent with nonzero variance, so f is not zero almost everywhere; strict positive stationary π density relative to Haar implies ||f||_{L²(π)}>0. Reflection invariance implies Ef=0.

For every bounded measurable function ψ(Z), invariance of the actual three-slice stationary law and Z(Rω)=Z(ω) gives
E[f(X) ψ(Z)] = E[f(RX) ψ(Z(Rω))] = −E[f(X) ψ(Z)] = 0.
Hence E[f(X)|Z]=0 exactly, and conditional-projection recovery error is the full ||f||². More generally the entire reflection-odd physical sector is invisible to this observation in stationary L², including its center-neutral portion. This is a nonlinear all-configuration symmetry obstruction, not a derivative-nullspace calculation at a flat field, nor the previously known winding/center hidden sector.

For inherited *thick physical reconstruction* (positive-time OS vectors, not merely time-zero L²), shift the slab-supported label observables to [0,2a]. Spatial R commutes with time translation and OS time reflection; its invariance on Euclidean measure induces unitary involution on physical reconstructed Hilbert, equivariant with observable state map. Every vector built from ψ(Z) is R-even. Thus all reflection-odd physical states have zero inner product with the closed thick-label physical span, even after using time shift/centering as in inherited recovery theorem. The obstruction cannot be repaired by merely changing the Hilbert representation of the same labels.

## 2. Exact hidden spectral sector and finite-cutoff energy bound

Let H_odd,neutral be the nonzero closed physical subspace odd under R and neutral under all periodic center twists. It is invariant under physical P=e^{-aH}: reflection commutes with transfer, each center twist commutes with transfer. Reflection preserves neutral subspace because a reflected parallel dual plane center twist is gauge-equivalent to the original twist (central gauge transformation on intervening slab), and tangent center directions unaffected. The nonzero f above defines a physical state in this sector via the stationary ground-state identification. At finite lattice spacing, positive compact normalized transfer has strictly positive spectral action on any nonzero vector in its physical Hilbert (P=e^{-aH} injective). Thus restriction to this closed invariant subspace has positive norm and a positive eigenvalue (finite cutoff compact kernel). Some hidden physical eigenstate has finite energy. For any low-energy cutoff m that includes this eigenstate, every thick-label overlap lower bound uniformly over that full low subspace fails exactly. This alone supplies no uniform continuum upper bound on its energy.

Under the standard transfer factorization used in inherited note, one can make even this finite energy threshold explicit (not useful uniformly). Let T_β=S C_β S, with normalized plaquette action A_s=Σ spatial p(1−Re tr U_p)∈[0,2M_s] where M_s number spatial plaquettes, S=e^{-β A_s/2}. Let C_β be product single-link central temporal convolution, restricted to physical gauge-invariant subspace (gauge projection acts as identity there and commutes). If c0>0 is one-link constant convolution eigenvalue and n spatial links, norm ||C_β||=c0^n by stochastic normalization and symmetry. Fundamental spin-1/2 matrix coefficients have eigenvalue c0 r_β, r_β=E_{vMF(β)} q0>0 for β>0 (normalized kernel e^{β q0} relative Haar, odd pairing in q0 yields strict positive mean). By central convolution Schur representation, the Haar gauge-invariant polynomial h=Re tr U_p−Re tr U_Rp (each plaquette on four distinct links; inverse links fundamental dual) is an eigenvector of C_β with eigenvalue c0^n r_β^4. It is reflection-odd and center-neutral.

Choose physical raw Haar-space trial ψ=S^{-1}h; multiplication by S preserves these symmetry sectors. With λ0 top eigenvalue, λ0<=||S||²||C_β||<=c0^n and ||S^{-1}h||²<=e^{2β M_s}||h||². Its normalized Rayleigh quotient is
〈ψ,(T_β/λ0)ψ〉/||ψ||²
=〈h,C_β h〉/(λ0 ||S^{-1} h||²)
>= e^{-2βM_s} r_β^4.
Thus the top normalized transfer eigenvalue on the invisible odd neutral sector is at least this positive number, i.e. it contains an energy at most
m_hidden <= a^{-1}(2β M_s−4 log r_β).
This is a genuine but extremely nonuniform finite-volume upper energy bound. Because M_s grows with volume/cutoff and β(a) increases, it does NOT put an odd hidden state into any fixed continuum low-energy threshold. It only makes the exact finite-cutoff obstruction explicit under the stated standard transfer convention.

Additional symmetry consequence (independent of the trial): spatial translation along x1 commutes with H and R translates it to its inverse. If an actual low spectral state carries a momentum character e^{ik} with k not self-inverse (k≠0,π on even finite torus), then its reflected state lies in orthogonal momentum −k with identical low spectral support. Their normalized odd combination is invisible to the reflection-fixed thick labels. This observation is conditional on existence of such actual low momenta and does not prove their energies.

## 3. Exact limitation and required repair

The inherited extensive all-link recovery estimate uses all exterior staple labels, whose coordinate vector is generally permuted or changed by reflection; it is not contradicted by this sparse reflection-fixed counterexample. The result refutes an unqualified inference that arbitrary sparse thick labels inherit extensive overlap or that nonlinear gauge invariance alone makes them spectrally detecting. A valid sparse observation must either break all relevant physical symmetries (including but not limited to center, reflection, other point stabilizers), or separately show invisible sectors lie above the desired physical threshold. Breaking symmetry alone is not sufficient for quantitative frame coverage. For actual arbitrary sparse layouts one still needs a certified lower overlap across full low-energy subspace or common physical-time decay on a complete algebra. No fixed physical energy gap, continuum existence or actual uniform sparse detection is claimed.
