import PolygonDissection.InteriorScopeArrangement

/-! Removing zero-width parts preserves a finite exact dissection of regular
targets when disconnected pieces are allowed. -/
namespace PolygonDissection.InteriorScope
open ProblemStatement Set

theorem regularize_disconnected {T S : Set Plane} (rt : core T = T) (rs : core S = S)
    (n : ℕ) : CommonDissection PolygonalSet T S n ↔
      SharedBoundaryDissection RegularPolygonalSet T S n := by
  rw [regular_shared_iff (fun P (h : RegularPolygonalSet P) => h.2)]
  constructor
  · rintro ⟨P,f,h,ht,hs,dt,ds⟩
    have cl (i) := (h i).1.isClosed
    have reg (i) : RegularPolygonalSet (core (P i)) := by
      refine ⟨⟨(h i).1.of_isClosed_subset isClosed_closure (core_subset (cl i)),?_,
        polygonal_core (cl i) (h i).2.2⟩,congrArg closure (core_interior (cl i))⟩
      rw [core_interior (cl i)]; exact (h i).2.1
    have closedImage (i) : IsClosed ((f i).toEquiv '' P i) := (motionHomeo (f i)).isClosedMap _ (cl i)
    refine ⟨fun i => core (P i),f,reg,core_cover P cl rt ht,?_,?_,?_⟩
    · simp_rw [image_core]; exact core_cover _ closedImage rs hs
    · simpa only [core_interior,cl] using dt
    · intro i j hij
      rw [image_core,image_core,core_interior (closedImage i),core_interior (closedImage j)]
      exact ds hij
  · rintro ⟨P,f,h,ht,hs,dt,ds⟩
    exact ⟨P,f,fun i => (h i).1,ht,hs,dt,ds⟩

end PolygonDissection.InteriorScope
#print axioms PolygonDissection.InteriorScope.regularize_disconnected
