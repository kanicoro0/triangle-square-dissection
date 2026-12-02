import PolygonDissection.ModelSemantics

/-! Intrinsic finite constraints and transport of every constraint under typed
input isomorphisms. No canonical root numbering is built into this semantics.
Connecting raw List certificates and the SMT encoding is a separate obligation. -/

set_option warningAsError true
open scoped BigOperators
namespace PolygonDissection.FiniteSemantics

structure Input where
  nv : Nat
  ne : Nat
  nl : Nat
  ng : Nat
  nr : Nat
  vSide : Fin nv → Bool
  degree : Fin nv → Nat
  balance : Fin nv → Int
  corner : Fin nv → Bool
  endpoint : Fin ne × Bool → Fin nv
  side : Fin ne → Bool
  group : Fin ne → Fin ng
  offset : Fin ne → ZMod 24
  coefficient : Fin ne → Fin nl → Nat
  row : Fin nr → Fin ne → Nat
  triangleRow : Fin nr → Bool
  join : Fin ne × Bool → Fin ne × Bool
  triangleGroup : Fin ng
  squareGroup : Fin ng
  midpoint : Fin ng → Fin ne → Fin ne → Bool

abbrev V (m : Input) := Fin m.nv
abbrev E (m : Input) := Fin m.ne
abbrev L (m : Input) := Fin m.nl
abbrev G (m : Input) := Fin m.ng
abbrev R (m : Input) := Fin m.nr
abbrev D (m : Input) := E m × Bool

structure Assignment (m : Input) where
  component : V m → V m
  beta : V m → Nat
  partner : E m → E m
  reverse : E m → Bool
  root : D m → D m
  length : L m → ℝ
  theta : G m → ZMod 24
  chi : G m → ℤ
  a : ℝ
  irrational : Bool

def matched (a : Assignment m) (d : D m) : D m :=
  (a.partner d.1, Bool.xor d.2 (a.reverse d.1))

def step (m : Input) (a : Assignment m) (x y : D m) : Prop :=
  y=m.join x ∨ x=m.join y ∨ y=matched a x ∨ x=matched a y

def reachable (m : Input) (a : Assignment m) := Relation.ReflTransGen (step m a)

noncomputable def componentSum (m : Input) (a : Assignment m) (f : V m → ℤ) (r : V m) : ℤ :=
  ∑ v, if a.component v=a.component r then f v else 0

noncomputable def triangleCount (m : Input) (a : Assignment m) (r : V m) : ℕ :=
  ∑ v, if a.component v=a.component r ∧ m.corner v=true ∧ m.vSide v=true then 1 else 0

noncomputable def squareCount (m : Input) (a : Assignment m) (r : V m) : ℕ :=
  ∑ v, if a.component v=a.component r ∧ m.corner v=true ∧ m.vSide v=false then 1 else 0

noncomputable def componentAt (m : Input) (a : Assignment m) (r : V m) : Prop :=
  a.component (a.component r)=a.component r ∧ a.beta (a.component r)=a.beta r ∧
  componentSum m a m.balance r=0 ∧
  2*(a.beta r : ℤ)=2+componentSum m a (fun v => (m.degree v : ℤ)-2) r ∧
  (triangleCount m a r=0 ∨ triangleCount m a r=3) ∧ squareCount m a r%2=0

noncomputable def components (m : Input) (a : Assignment m) : Prop :=
  (∀ r, componentAt m a r) ∧ ∃ v, 0<a.beta v

noncomputable def pairAt (m : Input) (a : Assignment m) (i : E m) : Prop :=
  a.partner i≠i ∧ a.partner (a.partner i)=i ∧ a.reverse (a.partner i)=a.reverse i ∧
  ∀ b, a.component (m.endpoint (i,b))=a.component (m.endpoint (matched a (i,b))) ∧
    (m.endpoint (i,b)=m.endpoint (matched a (i,b)) → 0<a.beta (m.endpoint (i,b)))

noncomputable def leafLength (m : Input) (a : Assignment m) (i : E m) : ℝ :=
  ∑ l, (m.coefficient i l : ℝ)*a.length l

noncomputable def rowLength (m : Input) (a : Assignment m) (r : R m) : ℝ :=
  ∑ i, (m.row r i : ℝ)*leafLength m a i

noncomputable def lengths (m : Input) (a : Assignment m) : Prop :=
  (∀ l, 0<a.length l) ∧
  (∀ r, rowLength m a r=if m.triangleRow r then a.a else 1) ∧
  ∀ i, leafLength m a i=leafLength m a (a.partner i)

noncomputable def boundaryCount (m : Input) (a : Assignment m) (v : V m) : ℕ :=
  ∑ d, if a.root d=d ∧ a.component (m.endpoint d)=a.component v then 1 else 0

noncomputable def boundaryAt (m : Input) (a : Assignment m) (d : D m) : Prop :=
  a.root (a.root d)=a.root d ∧ a.root (m.join d)=a.root d ∧
  a.root (matched a d)=a.root d ∧ reachable m a d (a.root d)

noncomputable def boundary (m : Input) (a : Assignment m) : Prop :=
  (∀ d, boundaryAt m a d) ∧ ∀ v, boundaryCount m a v≤a.beta v+1

def sign (m : Input) (a : Assignment m) (i : E m) : ℤ :=
  if m.side i=m.side (a.partner i) then (if a.reverse i then 1 else -1)
  else (if a.reverse i then -1 else 1)

def angle (m : Input) (a : Assignment m) (i : E m) : ZMod 24 :=
  a.theta (m.group i)+m.offset i

noncomputable def midpointMatched (m : Input) (a : Assignment m) (g : G m) : Prop :=
  ∃ i j, m.midpoint g i j=true ∧ a.partner i=j

noncomputable def escape (m : Input) (a : Assignment m) (g : G m) : Prop :=
  a.chi g≠0 ∧ (g=m.triangleGroup ∨ g=m.squareGroup ∨ ¬midpointMatched m a g)

noncomputable def directions (m : Input) (a : Assignment m) : Prop :=
  if a.irrational then
    ∀ i, angle m a (a.partner i)=(sign m a i : ZMod 24)*angle m a i-
      (if a.reverse i then 12 else 0)
  else
    (∀ g, -1≤a.chi g ∧ a.chi g≤1) ∧
    (∀ i, a.chi (m.group (a.partner i))=sign m a i*a.chi (m.group i)) ∧ ∃ g, escape m a g

noncomputable def orientationPreserving (m : Input) (a : Assignment m) : Prop :=
  ∀ i, a.reverse i=decide (m.side i=m.side (a.partner i))

noncomputable def valid (m : Input) (a : Assignment m) (reflected : Bool) : Prop :=
  components m a ∧ (∀ i, pairAt m a i) ∧ lengths m a ∧ boundary m a ∧
  (if reflected then directions m a else orientationPreserving m a) ∧
  (1519671:ℝ)/1000000<a.a ∧ a.a<(1519672:ℝ)/1000000

structure Iso (s t : Input) where
  vertices : V s ≃ V t
  leaves : E s ≃ E t
  lengths : L s ≃ L t
  groups : G s ≃ G t
  rows : R s ≃ R t
  shift : G s → ZMod 24
  vSide : ∀ v, t.vSide (vertices v)=s.vSide v
  degree : ∀ v, t.degree (vertices v)=s.degree v
  balance : ∀ v, t.balance (vertices v)=s.balance v
  corner : ∀ v, t.corner (vertices v)=s.corner v
  endpoint : ∀ d, t.endpoint (leaves d.1,d.2)=vertices (s.endpoint d)
  side : ∀ i, t.side (leaves i)=s.side i
  group : ∀ i, t.group (leaves i)=groups (s.group i)
  offset : ∀ i, t.offset (leaves i)=s.offset i+shift (s.group i)
  coefficient : ∀ i l, t.coefficient (leaves i) (lengths l)=s.coefficient i l
  row : ∀ r i, t.row (rows r) (leaves i)=s.row r i
  triangleRow : ∀ r, t.triangleRow (rows r)=s.triangleRow r
  join : ∀ d, t.join (leaves d.1,d.2)=(leaves (s.join d).1,(s.join d).2)
  triangleGroup : groups s.triangleGroup=t.triangleGroup
  squareGroup : groups s.squareGroup=t.squareGroup
  midpoint : ∀ g i j, t.midpoint (groups g) (leaves i) (leaves j)=s.midpoint g i j

def Iso.slots (f : Iso s t) : D s ≃ D t := f.leaves.prodCongr (Equiv.refl Bool)

def Iso.pullback (f : Iso s t) (a : Assignment t) : Assignment s where
  component v := f.vertices.symm (a.component (f.vertices v))
  beta v := a.beta (f.vertices v)
  partner i := f.leaves.symm (a.partner (f.leaves i))
  reverse i := a.reverse (f.leaves i)
  root d := f.slots.symm (a.root (f.slots d))
  length l := a.length (f.lengths l)
  theta g := a.theta (f.groups g)+f.shift g
  chi g := a.chi (f.groups g)
  a := a.a
  irrational := a.irrational

def Iso.push (f : Iso s t) (a : Assignment s) : Assignment t where
  component v := f.vertices (a.component (f.vertices.symm v))
  beta v := a.beta (f.vertices.symm v)
  partner i := f.leaves (a.partner (f.leaves.symm i))
  reverse i := a.reverse (f.leaves.symm i)
  root d := f.slots (a.root (f.slots.symm d))
  length l := a.length (f.lengths.symm l)
  theta g := a.theta (f.groups.symm g)-f.shift (f.groups.symm g)
  chi g := a.chi (f.groups.symm g)
  a := a.a
  irrational := a.irrational

theorem Iso.pullback_push (f : Iso s t) (a : Assignment s) : f.pullback (f.push a)=a := by
  cases a
  simp [Iso.pullback, Iso.push]

theorem Iso.matched_transport (f : Iso s t) (a : Assignment t) (d : D s) :
    f.slots (matched (f.pullback a) d)=matched a (f.slots d) := by
  rcases d with ⟨i,b⟩
  simp [matched, Iso.pullback, Iso.slots]

theorem Iso.step_transport (f : Iso s t) (a : Assignment t) (x y : D s) :
    step s (f.pullback a) x y ↔ step t a (f.slots x) (f.slots y) := by
  have hj (d : D s) : t.join (f.slots d)=f.slots (s.join d) := f.join d
  simp only [step, hj, ← f.matched_transport a]
  simp only [f.slots.injective.eq_iff]

theorem reachable_equiv {α β : Type*} (f : α ≃ β) (P : α → α → Prop) (Q : β → β → Prop)
    (h : ∀ x y, P x y ↔ Q (f x) (f y)) (x y : α) :
    Relation.ReflTransGen P x y ↔ Relation.ReflTransGen Q (f x) (f y) := by
  constructor
  · intro hp
    exact hp.lift f (fun u v huv => (h u v).mp huv)
  · intro hq
    have hh : ∀ u v, Q u v → P (f.symm u) (f.symm v) := by
      intro u v huv
      apply (h _ _).mpr
      simpa using huv
    simpa using hq.lift f.symm hh

theorem Iso.reachable_transport (f : Iso s t) (a : Assignment t) (x y : D s) :
    reachable s (f.pullback a) x y ↔ reachable t a (f.slots x) (f.slots y) :=
  reachable_equiv f.slots _ _ (f.step_transport a) x y

theorem Iso.angle_transport (f : Iso s t) (a : Assignment t) (i : E s) :
    angle s (f.pullback a) i=angle t a (f.leaves i) := by
  simp only [angle, Iso.pullback, f.group, f.offset]
  ac_rfl

theorem Iso.sign_transport (f : Iso s t) (a : Assignment t) (i : E s) :
    sign s (f.pullback a) i=sign t a (f.leaves i) := by
  simp only [sign, Iso.pullback]
  rw [← f.side i, ← f.side (f.leaves.symm (a.partner (f.leaves i)))]
  simp only [Equiv.apply_symm_apply]

theorem Iso.leafLength_transport (f : Iso s t) (a : Assignment t) (i : E s) :
    leafLength s (f.pullback a) i=leafLength t a (f.leaves i) := by
  unfold leafLength
  rw [← f.lengths.sum_comp]
  apply Finset.sum_congr rfl
  intro l hl
  simp only [Iso.pullback, f.coefficient]

theorem Iso.rowLength_transport (f : Iso s t) (a : Assignment t) (r : R s) :
    rowLength s (f.pullback a) r=rowLength t a (f.rows r) := by
  unfold rowLength
  rw [← f.leaves.sum_comp]
  apply Finset.sum_congr rfl
  intro i hi
  rw [f.leafLength_transport a, f.row]

theorem forall_equiv {α β : Type*} (f : α ≃ β) (P : β → Prop) :
    (∀ x, P (f x)) ↔ ∀ y, P y := by
  constructor
  · intro h y
    simpa using h (f.symm y)
  · intro h x
    exact h (f x)

theorem exists_equiv {α β : Type*} (f : α ≃ β) (P : β → Prop) :
    (∃ x, P (f x)) ↔ ∃ y, P y := by
  constructor
  · rintro ⟨x,hx⟩
    exact ⟨f x,hx⟩
  · rintro ⟨y,hy⟩
    exact ⟨f.symm y,by simpa using hy⟩

theorem Iso.componentSum_transport (f : Iso s t) (a : Assignment t)
    (u : V s → ℤ) (v : V t → ℤ) (hu : ∀ x, u x=v (f.vertices x)) (r : V s) :
    componentSum s (f.pullback a) u r=componentSum t a v (f.vertices r) := by
  unfold componentSum
  rw [← f.vertices.sum_comp]
  apply Finset.sum_congr rfl
  intro x hx
  simp only [Iso.pullback, f.vertices.symm.injective.eq_iff, hu]

theorem Iso.triangleCount_transport (f : Iso s t) (a : Assignment t) (r : V s) :
    triangleCount s (f.pullback a) r=triangleCount t a (f.vertices r) := by
  unfold triangleCount
  rw [← f.vertices.sum_comp]
  apply Finset.sum_congr rfl
  intro x hx
  simp only [Iso.pullback, f.vertices.symm.injective.eq_iff, f.corner, f.vSide]

theorem Iso.squareCount_transport (f : Iso s t) (a : Assignment t) (r : V s) :
    squareCount s (f.pullback a) r=squareCount t a (f.vertices r) := by
  unfold squareCount
  rw [← f.vertices.sum_comp]
  apply Finset.sum_congr rfl
  intro x hx
  simp only [Iso.pullback, f.vertices.symm.injective.eq_iff, f.corner, f.vSide]

theorem Iso.componentAt_transport (f : Iso s t) (a : Assignment t) (r : V s) :
    componentAt s (f.pullback a) r ↔ componentAt t a (f.vertices r) := by
  have hb := f.componentSum_transport a s.balance t.balance (fun x => (f.balance x).symm) r
  have hd := f.componentSum_transport a (fun x => (s.degree x:ℤ)-2)
      (fun x => (t.degree x:ℤ)-2) (fun x => by simp only [f.degree]) r
  unfold componentAt
  rw [hb, hd, f.triangleCount_transport, f.squareCount_transport]
  simp only [Iso.pullback, Equiv.apply_symm_apply, Equiv.symm_apply_eq]

theorem Iso.components_transport (f : Iso s t) (a : Assignment t) :
    components s (f.pullback a) ↔ components t a := by
  unfold components
  simp_rw [f.componentAt_transport]
  simp only [Iso.pullback]
  rw [forall_equiv f.vertices (fun r => componentAt t a r),
      exists_equiv f.vertices (fun v => 0<a.beta v)]

theorem Iso.endpoint_preimage (f : Iso s t) (d : D s) :
    s.endpoint d=f.vertices.symm (t.endpoint (f.slots d)) := by
  rw [show t.endpoint (f.slots d)=f.vertices (s.endpoint d) from f.endpoint d]
  simp only [Equiv.symm_apply_apply]

theorem Iso.pairAt_transport (f : Iso s t) (a : Assignment t) (i : E s) :
    pairAt s (f.pullback a) i ↔ pairAt t a (f.leaves i) := by
  unfold pairAt
  simp_rw [f.endpoint_preimage]
  simp_rw [f.matched_transport a]
  simp only [Iso.pullback, Equiv.apply_symm_apply, ne_eq, Equiv.symm_apply_eq,
    f.vertices.symm.injective.eq_iff, Iso.slots, Equiv.prodCongr_apply,
    Equiv.refl_apply, Prod.map_apply]

theorem Iso.lengths_transport (f : Iso s t) (a : Assignment t) :
    FiniteSemantics.lengths s (f.pullback a) ↔ FiniteSemantics.lengths t a := by
  unfold FiniteSemantics.lengths
  simp_rw [f.rowLength_transport, f.leafLength_transport]
  simp only [Iso.pullback, ← f.triangleRow, Equiv.apply_symm_apply]
  rw [forall_equiv f.lengths (fun l => 0<a.length l),
      forall_equiv f.rows (fun r => rowLength t a r=if t.triangleRow r then a.a else 1),
      forall_equiv f.leaves (fun i => leafLength t a i=leafLength t a (a.partner i))]

theorem Iso.boundaryCount_transport (f : Iso s t) (a : Assignment t) (v : V s) :
    boundaryCount s (f.pullback a) v=boundaryCount t a (f.vertices v) := by
  unfold boundaryCount
  rw [← f.slots.sum_comp]
  apply Finset.sum_congr rfl
  intro d hd
  simp only [Iso.pullback, Equiv.symm_apply_eq, f.endpoint_preimage,
    Equiv.apply_symm_apply, f.vertices.symm.injective.eq_iff]

theorem Iso.boundaryAt_transport (f : Iso s t) (a : Assignment t) (d : D s) :
    boundaryAt s (f.pullback a) d ↔ boundaryAt t a (f.slots d) := by
  have hj (x : D s) : f.slots (s.join x)=t.join (f.slots x) := (f.join x).symm
  unfold boundaryAt
  rw [f.reachable_transport a]
  simp only [Iso.pullback, Equiv.apply_symm_apply, f.slots.symm.injective.eq_iff, hj]
  rw [← f.matched_transport a]
  rfl


theorem Iso.boundary_transport (f : Iso s t) (a : Assignment t) :
    boundary s (f.pullback a) ↔ boundary t a := by
  unfold boundary
  simp_rw [f.boundaryAt_transport, f.boundaryCount_transport]
  simp only [Iso.pullback]
  rw [forall_equiv f.slots (fun d => boundaryAt t a d),
      forall_equiv f.vertices (fun v => boundaryCount t a v≤a.beta v+1)]

theorem Iso.midpointMatched_transport (f : Iso s t) (a : Assignment t) (g : G s) :
    midpointMatched s (f.pullback a) g ↔ midpointMatched t a (f.groups g) := by
  constructor
  · rintro ⟨i,j,hm,hp⟩
    refine ⟨f.leaves i,f.leaves j,?_,?_⟩
    · simpa only [f.midpoint] using hm
    · simpa only [Iso.pullback, Equiv.symm_apply_eq] using hp
  · rintro ⟨i,j,hm,hp⟩
    refine ⟨f.leaves.symm i,f.leaves.symm j,?_,?_⟩
    · rw [← f.midpoint]
      simpa only [Equiv.apply_symm_apply] using hm
    · simpa only [Iso.pullback, Equiv.apply_symm_apply, Equiv.symm_apply_eq] using hp

theorem Iso.escape_transport (f : Iso s t) (a : Assignment t) (g : G s) :
    escape s (f.pullback a) g ↔ escape t a (f.groups g) := by
  unfold escape
  rw [f.midpointMatched_transport]
  simp only [Iso.pullback, ← f.triangleGroup, ← f.squareGroup, f.groups.injective.eq_iff]

theorem Iso.directions_transport (f : Iso s t) (a : Assignment t) :
    directions s (f.pullback a) ↔ directions t a := by
  have hi (i : E s) :
      (angle s (f.pullback a) ((f.pullback a).partner i)=
          (sign s (f.pullback a) i:ZMod 24)*angle s (f.pullback a) i-
          (if (f.pullback a).reverse i then 12 else 0)) ↔
      (angle t a (a.partner (f.leaves i))=
          (sign t a (f.leaves i):ZMod 24)*angle t a (f.leaves i)-
          (if a.reverse (f.leaves i) then 12 else 0)) := by
    rw [f.angle_transport, f.angle_transport, f.sign_transport]
    simp only [Iso.pullback, Equiv.apply_symm_apply]
  have hr (i : E s) :
      ((f.pullback a).chi (s.group ((f.pullback a).partner i))=
          sign s (f.pullback a) i*(f.pullback a).chi (s.group i)) ↔
      (a.chi (t.group (a.partner (f.leaves i)))=
          sign t a (f.leaves i)*a.chi (t.group (f.leaves i))) := by
    rw [f.sign_transport]
    simp only [Iso.pullback, ← f.group, Equiv.apply_symm_apply]
  have hp : (f.pullback a).irrational=a.irrational := rfl
  unfold directions
  rw [hp]
  split_ifs
  · simp_rw [hi]
    exact forall_equiv f.leaves (fun i => angle t a (a.partner i)=
      (sign t a i:ZMod 24)*angle t a i-(if a.reverse i then 12 else 0))
  · simp_rw [hr, f.escape_transport]
    simp only [Iso.pullback]
    rw [forall_equiv f.groups (fun g => -1≤a.chi g ∧ a.chi g≤1),
        forall_equiv f.leaves (fun i => a.chi (t.group (a.partner i))=sign t a i*a.chi (t.group i)),
        exists_equiv f.groups (fun g => escape t a g)]

theorem Iso.orientationPreserving_transport (f : Iso s t) (a : Assignment t) :
    orientationPreserving s (f.pullback a) ↔ orientationPreserving t a := by
  unfold orientationPreserving
  simp only [Iso.pullback, ← f.side, Equiv.apply_symm_apply]
  exact forall_equiv f.leaves (fun i => a.reverse i=decide (t.side i=t.side (a.partner i)))

theorem Iso.valid_transport (f : Iso s t) (a : Assignment t) (reflected : Bool) :
    valid s (f.pullback a) reflected ↔ valid t a reflected := by
  unfold valid
  rw [f.components_transport, f.lengths_transport, f.boundary_transport]
  simp_rw [f.pairAt_transport]
  rw [forall_equiv f.leaves (fun i => pairAt t a i)]
  cases reflected <;> simp only [Bool.false_eq_true, ↓reduceIte,
    f.directions_transport, f.orientationPreserving_transport]
  <;> rfl

theorem Iso.satisfiable_iff (f : Iso s t) (reflected : Bool) :
    (∃ a, valid s a reflected) ↔ ∃ a, valid t a reflected := by
  constructor
  · rintro ⟨a,ha⟩
    refine ⟨f.push a,(f.valid_transport (f.push a) reflected).mp ?_⟩
    simpa only [f.pullback_push] using ha
  · rintro ⟨a,ha⟩
    exact ⟨f.pullback a,(f.valid_transport a reflected).mpr ha⟩

end PolygonDissection.FiniteSemantics
