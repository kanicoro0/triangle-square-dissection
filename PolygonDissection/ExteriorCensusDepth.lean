import PolygonDissection.ExteriorCensusSlices

namespace PolygonDissection.ExteriorPortWords.Search.WeightMasks

/-- Split the alternatives of the next descent, keeping the same original
pool, accumulator, and terminal predicate as filteredCover. -/
def depthSlice (width : Nat) (test : List Block → Bool) (k rem : Nat)
    (bs : List Block) (pool : List Block) (n r : Nat) :=
  if rem=0 then !(bs.any (fun b => b.limit>1)) || test bs else
    match k with
    | 0 => true
    | fuel+1 => pool.zipIdx.all fun (b,i) => i % n != r || (b.bits &&& lowMask rem)==0 ||
        filteredCover width test fuel (rem ^^^ b.bits) (b::bs) (nextPool width pool b)

theorem filtered_of_depth {width test k rem bs pool n} (pos : 0<n)
    (all : ∀ r : Fin n, depthSlice width test k rem bs pool n r=true) :
    filteredCover width test k rem bs pool=true := by
  by_cases zero : rem=0
  · cases k <;> simpa [depthSlice,filteredCover,zero] using all ⟨0,pos⟩
  cases k with
  | zero => simp [filteredCover,zero]
  | succ fuel =>
    rw [filteredCover,if_neg zero]
    apply List.all_eq_true.mpr; intro b hb
    obtain ⟨i,hi⟩ := List.getElem?_of_mem hb
    have t := all ⟨i%n,Nat.mod_lt _ pos⟩
    simp only [depthSlice,if_neg zero] at t
    simpa only [bne_self_eq_false,Bool.false_or] using
      List.all_eq_true.mp t _ (List.mk_mem_zipIdx_iff_getElem?.mpr hi)

def secondSlice (m : Model) (cert : List (List Block)) (n r u s : Nat) :=
  let rem := fullMask m.vertices.size
  match m.vertices.size with
  | 0 => true
  | k+1 => (groupedCatalog m).zipIdx.all fun (b,i) =>
    i%n != r || (b.bits &&& lowMask rem)==0 ||
      depthSlice m.leaves.length (fun bs => cert.contains bs) k (rem ^^^ b.bits) [b]
        (nextPool m.leaves.length (groupedCatalog m) b) u s

theorem census_of_seconds {m cert n r u} (pos : 0<u)
    (all : ∀ s : Fin u, secondSlice m cert n r u s=true) : censusSlice m cert n r=true := by
  unfold censusSlice
  cases eq : m.vertices.size with
  | zero => rfl
  | succ k =>
    apply List.all_eq_true.mpr; rintro ⟨b,i⟩ mem
    unfold firstBlock
    by_cases ix : i%n=r
    · by_cases clear : b.bits &&& lowMask (fullMask m.vertices.size)=0
      · simp [ix,clear]
      · simp only [ix,bne_self_eq_false,Bool.false_or,beq_eq_false_iff_ne.mpr clear]
        apply filtered_of_depth pos; intro s
        have h := all s
        unfold secondSlice at h
        simp only [eq] at h
        have hc := clear
        rw [eq] at hc
        simpa [ix,eq,hc] using List.all_eq_true.mp h (b,i) mem
    · simp [ix]

end PolygonDissection.ExteriorPortWords.Search.WeightMasks
#print axioms PolygonDissection.ExteriorPortWords.Search.WeightMasks.census_of_seconds
