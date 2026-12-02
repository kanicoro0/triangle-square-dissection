import PolygonDissection.ExteriorOutsideRows
import PolygonDissection.ExteriorDiagramReadout

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement LeafLengthAdditivity ExteriorChordWinding
open scoped BigOperators Classical
noncomputable section
set_option maxHeartbeats 900000

abbrev Locations := Nat → Bool × Plane
def edgeLength (p : Locations) (e : ExteriorPortWords.Leaf) := length (p e.start).2 (p e.finish).2
def edgeAngle (p : Locations) (e : ExteriorPortWords.Leaf) := chordArg (p e.start).2 (p e.finish).2
def edgeTerm (p : Locations) (r : Nat) (e : ExteriorPortWords.Leaf) := (inc r e:ℝ)*edgeLength p e
def diskDemand (d : Bool) (r : Nat) : ℝ :=
  if d then (if 3≤r ∧ r<7 then 1 else 0) else (if r<3 then unitAreaSide else 0)

structure OuterFacts (d : Bool) (p : Locations) (es : List ExteriorPortWords.Leaf) : Prop where
  facts : ∀ e∈es, e.group=(if d then 1 else 0) ∧ (p e.start).1=d ∧ e.row<7 ∧
    ∃ q : ℚ, edgeAngle p e=phase q
  same : d=false → ∀ a∈es, ∀ b∈es, a.row=b.row → edgeAngle p a=edgeAngle p b
  rows : ∀ r, (es.map (edgeTerm p r)).sum=diskDemand d r

theorem literal_outside {d w pt} (outer : OuterRows d w pt) (p : Locations) (off : Nat)
    (reads : ∀ i : Fin (letters w).length, p (off+i.val)=(d,pt i)) :
    OuterFacts d p (diskLeaves d w off) := by
  let n := (letters w).length
  let row (j : Fin n) := rowNumber w j
  let leaf (j : Fin n) : ExteriorPortWords.Leaf := ⟨off+j.val,off+(cyclicNext j).val,if d then 1 else 0,
    row j+(if d then 3 else 0),false⟩
  have tab : diskLeaves d w off=List.ofFn leaf := by
    apply List.ext_getElem
    · rw [diskLeaves_length,List.length_ofFn]
    · intro i hl hr
      have h : i<n := by rw [diskLeaves_length] at hl; exact hl
      rw [← getElem!_pos (diskLeaves d w off) i hl,List.getElem_ofFn]
      exact diskLeaves_read d w off ⟨i,h⟩
  rw [tab]
  have dir (i) : edgeAngle p (leaf i)=chordArg (pt i) (pt (cyclicNext i)) := by
    change chordArg (p (off+i.val)).2 (p (off+(cyclicNext i).val)).2=_
    rw [reads,reads]
  have term (r) (i) : edgeTerm p r (leaf i)=
      (if r=row i+(if d then 3 else 0) then length (pt i) (pt (cyclicNext i)) else 0) := by
    unfold edgeTerm inc edgeLength
    dsimp only [leaf]
    rw [reads,reads]; split_ifs <;> simp_all
  constructor
  · intro a ha; obtain ⟨i,rfl⟩ := List.mem_ofFn.mp ha
    refine ⟨rfl,congrArg Prod.fst (reads i),?_,?_⟩
    · have bound := outer.bounds i
      change row i+(if d then 3 else 0)<7
      change row i<_ at bound
      cases d <;> simp_all <;> omega
    · rw [dir]; exact outer.angles i
  · intro hd a ha b hb eq
    obtain ⟨i,rfl⟩ := List.mem_ofFn.mp ha
    obtain ⟨j,rfl⟩ := List.mem_ofFn.mp hb
    rw [dir,dir]
    exact outer.same hd i j (Nat.add_right_cancel eq)
  · intro r
    rw [List.map_ofFn,List.sum_ofFn]
    change (∑ i : Fin n, edgeTerm p r (leaf i))=_
    simp_rw [term]
    cases d
    · by_cases hr : r<3
      · simpa only [Bool.false_eq_true,if_false,Nat.add_zero,eq_comm (a:=r),diskDemand,if_pos hr]
          using outer.totals ⟨r,hr⟩
      · have no (i : Fin n) : r≠row i := fun h => hr (h ▸ outer.bounds i)
        simp [no,diskDemand,hr]
    · by_cases hr : 3≤r ∧ r<7
      · have h (i : Fin n) : r=row i+3 ↔ row i=r-3 := by omega
        simpa only [if_true,h,diskDemand,if_pos hr] using outer.totals ⟨r-3,show r-3<4 by omega⟩
      · have no (i : Fin n) : r≠row i+3 := by
          intro eq; have bound : row i<4 := outer.bounds i; omega
        simp [no,diskDemand,hr]

end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.literal_outside
