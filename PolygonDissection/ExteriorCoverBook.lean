import PolygonDissection.ExteriorHeavyJobs
import PolygonDissection.ExteriorCensusSlices

namespace PolygonDissection.ExteriorPortWords.Search

/-- The producer may choose any separators. A positive leaf test compares
the entire partition, including the palette limits and the edge cuts. -/
inductive CoverBook where
  | empty
  | leaf (blocks : List Block)
  | split (pivot : Nat) (left right : CoverBook)

namespace CoverBook

def key (radix : Nat) (bs : List Block) : Nat :=
  bs.foldl (fun h b => h*radix+b.bits+1) 0

def accepts (k : Nat) (bs : List Block) : CoverBook → Bool
  | .empty => false
  | .leaf cs => decide (bs=cs)
  | .split p l r => if k<p then accepts k bs l else accepts k bs r

def Sound (m : Model) : CoverBook → Prop
  | .empty => True
  | .leaf bs => ∀ b∈bansFor m, OddDual.Job.Refuted m (bs,b)
  | .split _ l r => Sound m l ∧ Sound m r

theorem refutes {m t k bs} (sound : Sound m t) (hit : accepts k bs t=true) :
    ∀ b∈bansFor m, OddDual.Job.Refuted m (bs,b) := by
  induction t with
  | empty => contradiction
  | leaf cs => obtain rfl := of_decide_eq_true hit; exact sound
  | split p l r hl hr =>
    unfold accepts at hit
    split at hit
    · exact hl sound.1 hit
    · exact hr sound.2 hit

open private filtered_sound from PolygonDissection.ExteriorFilteredCover

/-- Partition the real first-block alternatives. The catalog slice need
only recognize the full original covers reached from its own alternatives. -/
def slice (m : Model) (t : CoverBook) (radix n r : Nat) :=
  match m.vertices.size with
  | 0 => true
  | k+1 =>
    let rem := fullMask (k+1)
    (groupedCatalog m).zipIdx.all fun (b,i) =>
      i%n != r || (b.bits &&& lowMask rem)==0 ||
        filteredCover m.leaves.length (fun bs => accepts (key radix bs) bs t)
          k (rem ^^^ b.bits) [b] (nextPool m.leaves.length (groupedCatalog m) b)

theorem exclude {m radix n} {book : CoverBook} (pos : 0<n)
    (sound : Sound m book) (tests : ∀ i : Fin n, slice m book radix n i=true)
    {b} (hb : b∈bansFor m) : ¬Candidate m b := by
  rintro ⟨bs,ps,co,pa,metric,sites⟩
  have all : filteredCover m.leaves.length (fun cs => accepts (key radix cs) cs book)
      m.vertices.size (fullMask m.vertices.size) [] (groupedCatalog m)=true := by
    cases eq : m.vertices.size with
    | zero => simp [fullMask,filteredCover]
    | succ k =>
      have nz : fullMask (k+1)≠0 := by
        unfold fullMask; have := Nat.two_pow_pos k; rw [Nat.pow_succ]; omega
      rw [filteredCover,if_neg nz]
      apply List.all_eq_true.mpr; intro c hc
      obtain ⟨i,hi⟩ := List.getElem?_of_mem hc
      have s := tests ⟨i%n,Nat.mod_lt _ pos⟩
      unfold slice at s; rw [eq] at s
      simpa only [bne_self_eq_false,Bool.false_or] using
        List.all_eq_true.mp s _ (List.mk_mem_zipIdx_iff_getElem?.mpr hi)
  have hit := filtered_sound _ co _ (fun _ h _ _ => grouped_cover h) all
  exact refutes sound hit b hb ps pa metric sites

end CoverBook
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.CoverBook.exclude
