import PolygonDissection.ExteriorEndpointDiagram
import PolygonDissection.LeafRibbonCoordinates
import Mathlib.GroupTheory.Perm.Cycle.Type

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafActualVD LeafRealPieces LeafPairTransport LeafGeometricPairing LeafActualPairing LeafSlotPairing
open LeafRibbonCoordinates
open scoped Classical BigOperators
noncomputable section

private theorem fiber_card {A : Type*} [Fintype A] (p : A → Prop) :
    Nat.card {x // p x}=∑ x, if p x then 1 else 0 := by
  classical
  rw [Nat.card_eq_fintype_card,Fintype.card_subtype,Finset.card_filter]

/-- Fixed slots at a site have the parity of the full site fiber. This
only uses that exact overlap is a site-preserving involution. -/
private theorem fixed_bound {A V : Type*} [Finite A] (I : A → A) (site : A → V)
    (back : Function.Involutive I) (same : ∀ x, site (I x)=site x) (p : V) :
    let fixed := Nat.card {a : LeafPairTransport.Leaf I // site a.val=p}
    let total := Nat.card {a // site a=p}
    fixed≤total ∧ fixed%2=total%2 := by
  classical
  let F := {a // site a=p}
  let J : Function.End F := fun a => ⟨I a.val,(same _).trans a.property⟩
  let e : {a : LeafPairTransport.Leaf I // site a.val=p} ≃ Function.fixedPoints J :=
    ⟨fun a => ⟨⟨a.val.val,a.property⟩,Subtype.ext a.val.property⟩,
      fun a => ⟨⟨a.val.val,congrArg Subtype.val a.property⟩,a.val.property⟩,
      fun _ => rfl,fun _ => rfl⟩
  letI : Fintype F := Fintype.ofFinite _
  have invol : J^2^1=1 := by
    funext a; exact Subtype.ext (back a.val)
  have mod2 := Equiv.Perm.card_fixedPoints_modEq (p:=2) (n:=1) invol
  rw [Nat.card_congr e]
  refine ⟨Nat.card_le_card_of_injective Subtype.val Subtype.val_injective,?_⟩
  simpa only [Nat.card_eq_fintype_card] using mod2.symm

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "E" => LeafActualVD.Edge T S f
local notation "U" => (RealEdges t.edges Option.some ⊕ RealEdges s.edges Option.some)
local notation "u" => LeafActualVD.src T S f (fun _ => rfl)
local notation "v" => LeafActualVD.dst T S f (fun _ => rfl)
local notation "Iₛ" => Is T S
attribute [local instance 5] Fintype.ofFinite

private theorem all_slots (z : V) :
    Nat.card {a : U × Bool // vertex T S a=z}=2*LeafTreeSupport.degree u v z := by
  let e := flagEquiv t s f (fun _ => rfl)
  let loc (a : RibbonThreeOwners.Flag E) := if a.1.2 then v a.1.1 else u a.1.1
  have read (d : U × Bool) : vertex T S d=loc (e d) := by
    apply Subtype.ext
    have h := slotVertex_label T S f d
    change (LeafVertexProjection.slotVertex T S d)=Subtype.val (if placement d.1 then v (edge T S f d) else u (edge T S f d))
    cases h' : placement d.1 <;> simpa only [h',Bool.false_eq_true,if_false,if_true] using h
  let iso := e.subtypeEquiv (p:=fun a => vertex T S a=z) (q:=fun a => loc a=z)
    (fun a => by change vertex T S a=z ↔ loc (e a)=z; rw [read])
  rw [Nat.card_congr iso,fiber_card,LeafTreeSupport.degree,Finset.mul_sum]
  simp only [RibbonThreeOwners.Flag,RibbonThreeOwners.End,Fintype.sum_prod_type]
  apply Finset.sum_congr rfl
  intro a _
  simp only [Fintype.sum_bool,loc,Bool.false_eq_true,if_false,if_true]
  split_ifs <;> omega

theorem retained_slot_capacity (inv : Function.Involutive Iₛ) (z : V) :
    let n := Nat.card {a : LeafPairTransport.Leaf Iₛ // vertex T S a.val=z}
    n ≤ 2*LeafTreeSupport.degree u v z ∧ n%2=0 := by
  obtain ⟨h,g⟩ := fixed_bound Iₛ (vertex T S) inv (I_vertex T S) z
  rw [all_slots f t s z] at h g
  exact ⟨h,by omega⟩
private theorem count_indices {A : Type*} (xs : List A) (p : A → Bool) :
    xs.countP p=∑ i : Fin xs.length, if p (xs.get i) then 1 else 0 := by
  induction xs with
  | nil => simp
  | cons x xs ih =>
    rw [List.countP_cons]
    change _=∑ i : Fin (xs.length+1), if p ((x::xs).get i) then 1 else 0
    rw [Fin.sum_univ_succ]
    simp only [List.get_cons_zero,List.get_cons_succ]
    rw [ih,add_comm]; rfl

/-- The existing capacity test on the actual finite model requires no
further shape-by-shape or shared-endpoint parity proof. -/
theorem EndpointDiagram.capacity {m : Model} (D : EndpointDiagram f t s m)
    (inv : Function.Involutive Iₛ)
    (degrees : ∀ i : Fin m.vertices.size, m.vertices[i.val]!.degree=LeafTreeSupport.degree u v (D.point i)) :
    ExteriorPortWords.capacity m=true := by
  classical
  let e : Fin m.leaves.length × Bool ≃ LeafPairTransport.Leaf Iₛ :=
    { toFun := fun a => ⟨((D.leaf a.1).val,a.2),(exactLift_fixed _ _).mpr (D.leaf a.1).property⟩
      invFun := fun a => (D.leaf.symm (EndpointDiagram.slotEdge f t s a),a.val.2)
      left_inv := fun a => Prod.ext (D.leaf.symm_apply_apply a.1) rfl
      right_inv := fun a => Subtype.ext (Prod.ext (congrArg Subtype.val (D.leaf.apply_symm_apply _)) rfl) }
  apply List.all_eq_true.mpr
  intro j hj
  let z : Fin m.vertices.size := ⟨j,List.mem_range.mp hj⟩
  let idx (a : Fin m.leaves.length × Bool) := endpointIndex m a.1 a.2
  have iso := e.subtypeEquiv (p:=fun a => idx a=j) (q:=fun a => vertex T S a.val=D.point j) (by
    intro a
    change idx a=j ↔ vertex T S ((D.leaf a.1).val,a.2)=D.point j
    rw [← D.reads]
    constructor
    · exact congrArg D.point
    · intro h
      exact congrArg Fin.val (D.injective (a₁:=⟨idx a,D.bound _ _⟩) (a₂:=z) h))
  obtain ⟨le,pari⟩ := retained_slot_capacity f t s inv (D.point j)
  rw [← Nat.card_congr iso,fiber_card,Fintype.sum_prod_type] at le pari
  simp only [Fintype.sum_bool,idx,endpointIndex,Bool.false_eq_true,if_false,if_true,Finset.sum_add_distrib] at le pari
  simp only [Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq]
  rw [count_indices,count_indices,degrees z]
  have read (i : Fin m.leaves.length) : m.leaves[i.val]! = m.leaves.get i := getElem!_pos m.leaves i.val i.isLt
  simpa only [read,List.get_eq_getElem,beq_iff_eq,add_comm] using And.intro le pari

end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.EndpointDiagram.capacity
#print axioms PolygonDissection.ExteriorPortWords.Search.retained_slot_capacity
