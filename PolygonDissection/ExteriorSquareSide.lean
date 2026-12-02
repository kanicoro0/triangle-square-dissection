import PolygonDissection.TargetSideSupport
import PolygonDissection.TargetSimpleSquare

namespace PolygonDissection.ExteriorPortWords.SquareSide
open scoped Classical
open ProblemStatement TargetSideSupport
noncomputable section

/-- Oriented counterclockwise sides in the physical frame of the unit square. -/
def runs (j : Fin 4) (p q : Plane) : Prop :=
  ![p.2=0 ∧ q.2=0 ∧ p.1<q.1, p.1=1 ∧ q.1=1 ∧ p.2<q.2,
    p.2=1 ∧ q.2=1 ∧ q.1<p.1, p.1=0 ∧ q.1=0 ∧ q.2<p.2] j

theorem of_reverse {p q : Plane} (h : CWStep q p) : ∃ j, runs j p q := by
  rcases h with h|h|h|h
  · exact ⟨3,h.2.1,h.1,h.2.2⟩
  · exact ⟨1,h.2.1,h.1,h.2.2⟩
  · exact ⟨0,h.2.1,h.1,h.2.2⟩
  · exact ⟨2,h.2.1,h.1,h.2.2⟩

/-- A side leaving a physical corner identifies that corner uniquely,
even when several owners meet there. The terminal point need not be
a retained vertex. -/
theorem start_corner {j : Fin 4} {p q : Plane} (run : runs j p q)
    (endMem : q∈square 1) (corner : SquareCorner p) :
    p=TargetSimpleSquare.corners j := by
  obtain ⟨x,y⟩ := p
  obtain ⟨_,_,_,_⟩ := endMem
  rcases corner with ⟨hx,hy⟩
  fin_cases j <;> simp [runs] at run <;> apply Prod.ext <;>
    norm_num [TargetSimpleSquare.corners] <;> rcases hx with h|h <;> rcases hy with u|u <;>
    simp_all <;> linarith

theorem end_corner {j : Fin 4} {p q : Plane} (run : runs j p q)
    (startMem : p∈square 1) (corner : SquareCorner q) :
    q=TargetSimpleSquare.corners (j+1) := by
  obtain ⟨x,y⟩ := q
  obtain ⟨_,_,_,_⟩ := startMem
  rcases corner with ⟨hx,hy⟩
  fin_cases j <;> simp [runs] at run <;> apply Prod.ext <;>
    norm_num [TargetSimpleSquare.corners,Fin.reduceAdd] <;> rcases hx with h|h <;> rcases hy with u|u <;>
    simp_all <;> linarith

theorem local_order {i j : Fin 4} {p q r : Plane} (a : runs i p q) (b : runs j q r)
    (left : p∈square 1) (right : r∈square 1) :
    j=if SquareCorner q then i+1 else i := by
  classical
  split_ifs with corner
  · have eq := (start_corner b right corner).symm.trans (end_corner a left corner)
    have inj : Function.Injective TargetSimpleSquare.corners := by
      intro u v h
      have hx := congrArg Prod.fst h
      have hy := congrArg Prod.snd h
      fin_cases u <;> fin_cases v <;> norm_num [TargetSimpleSquare.corners] at hx hy ⊢
    exact inj eq
  · fin_cases i <;> fin_cases j <;> first | rfl | (
      simp [runs] at a b
      exfalso
      apply corner
      unfold SquareCorner
      rcases a with ⟨_,ha,_⟩
      rcases b with ⟨hb,_,_⟩
      first | tauto | exfalso; linarith)

end
end PolygonDissection.ExteriorPortWords.SquareSide
#print axioms PolygonDissection.ExteriorPortWords.SquareSide.local_order
