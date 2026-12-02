import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN32G54ccfa872435Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L38ZEGT198To236
import PolygonDissection.ExteriorHeavyParts.S2P1L38ZEGT237To269
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L38G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior224 : List Block := [⟨1160,1,2892⟩,⟨40992,2,217136⟩,⟨84247,1,112380⟩]
private def next224 : List Block := [⟨135744,1,191872⟩]
theorem p224 : CoverBook.AtBlocks record.model prior224 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next224) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨135744,1,191872⟩::prior224) (dest:=prior36) (by decide +kernel) p36),(by simp)⟩)
def prior225 : List Block := [⟨1160,1,2892⟩,⟨57365,1,217151⟩,⟨67874,2,112371⟩]
theorem p225 : CoverBook.AtBlocks record.model prior225 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT198To236.t225.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT198To236.t225 (by exact fun _ h => h))
def prior226 : List Block := [⟨1160,1,2892⟩,⟨57365,1,217151⟩,⟨198978,2,218819⟩]
theorem p226 : CoverBook.AtBlocks record.model prior226 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT198To236.t226.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT198To236.t226 (by exact fun _ h => h))
def prior227 : List Block := [⟨1160,1,2892⟩,⟨65536,2,98304⟩,⟨190807,1,100092⟩]
theorem p227 : CoverBook.AtBlocks record.model prior227 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT198To236.t227.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT198To236.t227 (by exact fun _ h => h))
def prior228 : List Block := [⟨1160,1,2892⟩,⟨84247,1,112380⟩,⟨172096,2,110592⟩]
private def next228 : List Block := [⟨4640,1,3504⟩]
theorem p228 : CoverBook.AtBlocks record.model prior228 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next228) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior228) (dest:=prior26) (by decide +kernel) p26),(by simp)⟩)
def prior229 : List Block := [⟨1160,1,2892⟩,⟨84309,1,124671⟩,⟨172034,2,122883⟩]
theorem p229 : CoverBook.AtBlocks record.model prior229 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT198To236.t229.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT198To236.t229 (by exact fun _ h => h))
def prior230 : List Block := [⟨1160,1,2892⟩,⟨92503,1,186108⟩,⟨163840,2,184320⟩]
private def next230 : List Block := [⟨4640,1,3504⟩]
theorem p230 : CoverBook.AtBlocks record.model prior230 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next230) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior230) (dest:=prior27) (by decide +kernel) p27),(by simp)⟩)
def prior231 : List Block := [⟨1216,1,27456⟩,⟨8200,2,196620⟩,⟨18741,1,1743⟩]
theorem p231 : CoverBook.AtBlocks record.model prior231 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT198To236.t231.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT198To236.t231 (by exact fun _ h => h))
def prior232 : List Block := [⟨1216,1,27456⟩,⟨18717,1,1779⟩,⟨106498,2,188419⟩]
theorem p232 : CoverBook.AtBlocks record.model prior232 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT198To236.t232.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT198To236.t232 (by exact fun _ h => h))
def prior233 : List Block := [⟨1216,1,27456⟩,⟨18717,1,1779⟩,⟨237570,2,24579⟩]
theorem p233 : CoverBook.AtBlocks record.model prior233 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT198To236.t233.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT198To236.t233 (by exact fun _ h => h))
def prior234 : List Block := [⟨1216,1,27456⟩,⟨24597,1,196671⟩,⟨33032,2,20684⟩]
theorem p234 : CoverBook.AtBlocks record.model prior234 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT198To236.t234.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT198To236.t234 (by exact fun _ h => h))
def prior235 : List Block := [⟨1216,1,27456⟩,⟨49429,1,20735⟩,⟨65536,2,98304⟩]
theorem p235 : CoverBook.AtBlocks record.model prior235 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT198To236.t235.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT198To236.t235 (by exact fun _ h => h))
def prior236 : List Block := [⟨1216,1,27456⟩,⟨65794,2,110787⟩,⟨182293,1,185919⟩]
theorem p236 : CoverBook.AtBlocks record.model prior236 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT198To236.t236.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT198To236.t236 (by exact fun _ h => h))
def prior237 : List Block := [⟨1216,1,27456⟩,⟨84253,1,100083⟩,⟨172034,2,122883⟩]
theorem p237 : CoverBook.AtBlocks record.model prior237 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t237.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t237 (by exact fun _ h => h))
def prior238 : List Block := [⟨1474,1,23427⟩,⟨24597,1,196671⟩,⟨32768,2,20480⟩]
theorem p238 : CoverBook.AtBlocks record.model prior238 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t238.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t238 (by exact fun _ h => h))
def prior239 : List Block := [⟨1802,1,12879⟩,⟨8224,2,196656⟩,⟨51221,1,22079⟩]
theorem p239 : CoverBook.AtBlocks record.model prior239 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t239.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t239 (by exact fun _ h => h))
def prior240 : List Block := [⟨1802,1,12879⟩,⟨51221,1,22079⟩,⟨65536,2,98304⟩]
theorem p240 : CoverBook.AtBlocks record.model prior240 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t240.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t240 (by exact fun _ h => h))
def prior241 : List Block := [⟨1864,1,25164⟩,⟨24597,1,196671⟩,⟨34848,2,22064⟩]
theorem p241 : CoverBook.AtBlocks record.model prior241 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t241.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t241 (by exact fun _ h => h))
def prior242 : List Block := [⟨1864,1,25164⟩,⟨51221,1,22079⟩,⟨65536,2,98304⟩]
theorem p242 : CoverBook.AtBlocks record.model prior242 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t242.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t242 (by exact fun _ h => h))
def prior243 : List Block := [⟨2314,2,14031⟩,⟨24597,1,196671⟩,⟨198176,1,197296⟩]
theorem p243 : CoverBook.AtBlocks record.model prior243 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t243.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t243 (by exact fun _ h => h))
def prior244 : List Block := [⟨2344,2,1788⟩,⟨24597,1,196671⟩,⟨34306,1,25219⟩]
theorem p244 : CoverBook.AtBlocks record.model prior244 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t244.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t244 (by exact fun _ h => h))
def prior245 : List Block := [⟨2344,2,1788⟩,⟨24597,1,196671⟩,⟨198146,1,209539⟩]
theorem p245 : CoverBook.AtBlocks record.model prior245 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t245.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t245 (by exact fun _ h => h))
def prior246 : List Block := [⟨2344,2,1788⟩,⟨24597,1,196671⟩,⟨230018,1,223683⟩]
theorem p246 : CoverBook.AtBlocks record.model prior246 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t246.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t246 (by exact fun _ h => h))
def prior247 : List Block := [⟨2344,2,1788⟩,⟨24597,1,196671⟩,⟨230530,1,224067⟩]
theorem p247 : CoverBook.AtBlocks record.model prior247 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t247.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t247 (by exact fun _ h => h))
def prior248 : List Block := [⟨2344,2,1788⟩,⟨57365,1,217151⟩,⟨66178,1,113091⟩]
theorem p248 : CoverBook.AtBlocks record.model prior248 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t248.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t248 (by exact fun _ h => h))
def prior249 : List Block := [⟨2344,2,1788⟩,⟨57365,1,217151⟩,⟨66690,1,113475⟩]
theorem p249 : CoverBook.AtBlocks record.model prior249 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t249.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t249 (by exact fun _ h => h))
def prior250 : List Block := [⟨2376,2,26316⟩,⟨24597,1,196671⟩,⟨198176,1,197296⟩]
theorem p250 : CoverBook.AtBlocks record.model prior250 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t250.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t250 (by exact fun _ h => h))
def prior251 : List Block := [⟨2728,1,4092⟩,⟨16661,1,255⟩,⟨70720,1,126720⟩]
theorem p251 : CoverBook.AtBlocks record.model prior251 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t251.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t251 (by exact fun _ h => h))
def prior252 : List Block := [⟨2728,1,4092⟩,⟨57365,1,217151⟩,⟨65856,2,123072⟩]
theorem p252 : CoverBook.AtBlocks record.model prior252 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t252.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t252 (by exact fun _ h => h))
def prior253 : List Block := [⟨3914,1,21583⟩,⟨24597,1,196671⟩,⟨32768,2,20480⟩]
theorem p253 : CoverBook.AtBlocks record.model prior253 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t253.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t253 (by exact fun _ h => h))
def prior254 : List Block := [⟨8194,2,208899⟩,⟨16661,1,255⟩,⟨234560,1,212736⟩]
theorem p254 : CoverBook.AtBlocks record.model prior254 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t254.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t254 (by exact fun _ h => h))
def prior255 : List Block := [⟨8194,2,208899⟩,⟨18717,1,1779⟩,⟨34368,1,12928⟩]
theorem p255 : CoverBook.AtBlocks record.model prior255 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT237To269.t255.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT237To269.t255 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped.p255
