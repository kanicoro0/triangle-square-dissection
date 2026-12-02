import Mathlib.Data.List.Basic
import Mathlib.Tactic

/-! Exterior ports in side order. Start at any original target corner and walk
in the chosen cyclic sense. A side contains its initial corner port count and
the positive port counts of the successive open-side sites. -/
namespace PolygonDissection.ExteriorPortWords

structure Side where
  corner : Nat
  interior : List Nat
  deriving DecidableEq, Repr, Inhabited, BEq

def Side.cost (s : Side) := s.corner + s.interior.sum

/-- Positive parts, each at most two, with sum at most the fuel. -/
def parts : Nat → List (List Nat)
  | 0 => [[]]
  | 1 => [[],[1]]
  | n+2 => [] :: ((parts (n+1)).map (1 :: ·) ++ (parts n).map (2 :: ·))

theorem parts_cover {l : List Nat} (bounds : ∀ k ∈ l, k = 1 ∨ k = 2)
    (n : Nat) (budget : l.sum ≤ n) : l ∈ parts n := by
  induction l generalizing n with
  | nil => cases n with
           | zero => decide
           | succ n => cases n <;> simp [parts]
  | cons k ks ih =>
    have hb := bounds k (List.mem_cons_self ..)
    have ht : ∀ j ∈ ks, j=1 ∨ j=2 := fun j hj => bounds j (List.mem_cons_of_mem _ hj)
    simp only [List.sum_cons] at budget
    rcases hb with rfl|rfl
    · cases n with
      | zero => omega
      | succ n =>
        have hh := ih ht n (by omega)
        cases n with
        | zero =>
          simp only [parts,List.mem_singleton] at hh
          simp [hh,parts]
        | succ n => simp [parts,hh]
    · cases n with
      | zero => omega
      | succ n =>
        cases n with
        | zero => omega
        | succ n => simp [parts,ih ht n (by omega)]

def Side.allowed (tri : Bool) (s : Side) : Prop :=
  s.corner ≤ (if tri then 0 else 2) ∧ (∀ k ∈ s.interior, k=1 ∨ k=2) ∧
    (tri=true → s.interior ≠ [])

def choices (tri : Bool) (n : Nat) : List Side :=
  (List.range ((if tri then 0 else 2) + 1)).flatMap fun c =>
    if c ≤ n then ((parts (n-c)).filter fun l => !tri || !l.isEmpty).map (Side.mk c)
    else []

theorem choices_cover (tri : Bool) (s : Side) (n : Nat) (h : s.allowed tri)
    (hn : s.cost ≤ n) : s ∈ choices tri n := by
  rcases s with ⟨c,l⟩
  obtain ⟨hc,hp,hi⟩ := h
  dsimp at hc hp hi
  change c+l.sum ≤ n at hn
  apply List.mem_flatMap.mpr
  refine ⟨c,List.mem_range.mpr (by omega),?_⟩
  rw [if_pos (show c ≤ n by omega)]
  apply List.mem_map.mpr
  refine ⟨l,List.mem_filter.mpr ⟨parts_cover hp _ (by omega),?_⟩,rfl⟩
  cases tri <;> cases l <;> simp_all

def words (tri : Bool) : Nat → Nat → List (List Side)
  | 0, _ => [[]]
  | d+1, n => (choices tri n).flatMap fun s =>
    (words tri d (n-s.cost)).map (s :: ·)

theorem words_cover (tri : Bool) (w : List Side) (n : Nat)
    (ha : ∀ s ∈ w, s.allowed tri) (hc : (w.map Side.cost).sum ≤ n) :
    w ∈ words tri w.length n := by
  induction w generalizing n with
  | nil => simp [words]
  | cons s w ih =>
    simp only [List.map_cons,List.sum_cons] at hc
    apply List.mem_flatMap.mpr
    refine ⟨s,choices_cover tri s n (ha s (by simp)) (by omega),?_⟩
    exact List.mem_map.mpr ⟨w,ih _ (fun j hj => ha j (by simp [hj])) (by omega),rfl⟩

/-- Number of sites with at least one port. -/
def portSites (w : List Side) := (w.map fun s =>
  s.interior.length + (if s.corner=0 then 0 else 1)).sum

def outer (tri : Bool) : List (List Side) :=
  (words tri (if tri then 3 else 4) 4).filter fun w =>
    decide (2 ≤ portSites w) && w.any (fun s => !s.interior.isEmpty) &&
      decide (4 - (w.map Side.cost).sum ≤ 2)

/-- The selected side-port representation is exhaustive in either cyclic
sense. No reflection or owner relabeling is needed for this implication. -/
theorem outer_cover (tri : Bool) (w : List Side) (len : w.length = if tri then 3 else 4)
    (ha : ∀ s ∈ w, s.allowed tri) (hc : (w.map Side.cost).sum ≤ 4)
    (sites : 2 ≤ portSites w) (openSide : ∃ s ∈ w, s.interior ≠ [])
    (triples : 4 - (w.map Side.cost).sum ≤ 2) : w ∈ outer tri := by
  apply List.mem_filter.mpr
  refine ⟨len ▸ words_cover tri w 4 ha hc,?_⟩
  obtain ⟨s,hs,hn⟩ := openSide
  have h : w.any (fun a : Side => !a.interior.isEmpty) = true :=
    List.any_eq_true.mpr ⟨s,hs,by cases he : s.interior <;> simp_all⟩
  simp [sites,h,triples]

end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.outer_cover
