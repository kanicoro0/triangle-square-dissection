import PolygonDissection.InteriorScopeDegree
import PolygonDissection.InteriorScopeCircuit

namespace PolygonDissection.InteriorScope
open Set ProblemStatement

/-- The polygonal two-domain criterion. Neither a cyclic parametrization nor
a bound on the number of boundary segments is an input. -/
theorem simple_of_two_domains {A : Set Plane} (compact : IsCompact A)
    (reg : core A = A) (inside : IsConnected (interior A)) (outside : IsConnected Aᶜ)
    (poly : PolygonalBoundary A) : SimplePolygon A := by
  classical
  obtain ⟨m,a,b,eq⟩ := poly
  obtain ⟨D⟩ : Nonempty (SegmentGraph (frontier A)) := eq.symm ▸ segment_graph a b
  have non : (frontier A).Nonempty := nonempty_frontier_iff.mpr
    ⟨inside.nonempty.mono interior_subset,fun h => by simpa [h] using outside.nonempty⟩
  have start : Nonempty ↥D.verts := by
    obtain ⟨x,hx⟩ := non
    rcases D.support.subset hx with vert | hit
    · exact ⟨⟨x,vert⟩⟩
    · obtain ⟨p,_⟩ := mem_iUnion.mp hit; exact ⟨p⟩
  obtain ⟨n,hn,w,inj,adj⟩ := finite_circuit D.graph start.some
    (boundary_successor compact.isClosed reg D)
  let pt (i : Fin n) := (w i).val
  refine ⟨compact,inside.nonempty,simpleBoundary_of_cycle compact.isClosed reg
    inside.isPreconnected outside.isPreconnected hn pt (Subtype.val_injective.comp inj) ?_ ?_⟩
  · intro x hx
    obtain ⟨i,hi⟩ := mem_iUnion.mp hx
    exact D.support.symm.subset (Or.inr (mem_iUnion.mpr ⟨w i,mem_iUnion.mpr
      ⟨w (next i),mem_iUnion.mpr ⟨adj i,hi⟩⟩⟩))
  · intro i j ne x hx
    rcases D.embedded (adj i) (adj j) x hx with same | swap | ok
    · exact (ne (inj same.1)).elim
    · have h := congrArg next (inj swap.2)
      exact (SimplePolygonLocal.next_next_ne_self hn i (h.trans (inj swap.1).symm)).elim
    · exact ok

/-- Direct use of the original dissection witness. -/
theorem reduce_normalized :
    AtMostThree InteriorConnectedPolygon (triangle unitAreaSide) (square 1) →
    AtMostThree SimplePolygon (triangle unitAreaSide) (square 1) := by
  rintro ⟨n,hn,P,f,hp,ht,hs,dt,ds⟩
  obtain ⟨cover,imageCover,d₁,d₂,parts⟩ := normalized_cores hn hp ht hs dt ds
  refine ⟨n,hn,fun i => core (P i),f,?_,cover,imageCover,
    fun _ _ hij => (d₁ hij).mono_left interior_subset,
    fun _ _ hij => (d₂ hij).mono_left interior_subset⟩
  intro i
  obtain ⟨ins,out,compact,reg,_⟩ := parts i
  exact simple_of_two_domains compact reg ins out (polygonal_core (hp i).1.1.isClosed (hp i).1.2.2.2)

end PolygonDissection.InteriorScope
#print axioms PolygonDissection.InteriorScope.reduce_normalized
