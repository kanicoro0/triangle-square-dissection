import PolygonDissection.ExteriorZeroDiagram

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafSingleFlatLine LeafRigidOrientation ExteriorBlockPhase ExteriorChordWinding
noncomputable section

/-- Only the still independent finite universal exclusion on the zero
slice is needed: there is no geometric or phase oracle in this theorem. -/
theorem zero_pass_false {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
    (t : Raw (withExterior (triangle unitAreaSide) P))
    (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (zt : Nat.card (Pass t triangleCorners)=0) (zs : Nat.card (Pass s squareCorners)=0)
    (mirror : Bool) (order : (∀ i, decide (orientation (f i)≠1)=mirror) ∨ Mixed f mirror)
    (finite : ∀ i m, lookup 0 i 0=some m → ∀ b∈bansFor m, ¬Candidate m b) : False := by
  obtain ⟨key,m,idx,D,weights,rows⟩ := zero_diagram_rows f t s hp ct cs dt ds zt zs
  obtain ⟨⟨r,model⟩⟩ := D.read_table f t s hp ct cs dt ds 0 key 0 (by decide) idx weights rows mirror order
    (finite key m idx _ (by simp [bansFor]))
  subst m
  exact matched_area_false f t s hp ct cs dt ds (finite key _ idx)
    r.cover r.pairing r.lengths r.sites r.groups r.bounds r.flip r.x r.paths r.tri r.sq r.pt r.px

end
end PolygonDissection.ExteriorPortWords.Search
