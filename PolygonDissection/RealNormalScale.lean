import Mathlib.FieldTheory.Galois.Infinite
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic

/-! A real normal extension containing the side scale already forces
sqrt(3) into its base. Any real square root of a base element belongs
to the compositum of real splitting fields. No algebraicity over ℚ. -/
namespace PolygonDissection.RealNormalScale
open Polynomial IntermediateField
open scoped Polynomial
noncomputable section

variable (K : Subfield ℝ)
abbrev SplitPolys := {p : K[X] // p.Splits (algebraMap K ℝ)}
def block (p : SplitPolys K) := IntermediateField.adjoin K (p.val.rootSet ℝ)
def hull : IntermediateField K ℝ := ⨆ p : SplitPolys K, block K p

instance block_normal (p : SplitPolys K) : Normal K (block K p) :=
  Normal.of_isSplittingField p.val (hFEp := adjoin_rootSet_isSplittingField p.property)

instance hull_normal : Normal K (hull K) :=
  IntermediateField.normal_iSup K ℝ (block K)

theorem of_split_root (p : K[X]) (sp : p.Splits (algebraMap K ℝ)) (nz : p≠0) {x : ℝ}
    (root : Polynomial.aeval x p=0) : x ∈ hull K :=
  (le_iSup (block K) ⟨p,sp⟩) (IntermediateField.subset_adjoin K _ ((mem_rootSet_of_ne nz).mpr root))

theorem of_square {x : ℝ} (sq : x^2∈K) : x∈hull K := by
  let c : K := ⟨x^2,sq⟩
  let p : K[X] := X^2-C c
  apply of_split_root K p _ (X_pow_sub_C_ne_zero (by decide) c)
  · simp only [p,map_sub,map_pow,aeval_X,aeval_C]; exact sub_self _
  · rw [← splits_id_iff_splits]
    have fac : p.map (algebraMap K ℝ)=(X-C x)*(X-C (-x)) := by
      simp only [p,Polynomial.map_sub,Polynomial.map_pow,map_X,map_C]
      change X^2-C (x^2)=_
      rw [C_pow,map_neg]; ring
    rw [fac]
    exact splits_mul _ (splits_X_sub_C _) (splits_X_sub_C _)

theorem scale {a : ℝ} (wedge : Real.sqrt 3*a^2=4) (mem : a∈hull K) : Real.sqrt 3∈K := by
  let L := hull K
  letI : IsGalois K L := ⟨⟩
  let u : L := ⟨a,mem⟩
  let r : L := 4/u^2
  have root : (r:ℝ)=Real.sqrt 3 := by
    change 4/a^2=_
    apply (div_eq_iff (by intro z; rw [z,mul_zero] at wedge; norm_num at wedge)).mpr
    exact wedge.symm
  have sq : r^2=3 := by
    apply Subtype.ext
    change (r:ℝ)^2=3
    rw [root,Real.sq_sqrt (by norm_num)]
  have fixed : r∈(⊥ : IntermediateField K L) := by
    rw [← InfiniteGalois.fixedField_bot,IntermediateField.mem_fixedField_iff]
    intro σ _
    have h : (σ r)^2=3 := by rw [← map_pow,sq,map_ofNat]
    have plus : 0 ≤ (σ r : ℝ) := by
      change 0 ≤ ((σ (4/u^2) : L) : ℝ)
      rw [map_div₀ σ (4:L) (u^2),map_pow,map_ofNat]
      change 0 ≤ (4:ℝ)/(σ u : ℝ)^2
      positivity
    apply Subtype.ext
    apply (pow_left_inj₀ plus (root ▸ Real.sqrt_nonneg 3) (by decide : 2≠0)).mp
    exact congrArg Subtype.val (h.trans sq.symm)
  obtain ⟨base,eq⟩ := IntermediateField.mem_bot.mp fixed
  have eq' : (base:ℝ)=Real.sqrt 3 := (congrArg Subtype.val eq).trans root
  exact eq' ▸ base.property

end
end PolygonDissection.RealNormalScale
#print axioms PolygonDissection.RealNormalScale.scale
