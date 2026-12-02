import PolygonDissection.ExteriorMatchedArea
import PolygonDissection.ProblemNormalizationClosure
import PolygonDissection.ProblemArea

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile ExteriorBlockPhase
noncomputable section

/-- One indexed finite witness together with the chord and pass readouts
of the same two real placements. Owner numbering may be chosen before
constructing the witness, in particular when the two signs differ. -/
structure Readout {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
    (t : Raw (withExterior (triangle unitAreaSide) P))
    (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i))) where
  flats : Nat
  budget : flats ≤ 2
  profile : Nat
  layout : Nat
  m : Model
  index : lookup flats profile layout = some m
  bs : List Block
  ps : List Pick
  cover : Cover m m.vertices.size (fullMask m.vertices.size) [] bs
  pairing : Pairing m bs (.cut 0) m.leaves.length (List.range m.leaves.length) [] ps
  lengths : Metric m ps
  sites : SiteLaw m bs ps
  groups : 0 < m.groups
  bounds : ∀ p ∈ ps, m.leaves[p.first]!.group < m.groups ∧ m.leaves[p.second]!.group < m.groups
  flip : Bool
  x : Nat → ℝ
  paths : PathRead m ps x (charts f flip).delta
  tri : ∃ (g : Fin m.groups) (q : ℚ), x g.val=(charts f flip).tri+q
  sq : ∃ (g : Fin m.groups) (q : ℚ), x g.val=(charts f flip).sq+q
  pt : passRead t triangleCorners false (charts f flip) (fun g : Fin m.groups => x g.val)
  px : passRead s squareCorners true (charts f flip) (fun g : Fin m.groups => x g.val)

/-- Needed only for a hypothetical normalized dissection. The two raw
presentations permit a simultaneous renumbering of the three owners. -/
def RealSupply : Prop :=
  AtMostThree SimplePolygon (triangle unitAreaSide) (square 1) →
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion)
      (t : Raw (withExterior (triangle unitAreaSide) P))
      (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i))),
      (∀ i, SimplePolygon (P i)) ∧ (⋃ i,P i)=triangle unitAreaSide ∧
      (⋃ i,(f i).toEquiv '' P i)=square 1 ∧
      Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))) ∧
      Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))) ∧
      Nonempty (Readout f t s)

def FiniteSupply : Prop :=
  ∀ f i k m, f ≤ 2 → lookup f i k=some m → ∀ b ∈ bansFor m, ¬Candidate m b

/-- Conditional closure at the actual problem definitions. Both arguments
are proof obligations. No decision about a real polygon is performed here. -/
theorem original_of_supplies (geo : RealSupply) (finite : FiniteSupply) :
    simpleGoal ∧ generalSimpleGoal ∧ ProblemArea.measureGeneralGoal SimplePolygon := by
  have norm : simpleGoal := by
    intro h
    obtain ⟨_,f,t,s,hp,ct,cs,dt,ds,⟨r⟩⟩ := geo h
    exact matched_area_false f t s hp ct cs dt ds
      (finite _ _ _ _ r.budget r.index) r.cover r.pairing r.lengths r.sites
      r.groups r.bounds r.flip r.x r.paths r.tri r.sq r.pt r.px
  have gen := ProblemNormalization.general_of_simple norm
  exact ⟨norm,gen,(ProblemArea.generalGoal_iff_measureGeneralGoal _).mp gen⟩

end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.original_of_supplies
