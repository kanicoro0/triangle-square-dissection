import PolygonDissection.ExteriorRunStarts

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellBoundaryTrueReadout LeafRigidCorners CellBoundaryChain
open LeafSingleFlatLine LeafProjectedArea LeafTrueRuns LeafSynchronizedStops
open LeafBoundaryRawReadout LeafCornerOccurrences LeafRealPieces CellKernelFaces CellKernelCount
noncomputable section
open scoped Classical
set_option maxHeartbeats 800000
variable {X : Set Plane} {P : Fin 3 → Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
variable (ext : Covers w C)
local notation "D" => w.data
local notation "K" => augmented D C
local notation "H" => Ends w C
local notation "hit" => augmentedHits w C ext
local notation "N" => facePerm D K hit (augmented_degree_two D C)
local notation "T" => kernelTwin D K hit
local notation "E" => piecesOnly w.edges
def passPoint (d : Ends w C) := w.data.start d.val
local notation "pt" => passPoint w C

def outerAtom (before : Bool) (f : Pass w C) : H :=
  if before then f.val else (N).symm f.val

def Marked (d : H) : Prop :=
  d.val.1≠none ∧ (T d).val.1≠none ∧ stop D K d=true ∧
    (stop D K (N d)=false ∨ stop D K (T d)=false ∨ stop D K (N (T d))=false)

theorem twin_points (d : H) : pt (T d)=pt (N d) ∧ pt (N (T d))=pt d := by
  have h := reverse_endpoints D K hit (augmented_degree_two D C) d
  exact ⟨h.1.trans (next_point D K hit d).symm,(next_point D K hit _).trans h.2⟩

/-- One through owner contributes its whole chord and the opposite edge
on the unshared arm. Only its own flat lies between its two true stops. -/
theorem opposed_half (before : Bool) (f g : Pass w C)
    (all : ∀ h : Pass w C, h=f ∨ h=g) (inside : ¬onExterior D (pt f.val))
    (different : f.val.val.1≠g.val.val.1)
    (otherPoint : (if before then pt ((N).symm f.val) else pt (N f.val))=pt g.val) :
    let a := (N).symm f.val
    let o := outerAtom w C ext before f
    Marked w C ext a ∧ Marked w C ext (T o) ∧
      shortFinish N (pt) (stop D K) a=pt (N f.val) ∧
      shortFinish N (pt) (stop D K) (T o)=pt o ∧ pt a≠pt (N o) := by
  let a := (N).symm f.val
  let o := outerAtom w C ext before f
  have af : N a=f.val := (N).apply_symm_apply _
  have own (d : H) : (N d).val.1=d.val.1 := next_owner D K hit d
  have ar : a.val.1=f.val.val.1 := (own a).symm.trans (congrArg (fun z : H => z.val.1) af)
  have real : f.val.val.1≠none := fun h => inside ⟨_,rfl,h⟩
  have flat := f.property
  simp only [stop,decide_eq_false_iff_not,not_or] at flat
  have distinct := actual_flat_neighbors_distinct D K hit (augmented_degree_two D C)
    (augmented_true D C) w.vertices w.size w.distinct w.boundary w.intersections w.exactParams
    w.vertex_mem f.val real flat.2
  have trueAt (d : H) (nf : d≠f.val) (ng : d≠g.val) : stop D K d=true := by
    cases e : stop D K d
    · rcases all ⟨d,e⟩ with h|h
      · exact (nf (congrArg Subtype.val h)).elim
      · exact (ng (congrArg Subtype.val h)).elim
    · rfl
  have notg (d : H) (hd : d.val.1=f.val.val.1) : d≠g.val :=
    fun e => different (hd.symm.trans (congrArg (fun t : H => t.val.1) e))
  have sta := trueAt a (fun h => distinct.1 (congrArg (pt) h)) (notg _ ar)
  have stz := trueAt (N f.val) (fun h => distinct.2.1 (congrArg (pt) h.symm)) (notg _ (own _))
  have rev := twin_points w C ext
  have tr : (T a).val.1≠none := fun h => inside ⟨_,(rev a).1.trans (congrArg (pt) af),h⟩
  have marker : Marked w C ext a := ⟨ar ▸ real,tr,sta,Or.inl (af ▸ f.property)⟩
  have finish : shortFinish N (pt) (stop D K) a=pt (N f.val) := by simp [shortFinish,af,f.property,stz]
  have tw := kernelTwin_involutive D K hit (augmented_degree_two D C)
  have owns : o.val.1=f.val.val.1 := by cases before <;> first | exact ar | rfl
  have opp : (T o).val.1≠f.val.val.1 := fun he => kernelTwin_other D K hit o (he.trans owns.symm)
  have nf (d : H) (hd : d.val.1≠f.val.val.1) : d≠f.val := fun eq => hd (congrArg (fun t : H => t.val.1) eq)
  have ends : pt (N o)≠pt g.val ∧ pt o≠pt g.val := by
    cases before
    · change pt (N a)≠pt g.val ∧ pt a≠pt g.val
      change pt (N f.val)=pt g.val at otherPoint
      rw [af,←otherPoint]
      exact ⟨distinct.2.1,distinct.2.2⟩
    · change pt (N f.val)≠pt g.val ∧ pt f.val≠pt g.val
      change pt a=pt g.val at otherPoint
      rw [←otherPoint]
      exact ⟨Ne.symm distinct.2.2,Ne.symm distinct.1⟩
  have sto := trueAt (T o) (nf _ opp)
    (fun e => ends.1 ((rev o).1.symm.trans (congrArg (pt) e)))
  have stno := trueAt (N (T o)) (nf _ (fun e => opp ((own _).symm.trans e)))
    (fun e => ends.2 ((rev o).2.symm.trans (congrArg (pt) e)))
  have ore : (T o).val.1≠none := by
    cases before
    · exact tr
    · exact fun he => inside ⟨_,(rev f.val).2,(own _).trans he⟩
  refine ⟨marker,⟨ore,?_,sto,?_⟩,finish,(shortFinish_stop N (pt) _ _ stno).trans (rev o).2,?_⟩
  · rw [tw,owns]; exact real
  · change _ ∨ stop D K (T (T o))=false ∨ stop D K (N (T (T o)))=false
    rw [tw]
    cases before
    · exact Or.inr (Or.inr (af ▸ f.property))
    · exact Or.inr (Or.inl f.property)
  · cases before
    · change pt a≠pt (N a); rw [af]; exact distinct.1
    · exact distinct.2.2

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.opposed_half
