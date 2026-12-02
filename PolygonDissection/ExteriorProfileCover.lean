import PolygonDissection.ExteriorPortWords
import Mathlib.Data.List.Rotate

namespace PolygonDissection.ExteriorPortWords

abbrev Word := List Side
abbrev ProfileIndex := Nat × Nat × Nat × Nat

def qCount (w : Word) := 4 - (w.map Side.cost).sum

def sites (w : Word) : List (Option Nat × Nat) :=
  (w.zipIdx).flatMap fun (s,i) => (some i,s.corner) :: s.interior.map (none,·)

def cuts (w : Word) := ((sites w).zipIdx.filter fun ((_,p),_) => p>0).map Prod.snd

def colors : Nat → List (List Nat)
  | 0 => [[]]
  | n+1 => (List.range 3).flatMap fun c => (colors n).map (c :: ·)

theorem colors_cover (l : List Nat) (bound : ∀ k ∈ l, k < 3) : l ∈ colors l.length := by
  induction l with
  | nil => simp [colors]
  | cons k l ih =>
    exact List.mem_flatMap.mpr ⟨k,List.mem_range.mpr (bound k (by simp)),
      List.mem_map.mpr ⟨l,ih (fun a ha => bound a (by simp [ha])),rfl⟩⟩

def between (a b k : Nat) : Bool :=
  if a≤b then a≤k && k≤b else a≤k || k≤b

/-- An exterior run includes both port sites. A double port at an original
corner touches even the third owner. Owner names are 0,1,2. -/
def allowedColors (tri : Bool) (w : Word) (l : List Nat) : Bool := Id.run do
  let ps := cuts w
  let n := ps.length
  let ix := List.range n
  if n<2 || l.length != n then return false
  if !ix.all (fun j => l[j]! != l[(j+1)%n]!) then return false
  let original := (sites w).zipIdx.filterMap fun ((c,p),k) => c.map fun i => (i,p,k)
  return (List.range 3).all fun color => Id.run do
    let touched := original.filterMap fun (i,p,k) =>
      if p=2 || ix.any (fun j => l[j]! == color && between ps[j]! ps[(j+1)%n]! k)
      then some i else none
    if tri then return touched.length==1
    return !(touched.contains 0 && touched.contains 2 || touched.contains 1 && touched.contains 3)

def colorable (tri : Bool) (w : Word) := (colors (cuts w).length).any (allowedColors tri w)

theorem colorable_of_owner (tri : Bool) (w : Word) (l : List Nat)
    (len : l.length=(cuts w).length) (bound : ∀ k ∈ l, k<3)
    (ok : allowedColors tri w l = true) : colorable tri w = true := by
  exact List.any_eq_true.mpr ⟨l,len ▸ colors_cover l bound,ok⟩

def cornerCount (w : Word) := (sites w).length

def chargeValue (w : Word) (f r : Nat) : Int :=
  (cornerCount w : Int) + 2*(qCount w : Int) - f - 2*r

def branchCount (t s : Word) (ft fs : Nat) :=
  (qCount t-ft)+(qCount s-fs)+((sites t++sites s).countP (fun v => v.2==2))

/-- Only the range of actual reflex triples is searched. -/
def compatible (t s : Word) (ft fs : Nat) : Bool :=
  ft ≤ qCount t && fs ≤ qCount s &&
  (if ft+fs=0 then (cornerCount t+cornerCount s)%2==0 else
    colorable true t && colorable false s &&
    (List.range (qCount t-ft+1)).any fun rt =>
      (List.range (qCount s-fs+1)).any fun rs => chargeValue t ft rt == chargeValue s fs rs) &&
  (ft+fs != 2 || branchCount t s ft fs>0)

theorem charge_test (t s : Word) {ft fs rt rs : Nat}
    (tr : rt ≤ qCount t-ft) (sr : rs ≤ qCount s-fs)
    (eq : chargeValue t ft rt = chargeValue s fs rs) :
    ((List.range (qCount t-ft+1)).any fun i =>
      (List.range (qCount s-fs+1)).any fun j => chargeValue t ft i == chargeValue s fs j)=true := by
  exact List.any_eq_true.mpr ⟨rt,List.mem_range.mpr (by omega),
    List.any_eq_true.mpr ⟨rs,List.mem_range.mpr (by omega),beq_iff_eq.mpr eq⟩⟩

def AtRotation (raw ref : Word) := ∃ k : Nat, raw.rotate k = ref

def checkedRotations : List Word → Array Word → List (Nat × Nat) → Bool
  | [], _, [] => true
  | w::ws, refs, (i,k)::ps =>
    (if h : i < refs.size then decide (w.rotate k = refs[i]) else false) &&
      checkedRotations ws refs ps
  | _, _, _ => false

theorem checkedRotations_cover (raw : List Word) (refs : Array Word) (witness : List (Nat × Nat))
    (checked : checkedRotations raw refs witness=true) {w : Word} (hw : w ∈ raw) :
    ∃ (i : Fin refs.size), AtRotation w refs[i] := by
  induction raw generalizing witness with
  | nil => simp at hw
  | cons a rest ih =>
    cases witness with
    | nil => simp [checkedRotations] at checked
    | cons p ps =>
      obtain ⟨i,k⟩ := p
      simp only [checkedRotations, Bool.and_eq_true] at checked
      rcases List.mem_cons.mp hw with rfl|ht
      · by_cases hi : i < refs.size
        · exact ⟨⟨i,hi⟩,k,of_decide_eq_true (by simpa only [dif_pos hi] using checked.1)⟩
        · simp [hi] at checked
      · exact ih ps checked.2 ht

def selected (ts ss : Array Word) (f : Nat) : List ProfileIndex :=
  (List.range ts.size).flatMap fun i => (List.range ss.size).flatMap fun j =>
    ((List.range (f+1)).filter (fun ft => compatible ts[i]! ss[j]! ft (f-ft))).map
      (fun ft => (i,j,ft,f-ft))

theorem selected_cover (ts ss : Array Word) (i : Fin ts.size) (j : Fin ss.size)
    (ft fs : Nat) (h : compatible ts[i] ss[j] ft fs = true) :
    (i.val,j.val,ft,fs) ∈ selected ts ss (ft+fs) := by
  apply List.mem_flatMap.mpr
  refine ⟨i.val,List.mem_range.mpr i.isLt,List.mem_flatMap.mpr ?_⟩
  refine ⟨j.val,List.mem_range.mpr j.isLt,List.mem_map.mpr ?_⟩
  refine ⟨ft,List.mem_filter.mpr ⟨List.mem_range.mpr (by omega),?_⟩,by simp⟩
  simpa [getElem!_pos,i.isLt,j.isLt] using h

end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.checkedRotations_cover
