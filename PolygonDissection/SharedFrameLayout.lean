import PolygonDissection.SharedFramePairs
import PolygonDissection.SharedFrameSurplus

/-! Add up the pointwise angular bounds on arbitrary finite vertex
sets. Only local roles and raw surplus are used in this contradiction. -/
namespace PolygonDissection.SharedFrameLayout
open SharedFrameSurplus
open scoped BigOperators
inductive Role | empty | ordinary | sole | split | triple | port | doublePort | center | flat | reflex
  deriving DecidableEq, Fintype
open Role

def convexity : Role → ℤ
  | empty | ordinary => 0
  | sole | reflex => 1
  | split | port | flat => 2
  | triple | doublePort | center => 3

def triangleRight : Role → ℤ
  | doublePort | center | reflex => 1 | flat => 2 | _ => 0
def triangleJoint : Role → ℤ
  | sole => 1 | doublePort | reflex => -2 | center => -3 | flat => -4 | _ => 0
def squareRight : Role → ℤ
  | sole => 1 | reflex => -1 | _ => 0
def squareJoint : Role → ℤ
  | sole => -2 | triple | doublePort | center => 1 | reflex => 3 | _ => 0

variable {X Y : Type*} [Fintype X] [Fintype Y]

noncomputable def count (r : X → Role) (j : Role) := Nat.card {x // r x = j}

theorem weighted (r : X → Role) (w : Role → ℤ) :
    ∑ x, w (r x) =
      count r empty*w empty + count r ordinary*w ordinary + count r sole*w sole +
      count r split*w split + count r triple*w triple + count r port*w port +
      count r doublePort*w doublePort + count r center*w center + count r flat*w flat +
      count r reflex*w reflex := by
  classical
  rw [← Fintype.sum_fiberwise r (fun x => w (r x))]
  have eq (j : Role) : (∑ x : {x // r x = j}, w (r x.val)) = count r j * w j := by
    simp only [fun x : {x // r x = j} => x.property]
    simp [count,Nat.card_eq_fintype_card]
  simp_rw [eq]
  have univ : (Finset.univ : Finset Role) = {empty,ordinary,sole,split,triple,port,doublePort,center,flat,reflex} := by decide
  rw [univ]
  simp [add_assoc]

structure Surplus (t : X → Role) (s : Y → Role) : Prop where
  triangleCorners : count t sole = 3
  triangleSplit : count t split = 0
  triangleTriple : count t triple = 0
  triangleSides : 3 ≤ count t port + count t doublePort
  triangle : count t port + 2*count t doublePort + count t center + count t flat + count t reflex = 4
  squareCorners : count s sole + count s split + count s triple = 4
  square : count s split + 2*count s triple + count s port + 2*count s doublePort +
    count s center + count s flat + count s reflex = 4
  squareInterior : count s center + count s flat + count s reflex ≤ 2

theorem impossible (t : X → Role) (s : Y → Role) (sur : Surplus t s)
    (tc tb td : X → ℤ) (sc sb sd : Y → ℤ)
    (geomT : ∀ x, tc x = convexity (t x) ∧ tb x ≤ triangleRight (t x) ∧ triangleJoint (t x) ≤ td x)
    (geomS : ∀ x, sc x = convexity (s x) ∧ squareRight (s x) ≤ sb x ∧ sd x ≤ squareJoint (s x))
    (ccEq : ∑ x, tc x = ∑ x, sc x) (bEq : ∑ x, tb x = ∑ x, sb x) (dEq : ∑ x, td x = ∑ x, sd x) : False := by
  have c : ∑ x, convexity (t x) = ∑ x, convexity (s x) := by
    simpa only [fun x => (geomT x).1,fun x => (geomS x).1] using ccEq
  have b : ∑ x, squareRight (s x) ≤ ∑ x, triangleRight (t x) := calc
    _ ≤ ∑ x, sb x := Finset.sum_le_sum fun x _ => (geomS x).2.1
    _ = ∑ x, tb x := bEq.symm
    _ ≤ _ := Finset.sum_le_sum fun x _ => (geomT x).2.1
  have d : ∑ x, triangleJoint (t x) ≤ ∑ x, squareJoint (s x) := calc
    _ ≤ ∑ x, td x := Finset.sum_le_sum fun x _ => (geomT x).2.2
    _ = ∑ x, sd x := dEq
    _ ≤ _ := Finset.sum_le_sum fun x _ => (geomS x).2.2
  rw [weighted,weighted] at c b d
  obtain ⟨h3,hz,hz',sides,ts,cs,ss,si⟩ := sur
  simp [convexity,triangleRight,squareRight,triangleJoint,squareJoint,h3,hz,hz'] at c b d
  apply incompatible ⟨count t center,count t flat,count t reflex⟩
    ⟨count s center,count s flat,count s reflex⟩ ⟨count t port,count t doublePort⟩
    ⟨count s port,count s doublePort⟩ (count s sole) (count s split) (count s triple)
    sides _ _ cs si
  all_goals dsimp [Interior.count,Interior.cc] at *; omega

end PolygonDissection.SharedFrameLayout
#print axioms PolygonDissection.SharedFrameLayout.impossible
