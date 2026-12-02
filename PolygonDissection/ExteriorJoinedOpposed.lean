import PolygonDissection.ExteriorOpposedPass

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellBoundaryTrueReadout LeafRigidCorners CellBoundaryChain
open LeafSingleFlatLine LeafProjectedArea LeafTrueRuns LeafSynchronizedStops
open LeafBoundaryRawReadout LeafCornerOccurrences LeafRealPieces CellKernelFaces CellKernelCount
noncomputable section
open scoped Classical
set_option maxHeartbeats 950000
variable {X : Set Plane} {P : Fin 3 → Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
variable (ext : Covers w C)
local notation "D" => w.data
local notation "K" => augmented D C
local notation "H" => Ends w C
local notation "hit" => augmentedHits w C ext
local notation "N" => facePerm D K hit (augmented_degree_two D C)
local notation "T" => kernelTwin D K hit
local notation "E" => piecesOnly w.edges
local notation "pt" => passPoint w C
local notation "outer" => outerAtom w C ext

/-- Both opposed-through cases on one shared atom. The first two edges
belong to the star of f, the last two to the star of g. Each pair consists
of the through chord and the opposing outer arm. -/
theorem joined_opposed
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (triple : ∀ a : Pass w C, degree D (pt a.val)=3)
    (bound : Nat.card (Pass w C) ≤ 2)
    (f g : Pass w C) (all : ∀ h : Pass w C, h=f ∨ h=g)
    (inside : ∀ h : Pass w C, ¬onExterior D (pt h.val)) (before : Bool)
    (shared : (if before then (N).symm f.val else f.val)=T (if before then (N).symm g.val else g.val)) :
    let long (h : Pass w C) := (pt ((N).symm h.val),pt (N h.val))
    let short (h : Pass w C) := (pt (N (outer before h)),pt (outer before h))
    ∃ name : Fin 4 ≃ Internal w C ext, ∀ i,
      ((E).p (name i).val,(E).q (name i).val)=![long f,short f,long g,short g] i := by
  let a := (N).symm f.val
  let b := (N).symm g.val
  let F := f.val
  let G := g.val
  let u := outer before f
  let v := outer before g
  have af : N a=F := (N).apply_symm_apply _
  have bg : N b=G := (N).apply_symm_apply _
  have own (d : H) : (N d).val.1=d.val.1 := next_owner D K hit d
  have oa : a.val.1=F.val.1 := (own a).symm.trans (congrArg (fun d : H => d.val.1) af)
  have ob : b.val.1=G.val.1 := (own b).symm.trans (congrArg (fun d : H => d.val.1) bg)
  have ou : u.val.1=F.val.1 := by cases before <;> first | exact oa | rfl
  have ov : v.val.1=G.val.1 := by cases before <;> first | exact ob | rfl
  have tw := kernelTwin_involutive D K hit (augmented_degree_two D C)
  have rev := twin_points w C ext
  have flipped : (if before then (N).symm g.val else g.val)=T (if before then (N).symm f.val else f.val) :=
    (tw _).symm.trans (congrArg (fun d : H => T d) shared.symm)
  have data (f g : Pass w C)
      (e : (if before then (N).symm f.val else f.val)=T (if before then (N).symm g.val else g.val)) :
      f.val.val.1≠g.val.val.1 ∧ (if before then pt ((N).symm f.val) else pt (N f.val))=pt g.val := by
    cases before with
    | false =>
      change f.val=T g.val at e
      exact ⟨fun h => kernelTwin_other D K hit g.val ((congrArg (fun d : H => d.val.1) e.symm).trans h),
        (congrArg (fun d : H => pt (N d)) e).trans (rev _).2⟩
    | true =>
      let a := (N).symm f.val
      let b := (N).symm g.val
      change a=T b at e
      have nf : N a=f.val := (N).apply_symm_apply _
      have ng : N b=g.val := (N).apply_symm_apply _
      have o (d : Pass w C) : ((N).symm d.val).val.1=d.val.val.1 := by
        have h := own ((N).symm d.val)
        rw [(N).apply_symm_apply] at h
        exact h.symm
      exact ⟨fun h => kernelTwin_other D K hit b ((congrArg (fun d : H => d.val.1) e.symm).trans
        ((o f).trans (h.trans (o g).symm))),
        (congrArg (pt) e).trans ((rev b).1.trans (congrArg (pt) ng))⟩
  obtain ⟨ne,across⟩ := data f g shared
  obtain ⟨_,other⟩ := data g f flipped
  obtain ⟨la,sa,lf,sf,_⟩ := opposed_half w C ext before f g all (inside f) ne across
  obtain ⟨lb,sb,lg,sg,_⟩ := opposed_half w C ext before g f (fun h => (all h).symm) (inside g) (Ne.symm ne) other
  let start : Fin 4 → H := ![a,T u,b,T v]
  have distinct (f : Pass w C) :
      pt ((N).symm f.val)≠pt f.val ∧ pt f.val≠pt (N f.val) ∧ pt ((N).symm f.val)≠pt (N f.val) := by
    have flat := f.property
    simp only [stop,decide_eq_false_iff_not,not_or] at flat
    exact actual_flat_neighbors_distinct D K hit (augmented_degree_two D C)
      (augmented_true D C) w.vertices w.size w.distinct w.boundary w.intersections w.exactParams
      w.vertex_mem f.val flat.1 flat.2
  have cross (f g : Pass w C) (eq : (if before then pt ((N).symm f.val) else pt (N f.val))=pt g.val) :
      (N).symm f.val≠T (outer before g) := by
    intro he
    have pos := (congrArg (pt) he).trans (rev _).1
    cases before
    · change pt (N f.val)=pt g.val at eq
      change pt ((N).symm f.val)=pt (N ((N).symm g.val)) at pos
      rw [(N).apply_symm_apply] at pos
      exact (distinct f).2.2 (pos.trans eq.symm)
    · change pt ((N).symm f.val)=pt g.val at eq
      exact (distinct g).2.1 (eq.symm.trans pos)
  have ab : a≠b := fun e => ne (oa.symm.trans ((congrArg (fun d : H => d.val.1) e).trans ob))
  have uv : T u≠T v := fun e => ne (ou.symm.trans ((congrArg (fun d : H => d.val.1) (tw.injective e)).trans ov))
  have self (d h : H) (own : h.val.1=d.val.1) : d≠T h :=
    fun eq => kernelTwin_other D K hit h ((congrArg (fun d : H => d.val.1) eq.symm).trans own.symm)
  have au := self a u (ou.trans oa.symm)
  have bv := self b v (ov.trans ob.symm)
  have av := cross f g across
  have bu := cross g f other
  have inj : Function.Injective start := by
    intro i j h
    fin_cases i <;> fin_cases j <;> first
      | rfl
      | exact (au h).elim | exact (au h.symm).elim
      | exact (ab h).elim | exact (ab h.symm).elim
      | exact (av h).elim | exact (av h.symm).elim
      | exact (bu h).elim | exact (bu h.symm).elim
      | exact (uv h).elim | exact (uv h.symm).elim
      | exact (bv h).elim | exact (bv h.symm).elim
  have valid (i : Fin 4) : Marked w C ext (start i) := by
    fin_cases i <;> first | exact la | exact sa | exact lb | exact sb
  have locate (h k : Pass w C) (e : Internal w C ext)
      (choice : firstAtom w C e.val=(N).symm h.val ∨ firstAtom w C e.val=T h.val ∨
          firstAtom w C e.val=T ((N).symm h.val))
      (share : (if before then (N).symm k.val else k.val)=T (if before then (N).symm h.val else h.val)) :
      firstAtom w C e.val=(N).symm h.val ∨ firstAtom w C e.val=T (outer before h) ∨
        firstAtom w C e.val=(N).symm k.val := by
    cases before
    · change k.val=T h.val at share
      rcases choice with eq|eq|eq
      · exact Or.inl eq
      · have no := ((firstStops w C) e.val).property.2
        change stop D K (firstAtom w C e.val)=true at no
        rw [eq,←share] at no
        exact Bool.noConfusion (k.property.symm.trans no)
      · exact Or.inr (Or.inl eq)
    · change (N).symm k.val=T ((N).symm h.val) at share
      rcases choice with eq|eq|eq
      · exact Or.inl eq
      · exact Or.inr (Or.inl eq)
      · exact Or.inr (Or.inr (eq.trans share.symm))
  obtain ⟨name,read⟩ := read_starts w C ext start inj hX hp cover dis triple bound valid (by
    intro e
    obtain ⟨k,choices⟩ := (unmatched_first w C ext e.val e.property.1).resolve_left e.property.2
    rcases all k with rfl|rfl
    · rcases locate _ _ e choices flipped with h|h|h
      · exact ⟨0,h.symm⟩
      · exact ⟨1,h.symm⟩
      · exact ⟨2,h.symm⟩
    · rcases locate _ _ e choices shared with h|h|h
      · exact ⟨2,h.symm⟩
      · exact ⟨3,h.symm⟩
      · exact ⟨0,h.symm⟩)
  refine ⟨name,fun i => ?_⟩
  rw [(read i).2.1,(read i).2.2]
  fin_cases i
  · exact Prod.ext rfl lf
  · exact Prod.ext (rev u).1 sf
  · exact Prod.ext rfl lg
  · exact Prod.ext (rev v).1 sg

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.joined_opposed
