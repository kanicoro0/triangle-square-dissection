import PolygonDissection.ExteriorFiniteSearch
import Mathlib.Tactic.Linarith

namespace PolygonDissection.ExteriorPortWords.Search

abbrev Weight := Array Int

def entry (y : Weight) (r : Nat) : Int := y[r]?.getD 0
def triSum (y : Weight) := entry y 0 + entry y 1 + entry y 2
def sqSum (y : Weight) := entry y 3 + entry y 4 + entry y 5 + entry y 6

def value (y : Weight) (e : Leaf) := if e.negative then -(entry y e.row) else entry y e.row
def coeff (m : Model) (y : Weight) (p : Pick) :=
  value y m.leaves[p.first]! + value y m.leaves[p.second]!

/-- Testing all row weights is just the weak form of the signed row
equations. A metric keeps the same positive length for both matched leaves. -/
def Metric (m : Model) (ps : List Pick) : Prop :=
  ∃ (a : ℝ) (L : Pick → ℝ), 3/2 < a ∧ a < 2 ∧ (∀ p ∈ ps, 0<L p) ∧
    ∀ y : Weight, (ps.map fun p => (coeff m y p : ℝ)*L p).sum =
      (triSum y : ℝ)*a + sqSum y

def badLength (m : Model) (ps : List Pick) (y : Weight) :=
  let u := triSum y
  let v := sqSum y
  let d := ps.map (coeff m y)
  d.all (fun z => z≥0) && 3*u+2*v≤0 && 2*u+v≤0 &&
    (3*u+2*v<0 || 2*u+v<0 || d.any (fun z => z>0))

private theorem score {u v : Int} {a : ℝ} (h₁ : (3/2:ℝ)<a) (h₂ : a<2)
    (l : 3*u+2*v≤0) (r : 2*u+v≤0) :
    (u:ℝ)*a+v≤0 ∧ (3*u+2*v<0 ∨ 2*u+v<0 → (u:ℝ)*a+v<0) := by
  have l' : 3*(u:ℝ)+2*v≤0 := by exact_mod_cast l
  have r' : 2*(u:ℝ)+v≤0 := by exact_mod_cast r
  have x : 0<2-a := by linarith
  have z : 0<2*a-3 := by linarith
  have e : (u:ℝ)*a+v = (2-a)*(3*u+2*v)+(2*a-3)*(2*u+v) := by ring
  rw [e]
  constructor
  · exact add_nonpos (mul_nonpos_of_nonneg_of_nonpos x.le l') (mul_nonpos_of_nonneg_of_nonpos z.le r')
  · rintro (h|h)
    · have h' : 3*(u:ℝ)+2*v<0 := by exact_mod_cast h
      exact add_neg_of_neg_of_nonpos (mul_neg_of_pos_of_neg x h') (mul_nonpos_of_nonneg_of_nonpos z.le r')
    · have h' : 2*(u:ℝ)+v<0 := by exact_mod_cast h
      exact add_neg_of_nonpos_of_neg (mul_nonpos_of_nonneg_of_nonpos x.le l') (mul_neg_of_pos_of_neg z h')

private theorem positive_sum {α : Type*} (ps : List α) (g : α → ℝ)
    (h : ∀ p ∈ ps, 0≤g p) :
    0≤(ps.map g).sum ∧ ((∃ p ∈ ps, 0<g p) → 0<(ps.map g).sum) := by
  induction ps with
  | nil => simp
  | cons p ps ih =>
    obtain ⟨le,lt⟩ := ih (fun k hk => h _ (by simp [hk]))
    have first := h p (by simp)
    simp only [List.map_cons,List.sum_cons,List.mem_cons]
    refine ⟨add_nonneg first le,?_⟩
    rintro ⟨k,rfl|hk,hg⟩
    · exact add_pos_of_pos_of_nonneg hg le
    · exact add_pos_of_nonneg_of_pos first (lt ⟨k,hk,hg⟩)

theorem badLength_false {m ps y} (h : badLength m ps y = true) (metric : Metric m ps) : False := by
  obtain ⟨a,L,lo,hi,hL,rows⟩ := metric
  simp only [badLength,Id.run,Bool.and_eq_true,Bool.or_eq_true,List.all_eq_true,
    List.any_eq_true,List.mem_map,decide_eq_true_eq] at h
  obtain ⟨⟨⟨hn,hl⟩,hr⟩,hs⟩ := h
  have pos := positive_sum ps (fun p => (coeff m y p:ℝ)*L p) (by
    intro p hp; apply mul_nonneg _ (hL p hp).le
    exact_mod_cast hn _ ⟨p,hp,rfl⟩)
  have rhs := score lo hi hl hr
  rw [rows] at pos
  rcases hs with (s|s)|⟨d,⟨p,hp,rfl⟩,hd⟩
  · exact (not_lt_of_ge pos.1) (rhs.2 (Or.inl s))
  · exact (not_lt_of_ge pos.1) (rhs.2 (Or.inr s))
  · exact (not_lt_of_ge rhs.1) (pos.2 ⟨p,hp,mul_pos (by exact_mod_cast hd) (hL p hp)⟩)

def sitePairs (m : Model) (p : Pick) : List (Nat × Nat) :=
  let e := m.leaves[p.first]!
  let d := m.leaves[p.second]!
  if p.reverse then [(e.start,d.finish),(e.finish,d.start)]
  else [(e.start,d.start),(e.finish,d.finish)]

def palette (m : Model) (ps : List Pick) :=
  (ps.flatMap (sitePairs m)).foldl (fun (lab : Array Nat) (a,b) =>
    let x := lab[a]!
    let y := lab[b]!
    if x=y then lab else lab.map (fun k => if k=y then x else k))
    (Array.range m.vertices.size)

def invariant (m : Model) (ps : List Pick) (lab : Array Nat) :=
  ps.all fun p => (sitePairs m p).all fun (a,b) => lab[a]! == lab[b]!

def siteFits (m : Model) (bs : List Block) (lab : Array Nat) :=
  let ends := m.leaves.flatMap (fun e => [e.start,e.finish])
  bs.all fun b => (((ends.filter (b.bits.testBit ·)).map (fun i => lab[i]!)).eraseDups).length ≤ b.limit

def SiteLaw (m : Model) (bs : List Block) (ps : List Pick) : Prop :=
  ∀ lab, invariant m ps lab=true → siteFits m bs lab=true

def terminal (m : Model) (ys : List Weight) (bs : List Block) (ps : List Pick) : Bool :=
  ys.any (badLength m ps) ||
    (let lab := palette m ps; invariant m ps lab && !siteFits m bs lab)

theorem terminal_false {m ys bs ps} (h : terminal m ys bs ps=true)
    (metric : Metric m ps) (sites : SiteLaw m bs ps) : False := by
  simp only [terminal,Bool.or_eq_true,List.any_eq_true,Bool.and_eq_true,Bool.not_eq_true'] at h
  rcases h with ⟨y,_,hy⟩ | ⟨hi,hn⟩
  · exact badLength_false hy metric
  · rw [sites _ hi] at hn; contradiction

def check (m : Model) (ys : List Weight) (rule : Ban) :=
  coverCheck m.leaves.length (catalog m) (fun bs => pairCheck m bs rule (terminal m ys bs)
    m.leaves.length (List.range m.leaves.length) []) m.vertices.size (fullMask m.vertices.size) []

def Candidate (m : Model) (rule : Ban) : Prop :=
  ∃ bs ps, Cover m m.vertices.size (fullMask m.vertices.size) [] bs ∧
    Pairing m bs rule m.leaves.length (List.range m.leaves.length) [] ps ∧ Metric m ps ∧ SiteLaw m bs ps

theorem refute {m ys rule} (ok : check m ys rule=true) : ¬Candidate m rule := by
  rintro ⟨bs,ps,hb,hp,hl,hs⟩
  exact terminal_false (pairCheck_sound _ hp (coverCheck_sound _ hb ok)) hl hs

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.refute
