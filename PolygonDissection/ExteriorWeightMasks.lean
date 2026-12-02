import PolygonDissection.ExteriorNamedCover

namespace PolygonDissection.ExteriorPortWords.Search
namespace WeightMasks

def pack (n : Nat) (p : Nat → Bool) := classBits n p true

private theorem bit_pack (n : Nat) (p : Nat → Bool) (i : Nat) :
    (pack n p).testBit i=true ↔ i<n ∧ p i=true := classBits_spec n p true i

def initial (ys : List Weight) :=
  (pack ys.length (fun i => let y := ys[i]!; decide (3*triSum y+2*sqSum y≤0 ∧ 2*triSum y+sqSum y≤0)),
   pack ys.length (fun i => let y := ys[i]!; decide (3*triSum y+2*sqSum y<0 ∨ 2*triSum y+sqSum y<0)))

def signs (m : Model) (ys : List Weight) (i j : Nat) :=
  (pack ys.length (fun k => decide (0≤coeff m ys[k]! ⟨i,j,false⟩)),
   pack ys.length (fun k => decide (0<coeff m ys[k]! ⟨i,j,false⟩)))

def step (state entry : Nat × Nat) := (state.1 &&& entry.1,state.2 ||| entry.2)

def Supported (m : Model) (ys : List Weight) (ps : List Pick) (state : Nat × Nat) : Prop :=
  ∀ i, state.1.testBit i=true →
    let y := ys[i]!
    (∀ p∈ps, 0≤coeff m y p) ∧ 3*triSum y+2*sqSum y≤0 ∧ 2*triSum y+sqSum y≤0 ∧
    (state.2.testBit i=true → 3*triSum y+2*sqSum y<0 ∨ 2*triSum y+sqSum y<0 ∨ ∃ p∈ps, 0<coeff m y p)

theorem initial_ok (m : Model) (ys : List Weight) : Supported m ys [] (initial ys) := by
  intro i hi
  have h := of_decide_eq_true ((bit_pack ..).mp hi).2
  refine ⟨by simp,h.1,h.2,fun k => ?_⟩
  simpa using of_decide_eq_true ((bit_pack ..).mp k).2

theorem step_ok {m ys ps state} (h : Supported m ys ps state) (p : Pick) :
    Supported m ys (p::ps) (step state (signs m ys p.first p.second)) := by
  intro i hi
  change (state.1 &&& _).testBit i=true at hi
  rw [Nat.testBit_and,Bool.and_eq_true] at hi
  obtain ⟨past,l,r,strict⟩ := h i hi.1
  have nz : 0≤coeff m ys[i]! p := of_decide_eq_true ((bit_pack ..).mp hi.2).2
  refine ⟨fun q hq => (List.mem_cons.mp hq).elim (fun eq => eq ▸ nz) (past q),l,r,?_⟩
  intro hs
  change (state.2 ||| _).testBit i=true at hs
  rw [Nat.testBit_or,Bool.or_eq_true] at hs
  rcases hs with a|b
  · rcases strict a with hx|hx|⟨q,hq,hx⟩
    · exact Or.inl hx
    · exact Or.inr (Or.inl hx)
    · exact Or.inr (Or.inr ⟨q,List.mem_cons_of_mem _ hq,hx⟩)
  · exact Or.inr (Or.inr ⟨p,List.mem_cons_self ..,of_decide_eq_true ((bit_pack ..).mp b).2⟩)

theorem refute {m ys ps state} (h : Supported m ys ps state) (nz : state.1 &&& state.2 ≠ 0)
    (metric : Metric m ps) : False := by
  have bit : ∃ i, (state.1 &&& state.2).testBit i=true := by
    by_contra! none
    apply nz
    apply Nat.eq_of_testBit_eq
    intro i
    simpa using none i
  obtain ⟨i,hi⟩ := bit
  rw [Nat.testBit_and,Bool.and_eq_true] at hi
  obtain ⟨all,l,r,strict⟩ := h i hi.1
  apply badLength_false (y:=ys[i]!) _ metric
  simp only [badLength,Bool.and_eq_true,Bool.or_eq_true,List.all_eq_true,List.any_eq_true,
    List.mem_map,decide_eq_true_eq]
  refine ⟨⟨⟨?_,l⟩,r⟩,?_⟩
  · rintro v ⟨p,hp,rfl⟩
    exact all p hp
  · rcases strict hi.2 with hx|hx|⟨p,hp,hx⟩
    · exact Or.inl (Or.inl hx)
    · exact Or.inl (Or.inr hx)
    · exact Or.inr ⟨_,⟨p,hp,rfl⟩,hx⟩

end WeightMasks
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.WeightMasks.refute
