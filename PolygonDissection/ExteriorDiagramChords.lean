import PolygonDissection.ExteriorSimpleChords
import PolygonDissection.ExteriorBoundaryDiagram

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile LeafActualCongruence
open LeafActualVD LeafRealPieces LeafActualPairing LeafGeometricPairing LeafPairTransport
open ExteriorChordWinding ExteriorZeroLeaves
noncomputable section
set_option maxHeartbeats 900000

def sameChord (a b : ExteriorPortWords.Leaf) :=
  (a.start==b.start && a.finish==b.finish) || (a.start==b.finish && a.finish==b.start)

def distinctChords (m : Model) := (List.range m.leaves.length).all fun j =>
  (List.range j).all fun i => !sameChord m.leaves[i]! m.leaves[j]!

private theorem map_ends {X Y : Type*} (f : X → Y) {a b c d : X} (h : sameEnds a b c d) :
    sameEnds (f a) (f b) (f c) (f d) := by
  rcases h with ⟨rfl,rfl⟩|⟨rfl,rfl⟩
  · exact Or.inl ⟨rfl,rfl⟩
  · exact Or.inr ⟨rfl,rfl⟩

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "L" => LeafPairTransport.Leaf (I T S)

private theorem unique_actual
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (x y : L) (h : sameEnds (vertex T S (x.val,false)) (vertex T S (x.val,true))
      (vertex T S (y.val,false)) (vertex T S (y.val,true))) : x=y := by
  obtain ⟨a,rfl⟩ := (actualLeafUnion f t s).surjective x
  obtain ⟨b,rfl⟩ := (actualLeafUnion f t s).surjective y
  have pts := map_ends (fun z : LeafActualVD.V T S => z.val.2) h
  have tags := map_ends (fun z : LeafActualVD.V T S => z.val.1) h
  apply congrArg (actualLeafUnion f t s)
  cases a with
  | inl a =>
    cases b with
    | inl b => exact congrArg Sum.inl (free_chord_unique t (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hp ct dt a b pts)
    | inr b => change sameEnds false false true true at tags; rcases tags with h|h <;> exact Bool.noConfusion h.1
  | inr a =>
    cases b with
    | inl b => change sameEnds true true false false at tags; rcases tags with h|h <;> exact Bool.noConfusion h.1
    | inr b =>
      have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) :=
        ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero
          (fun x y => by simpa using (f i).preserves x y) (hp i)
      exact congrArg Sum.inr (free_chord_unique s TargetSimpleSquare.simple_unit_square hq cs ds a b pts)

/-- A duplicate pair of unordered numeric sites rules out the diagram on
this model. Both marked sites live on the actual tagged vertex space. -/
theorem EndpointDiagram.distinct_chords {m : Model} (D : EndpointDiagram f t s m)
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j)))) :
    distinctChords m=true := by
  apply List.all_eq_true.mpr
  intro j hj; apply List.all_eq_true.mpr; intro i hi
  have less := List.mem_range.mp hi
  let v : Fin m.leaves.length := ⟨j,List.mem_range.mp hj⟩
  let u : Fin m.leaves.length := ⟨i,less.trans v.isLt⟩
  simp only [Bool.not_eq_true']
  apply Bool.eq_false_iff.mpr
  intro same
  have numeric : sameEnds (endpointIndex m i false) (endpointIndex m i true) (endpointIndex m j false) (endpointIndex m j true) := by
    simpa only [sameChord,Bool.or_eq_true,Bool.and_eq_true,beq_iff_eq,endpointIndex,Bool.false_eq_true,if_false,if_true,sameEnds] using same
  have placed := map_ends D.point numeric
  change sameEnds (D.point (endpointIndex m u false)) (D.point (endpointIndex m u true))
    (D.point (endpointIndex m v false)) (D.point (endpointIndex m v true)) at placed
  rw [D.reads,D.reads,D.reads,D.reads] at placed
  exact (Nat.ne_of_lt less) (congrArg Fin.val (D.leaf.injective (unique_actual f t s hp ct cs dt ds _ _ placed)))
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.EndpointDiagram.distinct_chords
