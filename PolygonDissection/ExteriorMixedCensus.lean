import PolygonDissection.ExteriorOddCensus

namespace PolygonDissection.ExteriorPortWords.Search.OddDual
abbrev Job := List Block × Ban

def Job.Refuted (m : Model) (j : Job) := ∀ ps, Pairing m j.1 j.2 m.leaves.length
  (List.range m.leaves.length) [] ps → Metric m ps → SiteLaw m j.1 ps → False

def mixedRow (m : Model) (pool : Array Ready) (bs : List Block) (codes : Array Nat) (jobs : List Job) :=
  (bansFor m).zipIdx.all fun (b,k) =>
    let i := codes[k]!
    if i<pool.size then clear m bs b pool[i]!.req else jobs.contains (bs,b)

theorem mixed_rows {m : Model} {pool : Array Ready} {rows : List (List Block)}
    {data : List (List Block × Array Nat)} {jobs : List Job}
    (pre : ∀ i : Fin pool.size, checked m pool[i]=true) (names : data.map Prod.fst=rows)
    (ok : data.all (fun (bs,codes) => mixedRow m pool bs codes jobs)=true)
    (solved : ∀ j∈jobs, Job.Refuted m j) : Rejects m rows := by
  intro bs h b hb ps pa len sites
  rw [← names] at h
  obtain ⟨⟨_,c⟩,hm,rfl⟩ := List.mem_map.mp h
  obtain ⟨k,atK⟩ := List.getElem?_of_mem hb
  have test := List.all_eq_true.mp (List.all_eq_true.mp ok _ hm) _ (List.mk_mem_zipIdx_iff_getElem?.mpr atK)
  change (if c[k]! < pool.size then clear m _ b pool[c[k]!]!.req else jobs.contains (_,b))=true at test
  split at test
  · rename_i hi
    have good := Bool.and_eq_true_iff.mp (pre ⟨_,hi⟩)
    apply refute good.1 _ pa len
    rw [← beq_iff_eq.mp good.2]
    simpa only [getElem!_pos pool (c[k]!) hi] using test
  · exact solved _ (List.contains_iff_mem.mp test) ps pa len sites

end PolygonDissection.ExteriorPortWords.Search.OddDual
#print axioms PolygonDissection.ExteriorPortWords.Search.OddDual.mixed_rows
