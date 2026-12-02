import PolygonDissection.ExteriorMaskCertificate
import Mathlib.Data.List.Enum

namespace PolygonDissection.ExteriorPortWords.Search.WeightMasks

def firstBlock (m : Model) (cert : List (List Block)) (k : Nat) (b : Block) :=
  let rem := fullMask m.vertices.size
  (b.bits &&& lowMask rem)==0 || filteredCover m.leaves.length (fun bs => cert.contains bs)
    k (rem ^^^ b.bits) [b] (nextPool m.leaves.length (groupedCatalog m) b)

/-- Residues of the index in the actual kernel catalog distribute the
complete first-block alternatives, even when many low mask bits coincide. -/
def censusSlice (m : Model) (cert : List (List Block)) (n r : Nat) :=
  match m.vertices.size with
  | 0 => true
  | k+1 => (groupedCatalog m).zipIdx.all fun (b,i) => i % n != r || firstBlock m cert k b

theorem covers_of_slices {m cert n} (pos : 0<n) (tests : ∀ r : Fin n, censusSlice m cert n r=true) :
    coversCheck m cert=true := by
  unfold coversCheck
  cases hk : m.vertices.size with
  | zero => simp [fullMask,filteredCover]
  | succ k =>
    have nz : fullMask (k+1)≠0 := by
      unfold fullMask; have := Nat.two_pow_pos k; rw [Nat.pow_succ]; omega
    rw [filteredCover,if_neg nz]
    apply List.all_eq_true.mpr; intro b hb
    obtain ⟨i,hi⟩ := List.getElem?_of_mem hb
    have h := tests ⟨(i % n),Nat.mod_lt _ pos⟩
    unfold censusSlice at h; rw [hk] at h
    have atB := List.all_eq_true.mp h _ (List.mk_mem_zipIdx_iff_getElem?.mpr hi)
    simpa only [bne_self_eq_false,Bool.false_or,firstBlock,hk] using atB

theorem slice_halves {m cert n r} (pos : 0<n) (lo : censusSlice m cert (2*n) r=true)
    (hi : censusSlice m cert (2*n) (r+n)=true) : censusSlice m cert n r=true := by
  unfold censusSlice at *
  cases size : m.vertices.size with
  | zero => rfl
  | succ k =>
    rw [size] at lo hi
    apply List.all_eq_true.mpr; rintro ⟨b,i⟩ mem
    by_cases hit : (i % n)=r
    · have sub : (i % (2*n))=r ∨ (i % (2*n))=r+n := by
        have h : (i % (2*n)) % n=r := by rw [Nat.mod_mod_of_dvd _ (dvd_mul_left n 2),hit]
        have le := Nat.mod_lt i (show 0<2*n by omega)
        by_cases small : (i % (2*n))<n
        · exact Or.inl ((Nat.mod_eq_of_lt small).symm.trans h)
        · right; have l : (i % (2*n))-n<n := by omega
          rw [Nat.mod_eq_sub_mod (by omega : n ≤ (i % (2*n))),Nat.mod_eq_of_lt l] at h
          omega
      rcases sub with h|h
      · simpa [h,hit] using List.all_eq_true.mp lo _ mem
      · simpa [h,hit] using List.all_eq_true.mp hi _ mem
    · simp [hit]
end PolygonDissection.ExteriorPortWords.Search.WeightMasks
#print axioms PolygonDissection.ExteriorPortWords.Search.WeightMasks.covers_of_slices
