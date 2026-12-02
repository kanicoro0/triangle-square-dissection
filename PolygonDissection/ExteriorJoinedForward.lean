import PolygonDissection.ExteriorRunStarts
import PolygonDissection.ExteriorPassDisplacement

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open CellKernelIntervals CellBoundaryTrueReadout LeafRigidCorners CellBoundaryChain
open LeafSingleFlatLine LeafProjectedArea LeafTrueRuns LeafSynchronizedStops
open LeafBoundaryRawReadout LeafCornerOccurrences LeafRealPieces CellKernelFaces CellKernelCount
noncomputable section
open scoped Classical
set_option maxHeartbeats 850000
variable {X : Set Plane} {P : Fin 3 → Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
variable (ext : Covers w C)
local notation "D" => w.data
local notation "K" => augmented D C
local notation "H" => Ends w C
local notation "hit" => augmentedHits w C ext
local notation "N" => facePerm D K hit (augmented_degree_two D C)
local notation "T" => kernelTwin D K hit
local notation "E" => piecesOnly w.edges
private def startAt (d : Ends w C) := w.data.start d.val
local notation "pt" => startAt w C

/-- Two successive Passes on the same oriented owner give one long edge
and three opposite single-atom edges in the exact order of addRun mask 3. -/
theorem joined_forward
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (triple : ∀ a : Pass w C, degree D (pt a.val)=3)
    (bound : Nat.card (Pass w C) ≤ 2)
    (f g : Pass w C) (fg : N f.val=g.val) (all : ∀ h : Pass w C, h=f ∨ h=g)
    (inside : ∀ h : Pass w C, ¬onExterior D (pt h.val)) :
    let a := pt ((N).symm f.val)
    let b := pt f.val
    let c := pt g.val
    let d := pt (N g.val)
    ∃ name : Fin 4 ≃ Internal w C ext, ∀ i,
      ((E).p (name i).val,(E).q (name i).val)=![(a,d),(b,a),(c,b),(d,c)] i := by
  let a := (N).symm f.val
  let F := f.val
  let G := g.val
  let z := N G
  have af : N a=F := (N).apply_symm_apply _
  have fG : N F=G := fg
  have back : (N).symm G=F := fG ▸ (N).symm_apply_apply F
  have own (a : H) : (N a).val.1=a.val.1 := next_owner D K hit a
  have afOwn : a.val.1=F.val.1 := (own a).symm.trans (congrArg (fun d : H => d.val.1) af)
  have gfOwn : G.val.1=F.val.1 := (congrArg (fun d : H => d.val.1) fG.symm).trans (own F)
  have rev (d : H) : pt (T d)=pt (N d) ∧ pt (N (T d))=pt d := by
    have h := reverse_endpoints D K hit (augmented_degree_two D C) d
    exact ⟨h.1.trans (next_point D K hit d).symm,(next_point D K hit _).trans h.2⟩
  have real : F.val.1≠none := fun h => inside f ⟨_,rfl,h⟩
  have inn (d : H) (h : pt d=pt F ∨ pt (N d)=pt F ∨ pt d=pt G ∨ pt (N d)=pt G) : d.val.1≠none := by
    intro h₀
    rcases h with h|h|h|h
    · exact inside f ⟨_,h,h₀⟩
    · exact inside f ⟨_,h,(own d).trans h₀⟩
    · exact inside g ⟨_,h,h₀⟩
    · exact inside g ⟨_,h,(own d).trans h₀⟩
  have other (d : H) (h : d.val.1=F.val.1) : (T d).val.1≠F.val.1 :=
    fun he => kernelTwin_other D K hit d (he.trans h.symm)
  have off (d : H) (h : d.val.1≠F.val.1) : stop D K d=true := by
    cases e : stop D K d with
    | true => rfl
    | false =>
      rcases all ⟨d,e⟩ with eq|eq
      · exact (h (congrArg (fun x : Pass w C => x.val.val.1) eq)).elim
      · exact (h ((congrArg (fun x : Pass w C => x.val.val.1) eq).trans gfOwn)).elim
  have trueA : stop D K a=true := by
    cases ha : stop D K a
    · have he := third_stops w C ext bound ((N).symm a) (by rwa [(N).apply_symm_apply])
        (by rw [(N).apply_symm_apply,af]; exact f.property)
      rw [(N).apply_symm_apply,af,fG] at he
      exact Bool.noConfusion (g.property.symm.trans he)
    · rfl
  have tw := kernelTwin_involutive D K hit (augmented_degree_two D C)
  have ta := other a afOwn
  have tf := other F rfl
  have tg := other G gfOwn
  let start : Fin 4 → H := ![a,T a,T F,T G]
  have st (d : H) (h : d.val.1≠F.val.1) : stop D K d=true ∧ stop D K (N d)=true :=
    ⟨off d h,off _ (fun eq => h ((own d).symm.trans eq))⟩
  have inj : Function.Injective start := by
    intro i j h
    have aa : a≠F := fun eq => Bool.noConfusion (f.property.symm.trans (eq ▸ trueA))
    have ag : a≠G := fun eq => Bool.noConfusion (g.property.symm.trans (eq ▸ trueA))
    have fne : F≠G := by
      intro eq
      have h := (third_stops w C ext bound a (by rw [af]; exact f.property)
        (by rw [af,fG]; exact g.property))
      rw [af,fG,←eq,fG] at h
      exact Bool.noConfusion (g.property.symm.trans h)
    have twinj : Function.Injective (kernelTwin D K hit) := tw.injective
    have nt (d : H) (hd : d.val.1≠F.val.1) : d≠a := fun eq => hd ((congrArg (fun t : H => t.val.1) eq).trans afOwn)
    fin_cases i <;> fin_cases j <;> first
      | rfl
      | exact ((nt _ ta) h).elim | exact ((nt _ ta) h.symm).elim
      | exact ((nt _ tf) h).elim | exact ((nt _ tf) h.symm).elim
      | exact ((nt _ tg) h).elim | exact ((nt _ tg) h.symm).elim
      | exact (aa (twinj h)).elim | exact (aa (twinj h.symm)).elim
      | exact (ag (twinj h)).elim | exact (ag (twinj h.symm)).elim
      | exact (fne (twinj h)).elim | exact (fne (twinj h.symm)).elim
  have valid (i : Fin 4) : let d := start i
      d.val.1≠none ∧ (T d).val.1≠none ∧ stop D K d=true ∧
        (stop D K (N d)=false ∨ stop D K (T d)=false ∨ stop D K (N (T d))=false) := by
    have ra : (T a).val.1≠none := inn _ (Or.inl ((rev a).1.trans (congrArg (pt) af)))
    have rf : (T F).val.1≠none := inn _ (Or.inr (Or.inl (rev F).2))
    have rg : (T G).val.1≠none := inn _ (Or.inr (Or.inr (Or.inr (rev G).2)))
    exact (show ∀ i : Fin 4, let d := start i
      d.val.1≠none ∧ (T d).val.1≠none ∧ stop D K d=true ∧
        (stop D K (N d)=false ∨ stop D K (T d)=false ∨ stop D K (N (T d))=false) from by
      intro i
      fin_cases i
      · exact ⟨afOwn ▸ real,ra,trueA,Or.inl (af ▸ f.property)⟩
      · refine ⟨ra,?_,(st _ ta).1,Or.inr (Or.inr ?_)⟩
        · change (T (T a)).val.1≠none
          rw [tw]; exact afOwn ▸ real
        · change stop D K (N (T (T a)))=false
          rw [tw,af]; exact f.property
      · refine ⟨rf,?_,(st _ tf).1,Or.inr (Or.inl ?_)⟩
        · change (T (T F)).val.1≠none
          rw [tw]; exact real
        · change stop D K (T (T F))=false
          rw [tw]; exact f.property
      · refine ⟨rg,?_,(st _ tg).1,Or.inr (Or.inl ?_)⟩
        · change (T (T G)).val.1≠none
          rw [tw]; exact gfOwn ▸ real
        · change stop D K (T (T G))=false
          rw [tw]; exact g.property) i
  obtain ⟨name,read⟩ := read_starts w C ext start inj hX hp cover dis triple bound valid (by
    intro e
    obtain ⟨k,choices⟩ := (unmatched_first w C ext e.val e.property.1).resolve_left e.property.2
    rcases all k with rfl|rfl
    · rcases choices with h|h|h
      · exact ⟨0,h.symm⟩
      · exact ⟨2,h.symm⟩
      · exact ⟨1,h.symm⟩
    · change firstAtom w C e.val=(N).symm G ∨ firstAtom w C e.val=T G ∨ firstAtom w C e.val=T ((N).symm G) at choices
      rw [back] at choices
      rcases choices with h|h|h
      · have st := ((firstStops w C) e.val).property.2
        change stop D K (firstAtom w C e.val)=true at st
        rw [h] at st
        exact Bool.noConfusion (f.property.symm.trans st)
      · exact ⟨3,h.symm⟩
      · exact ⟨2,h.symm⟩)
  refine ⟨name,fun i => ?_⟩
  have hp := (read i).2.1
  have hq := (read i).2.2
  change (E).q (name i).val=shortFinish N (pt) (stop D K) (start i) at hq
  rw [hp,hq]
  fin_cases i
  · change (pt a,shortFinish N (pt) (stop D K) a)=(pt a,pt z)
    simp [shortFinish,af,fG,show stop D K F=false from f.property,show stop D K G=false from g.property,z]
  · exact Prod.ext ((rev a).1.trans (congrArg (pt) af)) ((shortFinish_stop N (pt) (stop D K) _ ((st _ ta).2)).trans (rev a).2)
  · exact Prod.ext ((rev F).1.trans (congrArg (pt) fG)) ((shortFinish_stop N (pt) (stop D K) _ ((st _ tf).2)).trans (rev F).2)
  · exact Prod.ext (rev G).1 ((shortFinish_stop N (pt) (stop D K) _ ((st _ tg).2)).trans (rev G).2)

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.joined_forward
