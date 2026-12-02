import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P24L3Data
import PolygonDissection.ExteriorHeavyParts.S1P24L3PivotN138Gf1793aa05ccfCut
import PolygonDissection.ExteriorHeavyParts.S1P24L3PivotN156Gdcf6b7315030Cut
import PolygonDissection.ExteriorHeavyParts.S1P24L3PivotN174Gade9afdf133bCut
import PolygonDissection.ExteriorHeavyParts.S1P24L3PivotN192Ge29becf2938c
import PolygonDissection.ExteriorHeavyParts.S1P24L3T178To214
import PolygonDissection.ExteriorHeavyParts.SelfS1P24L3G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior208 : List Block := [⟨10283,1,44158⟩,⟨16384,2,40960⟩]
private def next208 : List Block := [⟨644,1,4998⟩,⟨656,1,5016⟩,⟨704,1,5088⟩,⟨916,1,4638⟩,⟨964,1,4710⟩,⟨976,1,4728⟩]
theorem p208 : CoverBook.AtBlocks record.model prior208 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next208) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨644,1,4998⟩::prior208) (dest:=prior138) (by decide +kernel) p138),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior208) (dest:=prior148) (by decide +kernel) p148),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨704,1,5088⟩::prior208) (dest:=prior150) (by decide +kernel) p150),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨916,1,4638⟩::prior208) (dest:=prior153) (by decide +kernel) p153),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨964,1,4710⟩::prior208) (dest:=prior152) (by decide +kernel) p152),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨976,1,4728⟩::prior208) (dest:=prior155) (by decide +kernel) p155),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior209 : List Block := [⟨10283,1,44158⟩,⟨16644,2,41350⟩]
private def next209 : List Block := [⟨656,1,5016⟩,⟨5136,1,7704⟩]
theorem p209 : CoverBook.AtBlocks record.model prior209 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next209) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior209) (dest:=prior149) (by decide +kernel) p149),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior209) (dest:=prior189) (by decide +kernel) p189),(by simp)⟩)⟩)
def prior210 : List Block := [⟨10283,1,44158⟩,⟨16656,2,41368⟩]
private def next210 : List Block := [⟨644,1,4998⟩,⟨5124,1,7686⟩]
theorem p210 : CoverBook.AtBlocks record.model prior210 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next210) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨644,1,4998⟩::prior210) (dest:=prior140) (by decide +kernel) p140),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨5124,1,7686⟩::prior210) (dest:=prior185) (by decide +kernel) p185),(by simp)⟩)⟩)
def prior211 : List Block := [⟨10283,1,44158⟩,⟨16704,2,41440⟩]
private def next211 : List Block := [⟨644,1,4998⟩,⟨5124,1,7686⟩]
theorem p211 : CoverBook.AtBlocks record.model prior211 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next211) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨644,1,4998⟩::prior211) (dest:=prior139) (by decide +kernel) p139),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨5124,1,7686⟩::prior211) (dest:=prior184) (by decide +kernel) p184),(by simp)⟩)⟩)
def prior212 : List Block := [⟨10543,1,44536⟩,⟨16384,2,40960⟩]
private def next212 : List Block := [⟨656,1,5016⟩,⟨1168,1,5784⟩,⟨4624,1,6936⟩,⟨5136,1,7704⟩]
theorem p212 : CoverBook.AtBlocks record.model prior212 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next212) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior212) (dest:=prior151) (by decide +kernel) p151),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1168,1,5784⟩::prior212) (dest:=prior163) (by decide +kernel) p163),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act1 (prior:=⟨4624,1,6936⟩::prior212) (dest:=prior163) (by decide +kernel) p163),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior212) (dest:=prior190) (by decide +kernel) p190),(by simp)⟩)⟩)⟩)⟩)
def prior213 : List Block := [⟨10555,1,44518⟩,⟨16384,2,40960⟩]
theorem p213 : CoverBook.AtBlocks record.model prior213 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T178To214.t213.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T178To214.t213 (by exact fun _ h => h))
def prior214 : List Block := [⟨10557,1,44515⟩,⟨16384,2,40960⟩]
theorem p214 : CoverBook.AtBlocks record.model prior214 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T178To214.t214.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T178To214.t214 (by exact fun _ h => h))
def prior215 : List Block := [⟨2089,1,27773⟩]
private def next215 : List Block := [⟨272,2,408⟩,⟨320,2,480⟩,⟨8194,2,49155⟩,⟨8196,2,49158⟩,⟨8466,2,49563⟩,⟨8468,2,49566⟩,⟨8514,2,49635⟩,⟨8516,2,49638⟩,⟨16642,2,41347⟩,⟨16644,2,41350⟩,⟨24838,2,24965⟩]
theorem p215 : CoverBook.AtBlocks record.model prior215 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next215) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨272,2,408⟩::prior215) (dest:=prior193) (by decide +kernel) p193),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨320,2,480⟩::prior215) (dest:=prior193) (by decide +kernel) p193),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,49155⟩::prior215) (dest:=prior198) (by decide +kernel) p198),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨8196,2,49158⟩::prior215) (dest:=prior198) (by decide +kernel) p198),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8466,2,49563⟩::prior215) (dest:=prior199) (by decide +kernel) p199),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8468,2,49566⟩::prior215) (dest:=prior200) (by decide +kernel) p200),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨8514,2,49635⟩::prior215) (dest:=prior200) (by decide +kernel) p200),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨8516,2,49638⟩::prior215) (dest:=prior199) (by decide +kernel) p199),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16642,2,41347⟩::prior215) (dest:=prior201) (by decide +kernel) p201),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨16644,2,41350⟩::prior215) (dest:=prior201) (by decide +kernel) p201),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨24838,2,24965⟩::prior215) (dest:=prior202) (by decide +kernel) p202),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior216 : List Block := [⟨2361,1,28133⟩]
private def next216 : List Block := [⟨8194,2,49155⟩,⟨8196,2,49158⟩]
theorem p216 : CoverBook.AtBlocks record.model prior216 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next216) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,49155⟩::prior216) (dest:=prior203) (by decide +kernel) p203),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8196,2,49158⟩::prior216) (dest:=prior204) (by decide +kernel) p204),(by simp)⟩)⟩)
def prior217 : List Block := [⟨10283,1,44158⟩]
private def next217 : List Block := [⟨260,2,390⟩,⟨272,2,408⟩,⟨320,2,480⟩,⟨16384,2,40960⟩,⟨16644,2,41350⟩,⟨16656,2,41368⟩,⟨16704,2,41440⟩]
theorem p217 : CoverBook.AtBlocks record.model prior217 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next217) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨260,2,390⟩::prior217) (dest:=prior191) (by decide +kernel) p191),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨272,2,408⟩::prior217) (dest:=prior194) (by decide +kernel) p194),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨320,2,480⟩::prior217) (dest:=prior195) (by decide +kernel) p195),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16384,2,40960⟩::prior217) (dest:=prior208) (by decide +kernel) p208),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16644,2,41350⟩::prior217) (dest:=prior209) (by decide +kernel) p209),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16656,2,41368⟩::prior217) (dest:=prior210) (by decide +kernel) p210),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16704,2,41440⟩::prior217) (dest:=prior211) (by decide +kernel) p211),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior218 : List Block := [⟨10543,1,44536⟩]
private def next218 : List Block := [⟨16384,2,40960⟩]
theorem p218 : CoverBook.AtBlocks record.model prior218 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next218) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16384,2,40960⟩::prior218) (dest:=prior212) (by decide +kernel) p212),(by simp)⟩)
def prior219 : List Block := [⟨10555,1,44518⟩]
private def next219 : List Block := [⟨16384,2,40960⟩]
theorem p219 : CoverBook.AtBlocks record.model prior219 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next219) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16384,2,40960⟩::prior219) (dest:=prior213) (by decide +kernel) p213),(by simp)⟩)
def prior220 : List Block := [⟨10557,1,44515⟩]
private def next220 : List Block := [⟨16384,2,40960⟩]
theorem p220 : CoverBook.AtBlocks record.model prior220 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next220) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16384,2,40960⟩::prior220) (dest:=prior214) (by decide +kernel) p214),(by simp)⟩)
def prior221 : List Block := [⟨18731,1,52734⟩]
private def next221 : List Block := [⟨8196,2,49158⟩,⟨8208,2,49176⟩,⟨8256,2,49248⟩]
theorem p221 : CoverBook.AtBlocks record.model prior221 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next221) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨8196,2,49158⟩::prior221) (dest:=prior205) (by decide +kernel) p205),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8208,2,49176⟩::prior221) (dest:=prior206) (by decide +kernel) p206),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨8256,2,49248⟩::prior221) (dest:=prior207) (by decide +kernel) p207),(by simp)⟩)⟩)⟩)
def prior222 : List Block := [⟨26667,1,3198⟩]
private def next222 : List Block := [⟨260,2,390⟩,⟨272,2,408⟩,⟨320,2,480⟩]
theorem p222 : CoverBook.AtBlocks record.model prior222 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next222) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨260,2,390⟩::prior222) (dest:=prior192) (by decide +kernel) p192),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨272,2,408⟩::prior222) (dest:=prior196) (by decide +kernel) p196),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨320,2,480⟩::prior222) (dest:=prior197) (by decide +kernel) p197),(by simp)⟩)⟩)⟩)
def prior223 : List Block := [⟨26927,1,3576⟩]
private def next223 : List Block := []
theorem p223 : CoverBook.AtBlocks record.model prior223 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next223) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next223] at h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots.p223
