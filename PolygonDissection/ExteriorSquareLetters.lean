import PolygonDissection.ExteriorLetterCover

namespace PolygonDissection.ExteriorPortWords
open List
set_option maxRecDepth 12000

def segmentLetters : List Letter → List Nat × Word
  | [] => ([],[])
  | (c,p)::xs =>
    let (pre,w) := segmentLetters xs
    if c then ([],⟨p,pre⟩::w) else (p::pre,w)

private theorem restore (l : List Letter) :
    (segmentLetters l).1.map (false,·) ++ letters (segmentLetters l).2=l := by
  induction l with
  | nil => rfl
  | cons a xs ih =>
    obtain ⟨b,p⟩ := a
    cases eq : segmentLetters xs with
    | mk pre w =>
      rw [eq] at ih
      cases b <;> simp [segmentLetters,eq,letters] at ih ⊢ <;> exact ih

private theorem corner_length (w : Word) :
    ((letters w).map fun x => if x.1 then 1 else 0).sum = w.length := by
  induction w with
  | nil => rfl
  | cons s w ih => simpa [letters,List.map_map,Function.comp_def] using ((congrArg (1+·) ih).trans (Nat.add_comm 1 w.length))

private theorem port_sum (w : Word) : ((letters w).map Prod.snd).sum = (w.map Side.cost).sum := by
  induction w with
  | nil => rfl
  | cons s w ih => simpa [letters,Side.cost,List.map_map,Function.comp_def,Nat.add_assoc] using (congrArg ((s.corner+s.interior.sum)+·) ih)

private theorem allowed_of_letters {w : Word} (h : ∀ x∈letters w,
    x∈ ([(true,0),(true,1),(true,2),(false,1),(false,2)] : List Letter)) :
    ∀ s∈w, s.allowed false := by
  intro s hs
  have inc : ∀ x ∈ ((true,s.corner)::s.interior.map (false,·)), x ∈ letters w :=
    fun x hx => List.mem_flatMap.mpr ⟨s,hs,hx⟩
  refine ⟨?_,?_,by simp⟩
  · have := h _ (inc _ List.mem_cons_self); simp at this; change s.corner ≤ 2; omega
  · intro k hk
    have := h _ (inc _ (List.mem_cons_of_mem _ (List.mem_map.mpr ⟨k,hk,rfl⟩)))
    simpa using this

private theorem positive_sites {w : Word} (good : ∀ s∈w, s.allowed false) :
    (letters w).countP (fun x => 0<x.2) = portSites w := by
  induction w with
  | nil => rfl
  | cons s w ih =>
    have pos : s.interior.countP (fun k => 0<k) = s.interior.length := by
      apply List.countP_eq_length.mpr
      intro k hk; have hk' := (good s List.mem_cons_self).2.1 k hk
      simpa using (show 0<k by omega)
    specialize ih (fun j hj => good j (List.mem_cons_of_mem _ hj))
    simp only [letters,List.flatMap_cons,List.cons_append,List.countP_cons,
      List.countP_append,List.countP_map] at ih ⊢
    change ((w.flatMap _).countP _ = _) at ih
    change ((s.interior.countP (fun k => 0<k) + _) + _) = _
    rw [pos,ih]
    simp [portSites]
    split_ifs <;> omega

private theorem letters_rotate {w : Word} (k : Nat) :
    List.IsRotated (letters w) (letters (w.rotate k)) := by
  let n := k%w.length
  have src : letters w = letters (w.take n) ++ letters (w.drop n) := by
    unfold letters
    rw [← List.flatMap_append, List.take_append_drop]
  rw [List.rotate_eq_drop_append_take_mod,src]
  simpa only [letters,List.flatMap_append] using (List.isRotated_append (l:=letters (w.take n)) (l':=letters (w.drop n)))

theorem square_letter_cover {l : List Letter}
    (allowed : ∀ x∈l, x∈ ([(true,0),(true,1),(true,2),(false,1),(false,2)] : List Letter))
    (corners : (l.map fun x => if x.1 then 1 else 0).sum=4)
    (budget : (l.map Prod.snd).sum ≤ 4)
    (both : 2 ≤ l.countP (fun x => 0<x.2))
    (side : ∃ k, (false,k)∈l) :
    ∃ i : Fin squareWords.size, List.IsRotated l (letters squareWords[i]) := by
  have has : ∃ k, (true,k)∈l := by
    by_contra no
    have z : (l.map fun x => if x.1 then 1 else 0).sum=0 := by
      apply List.sum_eq_zero
      rintro v hv
      obtain ⟨⟨b,k⟩,mem,rfl⟩ := List.mem_map.mp hv
      cases b with
      | false => rfl
      | true => exact False.elim (no ⟨k,mem⟩)
    omega
  obtain ⟨k,left,right,rfl⟩ := has.imp (fun _ h => List.mem_iff_append.mp h)
  let tail := right++left
  let w := Side.mk k (segmentLetters tail).1 :: (segmentLetters tail).2
  have shape : letters w=(true,k)::tail := by
    exact congrArg ((true,k)::·) (restore tail)
  have rot : List.IsRotated (left++(true,k)::right) (letters w) := by
    rw [shape]; exact List.isRotated_append
  have good := allowed_of_letters (w:=w) (fun a ha => allowed _ (rot.mem_iff.mpr ha))
  have len := (corner_length w).symm.trans ((rot.perm.map _).sum_eq.symm.trans corners)
  have cost := (port_sum w).symm.trans (rot.perm.map Prod.snd).sum_eq.symm
  have hsites := (positive_sites good).symm.trans (rot.perm.countP_eq _).symm
  have le : 2 ≤ (w.map Side.cost).sum := by
    have bound (j : List Letter) : j.countP (fun x => 0<x.2) ≤ (j.map Prod.snd).sum := by
      induction j with
      | nil => simp
      | cons x xs ih => simp [List.countP_cons]; split_ifs <;> omega
    exact (by omega : 2 ≤ (left++(true,k)::right).countP (fun x => 0<x.2)) |>.trans
      ((bound _).trans_eq cost.symm)
  obtain ⟨v,hv⟩ := side
  obtain ⟨s,hs,mem⟩ := List.mem_flatMap.mp (rot.mem_iff.mp hv)
  have interior : s.interior≠[] := by
    intro he; simp [he] at mem
  obtain ⟨i,n,eq⟩ := square_covered w (outer_cover false _ len good
    (by omega) (by omega) ⟨s,hs,interior⟩ (by omega))
  refine ⟨i,?_⟩
  rw [← eq]
  exact rot.trans (letters_rotate n)

end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.square_letter_cover
