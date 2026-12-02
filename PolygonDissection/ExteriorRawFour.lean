import PolygonDissection.ExteriorFourInventory
import PolygonDissection.ExteriorJoinedStars

namespace PolygonDissection.ExteriorZeroLeaves
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafSingleFlatLine LeafProjectedArea LeafRealPieces CellBoundaryChain CellBoundaryTrueReadout
open CellKernelIntervals CellKernelCount ExteriorPortWords.Search
noncomputable section
open scoped Classical
set_option maxHeartbeats 750000
set_option maxRecDepth 12000
variable {X : Set Plane} {P : Fin 3 → Set Plane} (w : Raw (withExterior X P)) (C : Finset Plane)
variable (ext : Covers w C)
local notation "D" => w.data
local notation "K" => augmented D C
local notation "hit" => augmentedHits w C ext
local notation "N" => facePerm D K hit (augmented_degree_two D C)
local notation "T" => kernelTwin D K hit
local notation "pt" => passPoint w C
local notation "E" => piecesOnly w.edges

structure RawFour (a b : Pass w C) where
  kind : JoinCut
  pos : Fin 4 → Plane
  centers : pos 1=pt a.val ∧ pos 2=pt b.val
  first : Forward (pos 0) (pos 1) (pos 2)
  second : Forward (pos 1) (pos 2) (pos 3)
  name : Fin 4 ≃ Internal w C ext
  ends : ∀ j, ((E).p (name j).val,(E).q (name j).val)=(pos (kind.ends j).1,pos (kind.ends j).2)

theorem RawFour.distinct {a b} (R : RawFour w C ext a b) : R.pos 0≠R.pos 1 := by
  have adjacent : ∃ j : Fin 4, R.kind.ends j=(0,1) ∨ R.kind.ends j=(1,0) := by
    cases h : R.kind <;> decide
  obtain ⟨j,h|h⟩ := adjacent
  · have eq := R.ends j; rw [h] at eq
    exact fun e => ((E).edge (R.name j).val).1 ((congrArg Prod.fst eq).trans (e.trans (congrArg Prod.snd eq).symm))
  · have eq := R.ends j; rw [h] at eq
    exact fun e => ((E).edge (R.name j).val).1 ((congrArg Prod.fst eq).trans (e.symm.trans (congrArg Prod.snd eq).symm))

theorem raw_forward
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (triple : ∀ a : Pass w C, degree D (pt a.val)=3) (bound : Nat.card (Pass w C)≤2)
    (inside : ∀ a : Pass w C, ¬onExterior D (pt a.val))
    (a b : Pass w C) (all : ∀ d : Pass w C, d=a ∨ d=b)
    (next : N a.val=b.val) : Nonempty (RawFour w C ext a b) := by
  let pos : Fin 4 → Plane := ![pt ((N).symm a.val),pt a.val,pt b.val,pt (N b.val)]
  have back : (N).symm b.val=a.val := next ▸ (N).symm_apply_apply a.val
  obtain ⟨names,ends⟩ := joined_forward w C ext hX hp cover dis triple bound a b next all inside
  refine ⟨⟨.shared,pos,⟨rfl,rfl⟩,?_,?_,names,?_⟩⟩
  · change Forward (pt ((N).symm a.val)) (pt a.val) (pt b.val)
    rw [←next]; exact pass_forward w C ext a
  · simpa only [back] using (show Forward (pt ((N).symm b.val)) (pt b.val) (pt (N b.val)) from pass_forward w C ext b)
  · intro j; fin_cases j <;> first | exact ends 0 | exact ends 1 | exact ends 2 | exact ends 3

private def permA : Fin 4 ≃ Fin 4 where
  toFun := ![0,3,1,2]
  invFun := ![0,2,3,1]
  left_inv := by intro j; fin_cases j <;> rfl
  right_inv := by intro j; fin_cases j <;> rfl

private def permB : Fin 4 ≃ Fin 4 where
  toFun := ![1,2,0,3]
  invFun := ![2,0,1,3]
  left_inv := by intro j; fin_cases j <;> rfl
  right_inv := by intro j; fin_cases j <;> rfl

theorem raw_opposed
    (hX : SimplePolygon X) (hp : ∀ i, SimplePolygon (P i))
    (cover : (⋃ i,P i)=X) (dis : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (triple : ∀ a : Pass w C, degree D (pt a.val)=3) (bound : Nat.card (Pass w C)≤2)
    (inside : ∀ a : Pass w C, ¬onExterior D (pt a.val))
    (a b : Pass w C) (all : ∀ d : Pass w C, d=a ∨ d=b)
    (before : Bool)
    (shared : (if before then (N).symm a.val else a.val)=T (if before then (N).symm b.val else b.val)) :
    Nonempty (RawFour w C ext a b) := by
  obtain ⟨orig,ends⟩ := joined_opposed w C ext hX hp cover dis triple bound a b all inside before shared
  obtain ⟨one,two⟩ := opposed_order w C ext before a b shared
  cases before
  · let pos : Fin 4 → Plane := ![pt ((N).symm a.val),pt a.val,pt b.val,pt ((N).symm b.val)]
    change a.val=T b.val at shared
    have nxtA := (congrArg (fun d => pt (N d)) shared).trans (twin_points w C ext b.val).2
    have nxtB := (congrArg (pt) shared).trans (twin_points w C ext b.val).1
    refine ⟨⟨.first,pos,⟨rfl,rfl⟩,one,two,permA.trans orig,?_⟩⟩
    intro j; fin_cases j
    · exact (ends 0).trans (Prod.ext rfl nxtA)
    · simpa only [outerAtom,if_false,Bool.false_eq_true,Equiv.apply_symm_apply] using ends 3
    · simpa only [outerAtom,if_false,Bool.false_eq_true,Equiv.apply_symm_apply] using ends 1
    · exact (ends 2).trans (Prod.ext rfl nxtB.symm)
  · let pos : Fin 4 → Plane := ![pt (N a.val),pt a.val,pt b.val,pt (N b.val)]
    change (N).symm a.val=T ((N).symm b.val) at shared
    have startA := (congrArg (pt) shared).trans (twin_points w C ext ((N).symm b.val)).1
    have startB := (congrArg (fun d => pt (N d)) shared).trans (twin_points w C ext ((N).symm b.val)).2
    rw [(N).apply_symm_apply] at startA startB
    refine ⟨⟨.second,pos,⟨rfl,rfl⟩,one,two,permB.trans orig,?_⟩⟩
    -- The actual order here is [short a,long b,long a,short b].
    intro j; fin_cases j
    · exact ends 1
    · exact (ends 2).trans (Prod.ext startB.symm rfl)
    · exact (ends 0).trans (Prod.ext startA rfl)
    · exact ends 3
end
end PolygonDissection.ExteriorZeroLeaves
#print axioms PolygonDissection.ExteriorZeroLeaves.raw_forward
#print axioms PolygonDissection.ExteriorZeroLeaves.raw_opposed
