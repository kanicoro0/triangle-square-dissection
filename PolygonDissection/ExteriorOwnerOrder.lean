import PolygonDissection.ExteriorGeometricPair
import PolygonDissection.ExteriorClosure

namespace PolygonDissection.ExteriorChordWinding
open Set ProblemStatement CommonEdgeOwners TargetCornerOwnership LeafRawPlacement LeafRawTargetProfile
open LeafRigidOrientation ExteriorPortWords ExteriorPortWords.Search

private theorem order_bits : ∀ d : Fin 3 → Bool, ∃ k : Fin 3, ∃ b : Bool,
    (∀ i, d ((Equiv.swap k 2) i)=b) ∨
    (∀ i, d ((Equiv.swap k 2) i)=(b ^^ decide (i=2))) := by decide

/-- Relabel both placements and their isometries *before* choosing either
raw edge system. This permits every subsequent provider to use the same
indices, with no transport of an independently selected vertex partition. -/
theorem ordered_placements (h : AtMostThree SimplePolygon (triangle unitAreaSide) (square 1)) :
    ∃ (P : Fin 3 → Set Plane) (f : Fin 3 → RigidMotion)
      (_ : Raw (withExterior (triangle unitAreaSide) P))
      (_ : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i))),
      (∀ i, SimplePolygon (P i)) ∧ (⋃ i,P i)=triangle unitAreaSide ∧
      (⋃ i,(f i).toEquiv '' P i)=square 1 ∧
      Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))) ∧
      Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i))
        (interior ((f j).toEquiv '' P j))) ∧
      ∃ mirror, (∀ i, decide (orientation (f i) ≠ 1)=mirror) ∨ Mixed f mirror := by
  classical
  obtain ⟨n,hn,P,f,hp,ht,hs,hdt,hds⟩ := h
  obtain rfl := (corner_owners hn P f ht hs).1
  obtain ⟨k,b,order⟩ := order_bits (fun i => decide (orientation (f i) ≠ 1))
  let e := Equiv.swap k 2
  let U (i : Fin 3) := P (e i)
  let g (i : Fin 3) := f (e i)
  let V (i : Fin 3) := (g i).toEquiv '' U i
  have hu (i) : SimplePolygon (U i) := hp _
  have hv (i) : SimplePolygon (V i) := ProblemNormalization.simplePolygon_image
    (g i).toEquiv 1 one_ne_zero (fun x y => by simpa using (g i).preserves x y) (hu i)
  have ct : (⋃ i,U i)=triangle unitAreaSide := (e.surjective.iUnion_comp P).trans ht
  have cs : (⋃ i,V i)=square 1 := (e.surjective.iUnion_comp (fun i => (f i).toEquiv '' P i)).trans hs
  have dt := hdt.comp_of_injective e.injective
  have ds := hds.comp_of_injective e.injective
  obtain ⟨t⟩ := exists_raw _ U (TargetSimpleTriangle.simple_triangle _ unit_side_pos) hu ct dt
  obtain ⟨s⟩ := exists_raw _ V TargetSimpleSquare.simple_unit_square hv cs ds
  exact ⟨U,g,t,s,hu,ct,cs,dt,ds,b,order⟩

/-- The finite anchor already contradicts the common-handed case before
choosing any angles, rational offsets, or straight-run directions. -/
theorem false_of_common_anchor {X : Type*} (name : Nat → X) (disk : X → Bool)
    (rev : X → Bool) (mate : X → X)
    (same : ∀ x, disk x=disk (mate x) → rev x=true)
    {m : Model} {bs ps}
    (reject : ¬ Candidate m .anchor)
    (co : Cover m m.vertices.size (fullMask m.vertices.size) [] bs)
    (pa : Pairing m bs (.cut 0) m.leaves.length (List.range m.leaves.length) [] ps)
    (metric : Metric m ps) (sites : SiteLaw m bs ps)
    (identified : ∀ p ∈ ps, name p.second=mate (name p.first) ∧ p.reverse=rev (name p.first))
    (exterior : ∀ p ∈ ps, m.leaves[p.first]!.group<2 →
      m.leaves[p.first]!.group=m.leaves[p.second]!.group → disk (name p.first)=disk (name p.second)) :
    False := by
  have absent (p : Pick) (hp : p∈ps) : event m .anchor p=false := by
    apply Bool.eq_false_iff.mpr
    intro hit
    simp only [event,Bool.and_eq_true,decide_eq_true_eq,Bool.not_eq_true'] at hit
    obtain ⟨⟨small,group⟩,nr⟩ := hit
    obtain ⟨partner,bit⟩ := identified p hp
    have eq := exterior p hp small group
    rw [partner] at eq
    simp [bit,same _ eq] at nr
  exact reject ⟨bs,ps,co,(pairing_of_absent pa absent),metric,sites⟩

end PolygonDissection.ExteriorChordWinding
#print axioms PolygonDissection.ExteriorChordWinding.ordered_placements
#print axioms PolygonDissection.ExteriorChordWinding.false_of_common_anchor
