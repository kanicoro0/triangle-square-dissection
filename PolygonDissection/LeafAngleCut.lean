import PolygonDissection.LeafComponentBalance

/-! A cut crossed by a nonintegral corner must be crossed by another
nonintegral corner. Works with parallel edges and no tree enumeration. -/
namespace PolygonDissection.LeafAngleCut
open LeafComponentBalance
noncomputable section
open scoped BigOperators
variable {V E : Type*} [Fintype E] (u v : E → V) (w : E → ℝ)

private def flux (B : Finset V) (e : E) : ℝ := by
  classical
  exact (if u e ∈ B then w e else 0) - (if v e ∈ B then w e else 0)

private theorem sum_flux (B : Finset V) :
    (∑ e, flux u v w B e) = ∑ x ∈ B, demand u v w x := by
  classical
  unfold demand
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro e _
  rw [Finset.sum_sub_distrib]
  simp [flux, eq_comm]

def Crosses (B : Finset V) (e : E) : Prop := ¬ (u e ∈ B ↔ v e ∈ B)

theorem second_crossing (H : AddSubgroup ℝ) (hb : ∀ x, demand u v w x ∈ H)
    (B : Finset V) (e : E) (he : Crosses u v B e) (hn : w e ∉ H) :
    ∃ j ≠ e, Crosses u v B j ∧ w j ∉ H := by
  classical
  by_contra! nope
  have other (j : E) (hj : j ≠ e) : flux u v w B j ∈ H := by
    by_cases hu : u j ∈ B <;> by_cases hv : v j ∈ B
    · simpa [flux,hu,hv] using H.zero_mem
    · simpa [flux,hu,hv] using nope j hj (by simp [Crosses,hu,hv])
    · simpa [flux,hu,hv] using H.neg_mem (nope j hj (by simp [Crosses,hu,hv]))
    · simpa [flux,hu,hv] using H.zero_mem
  have rest : ∑ j ∈ Finset.univ.erase e, flux u v w B j ∈ H := H.sum_mem (fun j hj => other j (Finset.mem_erase.mp hj).1)
  have total : ∑ j, flux u v w B j ∈ H := by
    rw [sum_flux]; exact H.sum_mem (fun x _ => hb x)
  rw [← Finset.sum_erase_add _ _ (Finset.mem_univ e)] at total
  have single := H.sub_mem total rest
  rw [add_sub_cancel_left] at single
  by_cases hu : u e ∈ B <;> by_cases hv : v e ∈ B
  · exact he (by simp [hu,hv])
  · exact hn (by simpa [flux,hu,hv] using single)
  · exact hn (by simpa [flux,hu,hv] using H.neg_mem single)
  · exact he (by simp [hu,hv])

/-- After deleting a given exceptional edge, its endpoints are connected
using only other exceptional edges. Taking the reachable cut proves this
without choosing an orientation or a spanning tree. -/
theorem detour [Fintype V] (H : AddSubgroup ℝ) (hb : ∀ x, demand u v w x ∈ H)
    (e : E) (hn : w e ∉ H) :
    let D := {j : E // j ≠ e ∧ w j ∉ H}
    LeafVDComponent.Connected (fun j : D => u j) (fun j : D => v j) (u e) (v e) := by
  classical
  let D := {j : E // j ≠ e ∧ w j ∉ H}
  let reach := LeafVDComponent.Connected (fun j : D => u j) (fun j : D => v j) (u e)
  let B := Finset.univ.filter reach
  have mem (x : V) : x ∈ B ↔ reach x := by simp [B]
  change reach (v e)
  by_contra no
  have he : Crosses u v B e := fun h => no ((mem _).mp (h.mp ((mem _).mpr .refl)))
  obtain ⟨j,hj,hcross,hval⟩ := second_crossing u v w H hb B e he hn
  apply hcross
  rw [mem,mem]
  exact LeafVDComponent.edge_connected_iff (fun j : D => u j) (fun j : D => v j) (u e) ⟨j,hj,hval⟩

end
end PolygonDissection.LeafAngleCut

#print axioms PolygonDissection.LeafAngleCut.detour
