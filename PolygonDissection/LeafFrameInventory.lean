import PolygonDissection.LeafUnorientedFrame
import PolygonDissection.LeafActualAngleInventory
import PolygonDissection.SharedFrameSector

/-! Both marks are read on the same two placements. Equivalence is
generated only by their owner maps; arbitrary rigid maps are not steps. -/
namespace PolygonDissection.LeafFrameInventory
open Set ProblemStatement LeafRawPlacement LeafUnorientedFrame CellOwnerWitness CellAngularFiber
open LeafRealAngleFiber LeafVDAngleBalance LeafCornerOccurrences LeafAngleDemand LeafAngleSupply
open SharedFrameSector
noncomputable section
variable {A : Type*} [Fintype A]

def Step (f : A → RigidMotion) (u v : Bool × Frame) : Prop :=
  ∃ i, u.1=false ∧ v.1=true ∧ v.2=move (f i).toEquiv u.2

def Reaches (f : A → RigidMotion) := Relation.EqvGen (Step f)

def mark (f : A → RigidMotion) (seeds : Set (Bool × Frame)) (u : Bool × Frame) : Bool := by
  classical
  exact decide (∃ v ∈ seeds, Reaches f v u)

theorem mark_congr {f : A → RigidMotion} (seeds : Set (Bool × Frame)) {u v : Bool × Frame}
    (e : Reaches f u v) : mark f seeds u = mark f seeds v := by
  classical
  simp only [mark,decide_eq_decide]
  constructor
  · rintro ⟨z,hz,h⟩; exact ⟨z,hz,.trans _ _ _ h e⟩
  · rintro ⟨z,hz,h⟩; exact ⟨z,hz,.trans _ _ _ h (.symm _ _ e)⟩

def marks (f : A → RigidMotion) (tri sq : Set (Bool × Frame)) (u : Bool × Frame) : Marks :=
  ⟨mark f tri u,mark f sq u⟩

variable {Q U : Option A → Set Plane}

def readSector (w : Raw Q) (side : Bool) (f : A → RigidMotion) (tri sq : Set (Bool × Frame))
    (d : Occurrence w.n w.s) : Kind × Marks :=
  (kind (rawAngle w.data d / (Real.pi/6)), marks f tri sq (side,frame w d))

/-- Triangle and square may use different subdivisions of the same face.
Absolute positions and both line directions are carried by its one rigid map. -/
theorem same_readout (t : Raw Q) (s : Raw U) (f : A → RigidMotion)
    (hf : ∀ i, (f i).toEquiv '' Q (some i) = U (some i))
    (hcT : ∀ i, IsClosed (Q i)) (hrT : ∀ i, closure (interior (Q i)) = Q i)
    (hcS : ∀ i, IsClosed (U i)) (hrS : ∀ i, closure (interior (U i)) = U i)
    (tri sq : Set (Bool × Frame)) (c : RealCorner (Q := Q)) :
    readSector t false f tri sq (raw t.data t.cornerEquivalence c).val =
    readSector s true f tri sq (raw s.data s.cornerEquivalence (intrinsicCongr f hf c)).val := by
  let d := (raw t.data t.cornerEquivalence c).val
  let e := (raw s.data s.cornerEquivalence (intrinsicCongr f hf c)).val
  have ht := raw_coordinates t.data t.cornerEquivalence t.corner_coordinates c
  have hs := raw_coordinates s.data s.cornerEquivalence s.corner_coordinates (intrinsicCongr f hf c)
  have own : U e.1 = (f c.val.1).toEquiv '' Q d.1 := by rw [show d.1=_ from ht.1,show e.1=_ from hs.1]; exact (hf _).symm
  have hp : s.data.start e = (f c.val.1).toEquiv (t.data.start d) := by
    rw [show t.data.start d = _ from ht.2]; exact hs.2
  have eq := along_owner t s d e (f c.val.1) own hp
  have step : Reaches f (false,frame t d) (true,frame s e) :=
    .rel _ _ ⟨c.val.1,rfl,rfl,eq.symm⟩
  apply Prod.ext
  · exact congrArg kind (Raw.angles_congruent t s hcT hrT hcS hrS f hf c).symm
  · exact congrArg₂ Marks.mk (mark_congr tri step) (mark_congr sq step)

theorem global (t : Raw Q) (s : Raw U) (f : A → RigidMotion)
    [∀ p : Plane, Fintype (Fiber t.data p)] [∀ p : Plane, Fintype (Fiber s.data p)]
    (hf : ∀ i, (f i).toEquiv '' Q (some i) = U (some i))
    (hcT : ∀ i, IsClosed (Q i)) (hrT : ∀ i, closure (interior (Q i)) = Q i)
    (hcS : ∀ i, IsClosed (U i)) (hrS : ∀ i, closure (interior (U i)) = U i)
    (tri sq : Set (Bool × Frame)) {M : Type*} [AddCommMonoid M] (weight : Kind × Marks → M) :
    ∑ p ∈ t.vertices, ∑ d ∈ trueSectors t.data p, weight (readSector t false f tri sq d.val) =
    ∑ p ∈ s.vertices, ∑ d ∈ trueSectors s.data p, weight (readSector s true f tri sq d.val) := by
  classical
  letI : Fintype (RealCorner (Q := Q)) := Fintype.ofInjective (raw t.data t.cornerEquivalence)
    (raw_injective t.data t.cornerEquivalence)
  letI : Fintype (RealCorner (Q := U)) := Fintype.ofInjective (raw s.data s.cornerEquivalence)
    (raw_injective s.data s.cornerEquivalence)
  rw [LeafActualAngleInventory.sum_raw t (fun d => weight (readSector t false f tri sq d)),
    LeafActualAngleInventory.sum_raw s (fun d => weight (readSector s true f tri sq d)),
    ← (intrinsicCongr f hf).sum_comp (fun c => weight (readSector s true f tri sq (raw s.data s.cornerEquivalence c).val))]
  apply Finset.sum_congr rfl
  intro c _
  exact congrArg weight (same_readout t s f hf hcT hrT hcS hrS tri sq c)

end
end PolygonDissection.LeafFrameInventory
#print axioms PolygonDissection.LeafFrameInventory.global
