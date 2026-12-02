import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P24L3Data
import PolygonDissection.ExteriorHeavyParts.S1P24L3PivotN122G7fb40baaeb75Cut
import PolygonDissection.ExteriorHeavyParts.S1P24L3PivotN138Gf1793aa05ccfCut
import PolygonDissection.ExteriorHeavyParts.S1P24L3PivotN156Gdcf6b7315030Cut
import PolygonDissection.ExteriorHeavyParts.S1P24L3PivotN174Gade9afdf133bCut
import PolygonDissection.ExteriorHeavyParts.S1P24L3PivotN71Ge53a18dec970Cut
import PolygonDissection.ExteriorHeavyParts.SelfS1P24L3G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior192 : List Block := [⟨258,2,387⟩,⟨26669,1,3195⟩]
private def next192 : List Block := [⟨656,1,5016⟩,⟨5136,1,7704⟩]
theorem p192 : CoverBook.AtBlocks record.model prior192 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next192) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior192) (dest:=prior113) (by decide +kernel) p113),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior192) (dest:=prior115) (by decide +kernel) p115),(by simp)⟩)⟩)
def prior193 : List Block := [⟨272,2,408⟩,⟨2089,1,27773⟩]
private def next193 : List Block := [⟨704,1,5088⟩,⟨5184,1,7776⟩,⟨8898,1,54243⟩,⟨8900,1,54246⟩,⟨13378,1,56931⟩,⟨13380,1,56934⟩]
theorem p193 : CoverBook.AtBlocks record.model prior193 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next193) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior193) (dest:=prior122) (by decide +kernel) p122),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,7776⟩::prior193) (dest:=prior123) (by decide +kernel) p123),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8898,1,54243⟩::prior193) (dest:=prior124) (by decide +kernel) p124),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8900,1,54246⟩::prior193) (dest:=prior125) (by decide +kernel) p125),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13378,1,56931⟩::prior193) (dest:=prior126) (by decide +kernel) p126),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13380,1,56934⟩::prior193) (dest:=prior127) (by decide +kernel) p127),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior194 : List Block := [⟨272,2,408⟩,⟨10283,1,44158⟩]
private def next194 : List Block := [⟨644,1,4998⟩,⟨5124,1,7686⟩,⟨17028,1,45958⟩,⟨21508,1,48646⟩]
theorem p194 : CoverBook.AtBlocks record.model prior194 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next194) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨644,1,4998⟩::prior194) (dest:=prior120) (by decide +kernel) p120),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5124,1,7686⟩::prior194) (dest:=prior130) (by decide +kernel) p130),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17028,1,45958⟩::prior194) (dest:=prior132) (by decide +kernel) p132),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21508,1,48646⟩::prior194) (dest:=prior133) (by decide +kernel) p133),(by simp)⟩)⟩)⟩)⟩)
def prior195 : List Block := [⟨272,2,408⟩,⟨10285,1,44155⟩]
private def next195 : List Block := [⟨642,1,4995⟩,⟨5122,1,7683⟩,⟨17026,1,45955⟩,⟨21506,1,48643⟩]
theorem p195 : CoverBook.AtBlocks record.model prior195 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next195) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,4995⟩::prior195) (dest:=prior118) (by decide +kernel) p118),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,7683⟩::prior195) (dest:=prior128) (by decide +kernel) p128),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17026,1,45955⟩::prior195) (dest:=prior134) (by decide +kernel) p134),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21506,1,48643⟩::prior195) (dest:=prior135) (by decide +kernel) p135),(by simp)⟩)⟩)⟩)⟩)
def prior196 : List Block := [⟨272,2,408⟩,⟨26667,1,3198⟩]
private def next196 : List Block := [⟨644,1,4998⟩,⟨5124,1,7686⟩]
theorem p196 : CoverBook.AtBlocks record.model prior196 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next196) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨644,1,4998⟩::prior196) (dest:=prior121) (by decide +kernel) p121),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5124,1,7686⟩::prior196) (dest:=prior131) (by decide +kernel) p131),(by simp)⟩)⟩)
def prior197 : List Block := [⟨272,2,408⟩,⟨26669,1,3195⟩]
private def next197 : List Block := [⟨642,1,4995⟩,⟨5122,1,7683⟩]
theorem p197 : CoverBook.AtBlocks record.model prior197 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next197) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,4995⟩::prior197) (dest:=prior119) (by decide +kernel) p119),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,7683⟩::prior197) (dest:=prior129) (by decide +kernel) p129),(by simp)⟩)⟩)
def prior198 : List Block := [⟨2089,1,27773⟩,⟨8194,2,49155⟩]
private def next198 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩,⟨976,1,4728⟩,⟨17028,1,45958⟩,⟨17300,1,45598⟩,⟨17348,1,45670⟩]
theorem p198 : CoverBook.AtBlocks record.model prior198 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next198) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior198) (dest:=prior143) (by decide +kernel) p143),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨704,1,5088⟩::prior198) (dest:=prior144) (by decide +kernel) p144),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨976,1,4728⟩::prior198) (dest:=prior154) (by decide +kernel) p154),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17028,1,45958⟩::prior198) (dest:=prior166) (by decide +kernel) p166),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17300,1,45598⟩::prior198) (dest:=prior167) (by decide +kernel) p167),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17348,1,45670⟩::prior198) (dest:=prior168) (by decide +kernel) p168),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior199 : List Block := [⟨2089,1,27773⟩,⟨8466,2,49563⟩]
private def next199 : List Block := [⟨1156,1,5766⟩,⟨4612,1,6918⟩,⟨17028,1,45958⟩,⟨21508,1,48646⟩]
theorem p199 : CoverBook.AtBlocks record.model prior199 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next199) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨1156,1,5766⟩::prior199) (dest:=prior157) (by decide +kernel) p157),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P24L3G1x2.act1 SelfS1P24L3G1x2.act2) (prior:=⟨4612,1,6918⟩::prior199) (dest:=prior157) (by decide +kernel) p157),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17028,1,45958⟩::prior199) (dest:=prior169) (by decide +kernel) p169),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21508,1,48646⟩::prior199) (dest:=prior170) (by decide +kernel) p170),(by simp)⟩)⟩)⟩)⟩)
def prior200 : List Block := [⟨2089,1,27773⟩,⟨8468,2,49566⟩]
private def next200 : List Block := [⟨1154,1,5763⟩,⟨4610,1,6915⟩,⟨17026,1,45955⟩,⟨21506,1,48643⟩]
theorem p200 : CoverBook.AtBlocks record.model prior200 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next200) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,5763⟩::prior200) (dest:=prior156) (by decide +kernel) p156),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act1 (prior:=⟨4610,1,6915⟩::prior200) (dest:=prior156) (by decide +kernel) p156),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17026,1,45955⟩::prior200) (dest:=prior171) (by decide +kernel) p171),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21506,1,48643⟩::prior200) (dest:=prior172) (by decide +kernel) p172),(by simp)⟩)⟩)⟩)⟩)
def prior201 : List Block := [⟨2089,1,27773⟩,⟨16642,2,41347⟩]
private def next201 : List Block := [⟨656,1,5016⟩,⟨5136,1,7704⟩,⟨8852,1,54174⟩,⟨9424,1,55032⟩,⟨12880,1,56184⟩,⟨13332,1,56862⟩]
theorem p201 : CoverBook.AtBlocks record.model prior201 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next201) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior201) (dest:=prior145) (by decide +kernel) p145),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior201) (dest:=prior164) (by decide +kernel) p164),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8852,1,54174⟩::prior201) (dest:=prior173) (by decide +kernel) p173),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9424,1,55032⟩::prior201) (dest:=prior174) (by decide +kernel) p174),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act1 (prior:=⟨12880,1,56184⟩::prior201) (dest:=prior174) (by decide +kernel) p174),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13332,1,56862⟩::prior201) (dest:=prior175) (by decide +kernel) p175),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior202 : List Block := [⟨2089,1,27773⟩,⟨24838,2,24965⟩]
private def next202 : List Block := [⟨656,1,5016⟩,⟨5136,1,7704⟩]
theorem p202 : CoverBook.AtBlocks record.model prior202 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next202) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior202) (dest:=prior146) (by decide +kernel) p146),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior202) (dest:=prior165) (by decide +kernel) p165),(by simp)⟩)⟩)
def prior203 : List Block := [⟨2361,1,28133⟩,⟨8194,2,49155⟩]
private def next203 : List Block := [⟨17028,1,45958⟩,⟨17540,1,46726⟩,⟨20996,1,47878⟩,⟨21508,1,48646⟩]
theorem p203 : CoverBook.AtBlocks record.model prior203 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next203) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17028,1,45958⟩::prior203) (dest:=prior176) (by decide +kernel) p176),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17540,1,46726⟩::prior203) (dest:=prior177) (by decide +kernel) p177),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act1 (prior:=⟨20996,1,47878⟩::prior203) (dest:=prior177) (by decide +kernel) p177),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21508,1,48646⟩::prior203) (dest:=prior178) (by decide +kernel) p178),(by simp)⟩)⟩)⟩)⟩)
def prior204 : List Block := [⟨2361,1,28133⟩,⟨8196,2,49158⟩]
private def next204 : List Block := [⟨17026,1,45955⟩,⟨17538,1,46723⟩,⟨20994,1,47875⟩,⟨21506,1,48643⟩]
theorem p204 : CoverBook.AtBlocks record.model prior204 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next204) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17026,1,45955⟩::prior204) (dest:=prior179) (by decide +kernel) p179),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17538,1,46723⟩::prior204) (dest:=prior180) (by decide +kernel) p180),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act1 (prior:=⟨20994,1,47875⟩::prior204) (dest:=prior180) (by decide +kernel) p180),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21506,1,48643⟩::prior204) (dest:=prior181) (by decide +kernel) p181),(by simp)⟩)⟩)⟩)⟩)
def prior205 : List Block := [⟨8194,2,49155⟩,⟨18733,1,52731⟩]
private def next205 : List Block := [⟨656,1,5016⟩,⟨1168,1,5784⟩,⟨4624,1,6936⟩,⟨5136,1,7704⟩]
theorem p205 : CoverBook.AtBlocks record.model prior205 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next205) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior205) (dest:=prior147) (by decide +kernel) p147),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1168,1,5784⟩::prior205) (dest:=prior162) (by decide +kernel) p162),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act1 (prior:=⟨4624,1,6936⟩::prior205) (dest:=prior162) (by decide +kernel) p162),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior205) (dest:=prior188) (by decide +kernel) p188),(by simp)⟩)⟩)⟩)⟩)
def prior206 : List Block := [⟨8208,2,49176⟩,⟨18731,1,52734⟩]
private def next206 : List Block := [⟨644,1,4998⟩,⟨1156,1,5766⟩,⟨4612,1,6918⟩,⟨5124,1,7686⟩]
theorem p206 : CoverBook.AtBlocks record.model prior206 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next206) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨644,1,4998⟩::prior206) (dest:=prior137) (by decide +kernel) p137),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨1156,1,5766⟩::prior206) (dest:=prior159) (by decide +kernel) p159),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P24L3G1x2.act1 SelfS1P24L3G1x2.act2) (prior:=⟨4612,1,6918⟩::prior206) (dest:=prior159) (by decide +kernel) p159),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨5124,1,7686⟩::prior206) (dest:=prior183) (by decide +kernel) p183),(by simp)⟩)⟩)⟩)⟩)
def prior207 : List Block := [⟨8208,2,49176⟩,⟨18733,1,52731⟩]
private def next207 : List Block := [⟨642,1,4995⟩,⟨1154,1,5763⟩,⟨4610,1,6915⟩,⟨5122,1,7683⟩]
theorem p207 : CoverBook.AtBlocks record.model prior207 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next207) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,4995⟩::prior207) (dest:=prior136) (by decide +kernel) p136),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,5763⟩::prior207) (dest:=prior158) (by decide +kernel) p158),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act1 (prior:=⟨4610,1,6915⟩::prior207) (dest:=prior158) (by decide +kernel) p158),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,7683⟩::prior207) (dest:=prior182) (by decide +kernel) p182),(by simp)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots.p207
