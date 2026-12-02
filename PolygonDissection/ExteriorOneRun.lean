import PolygonDissection.ExteriorExactStarts
import PolygonDissection.ExteriorDiskPresentation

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
local notation "Edges" => RealEdges w.edges (Option.some : Fin 3 → Option (Fin 3))
local notation "H" => Ends w C
local notation "E" => piecesOnly w.edges
local notation "hit" => augmentedHits w C ext
local notation "N" => facePerm D K hit (augmented_degree_two D C)
local notation "T" => kernelTwin D K hit
private def atomPoint (a : Ends w C) := w.data.start a.val
local notation "pt" => atomPoint w C
local notation "B" => realTrueEquiv D w.edges (fun _ => rfl)

abbrev Internal := {e : Edges // FreeEdge w e ∧ (T (firstAtom w C e)).val.1≠none}

/-- A flat contributes precisely these three starts whenever both
adjacent undirected atoms end at stops of the indicated real owners. -/
theorem isolated_run
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (triple : ∀ a : Pass w C, degree D (pt a.val)=3)
    (f : Pass w C) (inside : ¬onExterior D (pt f.val))
    (stops : ∀ d ∈ [(N).symm f.val, N f.val, T ((N).symm f.val), T f.val,
      N (T ((N).symm f.val)), N (T f.val)], stop D K d=true) :
    let a := (N).symm f.val
    ∃ names : Fin 3 ↪ Internal w C ext, (∀ i,
      ((E).p (names i).val,(E).q (names i).val)=
        ![(pt a,pt (N f.val)),(pt f.val,pt a),(pt (N f.val),pt f.val)] i) ∧
      ∀ y, y ∈ Set.range names ↔ firstAtom w C y.val ∈ [a,T a,T f.val] := by
  let a := (N).symm f.val
  let l := T a
  let r := T f.val
  have na : N a=f.val := (N).apply_symm_apply _
  have real : f.val.val.1≠none := fun h => inside ⟨_,rfl,h⟩
  have flat : ¬trueCorner (withExterior X P f.val.val.1) (pt f.val) := by
    have st := f.property
    simp only [stop,decide_eq_false_iff_not,not_or] at st
    exact st.2
  have distinct := actual_flat_neighbors_distinct D K hit (augmented_degree_two D C)
    (augmented_true D C) w.vertices w.size w.distinct w.boundary w.intersections w.exactParams
    w.vertex_mem f.val real flat
  have startNext (d : H) : pt (N d)=w.data.finish (intervalLast D K hit d.val) := next_point D K hit d
  have rev (d : H) : pt (T d)=pt (N d) ∧ pt (N (T d))=pt d := by
    have h := reverse_endpoints D K hit (augmented_degree_two D C) d
    exact ⟨h.1.trans (startNext d).symm,(startNext _).trans h.2⟩
  have twin := kernelTwin_involutive D K hit (augmented_degree_two D C)
  have own (d : H) : (N d).val.1=d.val.1 := next_owner D K hit d
  have ao : a.val.1=f.val.val.1 := (own a).symm.trans (congrArg (fun d : H => d.val.1) na)
  have lp : pt l=pt f.val := (rev a).1.trans (congrArg (pt) na)
  have rp : pt r=pt (N f.val) := (rev _).1
  have lreal : l.val.1≠none := fun h => inside ⟨l.val,lp,h⟩
  have rreal : r.val.1≠none := fun h => inside ⟨(N r).val,(rev f.val).2,(own r).trans h⟩
  have stA := stops a (by simp [a])
  have stZ := stops (N f.val) (by simp)
  let edge (d : H) (real : d.val.1≠none) (st : stop D K d=true) : Edges :=
    (firstStops w C).symm ⟨d,real,st⟩
  let e := edge a (ao ▸ real) stA
  let j := edge l lreal (stops l (by simp [l,a]))
  let k := edge r rreal (stops r (by simp [r,a]))
  have freeA : FreeEdge w e := (free_iff_local w C ext hX hp cover dis triple e).mpr
    (Or.inr (Or.inl (na ▸ f.property)))
  have freeL : FreeEdge w j := by
    apply (free_iff_local w C ext hX hp cover dis triple j).mpr
    right; right; right
    change stop D K (N (T (T a)))=false
    rw [twin,na]; exact f.property
  have freeR : FreeEdge w k := by
    apply (free_iff_local w C ext hX hp cover dis triple k).mpr
    right; right; left
    change stop D K (T (T f.val))=false
    rw [twin]; exact f.property
  let A : Internal w C ext := ⟨e,freeA,lreal⟩
  let L : Internal w C ext := ⟨j,freeL,by change (T (T a)).val.1≠none; rw [twin,ao]; exact real⟩
  let R : Internal w C ext := ⟨k,freeR,by change (T (T f.val)).val.1≠none; rwa [twin]⟩
  let names : Fin 3 → Internal w C ext := ![A,L,R]
  have ends : ∀ i, ((E).p (names i).val,(E).q (names i).val)=
      ![(pt a,pt (N f.val)),(pt f.val,pt a),(pt (N f.val),pt f.val)] i := by
    have sj : stop D K (N l)=true := stops _ (by simp [l,a])
    have sk : stop D K (N r)=true := stops _ (by simp [r,a])
    have finL := (atom_finish w C ext j sj).trans ((startNext l).symm.trans (rev a).2)
    have finR := (atom_finish w C ext k sk).trans ((startNext r).symm.trans (rev f.val).2)
    have ha : trueCorner (withExterior X P a.val.1) (pt a) :=
      (stop_real D K a (ao ▸ real)).mp stA
    have hz := (stop_real D K (N f.val) (fun eq => real ((own _).symm.trans eq))).mp stZ
    have initial :=  first_run D K hit (augmented_true D C) a (ao ▸ real)
    obtain ⟨n,path⟩ := extend_run D K hit (augmented_true D C) a f.val (ao ▸ real) ao.symm
      initial ((next_raw D K hit a).symm.trans (congrArg Subtype.val na)) (ao.symm ▸ flat)
    have endA := read_run D K hit a f.val ha ((own _).trans ao.symm) path hz
    intro i
    fin_cases i
    · exact Prod.ext rfl endA
    · exact Prod.ext lp finL
    · exact Prod.ext rp finR
  have inj : Function.Injective names := by
    intro i j eij
    have loc := congrArg Prod.fst ((ends i).symm.trans
      ((congrArg (fun t : Internal w C ext => ((E).p t.val,(E).q t.val)) eij).trans (ends j)))
    fin_cases i <;> fin_cases j <;> first
      | rfl
      | exact (distinct.1 loc).elim
      | exact (distinct.2.1 loc).elim
      | exact (distinct.2.2 loc).elim
      | exact (distinct.1 loc.symm).elim
      | exact (distinct.2.1 loc.symm).elim
      | exact (distinct.2.2 loc.symm).elim
  refine ⟨⟨names,inj⟩,ends,?_⟩
  intro y
  constructor
  · rintro ⟨i,rfl⟩
    fin_cases i
    · exact List.Mem.head _
    · exact List.Mem.tail _ (List.Mem.head _)
    · exact List.Mem.tail _ (List.Mem.tail _ (List.Mem.head _))
  · simp only [List.mem_cons,List.not_mem_nil,or_false]
    rintro (h|h|h)
    · exact ⟨0,Subtype.ext (firstAtom_injective w C h.symm)⟩
    · exact ⟨1,Subtype.ext (firstAtom_injective w C h.symm)⟩
    · exact ⟨2,Subtype.ext (firstAtom_injective w C h.symm)⟩

def arms (f : Pass w C) : List H :=
  [(N).symm f.val, f.val, T ((N).symm f.val), T f.val]

private theorem flat_not_adjacent_to_itself (f : Pass w C) (inside : ¬onExterior D (pt f.val)) :
    ∀ d ∈ [(N).symm f.val, N f.val, T ((N).symm f.val), T f.val,
      N (T ((N).symm f.val)), N (T f.val)], d≠f.val := by
  let a := (N).symm f.val
  have na : N a=f.val := (N).apply_symm_apply _
  have real : f.val.val.1≠none := fun h => inside ⟨_,rfl,h⟩
  have st := f.property
  simp only [stop,decide_eq_false_iff_not,not_or] at st
  have distinct := actual_flat_neighbors_distinct D K hit (augmented_degree_two D C)
    (augmented_true D C) w.vertices w.size w.distinct w.boundary w.intersections w.exactParams
    w.vertex_mem f.val real st.2
  have own (d : H) : (N d).val.1=d.val.1 := next_owner D K hit d
  have ao := (own a).symm.trans (congrArg (fun d : H => d.val.1) na)
  have nl : (T a).val.1≠f.val.val.1 := fun eq => kernelTwin_other D K hit a (eq.trans ao.symm)
  have nr := kernelTwin_other D K hit f.val
  intro d hd eq
  simp only [List.mem_cons,List.not_mem_nil,or_false] at hd
  rcases hd with h|h|h|h|h|h <;> rw [h] at eq
  · exact distinct.1 (congrArg (pt) eq)
  · exact distinct.2.1 (congrArg (pt) eq.symm)
  · exact nl (congrArg (fun t : H => t.val.1) eq)
  · exact nr (congrArg (fun t : H => t.val.1) eq)
  · exact nl ((own _).symm.trans (congrArg (fun t : H => t.val.1) eq))
  · exact nr ((own _).symm.trans (congrArg (fun t : H => t.val.1) eq))

/-- Read the directed three edges of the single mismatch run in the exact
order used by addRun. The three real sites can have arbitrary locations
and the other stretches of the raw boundary can have arbitrary lengths. -/
theorem one_run
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (triple : ∀ a : Pass w C, degree D (pt a.val)=3)
    (f : Pass w C) (only : ∀ g : Pass w C, g=f)
    (inside : ¬onExterior D (pt f.val)) :
    let u := pt ((N).symm f.val)
    let v := pt f.val
    let z := pt (N f.val)
    ∃ names : Fin 3 ≃ Internal w C ext, ∀ i,
      ((E).p (names i).val,(E).q (names i).val)=![(u,z),(v,u),(z,v)] i := by
  obtain ⟨names,ends,ranges⟩ := isolated_run w C ext hX hp cover dis triple f inside (by
    intro d hd
    by_contra bad
    exact flat_not_adjacent_to_itself w C ext f inside d hd
      (congrArg Subtype.val (only ⟨d,Bool.eq_false_iff.mpr bad⟩)))
  refine ⟨Equiv.ofBijective names ⟨names.injective,?_⟩,ends⟩
  intro y
  apply (ranges y).mpr
  obtain ⟨g,choices⟩ := (unmatched_first w C ext y.val y.property.1).resolve_left y.property.2
  rw [only g] at choices
  simp only [List.mem_cons,List.not_mem_nil,or_false]
  tauto

/-- All disjoint Pass stars, on the same disk and with no restriction on
their number. Repeated physical endpoints of different stars are allowed. -/
theorem separate_runs
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (triple : ∀ a : Pass w C, degree D (pt a.val)=3)
    (inside : ∀ f : Pass w C, ¬onExterior D (pt f.val))
    (apart : ∀ f g : Pass w C, f≠g → ∀ d∈arms w C ext f, d∉arms w C ext g) :
    ∃ names : (Pass w C × Fin 3) ≃ Internal w C ext, ∀ f i,
      let a := (N).symm f.val
      ((E).p (names (f,i)).val,(E).q (names (f,i)).val)=
        ![(pt a,pt (N f.val)),(pt f.val,pt a),(pt (N f.val),pt f.val)] i := by
  have cut (f : Pass w C) := isolated_run w C ext hX hp cover dis triple f (inside f) (by
    intro d hd
    by_contra bad
    let g : Pass w C := ⟨d,Bool.eq_false_iff.mpr bad⟩
    by_cases eq : g=f
    · exact flat_not_adjacent_to_itself w C ext f (inside f) d hd (congrArg Subtype.val eq)
    have miss := apart f g (Ne.symm eq)
    have here : g.val∈arms w C ext g := by simp [arms]
    have pre : (N).symm g.val∈arms w C ext g := by simp [arms]
    simp only [List.mem_cons,List.not_mem_nil,or_false] at hd
    rcases hd with h|h|h|h|h|h
    · exact miss g.val (by change d∈_; simp [arms,h]) here
    · exact miss ((N).symm g.val) (by change (N).symm d∈_; simp [arms,h]) pre
    · exact miss g.val (by change d∈_; simp [arms,h]) here
    · exact miss g.val (by change d∈_; simp [arms,h]) here
    · exact miss ((N).symm g.val) (by change (N).symm d∈_; simp [arms,h]) pre
    · exact miss ((N).symm g.val) (by change (N).symm d∈_; simp [arms,h]) pre)
  choose names ends ranges using cut
  let join := fun u : Pass w C × Fin 3 => names u.1 u.2
  have member (f : Pass w C) (i : Fin 3) : firstAtom w C (names f i).val∈arms w C ext f := by
    have mem := (ranges f _).mp ⟨i,rfl⟩
    simp only [arms,List.mem_cons,List.not_mem_nil,or_false] at *
    tauto
  refine ⟨Equiv.ofBijective join ⟨?_,?_⟩,ends⟩
  · rintro ⟨f,i⟩ ⟨g,j⟩ he
    change names f i=names g j at he
    have fg : f=g := by
      by_contra ne
      exact apart f g ne _ (member f i) (he.symm ▸ member g j)
    subst g
    rw [(names f).injective he]
  · intro y
    obtain ⟨f,choices⟩ := (unmatched_first w C ext y.val y.property.1).resolve_left y.property.2
    have mem := (ranges f y).mpr (by simp only [List.mem_cons,List.not_mem_nil,or_false]; tauto)
    obtain ⟨i,he⟩ := mem
    exact ⟨(f,i),he⟩

end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.one_run

#print axioms PolygonDissection.ExteriorZeroLeaves.isolated_run

#print axioms PolygonDissection.ExteriorZeroLeaves.separate_runs
