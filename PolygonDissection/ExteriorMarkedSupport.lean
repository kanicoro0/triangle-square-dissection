import PolygonDissection.ExteriorGroupedJobs
import PolygonDissection.ExteriorPackedSupport

namespace PolygonDissection.ExteriorPortWords.Search.OddDual.Marked
open private aligned consistent from PolygonDissection.ExteriorFixedLinks

/-- Compare the entire membership signature at once. The second field
records whether a link may return to this very site. -/
structure Mark where
  bits : Nat
  loop : Bool
  deriving Inhabited

def mark : List Block → Nat → Mark
  | [],_ => ⟨0,true⟩
  | b::bs,i =>
    let tail := mark bs i
    ⟨Nat.bit (b.bits.testBit i) tail.bits,
     (!b.bits.testBit i || decide (b.limit>1)) && tail.loop⟩

def link (u v : Mark) (i j : Nat) := u.bits == v.bits && (i != j || u.loop)

private theorem bitEq (a b : Bool) (x y : Nat) :
    (Nat.bit a x == Nat.bit b y) = ((a==b) && (x==y)) := by
  apply Bool.eq_iff_iff.mpr
  simp only [Bool.and_eq_true,beq_iff_eq]
  constructor
  · intro h
    exact ⟨by simpa using congrArg (fun z : Nat => z.testBit 0) h,
      by simpa using congrArg (fun z : Nat => z >>> 1) h⟩
  · rintro ⟨rfl,rfl⟩; rfl

theorem link_eq (bs : List Block) (i j : Nat) :
    link (mark bs i) (mark bs j) i j=aligned bs (i,j) := by
  induction bs with
  | nil => simp [mark,link,aligned]
  | cons b bs ih =>
    unfold link at ih ⊢
    simp only [mark,bitEq,aligned,List.all_cons,consistent] at ih ⊢
    by_cases eq : i=j
    · subst j; simp_all [Bool.and_assoc,Bool.and_left_comm,Bool.and_comm]
    · simp_all [bne_iff_ne.mpr eq,Bool.and_assoc,Bool.and_left_comm,Bool.and_comm]

structure Row where
  pick : Pick
  u : Nat
  v : Nat
  x : Nat
  y : Nat
  deriving Inhabited, DecidableEq

def row (m : Model) (p : Pick) : Row :=
  let a := m.leaves[p.first]!
  let b := m.leaves[p.second]!
  ⟨p,a.start,(if p.reverse then b.finish else b.start),
     a.finish,(if p.reverse then b.start else b.finish)⟩

def rows (m : Model) := (Packed.allPicks m).map (row m)

def accepts (get : Nat → Mark) (r : Row) :=
  link (get r.u) (get r.v) r.u r.v && link (get r.x) (get r.y) r.x r.y

private theorem accepts_eq (m : Model) (bs : List Block) (p : Pick) :
    accepts (mark bs) (row m p)=orderOK m bs (.cut 0) p := by
  simp only [accepts,row,link_eq,aligned,consistent]
  simp [orderOK,Id.run]

def cached (n : Nat) (f : Nat → Mark) :=
  let a := Array.ofFn (n:=n) (fun i => f i)
  fun i => a.getD i (f i)

private theorem cached_eq (n) (f : Nat → Mark) : cached n f=f := by
  funext i
  by_cases h : i<n <;> simp [cached,Array.getD,h]

def picks (m : Model) (table : List Row) (bs : List Block) :=
  let get := cached m.vertices.size (mark bs)
  (table.filter (accepts get)).map Row.pick

theorem picks_eq (m : Model) (bs : List Block) :
    picks m (rows m) bs=support m bs (.cut 0) := by
  simp only [picks,cached_eq,rows,List.filter_map,List.map_map,Function.comp_def,
    accepts_eq]
  simp [Packed.allPicks,support,List.filter_flatMap,row]

def test (m : Model) (table : List Row) (nodes : Array Node) (fuel : Nat)
    (g : PartitionJobs) : Bool :=
  let S := picks m table g.1
  let has := fun (b : Ban) => g.2.any fun r => decide (r.1=b)
  (has (.cut 0) || (bansFor m).all (fun b => oddBan m b || has b)) &&
    g.2.all fun (b,k) => tree m g.1 nodes fuel k
      (if b = .cut 0 then S else S.filter (orderOK m [] b))

theorem rejects {m table nodes fuel} {gs : List PartitionJobs} (correct : table=rows m)
    (ok : gs.all (test m table nodes fuel)=true) :
    Rejects m (gs.map Prod.fst) := by
  apply rejects_partitionTests (nodes:=nodes) (fuel:=fuel)
  have eq : test m table nodes fuel=partitionTest m nodes fuel := by
    funext g
    simp only [correct,test,picks_eq,partitionTest]
  rwa [eq] at ok

end PolygonDissection.ExteriorPortWords.Search.OddDual.Marked
#print axioms PolygonDissection.ExteriorPortWords.Search.OddDual.Marked.rejects
