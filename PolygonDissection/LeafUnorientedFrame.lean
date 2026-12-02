import PolygonDissection.LeafGermHolonomy

/-! Positioned pairs of full lines. The same datum crosses both
an ordinary two-sector vertex and a straight angle at a trivalent vertex. -/
namespace PolygonDissection.LeafUnorientedFrame
open Set ProblemStatement ProblemNormalization LeafRawPlacement LeafMarkedGerm
open CellOwnerWitness CellAngularFiber CellKernelCount LeafAngleSupply
open LeafLengthAdditivity CellAngleAccounting
noncomputable section

def line (p x : Plane) : Set Plane := Set.range (mix p x)

private theorem along (p x : Plane) (t k : ℝ) : mix p (mix p x k) t = mix p x (t*k) := by
  apply Prod.ext <;> dsimp [mix] <;> ring

theorem line_scaled (p x : Plane) (k : ℝ) (ne : k≠0) : line p (mix p x k) = line p x := by
  ext z
  constructor
  · rintro ⟨t,rfl⟩; exact ⟨t*k,(along p x t k).symm⟩
  · rintro ⟨t,rfl⟩; exact ⟨t/k,by rw [along,div_mul_cancel₀ _ ne]⟩

theorem line_tip (p x : Plane) : line p (tip p x) = line p x := by
  by_cases eq : p=x
  · subst x; have e : tip p p = p := by apply Prod.ext <;> dsimp [tip,mix] <;> ring
    rw [e]
  apply line_scaled
  intro hk
  apply (tip_ne eq)
  simp [tip,hk,mix]

theorem line_image (f : RigidMotion) (p x : Plane) :
    f.toEquiv '' line p x = line (f.toEquiv p) (f.toEquiv x) := by
  ext z
  constructor
  · rintro ⟨_,⟨t,rfl⟩,rfl⟩; exact ⟨t,(rigid_preserves_mix f p x t).symm⟩
  · rintro ⟨t,rfl⟩; exact ⟨_,⟨t,rfl⟩,rigid_preserves_mix f p x t⟩

structure Frame where
  base : Plane
  lines : Set (Set Plane)

def move (g : Equiv.Perm Plane) (u : Frame) : Frame :=
  ⟨g u.base, (fun L => g '' L) '' u.lines⟩

theorem move_join (g h : Equiv.Perm Plane) (u : Frame) :
    move h (move g u) = move (g.trans h) u := by
  unfold move
  apply congrArg (Frame.mk _)
  change (fun L => h '' L) '' ((fun L => g '' L) '' u.lines) =
    (fun L => (g.trans h) '' L) '' u.lines
  rw [Set.image_image]
  apply congrArg (fun a : Set Plane → Set Plane => a '' u.lines)
  funext L
  exact Set.image_image h g L

variable {A B : Type*} [Fintype A] [Fintype B] {Q : Option A → Set Plane} {U : Option B → Set Plane}

def frame (w : Raw Q) (d : Occurrence w.n w.s) : Frame :=
  ⟨w.data.start d, line (w.data.start d) '' tips w d⟩

theorem along_owner (t : Raw Q) (s : Raw U) (d : Occurrence t.n t.s) (e : Occurrence s.n s.s)
    (f : RigidMotion) (own : U e.1 = f.toEquiv '' Q d.1) (hp : s.data.start e = f.toEquiv (t.data.start d)) :
    move f.toEquiv (frame t d) = frame s e := by
  have im := tips_image t s d e f own hp
  unfold move frame
  rw [hp]
  apply congrArg (Frame.mk _)
  calc
    _ = (fun x => f.toEquiv '' line (t.data.start d) x) '' tips t d := Set.image_image _ _ _
    _ = (fun x => line (f.toEquiv (t.data.start d)) (f.toEquiv x)) '' tips t d :=
      congrArg (fun v : Plane → Set Plane => v '' tips t d) (funext (line_image f _))
    _ = _ := by rw [← im]; exact (Set.image_image _ _ _).symm

theorem across_two (w : Raw Q) (p : Plane) (n : degree w.data p=2) (d e : Fiber w.data p) :
    frame w d.val = frame w e.val := by
  unfold frame; rw [d.property,e.property,degree_two_tips w p n d e]

def arm (w : Raw Q) (p : Plane) (d : Fiber w.data p) := line p (w.data.finish d.val)

theorem at_fiber (w : Raw Q) (p : Plane) (d : Fiber w.data p) :
    frame w d.val = ⟨p,{arm w p d,arm w p (ccw w.data p d)}⟩ := by
  unfold frame tips
  rw [d.property,Set.image_insert_eq,Set.image_singleton,line_tip,line_tip]
  have back := (w.data.twin_reverse (w.data.phi.symm d.val)).2
  exact congrArg (fun z => Frame.mk p {arm w p d,line p z}) back.symm

theorem flat_arm (w : Raw Q) (p : Plane) (d : Fiber w.data p)
    (flat : sectorAngle w.data p d = Real.pi) : arm w p (ccw w.data p d) = arm w p d := by
  let e := ccw w.data p d
  obtain ⟨k,hk,he⟩ := (turn_pi_iff_opposite _ _ (ray_ne w.data d.val) (ray_ne w.data e.val)).mp flat
  have hx := congrArg Complex.re he
  have hy := congrArg Complex.im he
  change ray w.data e.val = _ at he
  simp only [ray,Complex.mul_re,Complex.mul_im,Complex.ofReal_re,Complex.ofReal_im,
    Complex.neg_re,Complex.neg_im,mul_zero,zero_mul,sub_zero,zero_add,add_zero,d.property,e.property] at hx hy
  have pos : w.data.finish e.val = mix p (w.data.finish d.val) (-k) := by
    apply Prod.ext <;> dsimp [mix] <;> linarith
  change line p (w.data.finish e.val) = _
  rw [pos,line_scaled _ _ _ (neg_ne_zero.mpr hk.ne')]; rfl

private theorem three_cycle {X : Type*} [Fintype X] (n : Fintype.card X = 3)
    (v : X → X) (inj : Function.Injective v) (no : ∀ x, v x ≠ x) (f d e : X)
    (df : d≠f) (ef : e≠f) :
    d=e ∨ (d=v f ∧ e=v (v f) ∧ v e=f) ∨ (e=v f ∧ d=v (v f) ∧ v d=f) := by
  let j := Fintype.equivFinOfCardEq n
  let g := fun i => j (v (j.symm i))
  have gi : Function.Injective g := j.injective.comp (inj.comp j.symm.injective)
  have gn (i) : g i ≠ i := by
    intro eq
    apply no (j.symm i)
    exact j.injective (eq.trans (j.apply_symm_apply _).symm)
  have small : ∀ (a : Fin 3 → Fin 3), Function.Injective a → (∀ x, a x ≠ x) →
      ∀ k b c, b≠k → c≠k → b=c ∨ (b=a k ∧ c=a (a k) ∧ a c=k) ∨
        (c=a k ∧ b=a (a k) ∧ a b=k) := by decide +kernel
  have h := small g gi gn (j f) (j d) (j e) (fun z => df (j.injective z)) (fun z => ef (j.injective z))
  simpa [g] using h

theorem across_flat (w : Raw Q) (p : Plane) (n : degree w.data p=3) (f d e : Fiber w.data p)
    (angle : sectorAngle w.data p f=Real.pi) (df : d≠f) (ef : e≠f) : frame w d.val = frame w e.val := by
  classical
  letI : Fintype (Fiber w.data p) := Fintype.ofFinite _
  have size : Fintype.card (Fiber w.data p)=3 := by simpa [degree_eq_card,Nat.card_eq_fintype_card] using n
  have inj : Function.Injective (ccw w.data p) := fun _ _ h => Subtype.ext (w.data.rho.symm.injective (congrArg Subtype.val h))
  have q := flat_arm w p f angle
  rcases three_cycle size _ inj (ccw_ne w.data p) f d e df ef with eq | ⟨hd,he,h⟩ | ⟨he,hd,h⟩
  · rw [eq]
  · rw [at_fiber,at_fiber,h,hd,he,q,Set.pair_comm]
  · rw [at_fiber,at_fiber,h,hd,he,q,Set.pair_comm]

end
end PolygonDissection.LeafUnorientedFrame
#print axioms PolygonDissection.LeafUnorientedFrame.along_owner
#print axioms PolygonDissection.LeafUnorientedFrame.across_flat
