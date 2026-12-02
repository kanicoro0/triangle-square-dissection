import PolygonDissection.ExteriorRunModels

namespace PolygonDissection.ExteriorPortWords

private theorem run_size {m n s a b k} (h : addRun m s a b k = some n) :
    m.vertices.size ≤ n.vertices.size := by
  cases a <;> cases b <;>
    simp only [addRun,addEndpoint,Id.run] at h <;> split at h <;>
    simp_all <;> subst n <;> simp <;> omega

private theorem finish_size {n : Model} (ss : List (List Nat)) (m : Model)
    (h : n ∈ finishRuns m ss) : m.vertices.size ≤ n.vertices.size := by
  induction ss generalizing m with
  | nil =>
    simp only [finishRuns] at h
    split at h <;> simp_all
  | cons s ss ih =>
    obtain ⟨a,_,as⟩ := List.mem_flatMap.mp h
    obtain ⟨b,_,bs⟩ := List.mem_flatMap.mp as
    obtain ⟨k,_,ks⟩ := List.mem_flatMap.mp bs
    cases eq : addRun m s a b k with
    | none => simp [eq] at ks
    | some next => exact (run_size eq).trans (ih next (by simpa [eq] using ks))

theorem base_size_le {p m} (h : m ∈ modelList p) : (base p).1.vertices.size ≤ m.vertices.size := by
  obtain ⟨ss,_,inc⟩ := List.mem_flatMap.mp h
  exact finish_size ss _ inc

end PolygonDissection.ExteriorPortWords
