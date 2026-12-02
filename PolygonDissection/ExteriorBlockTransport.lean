import PolygonDissection.ExteriorBlockCertificate

namespace PolygonDissection.ExteriorPortWords.Search.Renamed
open SiteFixed
open private consistent aligned aligned_unordered order_character from PolygonDissection.ExteriorFixedLinks
open private at_pick from PolygonDissection.ExteriorRenamedCheck

/-- Block-local verification suffices for all covers and every ban. The
target chooses its own least-site ordering after mapping the partition. -/
theorem checked_of_block_rows {m n : Model} {d : Data} {w : Sites}
    (size : d.sites.size=m.vertices.size)
    (endsOK : (ends m).all (fun i => decide (i<d.sites.size))=true)
    (inv : inverseTest m.vertices.size n.vertices.size d.sites w=true)
    (rows : ∀ b, blockAt m b.bits=some b → blockRow m n d b=true)
    (geom : localGeometry m n d=true) (rules : banRows m n d=true)
    {b} (hb : b∈bansFor m) (reject : ∀ c∈bansFor n, ¬Candidate n c) : ¬Candidate m b := by
  apply checked_of_covers geom rules _ hb reject
  simp only [localGeometry,Bool.and_eq_true,decide_eq_true_eq] at geom
  let A := blockMapOfRows inv geom.1.1.1 rows
  intro bs co
  obtain ⟨cs,perm,target⟩ := A.cover co
  obtain ⟨xs,base,F,_⟩ := actual_partition co
  have admitted (a) (ha : a∈bs) := F.admitted a (base.mem_iff.mp ha)
  have test (a) (ha : a∈bs) := rows a (admitted a ha)
  refine ⟨cs,target,Bool.and_eq_true_iff.mpr ⟨endsOK,List.all_eq_true.mpr ?_⟩,?_⟩
  · intro c hc
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp (perm.mem_iff.mp hc)
    have h := test a ha
    simp only [blockRow,Bool.and_eq_true] at h
    exact List.any_eq_true.mpr ⟨a,ha,Bool.and_eq_true_iff.mpr ⟨decide_eq_true (Nat.le_refl _),h.2⟩⟩
  · intro p hp legal q ord
    have facts := at_pick geom.2 p hp
    simp only [Bool.and_eq_true,decide_eq_true_eq] at facts
    have member : q∈[d.leaves.data.move p,(d.leaves.data.move p).swap] := by simpa using ord
    obtain ⟨bounds,linksEq⟩ := Bool.and_eq_true_iff.mp (List.all_eq_true.mp facts.2 q member)
    obtain ⟨_,law⟩ := (order_character ..).mp legal
    apply (order_character ..).mpr
    refine ⟨by simp [orderOK,Id.run],?_⟩
    intro edge he
    obtain ⟨⟨i,j⟩,src,rfl⟩ := List.mem_map.mp ((of_decide_eq_true linksEq).mem_iff.mpr he)
    rw [aligned_unordered]
    have old := law (unordered (i,j)) (List.mem_map_of_mem src)
    rw [aligned_unordered] at old
    obtain ⟨hi,hj⟩ := of_decide_eq_true (List.all_eq_true.mp bounds _ src)
    have im (k : Nat) (hk : k<d.sites.size) : site w (site d.sites k)=k :=
      (of_decide_eq_true (List.all_eq_true.mp (Bool.and_eq_true_iff.mp inv).1 k (List.mem_range.mpr (size ▸ hk)))).2
    have eq : site d.sites i=site d.sites j ↔ i=j := ⟨fun h => (im i hi).symm.trans ((congrArg (site w) h).trans (im j hj)),congrArg _⟩
    apply List.all_eq_true.mpr
    intro c hc
    obtain ⟨a,ha,rfl⟩ := List.mem_map.mp (perm.mem_iff.mp hc)
    have h := test a ha
    simp only [blockRow,Bool.and_eq_true] at h
    have bit (k : Nat) (hk : k<d.sites.size) := beq_iff_eq.mp (List.all_eq_true.mp h.1.1.2 k (List.mem_range.mpr (size ▸ hk)))
    have f := List.all_eq_true.mp old a ha
    change consistent (imageBlock n d.sites a) (site d.sites i) (site d.sites j)=true
    change consistent a i j=true at f
    unfold consistent at *
    simp only [←bit i hi,←bit j hj,bne_iff_ne,Bool.and_eq_true,Bool.or_eq_true,ne_eq,eq] at f ⊢
    exact f

theorem checked_blocks {m n : Model} {d : Data} {w : Sites}
    (size : d.sites.size=m.vertices.size)
    (endsOK : (ends m).all (fun i => decide (i<d.sites.size))=true)
    (inv : inverseTest m.vertices.size n.vertices.size d.sites w=true)
    (rows : (groupedCatalog m).all (blockRow m n d)=true)
    (geom : localGeometry m n d=true) (rules : banRows m n d=true)
    {b} (hb : b∈bansFor m) (reject : ∀ c∈bansFor n, ¬Candidate n c) : ¬Candidate m b :=
  checked_of_block_rows size endsOK inv (fun a h => List.all_eq_true.mp rows a (grouped_cover h)) geom rules hb reject

end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.checked_blocks
