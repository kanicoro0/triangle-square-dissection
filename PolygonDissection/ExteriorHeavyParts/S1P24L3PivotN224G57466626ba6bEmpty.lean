import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P24L3Data
import PolygonDissection.ExteriorHeavyParts.S1P24L3PivotN208Gc19d3198650cCutEmpty
import PolygonDissection.ExteriorHeavyParts.SelfS1P24L3G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior224 : List Block := [⟨26939,1,3558⟩]
private def next224 : List Block := []
theorem p224 : CoverBook.AtBlocks record.model prior224 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next224) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next224] at h)
def prior225 : List Block := [⟨26941,1,3555⟩]
private def next225 : List Block := []
theorem p225 : CoverBook.AtBlocks record.model prior225 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next225) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next225] at h)
def prior226 : List Block := []
private def next226 : List Block := [⟨2089,1,27773⟩,⟨2361,1,28133⟩,⟨2409,1,28061⟩,⟨10283,1,44158⟩,⟨10285,1,44155⟩,⟨10543,1,44536⟩,⟨10555,1,44518⟩,⟨10557,1,44515⟩,⟨10603,1,44446⟩,⟨10605,1,44443⟩,⟨18731,1,52734⟩,⟨18733,1,52731⟩,⟨26667,1,3198⟩,⟨26669,1,3195⟩,⟨26927,1,3576⟩,⟨26939,1,3558⟩,⟨26941,1,3555⟩,⟨26987,1,3486⟩,⟨26989,1,3483⟩]
theorem p226 : CoverBook.AtBlocks record.model prior226 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next226) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2089,1,27773⟩::prior226) (dest:=prior215) (by decide +kernel) p215),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2361,1,28133⟩::prior226) (dest:=prior216) (by decide +kernel) p216),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨2409,1,28061⟩::prior226) (dest:=prior216) (by decide +kernel) p216),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10283,1,44158⟩::prior226) (dest:=prior217) (by decide +kernel) p217),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨10285,1,44155⟩::prior226) (dest:=prior217) (by decide +kernel) p217),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10543,1,44536⟩::prior226) (dest:=prior218) (by decide +kernel) p218),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10555,1,44518⟩::prior226) (dest:=prior219) (by decide +kernel) p219),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10557,1,44515⟩::prior226) (dest:=prior220) (by decide +kernel) p220),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨10603,1,44446⟩::prior226) (dest:=prior220) (by decide +kernel) p220),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨10605,1,44443⟩::prior226) (dest:=prior219) (by decide +kernel) p219),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18731,1,52734⟩::prior226) (dest:=prior221) (by decide +kernel) p221),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨18733,1,52731⟩::prior226) (dest:=prior221) (by decide +kernel) p221),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26667,1,3198⟩::prior226) (dest:=prior222) (by decide +kernel) p222),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨26669,1,3195⟩::prior226) (dest:=prior222) (by decide +kernel) p222),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26927,1,3576⟩::prior226) (dest:=prior223) (by decide +kernel) p223),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26939,1,3558⟩::prior226) (dest:=prior224) (by decide +kernel) p224),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26941,1,3555⟩::prior226) (dest:=prior225) (by decide +kernel) p225),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨26987,1,3486⟩::prior226) (dest:=prior225) (by decide +kernel) p225),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨26989,1,3483⟩::prior226) (dest:=prior224) (by decide +kernel) p224),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots.p226
