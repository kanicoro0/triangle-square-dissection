import PolygonDissection.ExteriorLayoutArithmetic

namespace PolygonDissection.ExteriorPortWords.Search

/-- Each section fixes the first left endpoint of one run. Its contents retain
the order of the original generator, including all subsequent fresh endpoints. -/
def runSections (m : Model) : List (List Nat) → List (List Model)
  | [] => [finishRuns m []]
  | s::ss => (choicesAt m s).map fun a => (choicesAt m s).flatMap fun b =>
      (List.range (maskCount s)).flatMap fun mask =>
        match addRun m s a b mask with
        | none => []
        | some m' => finishRuns m' ss

theorem flatten_runSections (m : Model) (ss) : (runSections m ss).flatten = finishRuns m ss := by
  cases ss with
  | nil => simp [runSections]
  | cons s ss => rfl

def layoutSections (p : ProfileIndex) :=
  (runs (base p).1 (base p).2).flatMap (runSections (base p).1)

theorem flatten_layoutSections (p : ProfileIndex) : (layoutSections p).flatten=modelList p := by
  unfold layoutSections modelList
  generalize base p = d
  rcases d with ⟨m,s⟩
  change ((runs m s).flatMap (runSections m)).flatten = (runs m s).flatMap (finishRuns m)
  induction runs m s with
  | nil => rfl
  | cons ss rest ih => simp [List.flatten_append,flatten_runSections,ih]

def layoutPosition (retained : List Nat) (x : Model × Nat) :=
  retained.contains x.2 || !(x.1.vertices.size>12 && (List.range x.1.leaves.length).all fun j =>
    (List.range j).all fun i =>
      let a := x.1.leaves[i]!
      let b := x.1.leaves[j]!
      !((a.start==b.start && a.finish==b.finish) || (a.start==b.finish && a.finish==b.start)))

def sectionCheck (p : ProfileIndex) (retained : List Nat) (i start count : Nat) :=
  match (layoutSections p)[i]? with
  | none => false
  | some xs => xs.length==count && (xs.zipIdx start).all (layoutPosition retained)

def sectionRest (p : ProfileIndex) (retained : List Nat) (i start : Nat) :=
  (((layoutSections p).drop i).flatten.zipIdx start).all (layoutPosition retained)=true

theorem section_end {p retained i start} (h : (layoutSections p).length ≤ i) :
    sectionRest p retained i start := by simp [sectionRest,List.drop_eq_nil_of_le h]

theorem section_step {p retained i start count} (h : sectionCheck p retained i start count=true)
    (tail : sectionRest p retained (i+1) (start+count)) : sectionRest p retained i start := by
  unfold sectionCheck at h
  cases e : (layoutSections p)[i]? with
  | none => simp [e] at h
  | some xs =>
    simp only [e,Bool.and_eq_true_iff,beq_iff_eq] at h
    unfold sectionRest at *
    obtain ⟨bound,eq⟩ := List.getElem?_eq_some_iff.mp e
    rw [List.drop_eq_getElem_cons bound,eq,List.flatten_cons,List.zipIdx_append,List.all_append]
    exact Bool.and_eq_true_iff.mpr ⟨h.2, h.1.symm ▸ tail⟩

theorem finiteGate_of_sections {n i p retained} (idx : (recorded n)[i]?=some p)
    (cert : sectionRest p retained 0 0) : finiteLayoutGate n i retained=true := by
  simp only [sectionRest,List.drop_zero,flatten_layoutSections] at cert
  simpa only [finiteLayoutGate,idx] using cert

end PolygonDissection.ExteriorPortWords.Search
