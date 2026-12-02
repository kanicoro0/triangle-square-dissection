import PolygonDissection.AlignedClippingExclusion
import Mathlib.Topology.Perfect

namespace PolygonDissection.CommonApexClipping
open Set ProblemStatement CommonEdgeOwners TargetCornerOwnership LeafRawPlacement
open ActualHarmonicSupply LeafRawTargetProfile OwnerBoundaryDirections ProblemNormalization
noncomputable section

private theorem boundary_infinite {X : Set Plane} (poly : SimplePolygon X) {p : Plane}
    (atPoint : p∈frontier X) (U : Set Plane) (openU : IsOpen U) (pt : p∈U) :
    (frontier X ∩ U).Infinite := by
  obtain ⟨n,hn,v,inj,bd,_⟩ := poly.2.2
  let i : Fin n := ⟨0,by omega⟩
  have included : edge v i⊆frontier X := bd ▸ subset_iUnion _ i
  have two : (frontier X).Nontrivial := ⟨_,included (left_mem_segment ..),_,
    included (right_mem_segment ..),inj.ne (SimplePolygonLocal.next_ne_self hn i).symm⟩
  have pre := (SimplePolygonLocal.simple_boundary_preconnected X poly.2.2).preperfect_of_nontrivial two
  intro finite
  let W := U \ ((frontier X∩U) \ {p})
  have ow : IsOpen W := openU.sdiff (finite.subset diff_subset).isClosed
  have pw : p∈W := ⟨pt,fun h => h.2 rfl⟩
  obtain ⟨y,⟨hy,hb⟩,ne⟩ := preperfect_iff_nhds.mp pre p atPoint W (ow.mem_nhds pw)
  exact hy.2 ⟨⟨hb,hy.1⟩,ne⟩

variable {P : Fin 3 → Set Plane} {f : Fin 3 → RigidMotion}
variable {t : Raw (withExterior (triangle unitAreaSide) P)}
variable {s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i))}

/-- No point on the square boundary can receive the three actual triangle
apices. The grid correspondence is derived from a neighborhood in the
square frontier, even when a boundary vertex has several owners. -/
theorem no_shared_boundary_apex (h : Supply f t s) (p : Plane) (onS : p∈frontier (square 1))
    (apex : ∀ i, ∃ v : Fin 3, corner unitAreaSide v∈P i ∧ (f i).toEquiv (corner unitAreaSide v)=p) : False := by
  classical
  let T := triangle unitAreaSide
  let C (i) := (f i).toEquiv '' T
  let Q (i) := (f i).toEquiv '' P i
  have germ := actual_germs P f h.simple h.triangleCover h.squareCover p apex
  choose V openV ptV localV using fun i => (germ i).2
  let U := ⋂ i, V i
  have pt : p∈U := mem_iInter.mpr ptV
  have ou : IsOpen U := isOpen_iInter_of_finite openV
  let X := frontier (square 1) ∩ U
  have inf : X.Infinite := boundary_infinite TargetSimpleSquare.simple_unit_square onS U ou pt
  letI : Infinite X := inf.to_subtype
  have clip := actual_clipping P f h.simple h.triangleCover h.squareCover h.squareDisjoint p apex
  have tag (x : X) : ∃ j : Fin 3 × Fin 3 × Fin 4,
      x.val ∈ (f j.1).toEquiv '' triangleLine j.2.1 ∧ x.val ∈ squareLine j.2.2 := by
    have xs := TargetSimpleSquare.simple_unit_square.1.isClosed.frontier_subset x.property.1
    obtain ⟨i,qi⟩ := mem_iUnion.mp (h.squareCover.symm ▸ xs)
    have ci : x.val∈C i := ((clip i) ▸ qi).2
    have no : x.val∉interior (C i) := by
      intro hi
      have sub : V i∩interior (C i)⊆square 1 := by
        intro y hy
        exact h.squareCover ▸ mem_iUnion.mpr ⟨i,localV i ⟨hy.1,interior_subset hy.2⟩⟩
      exact x.property.1.2 (interior_maximal sub ((openV i).inter isOpen_interior)
        ⟨mem_iInter.mp x.property.2 i,hi⟩)
    let H := scaleHomeomorph (f i).toEquiv 1 one_ne_zero (fun a b => by simpa using (f i).preserves a b)
    have fr : x.val∈frontier (H '' T) := ⟨subset_closure ci,no⟩
    rw [← H.image_frontier] at fr
    obtain ⟨y,hy,img⟩ := fr
    obtain ⟨l,hl⟩ := mem_iUnion.mp (triangle_cover hy)
    obtain ⟨k,hk⟩ := mem_iUnion.mp (square_cover x.property.1)
    exact ⟨(i,l,k),⟨y,hl,img⟩,hk⟩
  choose key data using tag
  obtain ⟨x,y,ne,same⟩ := Finite.exists_ne_map_eq_of_infinite key
  have both := data y
  rw [← same] at both
  obtain ⟨⟨a,ha,ea⟩,sx⟩ := data x
  obtain ⟨⟨b,hb,eb⟩,sy⟩ := both
  have xy : x.val≠y.val := fun e => ne (Subtype.ext e)
  have ab : a≠b := fun e => xy (ea.symm.trans ((congrArg (f (key x).1).toEquiv e).trans eb))
  have src := triangle_aligned _ a ha b hb ab
  have dst := square_aligned _ x.val sx y.val sy xy
  rw [← ea,← eb] at dst
  exact clipped_impossible h _ _ _ ab src dst (clip _)

/-- Three acute triangle cones at an interior point cannot cover the four
axis rays. Combined with boundary clipping this covers every possible image. -/
theorem no_shared_apex (h : Supply f t s) (p : Plane)
    (apex : ∀ i, ∃ v : Fin 3, corner unitAreaSide v∈P i ∧ (f i).toEquiv (corner unitAreaSide v)=p) : False := by
  classical
  obtain ⟨v₀,h₀,e₀⟩ := apex 0
  have hp : p∈square 1 := h.squareCover ▸ mem_iUnion.mpr ⟨0,_,h₀,e₀⟩
  by_cases inner : p∈interior (square 1)
  swap
  · exact no_shared_boundary_apex h p ⟨subset_closure hp,inner⟩ apex
  rw [TargetSimpleSquare.square_eq_prod,interior_prod_eq,interior_Icc] at inner
  obtain ⟨⟨xl,xr⟩,yl,yr⟩ := inner
  let ray : Fin 4 → Plane := ![(0,p.2),(1,p.2),(p.1,0),(p.1,1)]
  have mem (u) : ray u ∈ square 1 := by
    fin_cases u <;> simp [ray, square, xl.le,xr.le,yl.le,yr.le]
  have away (u) : ray u ≠ p := by
    fin_cases u <;> intro eq
    all_goals first
      | exact (ne_of_lt xl) (congrArg Prod.fst eq)
      | exact (ne_of_gt xr) (congrArg Prod.fst eq)
      | exact (ne_of_lt yl) (congrArg Prod.snd eq)
      | exact (ne_of_gt yr) (congrArg Prod.snd eq)
  have obtuse (u v : Fin 4) (ne : u≠v) :
      TargetAcuteCone.dot (TargetAcuteCone.diff (ray u) p) (TargetAcuteCone.diff (ray v) p) ≤ 0 := by
    fin_cases u <;> fin_cases v <;> simp_all [ray,TargetAcuteCone.dot,TargetAcuteCone.diff]
    all_goals nlinarith [mul_nonneg xl.le (sub_nonneg.mpr xr.le),
      mul_nonneg yl.le (sub_nonneg.mpr yr.le)]
  choose owner hit using fun u => mem_iUnion.mp (h.squareCover.symm ▸ mem u)
  obtain ⟨u,v,ne,eq⟩ := Fintype.exists_ne_map_eq_of_card_lt owner (by decide)
  obtain ⟨a,ha,ea⟩ := hit u
  have hv := hit v
  rw [← eq] at hv
  obtain ⟨b,hb,eb⟩ := hv
  obtain ⟨j,_,ej⟩ := apex (owner u)
  have fits : P (owner u)⊆triangle unitAreaSide := h.triangleCover ▸ subset_iUnion P _
  have acute := TargetAcuteCone.triangle_corner_acute unitAreaSide unit_side_pos j a b
    (fits ha) (fits hb) (fun e => away u (ea.symm.trans ((congrArg _ e).trans ej)))
    (fun e => away v (eb.symm.trans ((congrArg _ e).trans ej)))
  rw [← TargetAcuteCone.rigid_dot (f (owner u)), ea,eb,ej] at acute
  exact (not_lt_of_ge (obtuse u v ne)) acute

end
end PolygonDissection.CommonApexClipping
#print axioms PolygonDissection.CommonApexClipping.no_shared_boundary_apex

#print axioms PolygonDissection.CommonApexClipping.no_shared_apex
