import PolygonDissection.ExteriorRunEndpoints

namespace PolygonDissection.ExteriorPortWords.PlacedSites
noncomputable section
open scoped Classical
variable {X : Type*} {physical : X → Site} {m : Model}

/-- Resolve both ends while preserving all old names. Disk tags and
degree thresholds refer only to the physical witness. The input list of
stop names may be permuted, including for the joined two-pass layout. -/
theorem ends_for_stops (A : PlacedSites physical m.vertices) (st : Fin m.vertices.size) (more : List Nat)
    (x z : X) (different : x≠z) (dx : (physical x).disk=(physical (A.name st)).disk)
    (dz : (physical z).disk=(physical (A.name st)).disk)
    (gx : 2 ≤ (physical x).degree) (gz : 2 ≤ (physical z).degree)
    (skip : ∀ j : Fin m.vertices.size, j.val∈st.val::more → A.name j≠x ∧ A.name j≠z) :
    let stops := st.val::more
    ∃ l r : Option Nat,
      (∀ i, l=some i → endpoint m stops i=true) ∧
      (∀ i, r=some i → endpoint m stops i=true) ∧
      let left := addEndpoint m.vertices m.vertices[st.val]!.disk l
      let right := addEndpoint left.1 m.vertices[st.val]!.disk r
      left.2≠right.2 ∧ ∃ q : PlacedSites physical right.1,
        (∀ i : Fin m.vertices.size, ∃ j, j.val=i.val ∧ q.name j=A.name i) ∧
        (∃ j, j.val=left.2 ∧ q.name j=x) ∧ ∃ j, j.val=right.2 ∧ q.name j=z := by
  let stops := st.val::more
  have tag := (congrArg Site.disk (A.read st)).symm
  have xdisk : (physical x).disk=m.vertices[stops.head!]!.disk := dx.trans tag
  have zdisk : (physical z).disk=m.vertices[stops.head!]!.disk := dz.trans tag
  apply resolve_pair m stops A x z different _ xdisk zdisk
  intro v flag
  rcases flag with hx|hz
  · rw [hx]; exact eligible_of_real m stops A x xdisk gx (fun i h => (skip i h).1)
  · rw [hz]; exact eligible_of_real m stops A z zdisk gz (fun i h => (skip i h).2)
end
end PolygonDissection.ExteriorPortWords.PlacedSites
#print axioms PolygonDissection.ExteriorPortWords.PlacedSites.ends_for_stops
