import PolygonDissection.ExteriorSparseReplay

namespace PolygonDissection.ExteriorPortWords.Search

/-- Remove unusable blocks once at each descent. The catalog in a child
only contains blocks disjoint from the pivot and with even crossing count. -/
def nextPool (width : Nat) (pool : List Block) (b : Block) :=
  pool.filter fun c => b.bits &&& c.bits == 0 && evenBits width (c.cut &&& b.cut)

def filteredCover (width : Nat) (reject : List Block → Bool) :
    Nat → Nat → List Block → List Block → Bool
  | k, rem, bs, pool =>
    if rem=0 then !(bs.any (fun b => b.limit>1)) || reject bs else
    match k with
    | 0 => true
    | k+1 => pool.all fun b => (b.bits &&& lowMask rem)==0 ||
       filteredCover width reject k (rem ^^^ b.bits) (b::bs) (nextPool width pool b)

private theorem masks {a b c : Nat} (hb : a &&& b=b) (hc : (a ^^^ b) &&& c=c) :
    a &&& c=c ∧ b &&& c=0 := by
  constructor <;> apply Nat.eq_of_testBit_eq <;> intro i <;>
    have h₁ := congrArg (fun z : Nat => z.testBit i) hb <;>
    have h₂ := congrArg (fun z : Nat => z.testBit i) hc <;>
    simp only [Nat.testBit_and,Nat.testBit_xor,Nat.zero_testBit] at * <;>
    cases ea : a.testBit i <;> cases eb : b.testBit i <;> cases ec : c.testBit i <;> simp_all

private theorem filtered_sound {m k rem bs out} (reject : List Block → Bool)
    (co : Cover m k rem bs out) (pool : List Block)
    (contains : ∀ c, blockAt m c.bits=some c → rem &&& c.bits=c.bits →
      (∀ d∈bs, evenBits m.leaves.length (c.cut &&& d.cut)=true) → c∈pool)
    (ok : filteredCover m.leaves.length reject k rem bs pool=true) : reject out=true := by
  induction co generalizing pool with
  | @done k bs hn => cases k <;> simpa [filteredCover,hn] using ok
  | @step k rem bs out b hn admit next rest ih =>
    simp only [possible,Bool.and_eq_true,bne_iff_ne,beq_iff_eq,List.all_eq_true] at next
    obtain ⟨⟨pivot,sub⟩,pairs⟩ := next
    have hit := contains b admit sub pairs
    rw [filteredCover,if_neg hn] at ok
    apply ih (nextPool m.leaves.length pool b)
    · intro c member small even
      obtain ⟨old,clear⟩ := masks sub small
      exact List.mem_filter.mpr ⟨contains c member old (fun d hd => even d (by simp [hd])),
        Bool.and_eq_true_iff.mpr ⟨beq_iff_eq.mpr clear,even b (by simp)⟩⟩
    · simpa [lowMask,pivot] using List.all_eq_true.mp ok b hit

def filteredCheck (m : Model) (ys : List Weight) :=
  filteredCover m.leaves.length (fun bs => (bansFor m).all fun ban =>
    pairCheck m bs ban (terminal m ys bs) m.leaves.length (List.range m.leaves.length) [])
    m.vertices.size (fullMask m.vertices.size) [] (groupedCatalog m)

theorem filtered_refute {m ys} (ok : filteredCheck m ys=true) {ban} (hb : ban∈bansFor m) :
    ¬ Candidate m ban := by
  rintro ⟨bs,ps,co,pa,metric,sites⟩
  have hit := filtered_sound _ co _ (fun _ ha _ _ => grouped_cover ha) ok
  exact terminal_false (pairCheck_sound _ pa (List.all_eq_true.mp hit ban hb)) metric sites

def filteredRecord (f : Nat) (r : Record) :=
  decide (lookup f r.profile r.layout=some r.model) && filteredCheck r.model r.weights

theorem filtered_record_sound {f r m} (h : filteredRecord f r=true)
    (hm : lookup f r.profile r.layout=some m) {b} (hb : b∈bansFor m) : ¬Candidate m b := by
  obtain ⟨eq,checked⟩ := Bool.and_eq_true_iff.mp h
  obtain rfl := Option.some.inj (hm.symm.trans (of_decide_eq_true eq))
  exact filtered_refute checked hb

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.filtered_refute
