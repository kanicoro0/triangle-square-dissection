import PolygonDissection.ExteriorOddDual

namespace PolygonDissection.ExteriorPortWords.Search.OddDual

structure Ready where
  witness : Witness
  req : List (Nat × Nat)
  deriving Inhabited

def checked (m : Model) (r : Ready) :=
  head m r.witness && r.req==requests m r.witness

/-- A row selects a prepared witness for each original ban. zipIdx keeps
the ban itself in the test, so a repeated or short suggestion cannot omit it. -/
def rowOK (m : Model) (pool : Array Ready) (bs : List Block) (codes : Array Nat) :=
  (bansFor m).zipIdx.all fun (b,k) =>
    let i := codes[k]!
    decide (i<pool.size) && clear m bs b pool[i]!.req

theorem row_refute {m bs b ps codes pool} (pre : ∀ i : Fin pool.size, checked m pool[i]=true)
    (row : rowOK m pool bs codes=true) (ban : b∈bansFor m)
    (pa : Pairing m bs b m.leaves.length (List.range m.leaves.length) [] ps) (len : Metric m ps) : False := by
  obtain ⟨j,atJ⟩ := List.getElem?_of_mem ban
  have mem := List.mk_mem_zipIdx_iff_getElem?.mpr atJ
  have h := Bool.and_eq_true_iff.mp (List.all_eq_true.mp row _ mem)
  have idx := of_decide_eq_true h.1
  let i : Fin pool.size := ⟨codes[j]!,idx⟩
  have data := Bool.and_eq_true_iff.mp (pre i)
  apply refute data.1 _ pa len
  rw [← beq_iff_eq.mp data.2]
  change clear m bs b pool[codes[j]!].req=true
  have lt : codes[j]! < pool.size := idx
  simpa only [getElem!_pos pool (codes[j]!) lt] using h.2

def batch (m : Model) (pool : Array Ready) (data : List (List Block × Array Nat)) :=
  data.all fun (bs,codes) => rowOK m pool bs codes

theorem exclude {m : Model} {census : List (List Block)} {data : List (List Block × Array Nat)} {pool : Array Ready}
    (covers : WeightMasks.coversCheck m census=true) (table : data.map Prod.fst=census)
    (pre : ∀ i : Fin pool.size, checked m pool[i]=true) (ok : batch m pool data=true)
    {b} (ban : b∈bansFor m) : ¬ Candidate m b := by
  rintro ⟨bs,ps,co,pa,len,_⟩
  have mem := WeightMasks.listed covers co
  rw [← table] at mem
  obtain ⟨⟨_,codes⟩,inData,rfl⟩ := List.mem_map.mp mem
  exact row_refute pre (List.all_eq_true.mp ok _ inData) ban pa len

/-- Compatible with existing mask-replay chunks. Each already checked
chunk is consumed through its original kernel theorem. -/
def Rejects (m : Model) (rows : List (List Block)) :=
  ∀ bs∈rows, ∀ b∈bansFor m, ∀ ps, Pairing m bs b m.leaves.length (List.range m.leaves.length) [] ps →
    Metric m ps → SiteLaw m bs ps → False

theorem join {m a b} (l : Rejects m a) (r : Rejects m b) : Rejects m (a++b) :=
  fun bs h => (List.mem_append.mp h).elim (l bs) (r bs)

theorem of_rows {m : Model} {pool : Array Ready} {rows : List (List Block)} {data : List (List Block × Array Nat)} (pre : ∀ i : Fin pool.size, checked m pool[i]=true)
    (names : data.map Prod.fst=rows) (valid : batch m pool data=true) : Rejects m rows := by
  intro bs h b hb ps pa metric _
  rw [← names] at h
  obtain ⟨⟨_,c⟩,hm,rfl⟩ := List.mem_map.mp h
  exact row_refute pre (List.all_eq_true.mp valid _ hm) hb pa metric

theorem of_masks {m : Model} {ys : List Weight} {table : Array (Array (Nat × Nat))} {rows : List (List Block)} (w : ∀ i<m.leaves.length, ∀ j<m.leaves.length,
    (table[i]!)[j]! =WeightMasks.signs m ys i j) (ok : WeightMasks.batch m ys table rows=true) :
    Rejects m rows := fun bs h b hb _ pa len sites =>
  WeightMasks.match_false w pa (List.all_eq_true.mp (List.all_eq_true.mp ok bs h) b hb) len sites

theorem of_census {m census} (covered : WeightMasks.coversCheck m census=true)
    (all : Rejects m census) {b} (hb : b∈bansFor m) : ¬Candidate m b := by
  rintro ⟨bs,ps,co,pa,len,sites⟩
  exact all bs (WeightMasks.listed covered co) b hb ps pa len sites

end PolygonDissection.ExteriorPortWords.Search.OddDual
#print axioms PolygonDissection.ExteriorPortWords.Search.OddDual.exclude
