import PolygonDissection.LeafAffineLineParity
import PolygonDissection.LeafProjectedRigidFaces

/-! Field-defined directions as a predicate on actual affine lines. -/
namespace PolygonDissection.LeafFieldLine
open Set ProblemStatement ProblemNormalization LeafUnorientedFrame LeafProjectedArea
open LeafRigidOrientation LeafRawPlacement CellOwnerWitness LeafAffineLineParity
open scoped Classical
noncomputable section
variable (K : Subfield ℝ)

def Over (p q : Plane) := ∃ v : OrientedArea.Point K, ∃ t : ℝ,
  q.1-p.1=(v.1:ℝ)*t ∧ q.2-p.2=(v.2:ℝ)*t

def Defined (L : Set Plane) := ∀ p ∈ L, ∀ q ∈ L, Over K p q

theorem on_line (p q : Plane) : Defined K (line p q) ↔ Over K p q := by
  constructor
  · intro h
    exact h p ⟨0,by simp [mix]⟩ q ⟨1,by simp [mix]⟩
  · rintro ⟨v,t,hx,hy⟩ _ ⟨b,rfl⟩ _ ⟨c,rfl⟩
    refine ⟨v,(c-b)*t,?_,?_⟩ <;> dsimp [mix]
    · linear_combination (c-b)*hx
    · linear_combination (c-b)*hy

theorem over_image (f : RigidMotion) (hm : MatrixOver K f) (p q : Plane) :
    Over K (f.toEquiv p) (f.toEquiv q) ↔ Over K p q := by
  let a : K := ⟨_,hm.1⟩
  let b : K := ⟨_,hm.2.1⟩
  let c : K := ⟨_,hm.2.2.1⟩
  let d : K := ⟨_,hm.2.2.2⟩
  let dx := q.1-p.1
  let dy := q.2-p.2
  have xp : (f.toEquiv q).1-(f.toEquiv p).1 = (a:ℝ)*dx+(b:ℝ)*dy := by
    rw [coordinate_affine f p,coordinate_affine f q]; dsimp [AffineSectorTransport.affine,a,b,dx,dy]; ring
  have yp : (f.toEquiv q).2-(f.toEquiv p).2 = (c:ℝ)*dx+(d:ℝ)*dy := by
    rw [coordinate_affine f p,coordinate_affine f q]; dsimp [AffineSectorTransport.affine,c,d,dx,dy]; ring
  have ortho := orthonormal f
  change (a:ℝ)^2+(c:ℝ)^2=1 ∧ (b:ℝ)^2+(d:ℝ)^2=1 ∧ (a:ℝ)*b+(c:ℝ)*d=0 at ortho
  obtain ⟨ac,bd,ab⟩ := ortho
  unfold Over
  rw [xp,yp]
  constructor
  · rintro ⟨v,t,hx,hy⟩
    refine ⟨(a*v.1+c*v.2,b*v.1+d*v.2),t,?_,?_⟩ <;> simp only [Subfield.coe_add,Subfield.coe_mul]
    · change dx=_
      linear_combination (a:ℝ)*hx+(c:ℝ)*hy-dx*ac-dy*ab
    · change dy=_
      linear_combination (b:ℝ)*hx+(d:ℝ)*hy-dy*bd-dx*ab
  · rintro ⟨v,t,hx,hy⟩
    change dx=_ at hx
    change dy=_ at hy
    refine ⟨(a*v.1+b*v.2,c*v.1+d*v.2),t,?_,?_⟩ <;> rw [hx,hy] <;>
      simp only [Subfield.coe_add,Subfield.coe_mul] <;> ring

theorem defined_image (f : RigidMotion) (hm : MatrixOver K f) (L : Set Plane) :
    Defined K (f.toEquiv '' L) ↔ Defined K L := by
  constructor
  · intro h p hp q hq
    exact (over_image K f hm p q).mp (h _ ⟨p,hp,rfl⟩ _ ⟨q,hq,rfl⟩)
  · rintro h _ ⟨p,hp,rfl⟩ _ ⟨q,hq,rfl⟩
    exact (over_image K f hm p q).mpr (h p hp q hq)

variable {A : Type*} [Fintype A] {Q : Option A → Set Plane} (w : Raw Q)
theorem dart (a : Occurrence w.n w.s) :
    Defined K (support w a) ↔ DartDirection w K a := on_line K _ _

end
end PolygonDissection.LeafFieldLine
#print axioms PolygonDissection.LeafFieldLine.defined_image
