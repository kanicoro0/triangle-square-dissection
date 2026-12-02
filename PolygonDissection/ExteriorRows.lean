import PolygonDissection.ExteriorFiniteCheck

/-! The length and site contracts of the executable checker follow from
ordinary individual row equations and a bound on the trace quotient. -/
namespace PolygonDissection.ExteriorPortWords.Search
open scoped BigOperators

def inc (r : Nat) (e : Leaf) : Int :=
  if r=e.row then (if e.negative then -1 else 1) else 0

def rowCoef (m : Model) (r : Nat) (p : Pick) :=
  inc r m.leaves[p.first]! + inc r m.leaves[p.second]!

def demand (a : ℝ) (r : Nat) := if r<3 then a else if r<7 then 1 else 0

private theorem read_leaf (N : Nat) (e : Leaf) (h : e.row<N) (y : Weight) :
    ∑ r ∈ Finset.range N, (entry y r:ℝ)*(inc r e:ℝ) = value y e := by
  cases hn : e.negative <;> simp [inc,value,hn,Finset.mem_range.mpr h]

private theorem expand_rows (N : Nat) (m : Model) (ps : List Pick) (L : Pick → ℝ) (y : Weight)
    (bound : ∀ p∈ps, m.leaves[p.first]!.row<N ∧ m.leaves[p.second]!.row<N) :
    (ps.map (fun p => (coeff m y p:ℝ)*L p)).sum =
    ∑ r ∈ Finset.range N, (entry y r:ℝ)*(ps.map (fun p => (rowCoef m r p:ℝ)*L p)).sum := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    obtain ⟨e,d⟩ := bound p (by simp)
    have h := ih (fun z hz => bound z (by simp [hz]))
    simp only [List.map_cons,List.sum_cons,mul_add,Finset.sum_add_distrib,h,add_left_inj]
    simp only [rowCoef,Int.cast_add,add_mul,mul_add,Finset.sum_add_distrib,← mul_assoc,
      ← Finset.sum_mul,read_leaf N _ e,read_leaf N _ d,coeff,Int.cast_add,add_mul]

theorem metric_of_rows (m : Model) (ps : List Pick) (a : ℝ) (L : Pick → ℝ)
    (lo : 3/2<a) (hi : a<2) (pos : ∀ p∈ps, 0<L p)
    (rows : ∀ r < 7+m.groups,
      (ps.map (fun p => (rowCoef m r p:ℝ)*L p)).sum = demand a r)
    (bound : ∀ p∈ps, m.leaves[p.first]!.row<7+m.groups ∧ m.leaves[p.second]!.row<7+m.groups) :
    Metric m ps := by
  refine ⟨a,L,lo,hi,pos,?_⟩
  intro y
  rw [expand_rows _ m ps L y bound]
  calc
    _ = ∑ r ∈ Finset.range (7+m.groups), (entry y r:ℝ)*demand a r := by
      apply Finset.sum_congr rfl
      intro r hr
      rw [rows r (Finset.mem_range.mp hr)]
    _ = _ := by
      rw [Finset.sum_range_add]
      have zero : ∀ r : Nat, demand a (7+r) = 0 := by
        intro r; simp [demand,show ¬7+r<3 by omega,show ¬7+r<7 by omega]
      simp only [zero,mul_zero,Finset.sum_const_zero,add_zero]
      norm_num [Finset.sum_range_succ,demand,triSum,sqSum]
      ring

def Link (m : Model) (ps : List Pick) (v w : Nat) :=
  ∃ p ∈ ps, (v,w) ∈ sitePairs m p

def touched (m : Model) (b : Block) :=
  (m.leaves.flatMap (fun e => [e.start,e.finish])).filter (b.bits.testBit ·)

def TraceClass (m : Model) (ps : List Pick) (b : Block) :=
  {c : Quot (Link m ps) // ∃ v ∈ touched m b, Quot.mk _ v=c}

private theorem clean_info (l acc : List Nat) (hn : acc.Nodup) :
    (List.eraseDups.loop l acc).Nodup ∧
    ∀ x, x∈List.eraseDups.loop l acc ↔ x∈l ∨ x∈acc := by
  induction l generalizing acc with
  | nil => simp [List.eraseDups.loop,hn]
  | cons a l ih =>
    by_cases h : a∈acc
    · have eq : acc.elem a = true := by simpa using h
      rw [List.eraseDups.loop,eq]
      obtain ⟨nd,mem⟩ := ih acc hn
      refine ⟨nd,fun x => ?_⟩
      rw [mem,List.mem_cons]; aesop
    · have eq : acc.elem a = false := by simpa using h
      rw [List.eraseDups.loop,eq]
      obtain ⟨nd,mem⟩ := ih (a::acc) (by simp [h,hn])
      refine ⟨nd,fun x => ?_⟩
      rw [mem,List.mem_cons,List.mem_cons]; tauto

theorem clean_length (l : List Nat) : l.eraseDups.length=l.toFinset.card := by
  obtain ⟨nd,mem⟩ := clean_info l [] (by simp)
  have he : l.eraseDups.toFinset = l.toFinset := by
    ext x
    simpa [List.eraseDups] using mem x
  rw [←he]
  exact (List.toFinset_card_of_nodup (show l.eraseDups.Nodup from nd)).symm

/-- No algorithm for computing connectivity has to be trusted. An array
constant along every traced pair of endpoints descends to their quotient. -/
theorem siteLaw_of_card (m : Model) (bs : List Block) (ps : List Pick)
    (bound : ∀ b ∈ bs, Nat.card (TraceClass m ps b) ≤ b.limit) : SiteLaw m bs ps := by
  classical
  intro lab inv
  apply List.all_eq_true.mpr
  intro b hb
  let read : Quot (Link m ps) → Nat := Quot.lift (fun i => lab[i]!) (by
    rintro u v ⟨p,hp,h⟩
    exact beq_iff_eq.mp (List.all_eq_true.mp (List.all_eq_true.mp inv p hp) (u,v) h))
  let values := ((touched m b).map (fun i => lab[i]!)).toFinset
  have pick (x : ↥values) : ∃ v ∈ touched m b, lab[v]! = x.val := by
    exact List.mem_map.mp (List.mem_toFinset.mp x.property)
  let embed (x : ↥values) : TraceClass m ps b :=
    ⟨Quot.mk _ (pick x).choose,_,(pick x).choose_spec.1,rfl⟩
  have inj : Function.Injective embed := by
    intro x y h
    have h' := congrArg (fun z : TraceClass m ps b => read z.val) h
    change lab[(pick x).choose]! = lab[(pick y).choose]! at h'
    apply Subtype.ext
    exact (pick x).choose_spec.2.symm.trans (h'.trans (pick y).choose_spec.2)
  have fi : Finite (TraceClass m ps b) := by
    apply Finite.of_surjective (fun v : ↥(touched m b).toFinset =>
      (⟨Quot.mk _ v.val,v.val,List.mem_toFinset.mp v.property,rfl⟩ : TraceClass m ps b))
    rintro ⟨c,v,hv,rfl⟩
    exact ⟨⟨v,List.mem_toFinset.mpr hv⟩,rfl⟩
  have hh := (Nat.card_le_card_of_injective embed inj).trans (bound b hb)
  apply decide_eq_true
  change ((touched m b).map (fun i => lab[i]!)).eraseDups.length ≤ b.limit
  rw [clean_length]
  change values.card ≤ b.limit
  have eq : Nat.card ↥values = values.card := by rw [Nat.card_eq_fintype_card,Fintype.card_coe]
  exact eq ▸ hh

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.metric_of_rows
#print axioms PolygonDissection.ExteriorPortWords.Search.siteLaw_of_card
