import PolygonDissection.ExteriorSupportTree
import PolygonDissection.ExteriorRenamedCheck
import Mathlib.Data.Nat.BinaryRec

namespace PolygonDissection.ExteriorPortWords.Search.OddDual.Packed
open private order_character aligned from PolygonDissection.ExteriorFixedLinks
open SiteFixed

def allPicks (m : Model) : List Pick :=
  (List.range m.leaves.length).flatMap fun j => (List.range j).flatMap fun i =>
    [⟨i,j,false⟩,⟨i,j,true⟩]

def encode (f : α → Bool) : List α → Nat
  | [] => 0
  | x::xs => Nat.bit (f x) (encode f xs)

def read (xs : List α) (mask : Nat) : List α :=
  match xs with
  | [] => []
  | x::rest => if mask.testBit 0 then x :: read rest (mask >>> 1) else read rest (mask >>> 1)

private theorem read_encode (f : α → Bool) (xs : List α) :
    read xs (encode f xs)=xs.filter f := by
  induction xs with
  | nil => rfl
  | cons x xs ih => simp [read,encode,Nat.testBit_bit_zero,Nat.bit_shiftRight_one,ih,List.filter_cons]

private theorem join_bits (a b : Bool) (x y : Nat) :
    Nat.bit a x &&& Nat.bit b y = Nat.bit (a && b) (x &&& y) := by
  conv_lhs => rw [← Nat.bit_testBit_zero_shiftRight_one (Nat.bit a x &&& Nat.bit b y)]
  rw [Nat.testBit_and,Nat.shiftRight_and_distrib]
  simp only [Nat.testBit_bit_zero,Nat.bit_shiftRight_one]

private theorem encode_and (f g : α → Bool) (xs : List α) :
    encode (fun x => f x && g x) xs=encode f xs &&& encode g xs := by
  induction xs with
  | nil => simp [encode]
  | cons x xs ih => simp only [encode,join_bits,ih]

private theorem order_cons (m : Model) (c : Block) (cs : List Block) (b : Ban) (p : Pick) :
    orderOK m (c::cs) b p = (orderOK m [c] (.cut 0) p && orderOK m cs b p) := by
  apply Bool.eq_iff_iff.mpr
  rw [Bool.and_eq_true,order_character m (c::cs) b p,order_character m [c] (.cut 0) p,order_character m cs b p]
  have h : orderOK m [] (.cut 0) p=true := by simp [orderOK,Id.run]
  simp only [h,true_and,aligned,List.all_cons,List.all_nil,Bool.and_true,Bool.and_eq_true]
  aesop

structure BlockMask (m : Model) where
  block : Block
  bits : Nat
  correct : encode (orderOK m [block] (.cut 0)) (allPicks m)=bits

structure BanMask (m : Model) where
  ban : Ban
  bits : Nat
  correct : encode (orderOK m [] ban) (allPicks m)=bits

def intersection (cs : List (BlockMask m)) (b : BanMask m) :=
  cs.foldr (fun c v => c.bits &&& v) b.bits

private theorem bits_eq (cs : List (BlockMask m)) (b : BanMask m) :
    encode (orderOK m (cs.map BlockMask.block) b.ban) (allPicks m)=intersection cs b := by
  induction cs with
  | nil => exact b.correct
  | cons c cs ih =>
    simp only [List.map_cons,intersection,List.foldr_cons]
    change encode (orderOK m (c.block::cs.map BlockMask.block) b.ban) _ = c.bits &&& intersection cs b
    rw [show orderOK m (c.block::cs.map BlockMask.block) b.ban =
      (fun p => orderOK m [c.block] (.cut 0) p && orderOK m (cs.map BlockMask.block) b.ban p)
      from funext fun p => order_cons m c.block (cs.map BlockMask.block) b.ban p,encode_and,c.correct,ih]

theorem support_eq (cs : List (BlockMask m)) (b : BanMask m) :
    read (allPicks m) (intersection cs b)=support m (cs.map BlockMask.block) b.ban := by
  rw [← bits_eq,read_encode]
  simp only [allPicks,support,List.filter_flatMap]

structure Entry (m : Model) where
  blocks : List (BlockMask m)
  rule : BanMask m
  node : Nat

def Entry.raw (e : Entry m) : Job × Nat := ((e.blocks.map BlockMask.block,e.rule.ban),e.node)

def batch (m : Model) (nodes : Array Node) (fuel : Nat) (rows : List (Entry m)) :=
  rows.all fun e => tree m (e.blocks.map BlockMask.block) nodes fuel e.node
    (read (allPicks m) (intersection e.blocks e.rule))

theorem replay {m nodes fuel rows} (h : batch m nodes fuel rows=true) :
    jobsCheck m nodes fuel (rows.map Entry.raw)=true := by
  simpa only [batch,support_eq,jobsCheck,List.all_map,Function.comp_def,Entry.raw,treeCheck] using h

end PolygonDissection.ExteriorPortWords.Search.OddDual.Packed
#print axioms PolygonDissection.ExteriorPortWords.Search.OddDual.Packed.replay
