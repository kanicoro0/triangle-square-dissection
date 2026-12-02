import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L22Data
import PolygonDissection.ExteriorHeavyParts.S2P0L22GroupedN32G54ccfa872435CutLocalThin
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L22G1x2x4x8
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior96 : List Block := [⟨254293,1,255⟩]
private def next96 : List Block := [⟨5122,1,3843⟩,⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨7178,1,2319⟩,⟨7202,1,2355⟩,⟨7208,1,2364⟩]
theorem p96 : CoverBook.AtBlocks record.model prior96 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next96) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5122,1,3843⟩::prior96) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act8 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨5128,1,3852⟩::prior96) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act4 (prior:=⟨5152,1,3888⟩::prior96) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨7178,1,2319⟩::prior96) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act8 (prior:=⟨7202,1,2355⟩::prior96) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act4 (prior:=⟨7208,1,2364⟩::prior96) (dest:=prior51) (by decide +kernel) p51),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior97 : List Block := [⟨256085,1,13887⟩]
private def next97 : List Block := [⟨642,1,2499⟩,⟨648,1,2508⟩,⟨672,1,2544⟩,⟨906,1,14607⟩,⟨930,1,14643⟩,⟨936,1,14652⟩]
theorem p97 : CoverBook.AtBlocks record.model prior97 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next97) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨642,1,2499⟩::prior97) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act8 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨648,1,2508⟩::prior97) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act4 (prior:=⟨672,1,2544⟩::prior97) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨906,1,14607⟩::prior97) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act8 (prior:=⟨930,1,14643⟩::prior97) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act4 (prior:=⟨936,1,14652⟩::prior97) (dest:=prior43) (by decide +kernel) p43),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.Grouped.p97
