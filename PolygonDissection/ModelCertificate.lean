import Mathlib.Data.List.Sort

set_option warningAsError true

namespace PolygonDissection.ModelCertificate

abbrev Vertex := Bool × Nat × Int × Bool

structure Leaf where
  u : Nat
  v : Nat
  group : Nat
  offset : Nat
  side : Bool
  lengths : List Nat
  deriving DecidableEq, Inhabited, Repr

structure Model where
  vertices : List Vertex
  leaves : List Leaf
  lengthVars : Nat
  groups : Nat
  join : List Nat
  rows : List (List Nat)
  midpoints : List (Nat × Nat × Nat)
  deriving DecidableEq, Inhabited, Repr

structure Renaming where
  vertices : List Nat
  lengthVars : List Nat
  leaves : List Nat
  groups : List Nat
  phases : List Nat
  rows : List Nat
  deriving DecidableEq, Inhabited, Repr

def lookup (p : List Nat) (i : Nat) : Nat := p.getD i 0

/-- Structural insertion sort keeps concrete certificates kernel-reducible;
Mathlib's well-founded merge sort is not used by this evaluator. -/
def insertSorted (n : Nat) : List Nat → List Nat
  | [] => [n]
  | k::ks => if n≤k then n::k::ks else k::insertSorted n ks

def sorted : List Nat → List Nat
  | [] => []
  | n::ns => insertSorted n (sorted ns)

def permutation (p : List Nat) (n : Nat) : Bool := sorted p == List.range n

theorem insertSorted_perm (n : Nat) (xs : List Nat) :
    (insertSorted n xs).Perm (n::xs) := by
  induction xs with
  | nil => exact List.Perm.refl _
  | cons k ks ih =>
    simp only [insertSorted]
    split
    · exact List.Perm.refl _
    · exact (List.Perm.cons k ih).trans (List.Perm.swap n k ks)

theorem sorted_perm (p : List Nat) : (sorted p).Perm p := by
  induction p with
  | nil => exact List.Perm.refl _
  | cons n ns ih =>
    exact (insertSorted_perm n (sorted ns)).trans (List.Perm.cons n ih)

theorem permutation_sound (p : List Nat) (n : Nat) (h : permutation p n=true) :
    p.Perm (List.range n) := by
  have hs : sorted p=List.range n := beq_iff_eq.mp h
  rw [← hs]
  exact (sorted_perm p).symm

def token (r : Renaming) (t : Nat) : Nat := 2*lookup r.leaves (t/2)+t%2

def midpoint (r : Renaming) (p : Nat × Nat × Nat) : Nat × Nat × Nat :=
  (lookup r.groups p.1, min (lookup r.leaves p.2.1) (lookup r.leaves p.2.2),
    max (lookup r.leaves p.2.1) (lookup r.leaves p.2.2))

/-- Exact typed input isomorphism certificate. Phase cycles may translate, but
leaf endpoints may not reverse. This checks data, not SMT unsatisfiability. -/
def check (s t : Model) (r : Renaming) : Bool :=
  s.vertices.length == t.vertices.length && s.leaves.length == t.leaves.length &&
  s.lengthVars == t.lengthVars && s.groups == t.groups && s.rows.length == t.rows.length &&
  permutation r.vertices s.vertices.length && permutation r.lengthVars s.lengthVars &&
  permutation r.leaves s.leaves.length && permutation r.groups s.groups &&
  permutation r.rows s.rows.length && r.phases.length == s.groups &&
  r.phases.all (fun k => decide (k<24)) && lookup r.groups 0 == 0 && lookup r.groups 1 == 1 &&
  (List.range s.rows.length).all (fun i => (decide (i<3)) == (decide (lookup r.rows i<3))) &&
  (List.range s.vertices.length).all (fun i =>
    s.vertices.getD i default == t.vertices.getD (lookup r.vertices i) default) &&
  (List.range s.leaves.length).all (fun i =>
    let a := s.leaves.getD i default
    let b := t.leaves.getD (lookup r.leaves i) default
    lookup r.vertices a.u == b.u && lookup r.vertices a.v == b.v &&
    lookup r.groups a.group == b.group && a.side == b.side &&
    (a.offset+lookup r.phases a.group)%24 == b.offset &&
    sorted (a.lengths.map (lookup r.lengthVars)) == sorted b.lengths) &&
  s.join.length == 2*s.leaves.length && t.join.length == 2*t.leaves.length &&
  (List.range s.join.length).all (fun i =>
    lookup t.join (token r i) == token r (lookup s.join i)) &&
  (List.range s.rows.length).all (fun i =>
    sorted ((s.rows.getD i []).map (lookup r.leaves)) == sorted (t.rows.getD (lookup r.rows i) [])) &&
  let mids := s.midpoints.map (midpoint r)
  mids.all (fun m => t.midpoints.contains m) && t.midpoints.all (fun m => mids.contains m)

end PolygonDissection.ModelCertificate
