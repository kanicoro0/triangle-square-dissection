import PolygonDissection.ExteriorJoinedLayout
import PolygonDissection.ExteriorSeparatedLayout
import PolygonDissection.ExteriorSquareStars

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile LeafSingleFlatLine
open LeafRealPieces LeafActualVD LeafActualPairing LeafGeometricPairing LeafRawDemand
open CellKernelIntervals CellKernelMarking CellKernelCount CellBoundaryChain LeafProjectedArea CellBoundaryTrueReadout
open ExteriorZeroLeaves ExteriorChordWinding
noncomputable section
open scoped Classical
set_option maxHeartbeats 1200000
set_option maxRecDepth 18000
variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "K" => augmented s.data squareCorners
local notation "ex" => sqCover f s
local notation "N" => facePerm s.data K (augmentedHits s squareCorners ex) (augmented_degree_two s.data squareCorners)
local notation "Tn" => kernelTwin s.data K (augmentedHits s squareCorners ex)
local notation "TI" => Internal t triangleCorners (triCover t)
local notation "pt" => passPoint s squareCorners

/-- The shared-arm test is on actual raw occurrences. Each nonempty
intersection has exactly one of the directed witnesses needed by the
table (several witnesses are harmless). -/
theorem square_two_diagram
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (zero : Nat.card (Pass t triangleCorners)=0) (two : Nat.card (Pass s squareCorners)=2) :
    DiagramAt f t s 2 := by
  let ft := Nat.card (Pass t triangleCorners)
  let fs := Nat.card (Pass s squareCorners)
  have ft0 : ft=0 := zero
  have fs2 : fs=2 := two
  obtain ⟨i,j,mem,A,_,ordS,readS⟩ := actual_base_assembly f t s hp ct cs dt ds
  let pr : ProfileIndex := (i.val,j.val,ft,fs)
  have mem' : pr∈recorded 2 := (show ft+fs=2 by omega) ▸ mem
  let ord : Fin 2 ≃ Pass s squareCorners := (finCongr fs2.symm).trans ordS
  let p := ord 0
  let q := ord 1
  have different : p≠q := fun h => (by decide : (0:Fin 2)≠1) (ord.injective h)
  have all (g : Pass s squareCorners) : g=p ∨ g=q := by
    obtain ⟨k,rfl⟩ := ord.surjective g
    fin_cases k
    · exact Or.inl rfl
    · exact Or.inr rfl
  have empty : IsEmpty TI := no_internal t triangleCorners (triCover t) (Finite.card_eq_zero_iff.mp zero)
  obtain ⟨j₀,idx₀,loc₀⟩ := readS (finCongr fs2.symm 0)
  obtain ⟨j₁,idx₁,loc₁⟩ := readS (finCongr fs2.symm 1)
  have locP : (A.placed.name j₀).val=(true,pt p.val) := loc₀
  have locQ : (A.placed.name j₁).val=(true,pt q.val) := loc₁
  have st : (base pr).2=[j₀.val,j₁.val] := by
    change (base (i.val,j.val,ft,fs)).2=_
    rw [idx₀,idx₁,base_stops,getElem!_pos triangleWords i.val i.isLt,getElem!_pos squareWords j.val j.isLt]
    have rt : List.range ft=[] := by rw [ft0]; rfl
    have rs : List.range fs=[0,1] := by rw [fs2]; rfl
    rw [rt,rs]
    simp only [List.map_nil,List.map_cons,List.nil_append,Nat.add_zero,Nat.add_assoc] <;> rfl
  have hq (i : Fin 3) : SimplePolygon ((f i).toEquiv '' P i) :=
    ProblemNormalization.simplePolygon_image (f i).toEquiv 1 one_ne_zero
      (fun x y => by simpa using (f i).preserves x y) (hp i)
  letI (p : Plane) : Fintype (CellAngularFiber.Fiber s.data p) := Fintype.ofFinite _
  obtain ⟨cl,reg,_,dis⟩ := withExterior_data _ _ TargetSimpleSquare.simple_unit_square hq cs ds
  have attr (x : Pass s squareCorners) := (s.mem_interiorBranches _).mp (s.nonstop_in_inner _ 3 (by decide)
    cl reg dis (fun p h => square_budget s hq cs ds p h) (square_exterior_sector s)
    (fun p h => (square_corner_raw s p h).2) x.val x.property)
  have deg := fun x => (attr x).2
  have inside := fun x => (attr x).1
  by_cases meet : ∃ d, d∈arms s squareCorners ex p ∧ d∈arms s squareCorners ex q
  · obtain ⟨d,hp',hq'⟩ := meet
    rcases joined_cases s squareCorners ex TargetSimpleSquare.simple_unit_square hq cs ds deg different d hp' hq' with step|step|after|before
    · obtain ⟨R⟩ := raw_forward s squareCorners ex TargetSimpleSquare.simple_unit_square hq cs ds deg two.le inside p q all step
      exact joined_selected f t s mem' A j₀ j₁ (Or.inl st) locP locQ R empty hp ct cs dt ds
    · obtain ⟨R⟩ := raw_forward s squareCorners ex TargetSimpleSquare.simple_unit_square hq cs ds deg two.le inside q p (fun g => (all g).symm) step
      exact joined_selected f t s mem' A j₁ j₀ (Or.inr st) locQ locP R empty hp ct cs dt ds
    · obtain ⟨R⟩ := raw_opposed s squareCorners ex TargetSimpleSquare.simple_unit_square hq cs ds deg two.le inside p q all false after
      exact joined_selected f t s mem' A j₀ j₁ (Or.inl st) locP locQ R empty hp ct cs dt ds
    · obtain ⟨R⟩ := raw_opposed s squareCorners ex TargetSimpleSquare.simple_unit_square hq cs ds deg two.le inside p q all true before
      exact joined_selected f t s mem' A j₀ j₁ (Or.inl st) locP locQ R empty hp ct cs dt ds
  · have apart (x y : Pass s squareCorners) (ne : x≠y) (d) (hx : d∈arms s squareCorners ex x)
        (hy : d∈arms s squareCorners ex y) : False := by
      rcases all x with hx'|hx' <;> rcases all y with hy'|hy' <;> rw [hx'] at hx <;> rw [hy'] at hy
      · exact ne (hx'.trans hy'.symm)
      · exact meet ⟨d,hx,hy⟩
      · exact meet ⟨d,hy,hx⟩
      · exact ne (hx'.trans hy'.symm)
    obtain ⟨a,b,onto⟩ := square_separate_inventory f t s hq cs ds ord empty attr apart
    exact separated_selected f t s mem' st A j₀ j₁ rfl rfl locP locQ a b onto hp ct cs dt ds
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.square_two_diagram
