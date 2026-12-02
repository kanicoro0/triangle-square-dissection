import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P6L2Data
import PolygonDissection.ExteriorHeavyParts.S1P6L2GroupedN32G54ccfa872435Cut
import PolygonDissection.ExteriorHeavyParts.SelfS1P6L2G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L2.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior64 : List Block := [⟨16648,2,41164⟩]
private def next64 : List Block := [⟨4117,1,3135⟩,⟨4631,1,28092⟩,⟨4693,1,52671⟩]
theorem p64 : CoverBook.AtBlocks record.model prior64 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next64) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior64) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act1 (prior:=⟨4631,1,28092⟩::prior64) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act1 (prior:=⟨4693,1,52671⟩::prior64) (dest:=prior57) (by decide +kernel) p57),(by simp)⟩)⟩)⟩)
def prior65 : List Block := [⟨17162,2,49487⟩]
private def next65 : List Block := [⟨4117,1,3135⟩]
theorem p65 : CoverBook.AtBlocks record.model prior65 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next65) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior65) (dest:=prior52) (by decide +kernel) p52),(by simp)⟩)
def prior66 : List Block := [⟨17218,2,323⟩]
private def next66 : List Block := [⟨4117,1,3135⟩]
theorem p66 : CoverBook.AtBlocks record.model prior66 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next66) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior66) (dest:=prior53) (by decide +kernel) p53),(by simp)⟩)
def prior67 : List Block := [⟨17224,2,24908⟩]
private def next67 : List Block := [⟨4117,1,3135⟩]
theorem p67 : CoverBook.AtBlocks record.model prior67 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next67) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior67) (dest:=prior54) (by decide +kernel) p54),(by simp)⟩)
def prior68 : List Block := []
private def next68 : List Block := [⟨258,2,24771⟩,⟨264,2,204⟩,⟨288,2,240⟩,⟨320,2,49344⟩,⟨514,2,24963⟩,⟨520,2,396⟩,⟨544,2,432⟩,⟨576,2,49536⟩,⟨834,2,41283⟩,⟨16384,2,40960⟩,⟨16648,2,41164⟩,⟨16672,2,41200⟩,⟨16904,2,41356⟩,⟨16928,2,41392⟩,⟨17162,2,49487⟩,⟨17186,2,49523⟩,⟨17218,2,323⟩,⟨17224,2,24908⟩,⟨17248,2,24944⟩]
theorem p68 : CoverBook.AtBlocks record.model prior68 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next68) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,24771⟩::prior68) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨264,2,204⟩::prior68) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨288,2,240⟩::prior68) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨320,2,49344⟩::prior68) (dest:=prior61) (by decide +kernel) p61),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act1 (prior:=⟨514,2,24963⟩::prior68) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act1 (prior:=⟨520,2,396⟩::prior68) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P6L2G1x2.act1 SelfS1P6L2G1x2.act2) (prior:=⟨544,2,432⟩::prior68) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act1 (prior:=⟨576,2,49536⟩::prior68) (dest:=prior61) (by decide +kernel) p61),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨834,2,41283⟩::prior68) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16384,2,40960⟩::prior68) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16648,2,41164⟩::prior68) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨16672,2,41200⟩::prior68) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act1 (prior:=⟨16904,2,41356⟩::prior68) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P6L2G1x2.act1 SelfS1P6L2G1x2.act2) (prior:=⟨16928,2,41392⟩::prior68) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17162,2,49487⟩::prior68) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨17186,2,49523⟩::prior68) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17218,2,323⟩::prior68) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17224,2,24908⟩::prior68) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨17248,2,24944⟩::prior68) (dest:=prior67) (by decide +kernel) p67),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L2.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L2.Grouped.p68
