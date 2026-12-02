import PolygonDissection.ExteriorRunModels

/-! A reflected search over the reduced profile. The geometry only needs
to supply a disjoint cover, an involutive pairing, positive paired lengths,
and the quotient bound. The weight suggestions are untrusted. -/
namespace PolygonDissection.ExteriorPortWords
namespace Search

structure Block where
  bits : Nat
  limit : Nat
  cut : Nat
  deriving Repr, Inhabited, DecidableEq

structure Pick where
  first : Nat
  second : Nat
  reverse : Bool
  deriving Repr, Inhabited, DecidableEq

inductive Ban where
  | half
  | anchor
  | cut (mask : Nat)
  deriving Repr, Inhabited, DecidableEq

def fullMask (n : Nat) := 2^n-1

def edgeCut (m : Model) (b : Nat) :=
  m.leaves.zipIdx.foldl (fun c (e,i) =>
    if b.testBit e.start != b.testBit e.finish then c ||| 2^i else c) 0

def internalEven (m : Model) (b : Nat) :=
  m.leaves.countP (fun e => b.testBit e.start && b.testBit e.finish) % 2 == 0

structure Part where
  bits : Nat
  charge : Int
  excess : Int
  deriving Inhabited, Repr, DecidableEq

def add (m : Model) (i : Nat) (a : Part) : Part :=
  ⟨a.bits ||| 2^i, a.charge+m.vertices[i]!.charge, a.excess+(m.vertices[i]!.degree:Int)-2⟩

def partials (m : Model) : List Nat → List Part
  | [] => [⟨0,0,0⟩]
  | i::is => let tail := partials m is; tail ++ tail.map (add m i)

def partOf (m : Model) (b : Nat) : List Nat → Part
  | [] => ⟨0,0,0⟩
  | i::is => if b.testBit i then add m i (partOf m b is) else partOf m b is

theorem partials_cover (m : Model) (b : Nat) (is : List Nat) :
    partOf m b is ∈ partials m is := by
  induction is with
  | nil => simp [partOf,partials]
  | cons i is ih =>
    by_cases h : b.testBit i
    · simp only [partOf,h,if_true,partials,List.mem_append,List.mem_map]
      exact Or.inr ⟨_,ih,rfl⟩
    · simp [partOf,partials,h,ih]

def blockOf (m : Model) (a b : Part) : Option Block := Id.run do
  let mask := a.bits ||| b.bits
  let d := a.excess+b.excess
  if mask=0 || a.charge+b.charge != 0 || d < -2 || d%2 != 0 then return none
  if !internalEven m mask then return none
  return some ⟨mask,(2+d/2).toNat,edgeCut m mask⟩

def indices (m : Model) (sq : Bool) :=
  (List.range m.vertices.size).filter fun i => m.vertices[i]!.disk == sq

def blockAt (m : Model) (mask : Nat) :=
  blockOf m (partOf m mask (indices m false)) (partOf m mask (indices m true))

def catalog (m : Model) :=
  let right := partials m (indices m true)
  (partials m (indices m false)).flatMap fun a => right.filterMap (blockOf m a)

theorem catalog_cover {m : Model} {bits : Nat} {b : Block} (h : blockAt m bits = some b) :
    b ∈ catalog m :=
  List.mem_flatMap.mpr ⟨_,partials_cover m bits _,List.mem_filterMap.mpr ⟨_,partials_cover m bits _,h⟩⟩

def evenBits (width x : Nat) := (List.range width).countP (fun k => x.testBit k) % 2 == 0

def possible (width rem : Nat) (prior : List Block) (b : Block) :=
  (b.bits &&& (rem &&& (rem ^^^ (rem-1)))) != 0 &&
  (rem &&& b.bits)==b.bits && prior.all (fun c => evenBits width (b.cut &&& c.cut))

/-- A concrete class cover, read in the order of the least remaining site. -/
inductive Cover (m : Model) : Nat → Nat → List Block → List Block → Prop where
  | done {k bs} (nonforest : bs.any (fun b : Block => b.limit>1)=true) : Cover m k 0 bs bs
  | step {k rem bs out b} (nonempty : rem ≠ 0) (admit : blockAt m b.bits = some b)
      (next : possible m.leaves.length rem bs b = true)
      (rest : Cover m k (rem ^^^ b.bits) (b::bs) out) : Cover m (k+1) rem bs out

def orderOK (m : Model) (bs : List Block) (rule : Ban) (p : Pick) : Bool := Id.run do
  let e := m.leaves[p.first]!
  let d := m.leaves[p.second]!
  match rule with
  | .half => if e.group=0 && d.group=0 && e.row=d.row && p.reverse then return false
  | .anchor => if e.group<2 && e.group=d.group && !p.reverse then return false
  | .cut mask => if mask.testBit e.group != mask.testBit d.group then return false
  let aligned := fun (i j : Nat) => bs.all fun b =>
    b.bits.testBit i == b.bits.testBit j && (!(b.bits.testBit i) || i != j || b.limit>1)
  return aligned e.start (if p.reverse then d.finish else d.start) &&
    aligned e.finish (if p.reverse then d.start else d.finish)

inductive Pairing (m : Model) (bs : List Block) (rule : Ban) :
    Nat → List Nat → List Pick → List Pick → Prop where
  | done {k ps} : Pairing m bs rule k [] ps ps
  | step {k i todo j z ps out} (partner : j ∈ todo) (ok : orderOK m bs rule ⟨i,j,z⟩=true)
      (rest : Pairing m bs rule k (todo.erase j) (⟨i,j,z⟩::ps) out) :
      Pairing m bs rule (k+1) (i::todo) ps out

def pairCheck (m : Model) (bs : List Block) (rule : Ban) (bad : List Pick → Bool) :
    Nat → List Nat → List Pick → Bool
  | _, [], ps => bad ps
  | 0, _::_, _ => true
  | k+1, i::todo, ps => todo.all fun j => [false,true].all fun z =>
    !(orderOK m bs rule ⟨i,j,z⟩) || pairCheck m bs rule bad k (todo.erase j) (⟨i,j,z⟩::ps)

theorem pairCheck_sound {m bs rule k left ps out} (bad : List Pick → Bool)
    (h : Pairing m bs rule k left ps out) (ok : pairCheck m bs rule bad k left ps = true) :
    bad out = true := by
  induction h with
  | @done k ps => cases k <;> exact ok
  | @step k i todo j z ps out hj ho _ ih =>
    have a := List.all_eq_true.mp ok j hj
    have b := List.all_eq_true.mp a z (by cases z <;> simp)
    apply ih
    simpa [ho] using b

def coverCheck (width : Nat) (cat : List Block) (reject : List Block → Bool) :
    Nat → Nat → List Block → Bool
  | k, rem, bs =>
    if rem=0 then !(bs.any (fun b => b.limit>1)) || reject bs else
    match k with
    | 0 => true
    | n+1 => cat.all fun b => !(possible width rem bs b) ||
      coverCheck width cat reject n (rem ^^^ b.bits) (b::bs)

theorem coverCheck_sound {m k rem bs out} (reject : List Block → Bool)
    (h : Cover m k rem bs out) (ok : coverCheck m.leaves.length (catalog m) reject k rem bs=true) :
    reject out=true := by
  induction h with
  | @done k bs hn => cases k <;> simpa [coverCheck,hn] using ok
  | @step k rem bs out b hn ha hb _ ih =>
    rw [coverCheck,if_neg hn] at ok
    apply ih
    simpa [hb] using List.all_eq_true.mp ok b (catalog_cover ha)

end Search
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.Search.coverCheck_sound
#print axioms PolygonDissection.ExteriorPortWords.Search.pairCheck_sound
