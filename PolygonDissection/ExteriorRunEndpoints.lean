import PolygonDissection.ExteriorExtendSites

namespace PolygonDissection.ExteriorPortWords.PlacedSites
noncomputable section
open scoped Classical
variable {X : Type*} {physical : X → Site}

/-- Both endpoint options in addRun are tested against the *input* array.
A fresh left endpoint cannot make the right endpoint newly selectable,
since the physical outer ends differ. A later run may reuse either end. -/
theorem resolve_pair (m : Model) (stops : List Nat) (p : PlacedSites physical m.vertices)
    (x y : X) (apart : x≠y)
    (eligible : ∀ z, z=x ∨ z=y → ∀ i, p.name i=z → endpoint m stops i=true)
    (sx : (physical x).disk=m.vertices[stops.head!]!.disk)
    (sy : (physical y).disk=m.vertices[stops.head!]!.disk) :
    ∃ l r : Option Nat,
      (∀ i, l=some i → endpoint m stops i=true) ∧
      (∀ i, r=some i → endpoint m stops i=true) ∧
      let d := m.vertices[stops.head!]!.disk
      let left := addEndpoint m.vertices d l
      let right := addEndpoint left.1 d r
      left.2≠right.2 ∧ ∃ q : PlacedSites physical right.1,
        (∀ i : Fin m.vertices.size, ∃ j, j.val=i.val ∧ q.name j=p.name i) ∧
        (∃ j, j.val=left.2 ∧ q.name j=x) ∧ ∃ j, j.val=right.2 ∧ q.name j=y := by
  let disk := m.vertices[stops.head!]!.disk
  obtain ⟨l,ol,_,hl⟩ := p.resolve x
  rw [sx] at hl
  let a := addEndpoint m.vertices disk l
  obtain ⟨mid,keep,lx⟩ := hl
  obtain ⟨ix,ixVal,hx⟩ := lx
  obtain ⟨r,orr,_,hr⟩ := mid.resolve y
  rw [sy] at hr
  obtain ⟨q,next,iy,iyVal,hy⟩ := hr
  obtain ⟨jx,jxVal,readX⟩ := next ix
  have xat : q.name jx=x := readX.trans hx
  refine ⟨l,r,?_,?_,?_,q,?_,⟨jx,jxVal.trans ixVal,xat⟩,iy,iyVal,hy⟩
  · intro i hi
    obtain ⟨j,rfl,h⟩ := ol i hi
    exact eligible x (Or.inl rfl) j h
  · intro i hi
    obtain ⟨j,rfl,h⟩ := orr i hi
    have ne : j.val≠ix.val := fun eq => apart ((hx.symm.trans (congrArg mid.name (Fin.ext eq.symm))).trans h)
    have bound : j.val < m.vertices.size := by
      have sz := j.isLt
      change j.val<a.1.size at sz
      change ix.val=a.2 at ixVal
      have cap : a.1.size=m.vertices.size ∨ (a.1.size=m.vertices.size+1 ∧ a.2=m.vertices.size) := by
        cases l <;> simp [a,addEndpoint]
      rcases cap with h|⟨h,hx⟩ <;> omega
    obtain ⟨j',hv,read⟩ := keep ⟨j.val,bound⟩
    exact eligible y (Or.inr rfl) ⟨j.val,bound⟩ (read.symm.trans ((congrArg mid.name (Fin.ext hv)).trans h))
  · intro eq
    have same : jx=iy := Fin.ext ((jxVal.trans ixVal).trans (eq.trans iyVal.symm))
    exact apart (xat.symm.trans ((congrArg q.name same).trans hy))
  · intro i
    obtain ⟨j,hj,old⟩ := keep i
    obtain ⟨k,hk,atK⟩ := next j
    exact ⟨k,hk.trans hj,atK.trans old⟩

/-- Only the actual disk, degree and exclusion of the prescribed interior
stops need checking at a reused run endpoint. -/
theorem eligible_of_real (m : Model) (stops : List Nat) (p : PlacedSites physical m.vertices)
    (z : X) (disk : (physical z).disk=m.vertices[stops.head!]!.disk) (deg : 2≤(physical z).degree)
    (outside : ∀ i : Fin m.vertices.size, i.val∈stops → p.name i≠z) :
    ∀ i, p.name i=z → endpoint m stops i=true := by
  intro i hi
  have eq := (p.read i).trans (congrArg physical hi)
  have missed : i.val∉stops := fun h => outside i h hi
  simp [endpoint,eq,i.isLt,disk,deg,missed]

end
end PolygonDissection.ExteriorPortWords.PlacedSites
#print axioms PolygonDissection.ExteriorPortWords.PlacedSites.resolve_pair
