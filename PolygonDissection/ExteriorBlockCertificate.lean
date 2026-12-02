import PolygonDissection.ExteriorMappedPartition
import PolygonDissection.ExteriorRenamedCheck

namespace PolygonDissection.ExteriorPortWords.Search.Renamed
open SiteFixed

/-- Forward and inverse tables are checked on both finite vertex sets. -/
def inverseTest (s t : Nat) (v w : Sites) :=
  (List.range s).all (fun i => decide (site v i<t ∧ site w (site v i)=i)) &&
  (List.range t).all (fun j => decide (site w j<s ∧ site v (site w j)=j))

def siteEquiv {s t v w} (ok : inverseTest s t v w=true) : Fin s ≃ Fin t :=
  let f := fun i hi => of_decide_eq_true (List.all_eq_true.mp (Bool.and_eq_true_iff.mp ok).1 i (List.mem_range.mpr hi))
  let g := fun j hj => of_decide_eq_true (List.all_eq_true.mp (Bool.and_eq_true_iff.mp ok).2 j (List.mem_range.mpr hj))
  ⟨fun i => ⟨site v i,(f i i.isLt).1⟩,fun j => ⟨site w j,(g j j.isLt).1⟩,
   fun i => Fin.ext (f i i.isLt).2,fun j => Fin.ext (g j j.isLt).2⟩

def imageBlock (n : Model) (v : Sites) (b : Block) : Block :=
  let bits := (List.range v.size).foldl (fun mask i =>
    if b.bits.testBit i then mask ||| 2^(site v i) else mask) 0
  ⟨bits,b.limit,edgeCut n bits⟩

def blockRow (m n : Model) (d : Data) (b : Block) :=
  let c := imageBlock n d.sites b
  blockAt n c.bits==some c && decide (c.bits<2^n.vertices.size) &&
    (List.range m.vertices.size).all (fun i => b.bits.testBit i == c.bits.testBit (site d.sites i)) &&
    (List.range m.leaves.length).all (fun j => b.cut.testBit j == c.cut.testBit (d.leaves.data.leaf j)) &&
    decide (((touched m b).map (site d.sites)).Perm (touched n c))

private theorem checked_row {m n d b} (test : (groupedCatalog m).all (blockRow m n d)=true)
    (hb : blockAt m b.bits=some b) : blockRow m n d b=true := List.all_eq_true.mp test b (grouped_cover hb)

def blockMapOfRows {m n d w} (inv : inverseTest m.vertices.size n.vertices.size d.sites w=true)
    (perm : ((List.range m.leaves.length).map d.leaves.data.leaf).Perm (List.range n.leaves.length))
    (test : ∀ b, blockAt m b.bits=some b → blockRow m n d b=true) : BlockMap m n where
  sites := siteEquiv inv
  send := imageBlock n d.sites
  limit _ := rfl
  legal b hb := by
    have h := test b hb
    simp only [blockRow,Bool.and_eq_true,beq_iff_eq] at h
    exact h.1.1.1.1
  membership b hb j := by
    have h := test b hb
    simp only [blockRow,Bool.and_eq_true,decide_eq_true_eq] at h
    have bit (i : Fin m.vertices.size) := beq_iff_eq.mp (List.all_eq_true.mp h.1.1.2 i (List.mem_range.mpr i.isLt))
    constructor
    · intro yes
      have bound : j<n.vertices.size := by
        by_contra! bad
        exact (Nat.not_le_of_gt h.1.1.1.2) ((Nat.pow_le_pow_right (by decide) bad).trans (Nat.testBit_implies_ge yes))
      let k := (siteEquiv inv).symm ⟨j,bound⟩
      have eq : site d.sites k=j := congrArg Fin.val ((siteEquiv inv).apply_symm_apply ⟨j,bound⟩)
      exact ⟨k,eq,(bit k).trans (eq.symm ▸ yes)⟩
    · rintro ⟨k,eq,yes⟩
      change site d.sites k=j at eq
      exact eq ▸ (bit k).symm.trans yes
  parity b c hb hc even := by
    have rb := test b hb
    have rc := test c hc
    simp only [blockRow,Bool.and_eq_true] at rb rc
    unfold evenBits at even ⊢
    have eq := perm.countP_eq (fun i => ((imageBlock n d.sites b).cut &&& (imageBlock n d.sites c).cut).testBit i)
    rw [←eq,List.countP_map]
    convert even using 3
    apply List.Perm.countP_congr (List.Perm.refl _)
    intro i hi
    simp only [Function.comp_apply,Nat.testBit_and,
      beq_iff_eq.mp (List.all_eq_true.mp rb.1.2 i hi),beq_iff_eq.mp (List.all_eq_true.mp rc.1.2 i hi)]

def blockMap {m n d w} (inv : inverseTest m.vertices.size n.vertices.size d.sites w=true)
    (perm : ((List.range m.leaves.length).map d.leaves.data.leaf).Perm (List.range n.leaves.length))
    (test : (groupedCatalog m).all (blockRow m n d)=true) : BlockMap m n :=
  blockMapOfRows inv perm (fun _ h => checked_row test h)

end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.blockMap
