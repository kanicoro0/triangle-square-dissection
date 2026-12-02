import PolygonDissection.ExteriorPathPhases
import PolygonDissection.ExteriorMixedCharts

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile ExteriorBlockPhase
noncomputable section

/-- End-to-end consumer of a *single* real readout and the finite exclusion.
The readout still has to be constructed from the normalized polygons. -/
theorem matched_area_false {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
    (t : Raw (withExterior (triangle unitAreaSide) P))
    (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    {m : Model} {bs ps} (reject : ∀ b ∈ bansFor m, ¬ Candidate m b)
    (co : Cover m m.vertices.size (fullMask m.vertices.size) [] bs)
    (pa : Pairing m bs (.cut 0) m.leaves.length (List.range m.leaves.length) [] ps)
    (lengths : Metric m ps) (sites : SiteLaw m bs ps)
    (hg : 0 < m.groups)
    (bounds : ∀ p ∈ ps, m.leaves[p.first]!.group < m.groups ∧ m.leaves[p.second]!.group < m.groups)
    (flip : Bool) (x : Nat → ℝ) (paths : PathRead m ps x (charts f flip).delta)
    (tri : ∃ (g : Fin m.groups) (q : ℚ), x g.val=(charts f flip).tri+q)
    (sq : ∃ (g : Fin m.groups) (q : ℚ), x g.val=(charts f flip).sq+q)
    (pt : passRead t triangleCorners false (charts f flip) (fun g : Fin m.groups => x g.val))
    (px : passRead s squareCorners true (charts f flip) (fun g : Fin m.groups => x g.val)) :
    False := by
  obtain ⟨row,half,anchor,connected⟩ :=
    path_phases paths hg bounds (matching_exits reject co pa lengths sites)
  exact chart_exit f t s hp ct cs dt ds flip (fun g : Fin m.groups => x g.val) _
    row half anchor connected tri sq pt px

end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.matched_area_false
