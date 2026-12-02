import PolygonDissection.ExteriorJoinedRows

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafActualVD LeafRealPieces LeafActualPairing LeafGeometricPairing LeafPairTransport
noncomputable section

def JoinCut.ends : JoinCut → Fin 4 → Fin 4 × Fin 4
  | .shared => ![(0,3),(1,0),(2,1),(3,2)]
  | .first => ![(0,2),(2,3),(1,0),(3,1)]
  | .second => ![(0,1),(1,3),(2,0),(3,2)]

theorem four_size (kind g a b c d) : (fourEdges kind g a b c d).length=4 := by cases kind <;> rfl

private theorem four_read (kind g a b c d) (i : Fin 4) :
    let e := (fourEdges kind g a b c d)[i.val]!
    let num : Fin 4 → Nat := ![a,b,c,d]
    (e.start,e.finish)=(num (kind.ends i).1,num (kind.ends i).2) := by
  cases kind <;> fin_cases i <;> rfl

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "L" => LeafPairTransport.Leaf (I T S)

/-- The index convention of the executable addRun is checked at all
four positions for each ordered joined carrier. -/
def LeafList.four (p : Nat → V) (n g : Nat) (kind : JoinCut)
    (ks : Fin 4 → Nat) (z : Fin 4 → V) (arms : Fin 4 → L)
    (bound : ∀ i, ks i<n) (read : ∀ i, p (ks i)=z i)
    (ends : ∀ j, (vertex T S ((arms j).val,false),vertex T S ((arms j).val,true))=
      (z (kind.ends j).1,z (kind.ends j).2)) :
    LeafList f t s p n (fourEdges kind g (ks 0) (ks 1) (ks 2) (ks 3)) (Fin 4) arms := by
  let es := fourEdges kind g (ks 0) (ks 1) (ks 2) (ks 3)
  let e := finCongr (four_size kind g (ks 0) (ks 1) (ks 2) (ks 3))
  have num : (![ks 0,ks 1,ks 2,ks 3] : Fin 4 → Nat)=ks := by funext i; fin_cases i <;> rfl
  have atIndex (i : Fin es.length) : ((es.get i).start,(es.get i).finish)=(ks (kind.ends (e i)).1,ks (kind.ends (e i)).2) := by
    have h := four_read kind g (ks 0) (ks 1) (ks 2) (ks 3) (e i)
    change ((es[i.val]!).start,(es[i.val]!).finish)=(_,_ ) at h
    rw [getElem!_pos es i.val i.isLt] at h
    simpa only [num] using h
  have start (i : Fin es.length) : (es.get i).start=ks (kind.ends (e i)).1 := congrArg Prod.fst (atIndex i)
  have finish (i : Fin es.length) : (es.get i).finish=ks (kind.ends (e i)).2 := congrArg Prod.snd (atIndex i)
  refine ⟨e,?_,?_⟩
  · intro i b; cases b
    · rw [if_neg (by decide : ¬ false=true),start i]; apply bound
    · rw [if_pos rfl,finish i]; apply bound
  · intro i b; cases b
    · rw [if_neg (by decide : ¬ false=true),start i]
      exact (read _).trans (congrArg Prod.fst (ends (e i))).symm
    · rw [if_pos rfl,finish i]
      exact (read _).trans (congrArg Prod.snd (ends (e i))).symm
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.LeafList.four
