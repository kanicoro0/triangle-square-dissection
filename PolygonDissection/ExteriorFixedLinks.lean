import PolygonDissection.ExteriorFixedBlocks
import PolygonDissection.ExteriorMatchingOrder
import PolygonDissection.ExteriorRows

namespace PolygonDissection.ExteriorPortWords.Search.SiteFixed

def unordered (p : Nat × Nat) := if p.1≤p.2 then p else p.swap
def links (m : Model) (p : Pick) := (sitePairs m p).map unordered

private def consistent (b : Block) (i j : Nat) :=
  b.bits.testBit i == b.bits.testBit j && (!(b.bits.testBit i) || i != j || b.limit>1)

private theorem symm_test (b : Block) (i j : Nat) : consistent b i j=consistent b j i := by
  by_cases h : i=j
  · subst j; rfl
  · have neq : (i != j)=true := bne_iff_ne.mpr h
    have rev : (j != i)=true := bne_iff_ne.mpr (Ne.symm h)
    cases hi : b.bits.testBit i <;> cases hj : b.bits.testBit j <;> simp [consistent,hi,hj,neq,rev]

private def aligned (bs : List Block) (a : Nat × Nat) := bs.all fun b => consistent b a.1 a.2

private theorem aligned_unordered (bs : List Block) (i j : Nat) :
    aligned bs (unordered (i,j))=aligned bs (i,j) := by
  by_cases h : i≤j
  · simp [unordered,h]
  · simp [unordered,h,aligned,symm_test _ j i]

private theorem order_character (m : Model) (bs : List Block) (rule : Ban) (p : Pick) :
    orderOK m bs rule p=true ↔ orderOK m [] rule p=true ∧ ∀ e∈links m p, aligned bs e=true := by
  have test (e : Nat × Nat) := aligned_unordered bs e.1 e.2
  have reduce : (∀ e∈links m p, aligned bs e=true) ↔ ∀ e∈sitePairs m p, aligned bs e=true := by
    constructor
    · intro h e he; exact (test e) ▸ h _ (List.mem_map_of_mem he)
    · intro h u hu
      obtain ⟨e,member,rfl⟩ := (show ∃ e∈sitePairs m p,unordered e=u from List.mem_map.mp hu)
      rw [show aligned bs (unordered e)=aligned bs e from test e]; exact h _ member
  rw [reduce]
  cases rule <;> cases z : p.reverse <;>
    simp only [links,sitePairs,z,Bool.false_eq_true,if_true,if_false,List.map_cons,List.map_nil,
      List.forall_mem_cons,List.forall_mem_nil,and_true,aligned_unordered,aligned,consistent,
      orderOK,Id.run,List.all_nil] <;> split_ifs <;> simp [Bool.and_eq_true]

private theorem aligned_blocks (n : Model) (bs : List Block) (e : Nat × Nat) :
    aligned (bs.map (block n)) e=aligned bs e := by
  simp [aligned,consistent,block,List.all_map,Function.comp_def]

theorem order_of_links {m n : Model} {p q : Pick} {rule} {bs}
    (same : (links m p).Perm (links n q)) (ban : orderOK m [] rule p=true → orderOK n [] rule q=true)
    (ok : orderOK m bs rule p=true) : orderOK n (bs.map (block n)) rule q=true := by
  obtain ⟨base,all⟩ := (order_character ..).mp ok
  exact (order_character ..).mpr ⟨ban base,fun e he => aligned_blocks n bs e ▸ all e (same.mem_iff.mpr he)⟩

private theorem lab_unordered (lab : Array Nat) (p : Nat × Nat) :
    (lab[(unordered p).1]! == lab[(unordered p).2]!) = (lab[p.1]! == lab[p.2]!) := by
  unfold unordered; split_ifs
  · rfl
  · apply Bool.eq_iff_iff.mpr; simp only [beq_iff_eq,Prod.fst_swap,Prod.snd_swap]; exact eq_comm

theorem invariant_iff (m : Model) (ps : List Pick) (lab : Array Nat) :
    invariant m ps lab=true ↔ ∀ p∈ps, ∀ e∈links m p, lab[e.1]! == lab[e.2]! := by
  simp only [invariant,List.all_eq_true]
  constructor
  · intro h p hp u hu
    obtain ⟨e,member,rfl⟩ := (show ∃ e∈sitePairs m p,unordered e=u from List.mem_map.mp hu)
    rw [lab_unordered]; exact h p hp e member
  · intro h p hp e he
    exact (lab_unordered lab e) ▸ h p hp _ (List.mem_map_of_mem he)

end PolygonDissection.ExteriorPortWords.Search.SiteFixed
#print axioms PolygonDissection.ExteriorPortWords.Search.SiteFixed.order_of_links
