import PolygonDissection.SharedFrameLayout

/-! Exact local score of the real sectors at one vertex. The exterior
sector, when present, is the anchor and is omitted. -/
namespace PolygonDissection.FramePointScores
open SharedFrameSector SharedFrameLayout
open Role
open scoped Classical
noncomputable section
abbrev Score := ℤ × ℤ × ℤ

def score (km : Kind × Marks) : Score := (cc km.1,B km.1 km.2,D km.1 km.2)

def weight (x : ℝ) (m : Marks) : Score := if x=6 then 0 else score (kind x,m)

def Bounded (side : Bool) (r : Role) (v : Score) :=
  v.1=convexity r ∧ if side then squareRight r ≤ v.2.1 ∧ v.2.2 ≤ squareJoint r
    else v.2.1 ≤ triangleRight r ∧ triangleJoint r ≤ v.2.2

theorem conv_kind {x : ℝ} (lo : 0<x) (hi : x<12) (ne : x≠6) :
    Conv (kind x) ↔ x<6 := by
  unfold kind
  split_ifs <;> norm_num [Conv,high,low] <;> linarith

private theorem pair (side : Bool) (r : Role) (x y : ℝ) (m : Marks) (nx : x≠6) (ny : y≠6)
    (h : cc (kind x)+cc (kind y)=convexity r)
    (hb : if side then squareRight r ≤ B (kind x) m+B (kind y) m ∧
      D (kind x) m+D (kind y) m ≤ squareJoint r else B (kind x) m+B (kind y) m ≤ triangleRight r ∧
      triangleJoint r ≤ D (kind x) m+D (kind y) m) : Bounded side r (weight x m+weight y m) := by
  simpa [Bounded,weight,score,nx,ny] using And.intro h hb

theorem ordinary_point (b : Bool) (x y : ℝ) (m : Marks) (sum : x+y=12) :
    Bounded b ordinary (weight x m+weight y m) := by
  by_cases f : x=6
  · have fy : y=6 := by linarith
    cases b <;> norm_num [weight,f,fy,Bounded,convexity,squareRight,squareJoint,triangleRight,triangleJoint]
  have fy : y≠6 := by intro e; apply f; linarith
  obtain ⟨c,r,j⟩ := ordinary_cancel x y sum f m
  apply pair b ordinary x y m f fy c
  cases b <;> simp [r,j,triangleRight,triangleJoint,squareRight,squareJoint]

theorem half_point (b : Bool) (r : Role) (x y : ℝ) (m : Marks) (hx : 0<x) (hy : 0<y)
    (sum : x+y=6) (role : r=flat ∨ r=port ∧ (b=false → m.square=false)) :
    Bounded b r (weight x m+weight y m) := by
  obtain ⟨c,l,u,j⟩ := half_pair x y sum hx hy m
  have fx : x≠6 := by linarith
  have fy : y≠6 := by linarith
  rcases role with rfl|⟨rfl,h⟩
  · apply pair b flat x y m fx fy c
    cases b <;> simp only [Bool.false_eq_true,if_false,if_true,triangleRight,triangleJoint,squareRight,squareJoint] <;> omega
  · apply pair b port x y m fx fy c
    cases b
    · simp [B,h rfl,triangleRight,triangleJoint] at j ⊢; exact j.ge
    · change 0≤_ ∧ _≤0; omega

private theorem triple (side : Bool) (r : Role) (x y z : ℝ) (a b c : Marks)
    (nx : x≠6) (ny : y≠6) (nz : z≠6)
    (cv : cc (kind x)+cc (kind y)+cc (kind z)=convexity r)
    (bounds : if side then squareRight r ≤ B (kind x) a+B (kind y) b+B (kind z) c ∧
      D (kind x) a+D (kind y) b+D (kind z) c ≤ squareJoint r else
      B (kind x) a+B (kind y) b+B (kind z) c ≤ triangleRight r ∧
      triangleJoint r ≤ D (kind x) a+D (kind y) b+D (kind z) c) :
    Bounded side r (weight x a+weight y b+weight z c) := by
  simpa [Bounded,weight,score,nx,ny,nz] using And.intro cv bounds

theorem interior_three (side : Bool) (x y z : ℝ) (a b c : Marks)
    (xp : 0<x) (yp : 0<y) (zp : 0<z) (ys : y<6) (zs : z<6) (sum : x+y+z=12)
    (flatMarks : x=6 → b=c) :
    Bounded side (if x=6 then flat else if 6<x then reflex else center)
      (weight x a + weight y b + weight z c) := by
  by_cases f : x=6
  · simp [weight,f,flatMarks f]
    exact half_point side flat y z c yp zp (by linarith) (Or.inl rfl)
  have xc : Conv (kind x) ↔ x<6 := conv_kind xp (by linarith) f
  have yc := (conv_kind yp (by linarith) ys.ne).mpr ys
  have zc := (conv_kind zp (by linarith) zs.ne).mpr zs
  have fx := fits_kind x xp (by linarith) f
  have fy := fits_kind y yp (by linarith) ys.ne
  have fz := fits_kind z zp (by linarith) zs.ne
  obtain ⟨ab,ac,ad,ae⟩ := bounds (kind x) a
  obtain ⟨bb,bc,bd,be⟩ := bounds (kind y) b
  obtain ⟨cb,cc',cd,ce⟩ := bounds (kind z) c
  rw [if_neg f]
  by_cases ref : 6<x
  · rw [if_pos ref]
    have xn : ¬ Conv (kind x) := fun h => (not_lt_of_ge ref.le) (xc.mp h)
    obtain ⟨u,l,ss,sj⟩ := reflex_triple _ _ _ yc zc xn (feasible_of_sum fy fz fx (n:=12) (by push_cast; linarith))
    apply triple _ _ _ _ _ _ _ _ f ys.ne zs.ne
    · simp [cc,xn,yc,zc,convexity]
    · cases side <;> change _ ∧ _ <;> constructor <;> dsimp [squareRight,squareJoint,triangleRight,triangleJoint] <;> omega
  · rw [if_neg ref]
    have xn : Conv (kind x) := xc.mpr (by rcases lt_or_gt_of_ne f with t|t <;> linarith)
    obtain ⟨u,l,ss,sj⟩ := convex_triple _ _ _ xn yc zc (feasible_of_sum fx fy fz (n:=12) (by simpa using sum))
    apply triple _ _ _ _ _ _ _ _ f ys.ne zs.ne
    · simp [cc,xn,yc,zc,convexity]
    · cases side <;> change _ ∧ _ <;> constructor <;> dsimp [squareRight,squareJoint,triangleRight,triangleJoint] <;> omega

theorem sole_point (side orig : Bool) (m : Marks)
    (own : (if side then m.square else m.tri)=true)
    (foreign : (if side then m.tri else m.square)=false) :
    Bounded side (if orig then sole else empty)
      (weight (if orig then if side then 3 else 2 else 6) m) := by
  rcases m with ⟨t,s⟩
  cases side <;> cases orig <;> cases t <;> cases s <;>
    norm_num [weight,score,kind,cc,B,D,g,h,Conv,high,low,Bounded,convexity,squareRight,
      squareJoint,triangleRight,triangleJoint] at *

theorem square_split (x y : ℝ) (m n : Marks) (sum : x+y=3) (xp : 0<x) (yp : 0<y)
    (a : m.tri=false) (b : n.tri=false) : Bounded true split (weight x m+weight y n) := by
  have small (j : ℝ) (z : Marks) (p : 0<j) (s : j<3) (t : z.tri=false) : weight j z = (1,0,0) := by
    have nope : j≠6 := by linarith
    rcases z with ⟨tz,sz⟩; change tz=false at t; subst tz
    unfold weight; rw [if_neg nope]; unfold kind
    split_ifs <;> cases sz <;> norm_num [score,cc,B,D,g,h,Conv,high,low] <;> linarith
  rw [small _ _ xp (by linarith) a,small _ _ yp (by linarith) b]
  norm_num [Bounded,convexity,squareRight,squareJoint]

theorem exterior_three (side orig : Bool) (x y z : ℝ) (a b c : Marks)
    (xp : 0<x) (yp : 0<y) (zp : 0<z) (sum : x+y+z=if orig then 3 else 6)
    (endT : orig=true → side=true) (left : side=true → a.tri=false) (right : side=true → c.tri=false) :
    Bounded side (if orig then Role.triple else doublePort) (weight x a+weight y b+weight z c) := by
  have small : x+y+z≤6 := by cases orig <;> simp_all <;> linarith
  have xs : x<6 := by linarith
  have ys : y<6 := by linarith
  have zs : z<6 := by linarith
  have xc := (conv_kind xp (by linarith) xs.ne).mpr xs
  have yc := (conv_kind yp (by linarith) ys.ne).mpr ys
  have zc := (conv_kind zp (by linarith) zs.ne).mpr zs
  apply triple _ _ _ _ _ _ _ _ xs.ne ys.ne zs.ne
  · cases orig <;> simp [cc,xc,yc,zc,convexity]
  · cases side
    · have ho : orig=false := by cases orig <;> simp_all
      rw [ho] at sum ⊢
      obtain ⟨u,l⟩ := outer_triple _ _ _ xc yc zc (feasible_of_sum
        (fits_kind x xp (by linarith) xs.ne) (fits_kind y yp (by linarith) ys.ne)
        (fits_kind z zp (by linarith) zs.ne) (n:=6) (by simpa using sum))
      have := bounds (kind x) a; have := bounds (kind y) b; have := bounds (kind z) c
      change _≤1 ∧ -2≤_
      omega
    · obtain ⟨lo,hi⟩ := outer_middle _ _ _ a b c xc yc zc (left rfl) (right rfl)
      cases orig <;> exact ⟨lo,hi⟩

end
end PolygonDissection.FramePointScores
#print axioms PolygonDissection.FramePointScores.interior_three
#print axioms PolygonDissection.FramePointScores.exterior_three
