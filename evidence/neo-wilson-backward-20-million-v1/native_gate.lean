import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Basic.Real.Basic
set_option maxHeartbeats 180000
set_option maxRecDepth 3000
set_option linter.unusedVariables false
namespace DualMillion
theorem native_gate_gate_0_20000001 : ∀ a b c d u v x y:ℝ, (a*u-b*v-c*x-d*y)^2+(a*v+b*u+c*y-d*x)^2+(a*x-b*y+c*u+d*v)^2+(a*y+b*x-c*v+d*u)^2= (20000002/40000006:ℝ) - (20000002/40000006:ℝ) + (a^2+b^2+c^2+d^2)*(u^2+v^2+x^2+y^2) := by intro a b c d u v x y; ring
#print axioms native_gate_gate_0_20000001
theorem native_gate_gate_0_20050000 : ∀ a b c d u v x y:ℝ, (a*u-b*v-c*x-d*y)^2+(a*v+b*u+c*y-d*x)^2+(a*x-b*y+c*u+d*v)^2+(a*y+b*x-c*v+d*u)^2= (20050001/40100004:ℝ) - (20050001/40100004:ℝ) + (a^2+b^2+c^2+d^2)*(u^2+v^2+x^2+y^2) := by intro a b c d u v x y; ring
#print axioms native_gate_gate_0_20050000
theorem native_gate_gate_1_20050001 : ∀ A B T :ℝ,0<T  →  A+B=T  →  (A+B)/T+(20050002/40100006:ℝ)=1+(20050002/40100006:ℝ) := by intro A B T hp h; rw [h,div_self hp.ne']
#print axioms native_gate_gate_1_20050001
theorem native_gate_gate_1_20100000 : ∀ A B T :ℝ,0<T  →  A+B=T  →  (A+B)/T+(20100001/40200004:ℝ)=1+(20100001/40200004:ℝ) := by intro A B T hp h; rw [h,div_self hp.ne']
#print axioms native_gate_gate_1_20100000
theorem native_gate_gate_2_20100001 : ∀ x y z C β:ℝ,x≤C*β  →  y≤C*β  →  z≤C*β  →  x+y+z≤3*C*β+(20100002/40200006:ℝ) := by intro x y z C β hx hy hz; linarith
#print axioms native_gate_gate_2_20100001
theorem native_gate_gate_2_20150000 : ∀ x y z C β:ℝ,x≤C*β  →  y≤C*β  →  z≤C*β  →  x+y+z≤3*C*β+(20150001/40300004:ℝ) := by intro x y z C β hx hy hz; linarith
#print axioms native_gate_gate_2_20150000
theorem native_gate_gate_3_20150001 : ∀ g σ u E:ℝ,0≤σ  →  0≤E  →  g^2≤σ*u  →  u≤E  →  g^2≤σ*E+(20150002/40300006:ℝ) := by intro g σ u E hs he h1 h2; have h3 := mul_le_mul_of_nonneg_left h2 hs; linarith
#print axioms native_gate_gate_3_20150001
theorem native_gate_gate_3_20200000 : ∀ g σ u E:ℝ,0≤σ  →  0≤E  →  g^2≤σ*u  →  u≤E  →  g^2≤σ*E+(20200001/40400004:ℝ) := by intro g σ u E hs he h1 h2; have h3 := mul_le_mul_of_nonneg_left h2 hs; linarith
#print axioms native_gate_gate_3_20200000
theorem native_gate_gate_4_20200001 : ∀ tail energy R:ℝ,0<R  →  tail*R≤energy  →  tail≤energy/R+(20200002/40400006:ℝ) := by intro tail energy R hr h; have hh := (le_div_iff₀ hr).2 h; linarith
#print axioms native_gate_gate_4_20200001
theorem native_gate_gate_4_20250000 : ∀ tail energy R:ℝ,0<R  →  tail*R≤energy  →  tail≤energy/R+(20250001/40500004:ℝ) := by intro tail energy R hr h; have hh := (le_div_iff₀ hr).2 h; linarith
#print axioms native_gate_gate_4_20250000
theorem native_gate_gate_5_20250001 : ∀ proj err:ℝ,proj+err=1  →  err≤(20250002/40500006:ℝ)  →  1-(20250002/40500006:ℝ)≤proj := by intro proj err h he; linarith
#print axioms native_gate_gate_5_20250001
theorem native_gate_gate_5_20300000 : ∀ proj err:ℝ,proj+err=1  →  err≤(20300001/40600004:ℝ)  →  1-(20300001/40600004:ℝ)≤proj := by intro proj err h he; linarith
#print axioms native_gate_gate_5_20300000
theorem native_gate_gate_6_20300001 : ∀ ip :ℝ,ip=-ip  →  ip+(20300002/40600006:ℝ)=(20300002/40600006:ℝ) := by intro ip h; linarith
#print axioms native_gate_gate_6_20300001
theorem native_gate_gate_6_20350000 : ∀ ip :ℝ,ip=-ip  →  ip+(20350001/40700004:ℝ)=(20350001/40700004:ℝ) := by intro ip h; linarith
#print axioms native_gate_gate_6_20350000
theorem native_gate_gate_7_20350001 : ∀ k lam norm energy :ℝ,0<norm  →  0≤energy  →  (k+1)*lam*norm≤energy  →  (k+1)*lam≤energy/norm+(20350002/40700006:ℝ) := by intro k lam norm energy hn he h; have hh := (le_div_iff₀ hn).2 (show ((k+1)*lam)*norm≤energy from h); linarith
#print axioms native_gate_gate_7_20350001
theorem native_gate_gate_7_20400000 : ∀ k lam norm energy :ℝ,0<norm  →  0≤energy  →  (k+1)*lam*norm≤energy  →  (k+1)*lam≤energy/norm+(20400001/40800004:ℝ) := by intro k lam norm energy hn he h; have hh := (le_div_iff₀ hn).2 (show ((k+1)*lam)*norm≤energy from h); linarith
#print axioms native_gate_gate_7_20400000
theorem native_gate_gate_8_20400001 : ∀ overlap cap:ℝ,overlap≤cap  →  cap<(20400002/40800006:ℝ)  →  overlap<(20400002/40800006:ℝ) := by intro overlap cap h hc; exact h.trans_lt hc
#print axioms native_gate_gate_8_20400001
theorem native_gate_gate_8_20450000 : ∀ overlap cap:ℝ,overlap≤cap  →  cap<(20450001/40900004:ℝ)  →  overlap<(20450001/40900004:ℝ) := by intro overlap cap h hc; exact h.trans_lt hc
#print axioms native_gate_gate_8_20450000
theorem native_gate_gate_9_20450001 : ∀ dist error δ:ℝ,dist≤error  →  error≤δ  →  dist+(20450002/40900006:ℝ)≤δ+(20450002/40900006:ℝ) := by intro dist error δ h h2; linarith
#print axioms native_gate_gate_9_20450001
theorem native_gate_gate_9_20500000 : ∀ dist error δ:ℝ,dist≤error  →  error≤δ  →  dist+(20500001/41000004:ℝ)≤δ+(20500001/41000004:ℝ) := by intro dist error δ h h2; linarith
#print axioms native_gate_gate_9_20500000
theorem native_gate_gate_10_20500001 : ∀ r s p t:ℝ,0≤r  →  0≤s  →  0≤p  →  0≤t  →  0≤r*p^2+s*t^2+(20500002/41000006:ℝ) := by intro r s p t hr hs hp ht; positivity
#print axioms native_gate_gate_10_20500001
theorem native_gate_gate_10_20550000 : ∀ r s p t:ℝ,0≤r  →  0≤s  →  0≤p  →  0≤t  →  0≤r*p^2+s*t^2+(20550001/41100004:ℝ) := by intro r s p t hr hs hp ht; positivity
#print axioms native_gate_gate_10_20550000
theorem native_gate_gate_11_20550001 : ∀ a b c d u v x y:ℝ,a*u-b*v-c*x-d*y+(20550002/41100006:ℝ)=u*a-v*b-x*c-y*d+(20550002/41100006:ℝ) := by intro a b c d u v x y; ring
#print axioms native_gate_gate_11_20550001
theorem native_gate_gate_11_20600000 : ∀ a b c d u v x y:ℝ,a*u-b*v-c*x-d*y+(20600001/41200004:ℝ)=u*a-v*b-x*c-y*d+(20600001/41200004:ℝ) := by intro a b c d u v x y; ring
#print axioms native_gate_gate_11_20600000
theorem native_gate_gate_12_20600001 : ∀ A B C Z :ℝ,Z=1  →  C*Z-A*B+(20600002/41200006:ℝ)=C-A*B+(20600002/41200006:ℝ) := by intro A B C Z h; rw [h,mul_one]
#print axioms native_gate_gate_12_20600001
theorem native_gate_gate_12_20650000 : ∀ A B C Z :ℝ,Z=1  →  C*Z-A*B+(20650001/41300004:ℝ)=C-A*B+(20650001/41300004:ℝ) := by intro A B C Z h; rw [h,mul_one]
#print axioms native_gate_gate_12_20650000
theorem native_gate_gate_13_20650001 : ∀ x y mass θ:ℝ,x=mass  →  y=mass  →  θ*x+(1-θ)*y+(20650002/41300006:ℝ)=mass+(20650002/41300006:ℝ) := by intro x y mass θ hx hy; rw [hx,hy]; ring
#print axioms native_gate_gate_13_20650001
theorem native_gate_gate_13_20700000 : ∀ x y mass θ:ℝ,x=mass  →  y=mass  →  θ*x+(1-θ)*y+(20700001/41400004:ℝ)=mass+(20700001/41400004:ℝ) := by intro x y mass θ hx hy; rw [hx,hy]; ring
#print axioms native_gate_gate_13_20700000
theorem native_gate_gate_14_20700001 : ∀ c A w:ℝ,0≤w  →  |c|≤A  →  |c| * w≤A*w+(20700002/41400006:ℝ) := by intro c A w hw h; have hh := mul_le_mul_of_nonneg_right h hw; linarith
#print axioms native_gate_gate_14_20700001
theorem native_gate_gate_14_20750000 : ∀ c A w:ℝ,0≤w  →  |c|≤A  →  |c| * w≤A*w+(20750001/41500004:ℝ) := by intro c A w hw h; have hh := mul_le_mul_of_nonneg_right h hw; linarith
#print axioms native_gate_gate_14_20750000
theorem native_gate_gate_15_20750001 : ∀ psum overlap n cap:ℝ,0<overlap  →  n*overlap≤psum  →  psum≤cap  →  n≤cap/overlap+(20750002/41500006:ℝ) := by intro psum overlap n cap ho h1 h2; have hh := (le_div_iff₀ ho).2 (h1.trans h2); linarith
#print axioms native_gate_gate_15_20750001
theorem native_gate_gate_15_20800000 : ∀ psum overlap n cap:ℝ,0<overlap  →  n*overlap≤psum  →  psum≤cap  →  n≤cap/overlap+(20800001/41600004:ℝ) := by intro psum overlap n cap ho h1 h2; have hh := (le_div_iff₀ ho).2 (h1.trans h2); linarith
#print axioms native_gate_gate_15_20800000
theorem native_gate_gate_16_20800001 : ∀ r s x y:ℝ,0≤r  →  0≤s  →  r≤s  →  x≤y  →  0≤x  →  r*x≤s*y+(20800002/41600006:ℝ) := by intro r s x y hr hs hrs hxy hx; have hh := (mul_le_mul_of_nonneg_right hrs hx).trans (mul_le_mul_of_nonneg_left hxy hs); linarith
#print axioms native_gate_gate_16_20800001
theorem native_gate_gate_16_20850000 : ∀ r s x y:ℝ,0≤r  →  0≤s  →  r≤s  →  x≤y  →  0≤x  →  r*x≤s*y+(20850001/41700004:ℝ) := by intro r s x y hr hs hrs hxy hx; have hh := (mul_le_mul_of_nonneg_right hrs hx).trans (mul_le_mul_of_nonneg_left hxy hs); linarith
#print axioms native_gate_gate_16_20850000
theorem native_gate_gate_17_20850001 : ∀ K CAT loc β L:ℝ,0≤CAT  →  0<L  →  K≤CAT*loc  →  loc≤2304*β^2/L  →  K≤CAT*(2304*β^2/L)+(20850002/41700006:ℝ) := by intro K CAT loc β L hCAT hL hK hlocal; have hh := hK.trans (mul_le_mul_of_nonneg_left hlocal hCAT); linarith
#print axioms native_gate_gate_17_20850001
theorem native_gate_gate_17_20900000 : ∀ K CAT loc β L:ℝ,0≤CAT  →  0<L  →  K≤CAT*loc  →  loc≤2304*β^2/L  →  K≤CAT*(2304*β^2/L)+(20900001/41800004:ℝ) := by intro K CAT loc β L hCAT hL hK hlocal; have hh := hK.trans (mul_le_mul_of_nonneg_left hlocal hCAT); linarith
#print axioms native_gate_gate_17_20900000
theorem native_gate_gate_18_20900001 : ∀ cov weight factor bound:ℝ,0<factor  →  weight*factor≤cov  →  cov≤bound  →  weight≤bound/factor+(20900002/41800006:ℝ) := by intro cov weight factor bound hf h1 h2; have hh := (le_div_iff₀ hf).2 (h1.trans h2); linarith
#print axioms native_gate_gate_18_20900001
theorem native_gate_gate_18_20950000 : ∀ cov weight factor bound:ℝ,0<factor  →  weight*factor≤cov  →  cov≤bound  →  weight≤bound/factor+(20950001/41900004:ℝ) := by intro cov weight factor bound hf h1 h2; have hh := (le_div_iff₀ hf).2 (h1.trans h2); linarith
#print axioms native_gate_gate_18_20950000
theorem native_gate_gate_19_20950001 : ∀ limitEnergy sampleEnergy limitNorm sampleNorm m ε:ℝ,0≤m  →  0≤ε  →  m*sampleNorm≤sampleEnergy  →  sampleEnergy≤limitEnergy+ε  →  limitNorm≤sampleNorm+ε  →  m*limitNorm≤limitEnergy+(m+1)*ε+(20950002/41900006:ℝ) := by intro limitEnergy sampleEnergy limitNorm sampleNorm m ε hm he h1 h2 h3; have hh := mul_le_mul_of_nonneg_left h3 hm; nlinarith
#print axioms native_gate_gate_19_20950001
theorem native_gate_gate_19_21000000 : ∀ limitEnergy sampleEnergy limitNorm sampleNorm m ε:ℝ,0≤m  →  0≤ε  →  m*sampleNorm≤sampleEnergy  →  sampleEnergy≤limitEnergy+ε  →  limitNorm≤sampleNorm+ε  →  m*limitNorm≤limitEnergy+(m+1)*ε+(21000001/42000004:ℝ) := by intro limitEnergy sampleEnergy limitNorm sampleNorm m ε hm he h1 h2 h3; have hh := mul_le_mul_of_nonneg_left h3 hm; nlinarith
#print axioms native_gate_gate_19_21000000
end DualMillion
