import PolygonDissection.ExteriorMaskCertificate
import PolygonDissection.ExteriorMatchedParity

namespace PolygonDissection.ExteriorPortWords.Search.OddDual
open MatchedParity
set_option maxHeartbeats 400000

/-- A dual whose boundary value is nonpositive. When it can vanish, a
marked odd set forces one coefficient to be strictly positive. The zero
dual is an ordinary odd-set matching obstruction. -/
structure Witness where
  y : Weight
  mask : Nat
  deriving Inhabited

def strict (w : Witness) :=
  decide (3*triSum w.y+2*sqSum w.y<0 ∨ 2*triSum w.y+sqSum w.y<0)

def head (m : Model) (w : Witness) :=
  decide (3*triSum w.y+2*sqSum w.y≤0 ∧ 2*triSum w.y+sqSum w.y≤0) &&
    (strict w || !evenBits m.leaves.length w.mask)

def good (m : Model) (w : Witness) (i j : Nat) :=
  let c := coeff m w.y ⟨i,j,false⟩
  decide (0≤c) && (strict w || w.mask.testBit i==w.mask.testBit j || decide (0<c))

/-- Model-only list, shared across all covers and bans using this witness. -/
def requests (m : Model) (w : Witness) :=
  (List.range m.leaves.length).flatMap fun j => ((List.range j).filter
    fun i => !good m w i j).map (fun i => (i,j))

def clear (m : Model) (bs : List Block) (b : Ban) (req : List (Nat × Nat)) :=
  req.all fun (i,j) => !(orderOK m bs b ⟨i,j,false⟩ || orderOK m bs b ⟨i,j,true⟩)

theorem refute {m bs b ps w} (start : head m w=true)
    (clearance : clear m bs b (requests m w)=true)
    (pa : Pairing m bs b m.leaves.length (List.range m.leaves.length) [] ps)
    (len : Metric m ps) : False := by
  classical
  obtain ⟨added,picks,perm,valid⟩ := pairing_picks pa
  simp only [List.append_nil] at picks
  subst added
  have ok (p) (hp : p∈ps) : good m w p.first p.second=true := by
    by_contra! h
    have ord := pairing_increasing pa List.pairwise_lt_range (by simp) p hp
    have sj := List.mem_range.mp (perm.mem_iff.mp (List.mem_flatMap.mpr
      ⟨p,hp,show p.second∈p.ends by simp [Pick.ends]⟩))
    have mem : (p.first,p.second)∈requests m w := List.mem_flatMap.mpr
      ⟨p.second,List.mem_range.mpr sj,List.mem_map.mpr ⟨p.first,
        List.mem_filter.mpr ⟨List.mem_range.mpr ord,by simpa using h⟩,rfl⟩⟩
    have no := List.all_eq_true.mp clearance _ mem
    have yes := valid p hp
    cases p with
    | mk i j rev =>
      cases rev <;> simp_all only [Bool.or_true,Bool.true_or,Bool.not_true,Bool.false_eq_true]
  have hs := Bool.and_eq_true_iff.mp start
  obtain ⟨hl,hr⟩ := of_decide_eq_true hs.1
  have pos (p) (hp : p∈ps) : 0≤coeff m w.y p :=
    of_decide_eq_true (Bool.and_eq_true_iff.mp (ok p hp)).1
  apply badLength_false (y:=w.y) _ len
  simp only [badLength,Bool.and_eq_true,Bool.or_eq_true,List.all_eq_true,List.any_eq_true,
    List.mem_map,decide_eq_true_eq]
  refine ⟨⟨⟨fun v hv => ?_,hl⟩,hr⟩,?_⟩
  · obtain ⟨p,hp,rfl⟩ := hv
    exact pos p hp
  · by_cases s : strict w=true
    · exact Or.inl (of_decide_eq_true s)
    · right
      apply Classical.byContradiction
      intro absent
      have eq (p) (hp : p∈ps) : w.mask.testBit p.first=w.mask.testBit p.second := by
        have tests := (Bool.and_eq_true_iff.mp (ok p hp)).2
        simp only [Bool.or_eq_true,beq_iff_eq,decide_eq_true_eq] at tests
        rcases tests with (ht|h)|h
        · exact (s ht).elim
        · exact h
        · exact (absent ⟨_,⟨p,hp,rfl⟩,h⟩).elim
      have even : evenBits m.leaves.length w.mask=true := beq_iff_eq.mpr (even_occurrences perm _ eq)
      have bad := hs.2
      rw [Bool.eq_false_iff.mpr s,even] at bad
      contradiction

end PolygonDissection.ExteriorPortWords.Search.OddDual
#print axioms PolygonDissection.ExteriorPortWords.Search.OddDual.refute
