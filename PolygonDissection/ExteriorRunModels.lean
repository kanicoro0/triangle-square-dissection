import PolygonDissection.ExteriorProfileData

/-! Concrete finite inputs for the exterior-only refutation. Internal runs
need just two signed sides; no elementary length variables or angular offsets
on internal leaves are used. Names shared between runs remain shared. -/
namespace PolygonDissection.ExteriorPortWords

structure Site where
  disk : Bool  -- false is triangle
  degree : Nat
  charge : Int
  deriving Repr, Inhabited, DecidableEq

structure Leaf where
  start : Nat
  finish : Nat
  group : Nat
  row : Nat
  negative : Bool
  deriving Repr, Inhabited, DecidableEq

structure Model where
  vertices : Array Site
  leaves : List Leaf
  groups : Nat
  deriving Repr, Inhabited, DecidableEq

private def diskData (disk : Bool) (w : Word) (f base : Nat) :
    Array Site × List Leaf × List Nat := Id.run do
  let tipWeight : Int := if disk then 3 else 2
  let sign : Int := if disk then -1 else 1
  let boundary := sites w
  let vs := boundary.map fun (c,p) =>
    let d := p+1
    Site.mk disk d (sign*((if c.isSome then tipWeight else 6)-6*(d:Int)))
  let sideNumbers := w.zipIdx.flatMap fun (s,i) => List.replicate (1+s.interior.length) i
  let es := sideNumbers.zipIdx.map fun (side,i) =>
    Leaf.mk (base+i) (base+(i+1)%boundary.length) (if disk then 1 else 0)
      (side+(if disk then 3 else 0)) false
  let ins := (List.range (qCount w)).map fun i => Site.mk disk (if i<f then 2 else 3) (-6*sign)
  return ((vs++ins).toArray,es,(List.range f).map (base+vs.length+·))

def base (p : ProfileIndex) : Model × List Nat := Id.run do
  let (i,j,ft,fs) := p
  let (tv,te,tf) := diskData false triangleWords[i]! ft 0
  let (sv,se,sf) := diskData true squareWords[j]! fs tv.size
  return (⟨tv++sv,te++se,2⟩,tf++sf)

def runs (m : Model) (stops : List Nat) : List (List (List Nat)) :=
  let separate := stops.map (fun i => [i])
  match stops with
  | [a,b] => if m.vertices[a]!.disk == m.vertices[b]!.disk then
      [separate,[[a,b]],[[b,a]]] else [separate]
  | _ => [separate]

def endpoint (m : Model) (s : List Nat) (i : Nat) : Bool :=
  i<m.vertices.size && m.vertices[i]!.disk == m.vertices[s.head!]!.disk &&
    m.vertices[i]!.degree≥2 && !s.contains i

def choicesAt (m : Model) (s : List Nat) : List (Option Nat) :=
  ((List.range m.vertices.size).filter (endpoint m s)).map some ++ [none]

theorem choicesAt_cover {m : Model} {s : List Nat} {a : Option Nat}
    (h : ∀ i, a = some i → endpoint m s i = true) : a ∈ choicesAt m s := by
  cases a with
  | none => simp [choicesAt]
  | some i =>
    have hi := h i rfl
    have hb : i < m.vertices.size := by
      simp only [endpoint,Bool.and_eq_true,decide_eq_true_eq] at hi
      exact hi.1.1.1
    simp [choicesAt,hb,hi]

def addEndpoint (vs : Array Site) (disk : Bool) : Option Nat → Array Site × Nat
  | some i => (vs,i)
  | none => (vs.push ⟨disk,2,0⟩,vs.size)

def maskCount (s : List Nat) := if s.length=1 then 1 else 2^s.length

def addRun (m : Model) (s : List Nat) (left right : Option Nat) (mask : Nat) :
    Option Model := Id.run do
  let disk := m.vertices[s.head!]!.disk
  let (vs,a) := addEndpoint m.vertices disk left
  let (ws,b) := addEndpoint vs disk right
  if a=b then return none
  let sites := a::s++[b]
  let es := [true,false].flatMap fun forward => Id.run do
    let breaks := (List.range s.length).filter fun k =>
      forward != (s.length==1 || mask.testBit k)
    let cuts := 0::breaks.map (·+1) ++ [s.length+1]
    return (cuts.zip cuts.tail).map fun (lo,hi) =>
      Leaf.mk sites[(if forward then lo else hi)]! sites[(if forward then hi else lo)]!
        m.groups (m.groups+5) (!forward)
  return some ⟨ws,m.leaves++es,m.groups+1⟩

def capacity (m : Model) : Bool :=
  (List.range m.vertices.size).all fun i =>
    let c := m.leaves.countP (fun e => e.start==i) + m.leaves.countP (fun e => e.finish==i)
    c≤2*m.vertices[i]!.degree && c%2==0

def finishRuns : Model → List (List Nat) → List Model
  | m, [] => if capacity m then [m] else []
  | m, s::ss => (choicesAt m s).flatMap fun a => (choicesAt m s).flatMap fun b =>
    (List.range (maskCount s)).flatMap fun mask =>
      match addRun m s a b mask with
      | none => []
      | some m' => finishRuns m' ss

/-- Inductive run readout. Endpoints choose actual previously named sites
or fresh ordinary bends. A later run can select either previously fresh end. -/
inductive Layout : Model → List (List Nat) → Model → Prop where
  | done {m} (cap : capacity m = true) : Layout m [] m
  | step {m s ss m' out a b mask}
      (left : ∀ i, a=some i → endpoint m s i=true)
      (right : ∀ i, b=some i → endpoint m s i=true)
      (side : mask < maskCount s)
      (valid : addRun m s a b mask = some m')
      (tail : Layout m' ss out) : Layout m (s::ss) out

theorem layout_cover {m ss out} (h : Layout m ss out) : out ∈ finishRuns m ss := by
  induction h with
  | done cap => simp [finishRuns,cap]
  | step left right side valid _ ih =>
    apply List.mem_flatMap.mpr
    refine ⟨_,choicesAt_cover left,List.mem_flatMap.mpr ⟨_,choicesAt_cover right,
      List.mem_flatMap.mpr ⟨_,List.mem_range.mpr side,?_⟩⟩⟩
    simpa [valid] using ih

def modelList (p : ProfileIndex) : List Model :=
  let (m,s) := base p
  (runs m s).flatMap (finishRuns m)

def allModels (f : Nat) : List Model := (recorded f).flatMap modelList

theorem model_cover {f p ss out} (index : p ∈ recorded f)
    (shape : ss ∈ runs (base p).1 (base p).2) (h : Layout (base p).1 ss out) :
    out ∈ allModels f :=
  List.mem_flatMap.mpr ⟨p,index,List.mem_flatMap.mpr ⟨ss,shape,layout_cover h⟩⟩

end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.model_cover
