import PolygonDissection.ExteriorLeafRead
import PolygonDissection.ExteriorCommonSign
import PolygonDissection.ActualTraceBound

namespace PolygonDissection.ExteriorChordWinding
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRealPieces LeafRawTargetProfile
open LeafActualVD LeafPairTransport LeafSlotPairing LeafActualPairing LeafGeometricPairing
open LeafRigidOrientation LeafActualCongruence LeafTrueEdges ExteriorBlockPhase
open scoped Classical
noncomputable section
variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "L" => Leaf (I T S)
local notation "Cₛ" => Cs T S f (fun _ => rfl)
local notation "Iₛ" => Is T S

/-- The same involution, endpoint reversal and lengths serve every
handedness test, including actual integer winding in the mixed chart. -/
theorem geometric_pairs
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j)))) :
    ∃ (mate : L → L) (rev : L → Bool), Function.Involutive mate ∧
      (∀ a, mate a ≠ a) ∧ (∀ a, rev (mate a)=rev a) ∧
      (∀ a, sqDist (p T S (mate a).val) (q T S (mate a).val)=sqDist (p T S a.val) (q T S a.val)) ∧
      (∀ a b, Reach Cₛ Iₛ (a.val,b) ((mate a).val,b ^^ rev a)) ∧
      (∀ mirror, (∀ i, decide (orientation (f i) ≠ 1)=mirror) →
        ∀ a, placement a.val=placement (mate a).val → rev a=true) ∧
      (∀ mirror, Mixed f mirror → ∀ (a : L) (u v : ℝ),
        placed T S (charts f mirror) (a.val,false)=phase u →
        placed T S (charts f mirror) ((mate a).val,false)=phase v →
        ∃ (neg : Bool) (n k : ℤ),
          (placement a.val=placement (mate a).val → neg= !rev a) ∧
          v+(if rev a then 1 else 0)=Signed neg u+(n:ℝ)*(charts f mirror).delta+2*(k:ℝ)) := by
  classical
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) := by
    apply ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero _ (hp i)
    intro a b; rw [one_mul]; exact (f i).preserves a b
  obtain ⟨vt,ht⟩ := ActualTraceBound.outside t (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨vs,hs⟩ := ActualTraceBound.outside s TargetSimpleSquare.simple_unit_square hq cs ds
  obtain ⟨tc,tr,_,_⟩ := withExterior_data _ _ (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt
  obtain ⟨sc,sr,_,_⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  letI : Fintype (RealEdges t.edges Option.some) := Fintype.ofFinite _
  letI : Fintype (RealEdges s.edges Option.some) := Fintype.ofFinite _
  have hI := overlap_involutive (p T S) (q T S) placement
    (combined_opposite_unique T S vt vs (fun i => (hp i).1.isClosed) (fun i => (hq i).1.isClosed) ht hs)
  have inv : Function.Involutive Iₛ := lift_involutive _ _ hI (exactReverse_invariant _ hI)
  obtain ⟨mate,rev,free,back,sym,lengths,path⟩ := actual_leaf_pairing T S vt vs
    (fun i => (hp i).1.isClosed) (fun i => (hq i).1.isClosed) ht hs f (fun _ => rfl)
  have sign := actual_reverse t s f (fun _ => rfl) tc tr sc sr
  have reach (a : L) : Reach Cₛ Iₛ (a.val,false) ((mate a).val,rev a) := by simpa using path a false
  refine ⟨mate,rev,back,free,sym,lengths,path,?_,?_⟩
  · intro mirror same a disk
    exact common_reverses T S f _ mirror (fun x => (sign x).trans (same _)) inv _
      (fun e => free a (Subtype.ext e)) disk (reach a)
  · intro mirror mixed a u v src dst
    have dest := slot_end T S (charts f mirror) (mate a).val (rev a)
    rw [dst] at dest
    have add (b : ℝ) : phase v+phase b=phase (v+b) := by simp [phase,add_mul,Real.Angle.coe_add]
    obtain ⟨n,k,eq⟩ := reach_winding T S f _ mirror mixed sign inv
      ((exactLift_fixed _ _).mpr a.property) ((exactLift_fixed _ _).mpr (mate a).property)
      (fun h => free a (Subtype.ext (congrArg Prod.fst h))) (reach a) src (dest.trans (add _))
    refine ⟨_,n,k,?_,eq⟩
    intro disk
    simp only [slotKey,disk]
    cases placement (mate a).val <;> cases rev a <;> cases mirror <;> rfl

end
end PolygonDissection.ExteriorChordWinding
#print axioms PolygonDissection.ExteriorChordWinding.geometric_pairs
