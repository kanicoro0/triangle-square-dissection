import PolygonDissection.ExteriorWitnessOrder

namespace PolygonDissection.ExteriorPortWords.Search
namespace Pick
def ends (p : Pick) := [p.first,p.second]
def swap (p : Pick) : Pick := ⟨p.second,p.first,p.reverse⟩
def normal (p : Pick) := if p.first≤p.second then p else p.swap

@[simp] theorem swap_swap (p : Pick) : p.swap.swap=p := by cases p; rfl

@[simp] theorem normal_swap (p : Pick) : p.swap.normal=p.normal := by
  rcases p with ⟨a,b,z⟩; by_cases h : a=b
  · subst b; rfl
  · simp only [normal,swap]; split_ifs <;> first | rfl | omega

theorem ends_swap (p : Pick) : p.swap.ends.Perm p.ends := List.Perm.swap .. 
end Pick

/-- Extract the complete multiset of used leaf occurrences from any
valid search derivation, along with the checks of the picks actually used. -/
theorem pairing_picks {m bs b k todo acc out} (h : Pairing m bs b k todo acc out) :
    ∃ added, out=added++acc ∧ (added.flatMap Pick.ends).Perm todo ∧
      ∀ p∈added, orderOK m bs b p=true := by
  induction h with
  | done => exact ⟨[],rfl,List.Perm.nil,by simp⟩
  | @step k i todo j z ps out mem ok _ ih =>
    obtain ⟨rest,rfl,perm,valid⟩ := ih
    let p : Pick := ⟨i,j,z⟩
    refine ⟨rest++[p],by simp [p],?_,?_⟩
    · simp only [List.flatMap_append,List.flatMap_cons,List.flatMap_nil,List.append_nil]
      exact (List.perm_append_comm.trans ((perm.cons j).cons i)).trans ((List.perm_cons_erase mem).symm.cons i)
    · intro v hv
      rcases List.mem_append.mp hv with hv|hv
      · exact valid v hv
      · obtain rfl := List.mem_singleton.mp hv; exact ok

theorem pairing_increasing {m bs b k todo acc out} (h : Pairing m bs b k todo acc out)
    (sorted : todo.Pairwise (· < ·)) (past : ∀ p∈acc, p.first<p.second) :
    ∀ p∈out, p.first<p.second := by
  induction h with
  | done => exact past
  | @step k i todo j z ps out mem ok rest ih =>
    obtain ⟨low,tail⟩ := List.pairwise_cons.mp sorted
    apply ih (tail.sublist (List.erase_sublist ..))
    intro p hp
    rcases List.mem_cons.mp hp with rfl|h
    · exact low _ mem
    · exact past p h

/-- A complete matching may be read in any required pivot order. Its
canonical picks retain every reversal bit and every multiplicity. -/
theorem pairing_reorder (m : Model) (bs : List Block) (ban : Ban)
    (k : Nat) (todo : List Nat) (picks acc : List Pick)
    (fuel : todo.length ≤ k) (nd : todo.Nodup)
    (perm : (picks.flatMap Pick.ends).Perm todo)
    (ok : ∀ p∈picks, orderOK m bs ban p=true ∧ orderOK m bs ban p.swap=true) :
    ∃ ps, Pairing m bs ban k todo acc (ps++acc) ∧ (ps.map Pick.normal).Perm (picks.map Pick.normal) := by
  classical
  induction k generalizing todo picks acc with
  | zero =>
    have z : todo=[] := List.length_eq_zero_iff.mp (by omega)
    subst todo
    cases picks with
    | nil => exact ⟨[],.done,List.Perm.nil⟩
    | cons p ps => have h := perm.length_eq; simp [Pick.ends] at h
  | succ k ih =>
    cases todo with
    | nil =>
      cases picks with
      | nil => exact ⟨[],.done,List.Perm.nil⟩
      | cons p ps => have h := perm.length_eq; simp [Pick.ends] at h
    | cons i rest =>
      obtain ⟨p,hp,member⟩ := List.mem_flatMap.mp (perm.mem_iff.mpr (List.mem_cons_self ..))
      let q := if p.first=i then p else p.swap
      have starts : q.first=i := by
        simp only [Pick.ends,List.mem_cons,List.not_mem_nil,or_false] at member
        dsimp [q]; split_ifs with h
        · exact h
        · exact member.resolve_left (Ne.symm h) |>.symm
      have pq : q.ends.Perm p.ends := by dsimp [q]; split_ifs <;> simp [Pick.ends_swap]
      have qOk : orderOK m bs ban q=true := by
        dsimp [q]; split_ifs
        · exact (ok p hp).1
        · exact (ok p hp).2
      have nq : q.normal=p.normal := by simp [q]; split_ifs <;> simp
      have moved := List.perm_cons_erase hp
      have both := ((pq.append_right ((picks.erase p).flatMap Pick.ends)).trans
        (moved.symm.flatMap_right Pick.ends)).trans perm
      change (q.first::q.second::(picks.erase p).flatMap Pick.ends).Perm (i::rest) at both
      rw [starts] at both
      have tail := (List.perm_cons _).mp both
      have jm := tail.mem_iff.mp (List.mem_cons_self ..)
      have tailPerm := (List.perm_cons _).mp (tail.trans (List.perm_cons_erase jm))
      have sz : (rest.erase q.second).length≤k := by simp only [List.length_cons] at fuel; exact (List.length_erase_le ..).trans (by omega)
      obtain ⟨ps,hps,preserve⟩ := ih (rest.erase q.second) (picks.erase p) (q::acc) sz
        ((List.nodup_cons.mp nd).2.erase _) tailPerm (fun v hv => ok v (List.mem_of_mem_erase hv))
      refine ⟨ps++[q],?_,?_⟩
      · have eq : q=⟨i,q.second,q.reverse⟩ := by rw [← starts]
        simp only [List.append_assoc,List.singleton_append]
        rw [eq] at qOk hps ⊢
        exact Pairing.step jm qOk hps
      · rw [List.map_append,List.map_singleton,nq]
        exact List.perm_append_comm.trans ((preserve.cons _).trans (moved.symm.map Pick.normal))

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.pairing_reorder
