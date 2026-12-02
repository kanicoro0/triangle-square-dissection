import PolygonDissection.ExteriorImageMask
import PolygonDissection.ExteriorAdmittedBlock
import PolygonDissection.ExteriorBlockTransport

namespace PolygonDissection.ExteriorPortWords.Search.Renamed
open private maskedSum from PolygonDissection.ExteriorComponentBlock
open private nonzero_hit from PolygonDissection.ExteriorWitnessOrder
open SiteFixed MatchedParity

private theorem tab (m : Model) :
    (List.range m.leaves.length).map (fun i => m.leaves[i]!)=m.leaves := by
  apply List.ext_getElem
  · simp
  · intro i _ hi; simp [hi,getElem!_pos]

/-- A graph isomorphism preserving charge, degree and unordered incidence
transports the complete block test for every admitted source block. -/
theorem row_of_graph {m n : Model} {d : Data} {w : Sites} {b : Block}
    (size : d.sites.size=m.vertices.size)
    (endsOK : (ends m).all (fun i => decide (i<d.sites.size))=true)
    (inv : inverseTest m.vertices.size n.vertices.size d.sites w=true)
    (graph : graphTest m n d=true)
    (leaf : ((List.range m.leaves.length).map d.leaves.data.leaf).Perm (List.range n.leaves.length))
    (ok : blockAt m b.bits=some b) : blockRow m n d b=true := by
  let c := imageBlock n d.sites b
  obtain ⟨nz,bound,balance,⟨rank,lim,euler⟩,even,cut⟩ := read_block ok
  obtain ⟨small,bit⟩ := image_bits inv size b
  have edge (i) (hi : i < m.leaves.length) := image_edges graph bit hi
  simp only [graphTest,Bool.and_eq_true,decide_eq_true_eq] at graph
  obtain ⟨⟨⟨vertices,labels⟩,endPerm⟩,_⟩ := graph
  have label i hi := of_decide_eq_true (List.all_eq_true.mp labels i hi)
  have sums (f g : Nat → Int) (legal : ∀ i∈List.range m.vertices.size, f i=g (site d.sites i)) :
      maskedSum g c.bits (List.range n.vertices.size)=maskedSum f b.bits (List.range m.vertices.size) := by
    unfold maskedSum
    rw [←(vertices.map (fun i => if c.bits.testBit i then g i else 0)).sum_eq,List.map_map]
    congr 1
    apply List.map_congr_left
    intro i hi
    simp only [Function.comp_apply,c,bit _ (List.mem_range.mp hi),legal _ hi]
  have insideCount : internalEven n c.bits=internalEven m b.bits := by
    unfold internalEven
    change (n.leaves.countP (inside c.bits)%2 == 0) = (m.leaves.countP (inside b.bits)%2 == 0)
    conv_lhs => rw [←tab n]
    conv_rhs => rw [←tab m]
    simp only [List.countP_map,Function.comp_def]
    rw [←leaf.countP_eq, List.countP_map]
    congr 2
    exact List.Perm.countP_congr (List.Perm.refl _) (fun i hi => (edge i (List.mem_range.mp hi)).1)
  have target := blockAt_of_component n c.bits rank (by
    obtain ⟨i,yes⟩ := nonzero_hit nz
    have h := (bit i (bound i yes)).trans yes
    intro no; change c.bits.testBit _=true at h; simp [no] at h)
    (by intro i hi; by_contra! ge; exact Nat.not_le_of_gt small
          ((Nat.pow_le_pow_right (by decide) ge).trans (Nat.testBit_implies_ge hi)))
    ((sums _ _ (fun i hi => (label i hi).1)).trans balance)
    ((sums _ _ (fun i hi => by rw [(label i hi).2])).trans euler) (insideCount.trans even)
  simp only [blockRow,Bool.and_eq_true,decide_eq_true_eq,beq_iff_eq]
  refine ⟨⟨⟨⟨?_,small⟩,List.all_eq_true.mpr ?_⟩,List.all_eq_true.mpr ?_⟩,?_⟩
  · rw [←lim] at target; exact target
  · intro i hi; exact beq_iff_eq.mpr (bit _ (List.mem_range.mp hi)).symm
  · intro i hi
    have hj := List.mem_range.mp (leaf.mem_iff.mp (List.mem_map_of_mem (f:=d.leaves.data.leaf) hi))
    apply beq_iff_eq.mpr
    change b.cut.testBit i=(edgeCut n c.bits).testBit _
    rw [cut,cut_bit _ _ _ (List.mem_range.mp hi),cut_bit _ _ _ hj]
    exact (edge i (List.mem_range.mp hi)).2.symm
  · have filtered := endPerm.filter (c.bits.testBit ·)
    rw [List.filter_map] at filtered
    have equal : (ends m).filter (c.bits.testBit ∘ site d.sites)=(ends m).filter b.bits.testBit := by
      apply List.filter_congr
      intro i hi; exact bit i (size ▸ of_decide_eq_true (List.all_eq_true.mp endsOK i hi))
    rwa [equal] at filtered

theorem checked_graph {m n : Model} {d : Data} {w : Sites}
    (size : d.sites.size=m.vertices.size) (endsOK : (ends m).all (fun i => decide (i<d.sites.size))=true)
    (inv : inverseTest m.vertices.size n.vertices.size d.sites w=true)
    (graph : graphTest m n d=true) (geom : localGeometry m n d=true) (rules : banRows m n d=true)
    {b} (hb : b∈bansFor m) (reject : ∀ c∈bansFor n, ¬Candidate n c) : ¬Candidate m b := by
  have perm := geom
  simp only [localGeometry,Bool.and_eq_true,decide_eq_true_eq] at perm
  exact checked_of_block_rows size endsOK inv (fun _ h => row_of_graph size endsOK inv graph perm.1.1.1 h) geom rules hb reject

end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.checked_graph
