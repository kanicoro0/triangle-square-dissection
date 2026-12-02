import PolygonDissection.ExteriorMarkedSupport

namespace PolygonDissection.ExteriorPortWords.Search.OddDual.Columns
open Marked
open private encode_and from PolygonDissection.ExteriorPackedSupport

private theorem encode_bit (xs : List α) (f : α → Bool) (j : Nat) :
    (Packed.encode f xs).testBit j = (xs[j]?).any f := by
  induction xs generalizing j with
  | nil => simp [Packed.encode]
  | cons x xs ih =>
    cases j <;> simp [Packed.encode,Nat.testBit_bit_zero,Nat.testBit_bit_succ,ih]

/-- Incidence at the four ordered endpoints, and a loop at either pair. -/
structure Five where
  u : Nat
  v : Nat
  x : Nat
  y : Nat
  lp : Nat
  deriving DecidableEq, Inhabited

def incidence (i : Nat) (rs : List Row) : Five :=
  ⟨Packed.encode (fun r => r.u==i) rs,Packed.encode (fun r => r.v==i) rs,
   Packed.encode (fun r => r.x==i) rs,Packed.encode (fun r => r.y==i) rs,
   Packed.encode (fun r => (r.u==i && r.v==i) || (r.x==i && r.y==i)) rs⟩

def index (rs : List Row) := (rs.flatMap fun r => [r.u,r.v,r.x,r.y]).dedup

def select (field : Five → Nat) (bits : Nat) : List (Nat × Five) → Nat
  | [] => 0
  | (i,c)::cs => if bits.testBit i then field c ||| select field bits cs else select field bits cs

private theorem selected (rs : List Row) (ids : List Nat) (field : Five → Nat)
    (g : Nat → Row → Bool) (spec : ∀ i, field (incidence i rs)=Packed.encode (g i) rs)
    (bits j) :
    (select field bits (ids.map fun i => (i,incidence i rs))).testBit j =
    (rs[j]?).any fun r => ids.any fun i => bits.testBit i && g i r := by
  induction ids with
  | nil => cases el : rs[j]? <;> simp [select,el]
  | cons i ids ih =>
    cases h : bits.testBit i <;>
      simp only [List.map_cons,select,h,if_true,if_false,Bool.false_eq_true,
        Bool.true_eq, Nat.testBit_or,spec,encode_bit,ih,List.any_cons] <;>
      cases el : rs[j]? <;> simp_all

private theorem select_site {ids : List Nat} {a : Nat} (bits : Nat) (ha : a∈ids) :
    (ids.any fun i => bits.testBit i && a==i)=bits.testBit a := by
  apply Bool.eq_iff_iff.mpr
  simp only [List.any_eq_true,Bool.and_eq_true,beq_iff_eq]
  constructor
  · rintro ⟨i,_,h,rfl⟩; exact h
  · intro h; exact ⟨_,ha,h,rfl⟩

private theorem select_loop {ids : List Nat} (bits : Nat) (r : Row) (hu : r.u∈ids) (hx : r.x∈ids) :
    (ids.any fun i => bits.testBit i && ((r.u==i && r.v==i) || (r.x==i && r.y==i))) =
    ((bits.testBit r.u && r.u==r.v) || (bits.testBit r.x && r.x==r.y)) := by
  apply Bool.eq_iff_iff.mpr
  simp only [List.any_eq_true,Bool.and_eq_true,Bool.or_eq_true,beq_iff_eq]
  constructor
  · rintro ⟨i,_,h,⟨u,v⟩|⟨u,v⟩⟩
    · exact Or.inl ⟨u ▸ h,u.trans v.symm⟩
    · exact Or.inr ⟨u ▸ h,u.trans v.symm⟩
  · rintro (⟨h,e⟩|⟨h,e⟩)
    · exact ⟨_,hu,h,.inl ⟨rfl,e.symm⟩⟩
    · exact ⟨_,hx,h,.inr ⟨rfl,e.symm⟩⟩

def keep (cs : List (Nat × Five)) (full : Nat) (b : Block) :=
  let get := fun f => select f b.bits cs
  full ^^^ ((get Five.u ^^^ get Five.v) ||| (get Five.x ^^^ get Five.y) |||
           (if b.limit≤1 then get Five.lp else 0))

def good (b : Block) (r : Row) :=
  (b.bits.testBit r.u == b.bits.testBit r.v) &&
  (!b.bits.testBit r.u || r.u != r.v || b.limit>1) &&
  (b.bits.testBit r.x == b.bits.testBit r.y) &&
  (!b.bits.testBit r.x || r.x != r.y || b.limit>1)

private theorem boolean_gate (u v x y a d low : Bool) :
    (true ^^ (((u ^^ v) || (x ^^ y)) || (if low then (u && a || x && d) else false))) =
    ((u==v) && (!u || !a || !low) && (x==y) && (!x || !d || !low)) := by decide +revert

theorem keep_eq (rs : List Row) (b : Block) :
    keep ((index rs).map (fun i => (i,incidence i rs))) (Packed.encode (fun _ => true) rs) b =
    Packed.encode (good b) rs := by
  apply Nat.eq_of_testBit_eq; intro j
  simp only [keep,Nat.testBit_xor,Nat.testBit_or,encode_bit]
  rw [selected _ _ _ _ (fun _ => rfl : ∀ i, Five.u (incidence i rs)=_) ,
      selected _ _ _ _ (fun _ => rfl : ∀ i, Five.v (incidence i rs)=_),
      selected _ _ _ _ (fun _ => rfl : ∀ i, Five.x (incidence i rs)=_),
      selected _ _ _ _ (fun _ => rfl : ∀ i, Five.y (incidence i rs)=_)]
  split_ifs <;> rename_i lim
  all_goals try rw [selected _ _ _ _ (fun _ => rfl : ∀ i, Five.lp (incidence i rs)=_)]
  all_goals cases el : rs[j]? with
  | none => simp
  | some r =>
    have mem := List.mem_of_getElem? el
    have key (i) (h : i∈[r.u,r.v,r.x,r.y]) : i∈index rs := by
      exact List.mem_dedup.mpr (List.mem_flatMap.mpr ⟨r,mem,h⟩)
    simp only [Option.any_some]
    rw [select_site _ (key r.u (by simp)),select_site _ (key r.v (by simp)),
        select_site _ (key r.x (by simp)),select_site _ (key r.y (by simp))]
    try rw [select_loop _ r (key r.u (by simp)) (key r.x (by simp))]
    let lo := decide (b.limit≤1)
    have hb := boolean_gate (b.bits.testBit r.u) (b.bits.testBit r.v)
      (b.bits.testBit r.x) (b.bits.testBit r.y) (r.u==r.v) (r.x==r.y) lo
    have high : decide (b.limit>1) = !lo := by
      by_cases h : b.limit≤1
      · have ne : ¬1<b.limit := by omega
        simp [lo,h,ne]
      · have yes : 1<b.limit := by omega
        simp [lo,h,yes]
    simpa [lo,lim,good,high,bne] using hb

end PolygonDissection.ExteriorPortWords.Search.OddDual.Columns
#print axioms PolygonDissection.ExteriorPortWords.Search.OddDual.Columns.keep_eq
