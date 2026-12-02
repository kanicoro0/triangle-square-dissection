import PolygonDissection.LeafRawStopsProfile

/-! Old points embed in the tagged true-corner graph of the same raw
placements. Additional actual VD vertices have neutral statistics. -/
namespace PolygonDissection.LeafRawVDProfile

open Set ProblemStatement LeafRawPlacement LeafRealPieces LeafActualAngleBridge
open LeafAngleDemand CellAngularFiber CellAngleAccounting CellKernelMarking
open scoped BigOperators
noncomputable section

variable {A : Type*} [Fintype A] {QT QS : Option A → Set Plane}
variable (t : Raw QT) (s : Raw QS)

local notation "V" => LeafActualVD.V (piecesOnly t.edges) (piecesOnly s.edges)

theorem tagged_iff (side : Bool) (p : Plane) :
    (side,p) ∈ V ↔ ∃ i : A, LeafRigidCorners.trueCorner
      ((if side then QS else QT) (some i)) p := by
  cases side
  · exact tagged_mem_iff_true (piecesOnly t.edges) (piecesOnly s.edges) t.piece_start s.piece_start false p
  · exact tagged_mem_iff_true (piecesOnly t.edges) (piecesOnly s.edges) t.piece_start s.piece_start true p

theorem point_mem_of_true {Q : Option A → Set Plane} (w : Raw Q) (p : Plane)
    [Fintype (Fiber w.data p)] (ht : ∃ i : A, LeafRigidCorners.trueCorner (Q (some i)) p) :
    p ∈ w.vertices := by
  obtain ⟨d,_⟩ := (w.sector_present p).mpr ht
  exact d.property ▸ w.start_mem_vertices d.val

abbrev Old {Q : Option A → Set Plane} (w : Raw Q) (corners : Finset Plane) :=
  {p : ↥w.vertices // keep w.data corners p.val}

variable (CT CS : Finset Plane) (cT cS : ℤ)
variable [∀ p : Plane, Fintype (Fiber t.data p)] [∀ p : Plane, Fintype (Fiber s.data p)]
variable (ht : ∀ p ∈ t.vertices,
    (∑ d ∈ trueSectors t.data p, shifted (sectorAngle t.data p d)) =
      (t.budget CT cT p : ℝ))
variable (hs : ∀ p ∈ s.vertices,
    (∑ d ∈ trueSectors s.data p, shifted (sectorAngle s.data p d)) =
      (s.budget CS cS p : ℝ))
variable (hcT : 0 < cT) (hcS : 0 < cS)

def oldVD : (Old t CT ⊕ Old s CS) ↪ ↥V where
  toFun := fun x => match x with
    | .inl p => ⟨(false,p.val.val),(tagged_iff t s false p.val.val).mpr
        ((t.old_profile CT cT hcT p.val.val p.val.property (ht _ p.val.property)).1 p.property)⟩
    | .inr p => ⟨(true,p.val.val),(tagged_iff t s true p.val.val).mpr
        ((s.old_profile CS cS hcS p.val.val p.val.property (hs _ p.val.property)).1 p.property)⟩
  inj' := by
    intro p q h
    have he := congrArg Subtype.val h
    cases p <;> cases q
    · exact congrArg Sum.inl (Subtype.ext (Subtype.ext (congrArg Prod.snd he)))
    · exact Bool.noConfusion (congrArg Prod.fst he)
    · exact Bool.noConfusion (congrArg Prod.fst he)
    · exact congrArg Sum.inr (Subtype.ext (Subtype.ext (congrArg Prod.snd he)))

include ht hs hcT hcS in
theorem outside_old_neutral (z : ↥V)
    (hz : z ∉ Set.range (oldVD t s CT CS cT cS ht hs hcT hcS)) :
    if z.val.1 then s.budget CS cS z.val.2 = 0 ∧ (trueSectors s.data z.val.2).card = 2
    else t.budget CT cT z.val.2 = 0 ∧ (trueSectors t.data z.val.2).card = 2 := by
  rcases z with ⟨⟨side,p⟩, hzv⟩
  cases side
  · have htrue := (tagged_iff t s false p).mp hzv
    have hp := point_mem_of_true t p htrue
    change t.budget CT cT p = 0 ∧ (trueSectors t.data p).card = 2
    apply (t.old_profile CT cT hcT p hp (ht _ hp)).2 htrue
    intro hk
    exact hz ⟨.inl ⟨⟨p,hp⟩,hk⟩,Subtype.ext rfl⟩
  · have htrue := (tagged_iff t s true p).mp hzv
    have hp := point_mem_of_true s p htrue
    change s.budget CS cS p = 0 ∧ (trueSectors s.data p).card = 2
    apply (s.old_profile CS cS hcS p hp (hs _ hp)).2 htrue
    intro hk
    exact hz ⟨.inr ⟨⟨p,hp⟩,hk⟩,Subtype.ext rfl⟩

end
end PolygonDissection.LeafRawVDProfile

#print axioms PolygonDissection.LeafRawVDProfile.outside_old_neutral
