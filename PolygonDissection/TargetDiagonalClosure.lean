import PolygonDissection.TargetDiagonalEndpoint

/-! The diagonal obstruction is invariant under square symmetries.
No orientation assumption on the piece motion is introduced. -/
namespace PolygonDissection.TargetDiagonalClosure
open Set ProblemStatement TargetCornerOwnership TargetAcuteCone TargetDiagonalEndpoint
noncomputable section

def flip (x y : Bool) : RigidMotion where
  toEquiv :=
    { toFun := fun p => (if x then 1-p.1 else p.1,if y then 1-p.2 else p.2)
      invFun := fun p => (if x then 1-p.1 else p.1,if y then 1-p.2 else p.2)
      left_inv := by intro p; cases x <;> cases y <;> apply Prod.ext <;> simp <;> ring
      right_inv := by intro p; cases x <;> cases y <;> apply Prod.ext <;> simp <;> ring }
  preserves := by
    intro p q
    cases x <;> cases y <;> simp [sqDist] <;> ring

def compose (g f : RigidMotion) : RigidMotion where
  toEquiv := f.toEquiv.trans g.toEquiv
  preserves := by
    intro p q
    change sqDist (g.toEquiv (f.toEquiv p)) (g.toEquiv (f.toEquiv q))=_
    rw [g.preserves,f.preserves]

theorem flip_square (x y : Bool) (p : Plane) (hp : p∈square 1) :
    (flip x y).toEquiv p∈square 1 := by
  change 0≤p.1 ∧ p.1≤1 ∧ 0≤p.2 ∧ p.2≤1 at hp
  cases x <;> cases y <;>
    simp [flip,square] <;>
    exact ⟨by linarith [hp.1,hp.2.1],by linarith [hp.1,hp.2.1],
      by linarith [hp.2.2.1,hp.2.2.2],by linarith [hp.2.2.1,hp.2.2.2]⟩

theorem diagonal_zero_one_impossible (P U : Set Plane) (i : Fin 3)
    (f : RigidMotion) (hP : P⊆triangle unitAreaSide)
    (hfit : f.toEquiv '' P⊆square 1)
    (hc : corner unitAreaSide i∈P)
    (hU : IsOpen U) (hzU : corner unitAreaSide i∈U)
    (hgerm : ∀ x∈U, x∈triangle unitAreaSide → x∈P)
    (h0 : (0,0)∈f.toEquiv '' P) (h1 : (1,1)∈f.toEquiv '' P) : False := by
  have ha : 0<unitAreaSide := by unfold unitAreaSide; positivity
  rcases diagonal_forces_corner_endpoint _ ha P hP i hc f hfit h0 h1 with hz|hz
  · exact endpoint_zero_impossible P U i f hP hfit hU hzU hgerm hz h1
  · let g := compose (flip true true) f
    have hgfit : g.toEquiv '' P⊆square 1 := by
      rintro _ ⟨p,hp,rfl⟩
      exact flip_square true true _ (hfit ⟨p,hp,rfl⟩)
    have hg0 : g.toEquiv (corner unitAreaSide i)=(0,0) := by
      change (flip true true).toEquiv (f.toEquiv (corner unitAreaSide i))=_
      rw [hz]
      norm_num [flip]
    have hg1 : (1,1)∈g.toEquiv '' P := by
      obtain ⟨p,hp,he⟩ := h0
      refine ⟨p,hp,?_⟩
      change (flip true true).toEquiv (f.toEquiv p)=_
      rw [he]
      norm_num [flip]
    exact endpoint_zero_impossible P U i g hP hgfit hU hzU hgerm hg0 hg1

theorem diagonal_other_impossible (P U : Set Plane) (i : Fin 3)
    (f : RigidMotion) (hP : P⊆triangle unitAreaSide)
    (hfit : f.toEquiv '' P⊆square 1)
    (hc : corner unitAreaSide i∈P)
    (hU : IsOpen U) (hzU : corner unitAreaSide i∈U)
    (hgerm : ∀ x∈U, x∈triangle unitAreaSide → x∈P)
    (h0 : (0,1)∈f.toEquiv '' P) (h1 : (1,0)∈f.toEquiv '' P) : False := by
  let g := compose (flip false true) f
  have hgfit : g.toEquiv '' P⊆square 1 := by
    rintro _ ⟨p,hp,rfl⟩
    exact flip_square false true _ (hfit ⟨p,hp,rfl⟩)
  have hg0 : (0,0)∈g.toEquiv '' P := by
    obtain ⟨p,hp,he⟩ := h0
    refine ⟨p,hp,?_⟩
    change (flip false true).toEquiv (f.toEquiv p)=_
    rw [he]
    norm_num [flip]
  have hg1 : (1,1)∈g.toEquiv '' P := by
    obtain ⟨p,hp,he⟩ := h1
    refine ⟨p,hp,?_⟩
    change (flip false true).toEquiv (f.toEquiv p)=_
    rw [he]
    norm_num [flip]
  exact diagonal_zero_one_impossible P U i g hP hgfit hc hU hzU hgerm hg0 hg1


/-- Both diagonal exclusions follow from the very same pieces and
motions of the normalized common dissection. No new placement or
local-germ hypothesis is required. -/
theorem common_pieces_no_diagonal {m : Nat} (hm : m≤3)
    (P : Fin m → Set Plane) (f : Fin m → RigidMotion)
    (hclosed : ∀ j, IsClosed (P j))
    (hT : (⋃ j, P j)=triangle unitAreaSide)
    (hS : (⋃ j, (f j).toEquiv '' P j)=square 1)
    (j : Fin m) :
    (¬ ((0,0)∈(f j).toEquiv '' P j ∧ (1,1)∈(f j).toEquiv '' P j)) ∧
    (¬ ((0,1)∈(f j).toEquiv '' P j ∧ (1,0)∈(f j).toEquiv '' P j)) := by
  obtain ⟨_,e,he⟩ := corner_owners hm P f hT hS
  let i := e.symm j
  have hij : e i=j := e.apply_symm_apply j
  have hc : corner unitAreaSide i∈P j := (he i j).mpr hij
  have hown : ∀ k, corner unitAreaSide i∈P k ↔ k=j := by
    intro k
    rw [he i k,hij,eq_comm]
  obtain ⟨U,hU,hzU,hgerm⟩ :=
    CellKernelCornerBridge.unique_owner_germ (triangle unitAreaSide) P hclosed hT
      (corner unitAreaSide i) j hown
  have hP : P j⊆triangle unitAreaSide := by
    intro p hp
    rw [← hT]
    exact mem_iUnion.mpr ⟨j,hp⟩
  have hfit : (f j).toEquiv '' P j⊆square 1 := by
    intro p hp
    rw [← hS]
    exact mem_iUnion.mpr ⟨j,hp⟩
  exact ⟨fun h => diagonal_zero_one_impossible (P j) U i (f j) hP hfit hc hU hzU
      (fun x hx ht => (hgerm x hx).mpr ht) h.1 h.2,
    fun h => diagonal_other_impossible (P j) U i (f j) hP hfit hc hU hzU
      (fun x hx ht => (hgerm x hx).mpr ht) h.1 h.2⟩

end
end PolygonDissection.TargetDiagonalClosure
