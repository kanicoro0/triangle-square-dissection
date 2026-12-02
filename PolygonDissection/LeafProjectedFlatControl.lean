import PolygonDissection.LeafProjectedRetainedBalance

/-! Localize the area obstruction to a passing real owner at an augmented
stop. All target-side directions are supplied by the raw exterior geometry. -/
namespace PolygonDissection.LeafProjectedArea

open Set ProblemStatement OrientedArea LeafRawPlacement LeafRigidCorners LeafRawTargetProfile
open CellOwnerWitness CellFaceOrder CellKernelIntervals CellKernelCount CellProjectedAreaReadout
open CommonEdgeOwners CellBoundaryChain CellBoundaryTrueReadout
open scoped BigOperators Classical
noncomputable section

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane} (w : Raw Q)
variable (K : Subfield ℝ)

def DartDirection (d : Occurrence w.n w.s) : Prop :=
  ∃ v : Point K, ∃ t : ℝ,
    (w.data.finish d).1 - (w.data.start d).1 = (v.1 : ℝ) * t ∧
    (w.data.finish d).2 - (w.data.start d).2 = (v.2 : ℝ) * t

variable {P : A → Set Plane}

theorem exterior_square_direction (s : Raw (withExterior (square 1) P))
    (d : Occurrence s.n s.s) (he : d.1 = none) : DartDirection s K d := by
  have hX := TargetSimpleSquare.simple_unit_square
  have hEx := exterior_data _ hX.1.isClosed (SimplePolygonLocal.simple_polygon_regular_closed _ hX)
  have hdis : Disjoint (square 1) (interior (withExterior (square 1) P none)) := by
    change Disjoint _ (interior ((interior (square 1))ᶜ))
    rw [hEx.1]; exact disjoint_compl_right
  have hConv : Convex ℝ (square 1) := by
    rw [TargetSimpleSquare.square_eq_prod]
    exact (convex_Icc (𝕜 := ℝ) (0 : ℝ) 1).prod (convex_Icc (0 : ℝ) 1)
  rcases TargetSideSupport.raw_square_clockwise s.data s.vertices s.boundary s.exactParams
    hEx.2.2 hdis hX.1.isClosed hConv d he with h|h|h|h
  · exact ⟨(0,1),(s.data.finish d).2-(s.data.start d).2,by simp [h.1,h.2.1],by simp⟩
  · exact ⟨(0,1),(s.data.finish d).2-(s.data.start d).2,by simp [h.1,h.2.1],by simp⟩
  · exact ⟨(1,0),(s.data.finish d).1-(s.data.start d).1,by simp,by simp [h.1,h.2.1]⟩
  · exact ⟨(1,0),(s.data.finish d).1-(s.data.start d).1,by simp,by simp [h.1,h.2.1]⟩

theorem exterior_triangle_direction (t : Raw (withExterior (triangle unitAreaSide) P))
    (u : K) (hu : (u : ℝ) = Real.sqrt 3)
    (d : Occurrence t.n t.s) (he : d.1 = none) : DartDirection t K d := by
  have hX := TargetSimpleTriangle.simple_triangle _ unit_side_pos
  have hEx := exterior_data _ hX.1.isClosed (SimplePolygonLocal.simple_polygon_regular_closed _ hX)
  have hdis : Disjoint (triangle unitAreaSide) (interior (withExterior (triangle unitAreaSide) P none)) := by
    change Disjoint _ (interior ((interior (triangle unitAreaSide))ᶜ))
    rw [hEx.1]; exact disjoint_compl_right
  rcases TargetTriangleSides.raw_triangle_clockwise t.data t.vertices _ unit_side_pos
    t.boundary t.exactParams hEx.2.2 hdis d he with h|h|h
  · exact ⟨(1,0),(t.data.finish d).1-(t.data.start d).1,by simp,by simp [h.1,h.2.1]⟩
  · refine ⟨(1,u),(t.data.finish d).1-(t.data.start d).1,by simp,?_⟩
    change _ = (u : ℝ) * _
    rw [hu]
    unfold TargetTriangleSides.leftSlack at h
    linarith only [h.1,h.2.1]
  · refine ⟨(1,-u),(t.data.finish d).1-(t.data.start d).1,by simp,?_⟩
    change _ = ((-u : K) : ℝ) * _
    rw [Subfield.coe_neg,hu]
    unfold TargetTriangleSides.rightSlack at h
    linarith only [h.1,h.2.1]

variable (corners : Finset Plane)
local notation "Keep" => augmented w.data corners
local notation "R" => (fun i => trueCorner (Q i))
local notation "H" => Retained w.data Keep

private theorem covers_stops
    (hex : ∀ d : Occurrence w.n w.s, d.1 = none → R d.1 (w.data.start d) → w.data.start d ∈ corners)
    (d : Occurrence w.n w.s) (ht : R d.1 (w.data.start d)) : Keep (w.data.start d) := by
  by_cases he : d.1 = none
  · exact Or.inl (Or.inl (hex d he ht))
  · exact augmented_true w.data corners d he ht

def augmentedHits
    (hex : ∀ d : Occurrence w.n w.s, d.1 = none → R d.1 (w.data.start d) → w.data.start d ∈ corners)
    (i : Option A) : ∃ a : FaceCell (w.s i), Keep (w.data.start ⟨i,a⟩) := by
  obtain ⟨a,ha⟩ := true_owner_hits w i
  exact ⟨a,covers_stops w corners hex _ ha⟩

/-- The real obligation is indexed by an incoming augmented interval whose
next retained occurrence is flat for that owner. Artificial raw splits inside
the interval do not introduce obligations. -/
def FlatDirections (hex : ∀ d : Occurrence w.n w.s, d.1 = none → R d.1 (w.data.start d) → w.data.start d ∈ corners) : Prop :=
  let next := CellKernelFaces.next w.data Keep (augmentedHits w corners hex)
  ∀ a : H, a.val.1 ≠ none → ¬ R (next a).val.1 (w.data.start (next a).val) →
    DartDirection w K a.val

theorem balance_of_flat_directions (hex : ∀ d : Occurrence w.n w.s, d.1 = none → R d.1 (w.data.start d) → w.data.start d ∈ corners)
    (ℓ : ℝ →ₗ[K] K)
    (ext : ∀ d : Occurrence w.n w.s, d.1 = none → DartDirection w K d)
    (realFlats : FlatDirections w K corners hex) :
    faceValue w K ℓ none + ∑ i, faceValue w K ℓ (some i) = 0 := by
  classical
  let hits := augmentedHits w corners hex
  apply retained_face_balance w Keep hits K ℓ (covers_stops w corners hex)
    (augmented_degree_two w.data corners)
  intro a hflat
  have hd : DartDirection w K a.val := by
    by_cases he : a.val.1 = none
    · exact ext a.val he
    · exact realFlats a he hflat
  obtain ⟨v,t,hx,hy⟩ := hd
  have run := LeafSynchronizedStops.retained_true_run w.data Keep hits a
    (fun d _ ht => covers_stops w corners hex d ht)
  obtain ⟨_,full,_⟩ := first_spec w.data R (true_owner_hits w) a.val
  have chord {l : Occurrence w.n w.s} {k : ℕ} (hr : Run w.data (R a.val.1) a.val l k) :
      ∃ b : K, delta (project K ℓ (w.data.finish l)) (project K ℓ (w.data.start a.val)) =
        (v.1*b,v.2*b) := by
    obtain ⟨c,_,hcx,hcy,_,_⟩ := LeafTrueRunSegments.trueRun_chord w.data w.vertices w.size
      w.distinct w.boundary w.intersections w.exactParams w.vertex_mem _ hr rfl
    exact ⟨ℓ (c*t),project_delta K ℓ _ _ v _ (by rw [hcx,hx]; ring) (by rw [hcy,hy]; ring)⟩
  obtain ⟨b,hb⟩ := chord run
  obtain ⟨c,hc⟩ := chord full
  rw [next_point w.data Keep hits,firstFinish,hb,hc]
  unfold wedge
  dsimp only
  ring

end
end PolygonDissection.LeafProjectedArea

#print axioms PolygonDissection.LeafProjectedArea.balance_of_flat_directions
