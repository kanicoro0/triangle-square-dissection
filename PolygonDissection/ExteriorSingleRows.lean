import PolygonDissection.ExteriorRunAssembly
import PolygonDissection.ExteriorEndpointDegree

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement LeafLengthAdditivity ExteriorChordWinding ExteriorZeroLeaves
noncomputable section

/-- The three literal edges, in the same order as the unmatched true
edges in one_run. -/
def threeEdges (g a b c : Nat) : List ExteriorPortWords.Leaf :=
  [⟨a,c,g,g+5,false⟩,⟨b,a,g,g+5,true⟩,⟨c,b,g,g+5,true⟩]

theorem single_add (m : Model) (i : Nat) (l r : Option Nat)
    (ne : (addEndpoint m.vertices m.vertices[i]!.disk l).2 ≠
      (addEndpoint (addEndpoint m.vertices m.vertices[i]!.disk l).1 m.vertices[i]!.disk r).2) :
    let x := addEndpoint m.vertices m.vertices[i]!.disk l
    let y := addEndpoint x.1 m.vertices[i]!.disk r
    addRun m [i] l r 0=some ⟨y.1,m.leaves++threeEdges m.groups x.2 i y.2,m.groups+1⟩ := by
  cases l <;> cases r <;> change (if _ then _ else _)=_ <;>
    split_ifs with eq <;> first | exact (ne eq).elim | rfl

/-- A scalar can have either sign; the shared line phase is never
assumed to be a rational multiple of π. -/
theorem single_rows {p : Locations} {g a b c : Nat} {side : Bool} {u v w : Plane}
    (pa : p a=(side,u)) (pb : p b=(side,v)) (pc : p c=(side,w))
    (fwd : Forward u v w) (ne : u≠v) : InnerFacts g p (threeEdges g a b c) := by
  have lengthEq := fwd.lengths
  obtain ⟨k,pos,x,y⟩ := fwd
  have long : RationalApart (chordArg u w) (chordArg u v) :=
    parallel_phase ne (1+k) (by positivity) (by linarith) (by linarith)
  have back : RationalApart (chordArg v u) (chordArg u v) :=
    parallel_phase ne (-1) (by norm_num) (by ring) (by ring)
  have last : RationalApart (chordArg w v) (chordArg u v) :=
    parallel_phase ne (-k) (neg_ne_zero.mpr pos.ne') (by linarith) (by linarith)
  have select (e) (h : e∈threeEdges g a b c) :
      e.group=g ∧ e.row=g+5 ∧ (p e.start).1=side ∧ RationalApart (edgeAngle p e) (chordArg u v) := by
    simp only [threeEdges,List.mem_cons,List.not_mem_nil,or_false] at h
    rcases h with rfl|rfl|rfl <;> simp only [edgeAngle,pa,pb,pc,true_and] <;> assumption
  refine ⟨fun e h => ⟨(select e h).1,(select e h).2.1⟩,?_,
    fun e h z j => (select e h).2.2.1.trans (select z j).2.2.1.symm,
    fun e h z j => (select e h).2.2.2.trans (select z j).2.2.2.symm⟩
  intro r
  by_cases hit : r=g+5
  · simp [threeEdges,edgeTerm,edgeLength,pa,pb,pc,inc,hit,length_symm v u,length_symm w v]
    linarith
  · simp [threeEdges,edgeTerm,inc,hit]
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.single_rows
