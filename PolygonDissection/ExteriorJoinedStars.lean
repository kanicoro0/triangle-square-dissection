import PolygonDissection.ExteriorOneRun

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellBoundaryTrueReadout LeafRigidCorners CellBoundaryChain
open LeafSingleFlatLine LeafProjectedArea LeafTrueRuns LeafSynchronizedStops
open LeafBoundaryRawReadout LeafCornerOccurrences LeafRealPieces CellKernelFaces CellKernelCount
open CellAngularFiber CellAngleAccounting LeafAngleDemand LeafSharedRawSurplus LeafActualPassCount
noncomputable section
open scoped Classical
variable {X : Set Plane} {P : Fin 3 → Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
variable (ext : Covers w C)
local notation "D" => w.data
local notation "K" => augmented D C
local notation "H" => Ends w C
local notation "hit" => augmentedHits w C ext
local notation "N" => facePerm D K hit (augmented_degree_two D C)
local notation "T" => kernelTwin D K hit
private def startAt (d : Ends w C) := w.data.start d.val
local notation "pt" => startAt w C

theorem pass_point_injective (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (triple : ∀ a : Pass w C, degree D (pt a.val)=3) :
    Function.Injective (fun f : Pass w C => pt f.val) := by
  intro a b h
  let v := pt a.val
  let da : Fiber w.data v := ⟨a.val.val,rfl⟩
  let db : Fiber w.data v := ⟨b.val.val,h.symm⟩
  have angle : sectorAngle w.data v db=Real.pi := by
    rw [← angle_on_fiber]
    exact w.nonstop_angle C b.val b.property
  obtain ⟨closed,reg,_,apart⟩ := withExterior_data _ _ hX hp cover dis
  letI : Fintype (Fiber w.data v) := Fintype.ofFinite _
  have eq := flat_sector_unique w.data v (triple a)
    (w.sector_positive closed reg apart v) (w.sector_sum closed reg apart v (w.start_mem_vertices _))
    da db (w.nonstop_angle C a.val a.property) angle
  exact Subtype.ext (Subtype.ext (congrArg Subtype.val eq).symm)

private theorem four_arms {A : Type*} {twin : A → A} (inv : Function.Involutive twin)
    (a b c d : A) (z : A) (h : z∈[a,b,twin a,twin b]) (k : z∈[c,d,twin c,twin d]) :
    (a=c ∨ a=d ∨ b=c ∨ b=d) ∨ (a=twin c ∨ a=twin d ∨ b=twin c ∨ b=twin d) := by
  have twice (x : A) : twin (twin x)=x := inv x
  simp only [List.mem_cons,List.not_mem_nil,or_false] at h k
  rcases h with h|h|h|h <;> rcases k with k|k|k|k <;>
    have eq := h.symm.trans k <;> first
      | solve | tauto
      | have eq' := congrArg twin eq; simp only [twice] at eq'; tauto

/-- An intersection of two real Pass stars must use a whole common arm.
After exchanging the Pass labels if necessary, exactly the three relevant
orientation patterns remain: same through owner, both forward darts on
the common arm, or both predecessor darts on the arm. -/
theorem joined_cases (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (triple : ∀ a : Pass w C, degree D (pt a.val)=3)
    {f g : Pass w C} (ne : f≠g) (d : H) (hf : d∈arms w C ext f) (hg : d∈arms w C ext g) :
    N f.val=g.val ∨ N g.val=f.val ∨ f.val=T g.val ∨
      (N).symm f.val=T ((N).symm g.val) := by
  let F := (N).symm f.val
  let G := (N).symm g.val
  have nf : N F=f.val := (N).apply_symm_apply _
  have ng : N G=g.val := (N).apply_symm_apply _
  have rev (a : H) : pt (T a)=pt (N a) :=
    (reverse_endpoints D K hit (augmented_degree_two D C) a).1.trans (next_point D K hit a).symm
  have diff : pt f.val≠pt g.val := fun eq => ne (pass_point_injective w C hX hp cover dis triple eq)
  have cases' := four_arms (kernelTwin_involutive D K hit (augmented_degree_two D C))
    F f.val G g.val d hf hg
  rcases cases' with (a|a|a|a)|(a|a|a|a)
  · exact (ne (Subtype.ext (nf.symm.trans ((congrArg (fun x => N x) a).trans ng)))).elim
  · exact Or.inr (Or.inl ((congrArg (fun x => N x) a.symm).trans nf))
  · exact Or.inl ((congrArg (fun x => N x) a).trans ng)
  · exact (ne (Subtype.ext a)).elim
  · exact Or.inr (Or.inr (Or.inr a))
  · have back := congrArg (fun x => T x) a
    change T F=T (T g.val) at back
    rw [kernelTwin_involutive D K hit (augmented_degree_two D C)] at back
    exact (diff ((congrArg (pt) nf.symm).trans ((rev F).symm.trans (congrArg (pt) back)))).elim
  · exact (diff ((congrArg (pt) a).trans ((rev G).trans (congrArg (pt) ng)))).elim
  · exact Or.inr (Or.inr (Or.inl a))

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.joined_cases
