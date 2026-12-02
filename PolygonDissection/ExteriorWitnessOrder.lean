import PolygonDissection.ExteriorFiniteCheck

/-! Bring an arbitrary class partition and an arbitrary endpoint involution to
the search order. The result retains the original classes and partner bits. -/
namespace PolygonDissection.ExteriorPortWords.Search

def hit (b : Block) (i : Nat) := b.bits.testBit i = true
def unionMask (bs : List Block) := bs.foldr (fun b a => b.bits ||| a) 0

theorem union_hit (bs : List Block) (i : Nat) :
    (unionMask bs).testBit i = true ↔ ∃ b ∈ bs, hit b i := by
  induction bs with
  | nil => simp [unionMask]
  | cons b bs ih =>
    change (b.bits ||| unionMask bs).testBit i = true ↔ _
    simp [Nat.testBit_or,ih,hit]

private theorem nonzero_hit {n : Nat} (hn : n ≠ 0) : ∃ i, n.testBit i=true := by
  by_contra! no
  apply hn
  apply Nat.eq_of_testBit_eq
  intro i
  simp [no]

private theorem low_nonzero {n : Nat} (hn : n≠0) : n &&& (n ^^^ (n-1)) ≠ 0 := by
  intro hz
  have eq : n &&& (n-1) = n := by
    apply Nat.eq_of_testBit_eq
    intro i
    have v := congrArg (fun a : Nat => a.testBit i) hz
    simp only [Nat.testBit_and,Nat.testBit_xor,Nat.zero_testBit] at v ⊢
    cases e : n.testBit i <;> cases f : (n-1).testBit i <;> simp_all
  have le : n &&& (n-1) ≤ n-1 := Nat.and_le_right
  omega

theorem cover_of_disjoint (m : Model) (all : List Block) (fuel : Nat)
    (len : all.length ≤ fuel) (nodup : all.Nodup)
    (nonempty : ∀ b ∈ all, b.bits ≠ 0)
    (allowed : ∀ b ∈ all, blockAt m b.bits = some b)
    (separate : ∀ b ∈ all, ∀ c ∈ all, b ≠ c → ∀ i, hit b i → ¬hit c i)
    (even : ∀ b ∈ all, ∀ c ∈ all, b ≠ c → evenBits m.leaves.length (b.cut &&& c.cut)=true)
    (rank : ∃ b ∈ all, 1<b.limit) :
    ∃ out, out.Perm all ∧ Cover m fuel (unionMask all) [] out := by
  suffices go : ∀ k rest seen, rest.length ≤ k → (rest++seen).Perm all →
      ∃ out, out.Perm all ∧ Cover m k (unionMask rest) seen out by
    exact go fuel all [] len (by simp)
  intro k
  induction k with
  | zero =>
    intro rest seen sz perm
    have he : rest=[] := List.length_eq_zero_iff.mp (by omega)
    subst rest
    simp only [List.nil_append] at perm
    obtain ⟨b,hb,hp⟩ := rank
    exact ⟨seen,perm,.done (List.any_eq_true.mpr ⟨b,perm.mem_iff.mpr hb,by simpa using hp⟩)⟩
  | succ k ih =>
    intro rest seen sz perm
    have memR {b} (h : b ∈ rest) : b ∈ all := perm.mem_iff.mp (List.mem_append_left _ h)
    have memS {b} (h : b ∈ seen) : b ∈ all := perm.mem_iff.mp (List.mem_append_right _ h)
    by_cases emp : rest=[]
    · subst rest
      simp only [List.nil_append] at perm
      obtain ⟨b,hb,hp⟩ := rank
      exact ⟨seen,perm,.done (List.any_eq_true.mpr ⟨b,perm.mem_iff.mpr hb,by simpa using hp⟩)⟩
    have nz : unionMask rest ≠ 0 := by
      obtain ⟨b,hb⟩ := List.exists_mem_of_ne_nil rest emp
      obtain ⟨i,hi⟩ := nonzero_hit (nonempty b (memR hb))
      have h := (union_hit rest i).mpr ⟨b,hb,hi⟩
      intro z; simp [z] at h
    obtain ⟨v,hv⟩ := nonzero_hit (low_nonzero nz)
    have vr : (unionMask rest).testBit v = true :=
      (Bool.and_eq_true_iff.mp (Nat.testBit_and .. ▸ hv)).1
    obtain ⟨b,br,bv⟩ := (union_hit rest v).mp vr
    have nd := perm.nodup_iff.mpr nodup
    have dr := List.nodup_append.mp nd
    have pr := List.perm_cons_erase br
    have moved : (rest.erase b ++ b::seen).Perm all := by
      apply List.Perm.trans _ perm
      exact ((List.perm_middle).trans ((pr.symm).append_right seen))
    have sm : (rest.erase b).length ≤ k := by
      have hl := pr.length_eq
      simp only [List.length_cons] at hl
      omega
    obtain ⟨out,po,co⟩ := ih (rest.erase b) (b::seen) sm moved
    have sub : (unionMask rest &&& b.bits) = b.bits := by
      apply Nat.eq_of_testBit_eq
      intro i
      rw [Nat.testBit_and]
      by_cases h : hit b i
      · rw [(union_hit rest i).mpr ⟨b,br,h⟩]; simp
      · simp [hit] at h; simp [h]
    have cut : (b.bits &&& (unionMask rest &&& (unionMask rest ^^^ (unionMask rest-1)))) ≠ 0 := by
      intro z
      have h := congrArg (fun n : Nat => n.testBit v) z
      change (b.bits &&& _).testBit v = (0:Nat).testBit v at h
      rw [Nat.testBit_and,hv,show b.bits.testBit v=true from bv] at h
      simp at h
    have next : possible m.leaves.length (unionMask rest) seen b = true := by
      simp only [possible,bne_iff_ne, Bool.and_eq_true,beq_iff_eq,List.all_eq_true]
      exact ⟨⟨cut,sub⟩,fun c hc => even b (memR br) c (memS hc)
        (fun eq => dr.2.2 br (eq ▸ hc))⟩
    have xor : unionMask rest ^^^ b.bits = unionMask (rest.erase b) := by
      apply Nat.eq_of_testBit_eq
      intro i
      rw [Nat.testBit_xor]
      by_cases h : hit b i
      · have old := (union_hit rest i).mpr ⟨b,br,h⟩
        have new : (unionMask (rest.erase b)).testBit i = false := by
          apply Bool.eq_false_iff.mpr
          intro y
          obtain ⟨c,hc,ci⟩ := (union_hit _ i).mp y
          obtain ⟨ne,cr⟩ := dr.1.mem_erase_iff.mp hc
          exact separate c (memR cr) b (memR br) ne i ci h
        rw [old,new,show b.bits.testBit i=true from h]; rfl
      · have no : b.bits.testBit i = false := Bool.eq_false_iff.mpr h
        simp only [no,Bool.xor_false]
        apply Bool.eq_iff_iff.mpr
        rw [union_hit,union_hit]
        constructor
        · rintro ⟨c,hc,ci⟩
          exact ⟨c,dr.1.mem_erase_iff.mpr ⟨fun eq => h (eq ▸ ci),hc⟩,ci⟩
        · rintro ⟨c,hc,ci⟩
          exact ⟨c,List.mem_of_mem_erase hc,ci⟩
    exact ⟨out,po,.step nz (allowed b (memR br)) next (xor.symm ▸ co)⟩

/-- Every fixed-point-free involution on the remaining leaves has a
search presentation. The flattened output contains exactly those leaves;
each orientation is read from the original endpoint witness. -/
theorem pairing_of_involution (m : Model) (bs : List Block) (rule : Ban)
    (mate : Nat → Nat) (rev : Nat → Bool) (k : Nat) (todo : List Nat) (acc : List Pick)
    (fuel : todo.length ≤ k) (nd : todo.Nodup)
    (closed : ∀ i ∈ todo, mate i ∈ todo)
    (inv : ∀ i ∈ todo, mate (mate i)=i) (free : ∀ i ∈ todo, mate i≠i)
    (order : ∀ i ∈ todo, orderOK m bs rule ⟨i,mate i,rev i⟩=true) :
    ∃ ps, Pairing m bs rule k todo acc (ps++acc) ∧
      (ps.flatMap (fun p => [p.first,p.second])).Perm todo ∧
      ∀ p ∈ ps, p.second=mate p.first ∧ p.reverse=rev p.first := by
  induction k generalizing todo acc with
  | zero =>
    have he : todo=[] := List.length_eq_zero_iff.mp (by omega)
    subst todo; exact ⟨[],.done,by simp,by simp⟩
  | succ k ih =>
    cases todo with
    | nil => exact ⟨[],.done,by simp,by simp⟩
    | cons i tail =>
      have mem : i ∈ i::tail := by simp
      have jmem : mate i ∈ tail := (List.mem_cons.mp (closed i mem)).resolve_left (free i mem)
      let rest := tail.erase (mate i)
      let p : Pick := ⟨i,mate i,rev i⟩
      have d := List.nodup_cons.mp nd
      have old {u} (h : u∈rest) : u∈i::tail := List.mem_cons_of_mem _ (List.mem_of_mem_erase h)
      have keep {u} (h : u∈rest) : mate u∈rest := by
        apply d.2.mem_erase_iff.mpr
        constructor
        · intro eq
          have same : u=i := (inv u (old h)).symm.trans ((congrArg mate eq).trans (inv i mem))
          exact d.1 (same ▸ List.mem_of_mem_erase h)
        · rcases List.mem_cons.mp (closed u (old h)) with eq|hs
          · exact ((d.2.mem_erase_iff.mp h).1 ((inv u (old h)).symm.trans (congrArg mate eq))).elim
          · exact hs
      have perm := List.perm_cons_erase jmem
      have sz : rest.length ≤ k := by
        have hl := perm.length_eq
        dsimp [rest]; simp only [List.length_cons] at hl fuel; omega
      obtain ⟨ys,hp,cover,ok⟩ := ih rest (p::acc) sz (d.2.erase _) (fun _ h => keep h)
        (fun u hu => inv u (old hu)) (fun u hu => free u (old hu)) (fun u hu => order u (old hu))
      refine ⟨ys++[p],?_,?_,?_⟩
      · simpa [List.append_assoc] using Pairing.step jmem (order i mem) hp
      · simp only [List.flatMap_append,List.flatMap_cons,List.flatMap_nil,List.append_nil]
        exact (List.perm_append_comm.trans ((cover.cons (mate i)).cons i)).trans (perm.symm.cons i)
      · intro q hq
        rcases List.mem_append.mp hq with h|h
        · exact ok q h
        · obtain rfl := List.mem_singleton.mp h; exact ⟨rfl,rfl⟩

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.cover_of_disjoint

#print axioms PolygonDissection.ExteriorPortWords.Search.pairing_of_involution
