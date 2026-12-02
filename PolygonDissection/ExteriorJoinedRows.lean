import PolygonDissection.ExteriorSingleRows

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement LeafLengthAdditivity ExteriorChordWinding ExteriorZeroLeaves
noncomputable section

inductive JoinCut where
  | shared | first | second
  deriving DecidableEq

def JoinCut.mask : JoinCut → Nat
  | .shared => 3
  | .first => 1
  | .second => 2

def fourEdges (kind : JoinCut) (g a b c d : Nat) : List ExteriorPortWords.Leaf :=
  let pos (x y : Nat) : ExteriorPortWords.Leaf := ⟨x,y,g,g+5,false⟩
  let neg (x y : Nat) : ExteriorPortWords.Leaf := ⟨x,y,g,g+5,true⟩
  match kind with
  | .shared => [pos a d,neg b a,neg c b,neg d c]
  | .first => [pos a c,pos c d,neg b a,neg d b]
  | .second => [pos a b,pos b d,neg c a,neg d c]

private def cuts2 (mask : Nat) (forward : Bool) :=
  0 :: (((List.range 2).filter fun k => forward != mask.testBit k).map (·+1)) ++ [3]

private def portion (g : Nat) (sites : List Nat) (forward : Bool) (cuts : List Nat) :=
  (cuts.zip cuts.tail).map fun (lo,hi) =>
    Leaf.mk sites[(if forward then lo else hi)]! sites[(if forward then hi else lo)]! g (g+5) (!forward)

private theorem spell (kind : JoinCut) (g a b c d : Nat) :
    portion g [a,b,c,d] true (cuts2 kind.mask true) ++
      (portion g [a,b,c,d] false (cuts2 kind.mask false) ++ [])=fourEdges kind g a b c d := by
  cases kind
  · rw [show cuts2 JoinCut.shared.mask true=[0,3] by decide +kernel,
      show cuts2 JoinCut.shared.mask false=[0,1,2,3] by decide +kernel]; rfl
  · rw [show cuts2 JoinCut.first.mask true=[0,2,3] by decide +kernel,
      show cuts2 JoinCut.first.mask false=[0,1,3] by decide +kernel]; rfl
  · rw [show cuts2 JoinCut.second.mask true=[0,1,3] by decide +kernel,
      show cuts2 JoinCut.second.mask false=[0,2,3] by decide +kernel]; rfl

theorem joined_add (m : Model) (i j : Nat) (l r : Option Nat) (kind : JoinCut)
    (ne : (addEndpoint m.vertices m.vertices[i]!.disk l).2 ≠
      (addEndpoint (addEndpoint m.vertices m.vertices[i]!.disk l).1 m.vertices[i]!.disk r).2) :
    let x := addEndpoint m.vertices m.vertices[i]!.disk l
    let y := addEndpoint x.1 m.vertices[i]!.disk r
    addRun m [i,j] l r kind.mask=some ⟨y.1,m.leaves++fourEdges kind m.groups x.2 i j y.2,m.groups+1⟩ := by
  let x := addEndpoint m.vertices m.vertices[i]!.disk l
  let y := addEndpoint x.1 m.vertices[i]!.disk r
  let half := portion m.groups [x.2,i,j,y.2]
  change (if x.2=y.2 then none else some (Model.mk y.1 (m.leaves++
    (half true (cuts2 kind.mask true) ++ (half false (cuts2 kind.mask false) ++ []))) (m.groups+1)))=_
  rw [if_neg ne,spell]

/-- Every directed edge on the ordered carrier differs from its first
positive edge by a rational half turn. The angular origin is arbitrary. -/
private theorem on_line {t : Fin 4 → Plane} {k : Fin 4 → ℝ} (ne : t 0≠t 1) (inj : Function.Injective k)
    (x : ∀ i, (t i).1-(t 0).1=k i*((t 1).1-(t 0).1))
    (y : ∀ i, (t i).2-(t 0).2=k i*((t 1).2-(t 0).2)) {i j : Fin 4} (fresh : i≠j) :
    RationalApart (chordArg (t i) (t j)) (chordArg (t 0) (t 1)) :=
  parallel_phase ne (k j-k i) (sub_ne_zero.mpr (fun eq => fresh (inj eq).symm))
    (by linarith only [x i,x j]) (by linarith only [y i,y j])

theorem joined_rows {p : Locations} {g a b c d : Nat} {side : Bool} {u v w z : Plane} (kind : JoinCut)
    (pa : p a=(side,u)) (pb : p b=(side,v)) (pc : p c=(side,w)) (pd : p d=(side,z))
    (first : Forward u v w) (second : Forward v w z) (ne : u≠v) :
    InnerFacts g p (fourEdges kind g a b c d) := by
  have lab := first.lengths
  have lbc := second.lengths
  have ends := four_lengths first second ne
  obtain ⟨k,pk,kx,ky⟩ := first
  obtain ⟨j,pj,jx,jy⟩ := second
  let q : Fin 4 → Plane := ![u,v,w,z]
  let t : Fin 4 → ℝ := ![0,1,1+k,1+k+j*k]
  have jt : 0<j*k := mul_pos pj pk
  have inj : Function.Injective t := by
    intro i h eq; fin_cases i <;> fin_cases h <;> first | rfl | (simp [t,pk.ne',pj.ne'] at eq <;> linarith)
  have xx (i : Fin 4) : (q i).1-(q 0).1=t i*((q 1).1-(q 0).1) := by
    fin_cases i <;> simp [q,t] <;> first | linarith | (rw [kx] at jx; nlinarith only [kx,jx])
  have yy (i : Fin 4) : (q i).2-(q 0).2=t i*((q 1).2-(q 0).2) := by
    fin_cases i <;> simp [q,t] <;> first | linarith | (rw [ky] at jy; nlinarith only [ky,jy])
  have par (i j : Fin 4) (h : i≠j) := on_line (t:=q) ne inj xx yy h
  have select (e) (h : e∈fourEdges kind g a b c d) :
      e.group=g ∧ e.row=g+5 ∧ (p e.start).1=side ∧ RationalApart (edgeAngle p e) (chordArg u v) := by
    cases kind <;> simp only [fourEdges,List.mem_cons,List.not_mem_nil,or_false] at h <;>
      rcases h with rfl|rfl|rfl|rfl <;> simp only [edgeAngle,pa,pb,pc,pd,true_and]
    all_goals first
      | exact par 0 3 (by decide)
      | exact par 1 0 (by decide)
      | exact par 2 1 (by decide)
      | exact par 3 2 (by decide)
      | exact par 0 2 (by decide)
      | exact par 2 3 (by decide)
      | exact par 3 1 (by decide)
      | exact par 0 1 (by decide)
      | exact par 1 3 (by decide)
      | exact par 2 0 (by decide)
  refine ⟨fun e h => ⟨(select e h).1,(select e h).2.1⟩,?_,
    fun e h z j => (select e h).2.2.1.trans (select z j).2.2.1.symm,
    fun e h z j => (select e h).2.2.2.trans (select z j).2.2.2.symm⟩
  intro r
  by_cases hit : r=g+5
  · cases kind <;> simp [fourEdges,edgeTerm,edgeLength,pa,pb,pc,pd,inc,hit,
      length_symm v u,length_symm w v,length_symm z w,length_symm z v,length_symm w u] <;> linarith [ends.2.1,ends.2.2]
  · cases kind <;> simp [fourEdges,edgeTerm,inc,hit]
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.joined_rows
