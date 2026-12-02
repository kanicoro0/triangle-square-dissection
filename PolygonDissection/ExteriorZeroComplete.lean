import PolygonDissection.ExteriorZeroRegistry
import PolygonDissection.ExteriorZeroIndex

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafSingleFlatLine LeafRigidOrientation ExteriorBlockPhase ExteriorChordWinding
noncomputable section
set_option maxRecDepth 100000
set_option maxHeartbeats 0

private def extra : List Nat := [76,156,179,222,223]
private theorem all_profiles : (List.range (recorded 0).length).all (fun i =>
    (keysOf Registry.zeroChecked).contains (i,0) || extra.contains i)=true := by decide +kernel
private theorem uncolored : extra.all (fun i => !((recorded 0)[i]?.any (fun p => colorable false squareWords[p.2.1]!)))=true := by decide +kernel

/-- No ordered real placement can have zero passes on both disks.
The owner coloring is read at precisely the index of the selected diagram. -/
theorem no_zero_pass {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
    (t : Raw (withExterior (triangle unitAreaSide) P))
    (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (zt : Nat.card (Pass t triangleCorners)=0) (zs : Nat.card (Pass s squareCorners)=0)
    (mirror : Bool) (order : (∀ i, decide (orientation (f i)≠1)=mirror) ∨ Mixed f mirror) : False := by
  obtain ⟨key,m,idx,color,D,weights,rows⟩ := zero_diagram_colored f t s hp ct cs dt ds zt zs
  have bound : key<(recorded 0).length := by
    by_contra! bad; simp [lookup,List.getElem?_eq_none_iff.mpr bad] at idx
  have keyOk : (key,0)∈keysOf Registry.zeroChecked := by
    rcases Bool.or_eq_true_iff.mp (List.all_eq_true.mp all_profiles key (List.mem_range.mpr bound)) with yes|miss
    · exact List.contains_iff_mem.mp yes
    · have no := List.all_eq_true.mp uncolored key (List.contains_iff_mem.mp miss)
      rw [color] at no
      contradiction
  have finite := fun b (h : b∈bansFor m) => lookup_excluded keyOk idx h
  obtain ⟨⟨r,same⟩⟩ := D.read_table f t s hp ct cs dt ds 0 key 0 (by decide) idx weights rows mirror order
    (finite _ (by simp [bansFor]))
  subst m
  exact matched_area_false f t s hp ct cs dt ds finite r.cover r.pairing r.lengths r.sites
    r.groups r.bounds r.flip r.x r.paths r.tri r.sq r.pt r.px
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.no_zero_pass
