import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L15Data
import PolygonDissection.ExteriorHeavyParts.S2P2L15GroupedN0G02631793446bCutLocal
import PolygonDissection.ExteriorHeavyParts.S2P2L15GroupedN32G54ccfa872435CutLocalThin
import PolygonDissection.ExteriorHeavyParts.S2P2L15GroupedN64G7f618829351dCutLocal
import PolygonDissection.ExteriorHeavyParts.S2P2L15ZEGT194To226
import PolygonDissection.ExteriorHeavyParts.S2P2L15ZEGT227To318
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L15G1x2
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior224 : List Block := [⟨5128,1,3852⟩,⟨18453,1,22079⟩,⟨41282,2,20675⟩]
theorem p224 : CoverBook.AtBlocks record.model prior224 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT194To226.t224 (fun _ h => h)
def prior225 : List Block := [⟨5128,1,3852⟩,⟨24898,2,164035⟩,⟨34837,1,165439⟩]
theorem p225 : CoverBook.AtBlocks record.model prior225 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT194To226.t225 (fun _ h => h)
def prior226 : List Block := [⟨8194,2,208899⟩,⟨18717,1,120563⟩,⟨33472,1,190912⟩]
theorem p226 : CoverBook.AtBlocks record.model prior226 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT194To226.t226 (fun _ h => h)
def prior227 : List Block := [⟨8194,2,208899⟩,⟨18717,1,120563⟩,⟨33984,1,191296⟩]
theorem p227 : CoverBook.AtBlocks record.model prior227 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t227 (fun _ h => h)
def prior228 : List Block := [⟨8194,2,208899⟩,⟨18717,1,120563⟩,⟨37952,1,192256⟩]
theorem p228 : CoverBook.AtBlocks record.model prior228 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t228 (fun _ h => h)
def prior229 : List Block := [⟨8200,2,196620⟩,⟨18453,1,22079⟩,⟨33730,1,219395⟩]
theorem p229 : CoverBook.AtBlocks record.model prior229 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t229 (fun _ h => h)
def prior230 : List Block := [⟨8200,2,196620⟩,⟨18453,1,22079⟩,⟨34210,1,211891⟩]
theorem p230 : CoverBook.AtBlocks record.model prior230 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t230 (fun _ h => h)
def prior231 : List Block := [⟨8200,2,196620⟩,⟨18453,1,22079⟩,⟨38210,1,221123⟩]
private def next231 : List Block := [⟨672,1,2544⟩]
theorem p231 : CoverBook.AtBlocks record.model prior231 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next231) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior231) (dest:=prior4) (by decide +kernel) p4),(by simp)⟩)
def prior232 : List Block := [⟨8256,2,221184⟩,⟨18717,1,120563⟩,⟨33410,1,178627⟩]
theorem p232 : CoverBook.AtBlocks record.model prior232 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t232 (fun _ h => h)
def prior233 : List Block := [⟨8256,2,221184⟩,⟨18717,1,120563⟩,⟨33922,1,179011⟩]
private def next233 : List Block := [⟨4640,1,3504⟩]
theorem p233 : CoverBook.AtBlocks record.model prior233 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next233) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L15G1x2.act1 SelfS2P2L15G1x2.act2) (prior:=⟨4640,1,3504⟩::prior233) (dest:=prior20) (by decide +kernel) p20),(by simp)⟩)
def prior234 : List Block := [⟨8256,2,221184⟩,⟨18717,1,120563⟩,⟨37890,1,179971⟩]
theorem p234 : CoverBook.AtBlocks record.model prior234 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t234 (fun _ h => h)
def prior235 : List Block := [⟨8514,2,184515⟩,⟨16384,2,20480⟩,⟨34837,1,165439⟩]
theorem p235 : CoverBook.AtBlocks record.model prior235 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t235 (fun _ h => h)
def prior236 : List Block := [⟨9162,1,186639⟩,⟨16384,2,20480⟩,⟨34837,1,165439⟩]
theorem p236 : CoverBook.AtBlocks record.model prior236 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t236 (fun _ h => h)
def prior237 : List Block := [⟨9162,1,186639⟩,⟨18453,1,22079⟩,⟨32768,2,163840⟩]
theorem p237 : CoverBook.AtBlocks record.model prior237 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t237 (fun _ h => h)
def prior238 : List Block := [⟨9642,1,179135⟩,⟨18453,1,22079⟩,⟨32768,2,163840⟩]
theorem p238 : CoverBook.AtBlocks record.model prior238 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t238 (fun _ h => h)
def prior239 : List Block := [⟨9704,1,191420⟩,⟨18453,1,22079⟩,⟨32768,2,163840⟩]
theorem p239 : CoverBook.AtBlocks record.model prior239 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t239 (fun _ h => h)
def prior240 : List Block := [⟨10263,1,210492⟩,⟨16648,2,118988⟩,⟨33952,1,166768⟩]
theorem p240 : CoverBook.AtBlocks record.model prior240 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t240 (fun _ h => h)
def prior241 : List Block := [⟨10269,1,198195⟩,⟨16384,2,20480⟩,⟨33952,1,166768⟩]
theorem p241 : CoverBook.AtBlocks record.model prior241 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t241 (fun _ h => h)
def prior242 : List Block := [⟨10325,1,222783⟩,⟨16648,2,118988⟩,⟨33952,1,166768⟩]
theorem p242 : CoverBook.AtBlocks record.model prior242 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT227To318.t242 (fun _ h => h)
def prior243 : List Block := [⟨13642,1,188367⟩,⟨16384,2,20480⟩,⟨34837,1,165439⟩]
private def next243 : List Block := [⟨672,1,2544⟩]
theorem p243 : CoverBook.AtBlocks record.model prior243 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next243) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior243) (dest:=prior5) (by decide +kernel) p5),(by simp)⟩)
def prior244 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩]
private def next244 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨8904,1,223692⟩,⟨8928,1,223728⟩,⟨25256,1,219644⟩,⟨33472,1,190912⟩,⟨49800,1,186828⟩,⟨49824,1,186864⟩,⟨58056,1,113100⟩,⟨58080,1,113136⟩]
theorem p244 : CoverBook.AtBlocks record.model prior244 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next244) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨648,1,2508⟩::prior244) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior244) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8904,1,223692⟩::prior244) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨8928,1,223728⟩::prior244) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨25256,1,219644⟩::prior244) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33472,1,190912⟩::prior244) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨49800,1,186828⟩::prior244) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨49824,1,186864⟩::prior244) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨58056,1,113100⟩::prior244) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨58080,1,113136⟩::prior244) (dest:=prior35) (by decide +kernel) p35),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior245 : List Block := [⟨258,2,110787⟩,⟨10325,1,222783⟩]
private def next245 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨17544,1,23372⟩,⟨17568,1,23408⟩,⟨33928,1,166732⟩,⟨33952,1,166768⟩,⟨49800,1,186828⟩,⟨49824,1,186864⟩]
theorem p245 : CoverBook.AtBlocks record.model prior245 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next245) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨648,1,2508⟩::prior245) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior245) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17544,1,23372⟩::prior245) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨17568,1,23408⟩::prior245) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33928,1,166732⟩::prior245) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨33952,1,166768⟩::prior245) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨49800,1,186828⟩::prior245) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨49824,1,186864⟩::prior245) (dest:=prior41) (by decide +kernel) p41),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior246 : List Block := [⟨258,2,110787⟩,⟨26653,1,218675⟩]
private def next246 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨33952,1,166768⟩,⟨37408,1,167344⟩]
theorem p246 : CoverBook.AtBlocks record.model prior246 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next246) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior246) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨5152,1,3888⟩::prior246) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33952,1,166768⟩::prior246) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act1 (prior:=⟨37408,1,167344⟩::prior246) (dest:=prior42) (by decide +kernel) p42),(by simp)⟩)⟩)⟩)⟩)
def prior247 : List Block := [⟨258,2,110787⟩,⟨51221,1,185919⟩]
private def next247 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1216,1,27456⟩,⟨8904,1,223692⟩,⟨8928,1,223728⟩,⟨9384,1,199548⟩]
theorem p247 : CoverBook.AtBlocks record.model prior247 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next247) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨648,1,2508⟩::prior247) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior247) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1216,1,27456⟩::prior247) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8904,1,223692⟩::prior247) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨8928,1,223728⟩::prior247) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨9384,1,199548⟩::prior247) (dest:=prior38) (by decide +kernel) p38),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior248 : List Block := [⟨258,2,110787⟩,⟨59477,1,112191⟩]
private def next248 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p248 : CoverBook.AtBlocks record.model prior248 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next248) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨648,1,2508⟩::prior248) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior248) (dest:=prior29) (by decide +kernel) p29),(by simp)⟩)⟩)
def prior249 : List Block := [⟨264,2,98508⟩,⟨2069,1,1599⟩]
private def next249 : List Block := [⟨642,1,14787⟩,⟨672,1,2544⟩,⟨704,1,27072⟩,⟨17056,1,23024⟩,⟨41666,1,121283⟩,⟨58018,1,125427⟩,⟨58050,1,100803⟩,⟨58080,1,113136⟩]
theorem p249 : CoverBook.AtBlocks record.model prior249 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next249) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨642,1,14787⟩::prior249) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨672,1,2544⟩::prior249) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨704,1,27072⟩::prior249) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17056,1,23024⟩::prior249) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41666,1,121283⟩::prior249) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨58018,1,125427⟩::prior249) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨58050,1,100803⟩::prior249) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨58080,1,113136⟩::prior249) (dest:=prior52) (by decide +kernel) p52),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior250 : List Block := [⟨264,2,98508⟩,⟨18453,1,22079⟩]
private def next250 : List Block := [⟨9378,1,211827⟩,⟨12834,1,212403⟩,⟨33922,1,179011⟩,⟨37378,1,179587⟩,⟨41666,1,121283⟩,⟨46146,1,122627⟩]
theorem p250 : CoverBook.AtBlocks record.model prior250 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next250) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨9378,1,211827⟩::prior250) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act1 (prior:=⟨12834,1,212403⟩::prior250) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33922,1,179011⟩::prior250) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act1 (prior:=⟨37378,1,179587⟩::prior250) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41666,1,121283⟩::prior250) (dest:=prior57) (by decide +kernel) p57),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨46146,1,122627⟩::prior250) (dest:=prior58) (by decide +kernel) p58),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior251 : List Block := [⟨264,2,98508⟩,⟨59415,1,124476⟩]
private def next251 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩]
theorem p251 : CoverBook.AtBlocks record.model prior251 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next251) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨672,1,2544⟩::prior251) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5152,1,3888⟩::prior251) (dest:=prior54) (by decide +kernel) p54),(by simp)⟩)⟩)
def prior252 : List Block := [⟨264,2,98508⟩,⟨59477,1,112191⟩]
private def next252 : List Block := [⟨642,1,14787⟩,⟨5122,1,16131⟩]
theorem p252 : CoverBook.AtBlocks record.model prior252 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next252) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨642,1,14787⟩::prior252) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5122,1,16131⟩::prior252) (dest:=prior53) (by decide +kernel) p53),(by simp)⟩)⟩)
def prior253 : List Block := [⟨320,2,123072⟩,⟨2069,1,1599⟩]
private def next253 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨8842,1,211407⟩,⟨8866,1,211443⟩,⟨25256,1,219644⟩,⟨33410,1,178627⟩,⟨49800,1,186828⟩,⟨49824,1,186864⟩,⟨57994,1,125391⟩,⟨58018,1,125427⟩]
theorem p253 : CoverBook.AtBlocks record.model prior253 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next253) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨648,1,2508⟩::prior253) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior253) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8842,1,211407⟩::prior253) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨8866,1,211443⟩::prior253) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨25256,1,219644⟩::prior253) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33410,1,178627⟩::prior253) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨49800,1,186828⟩::prior253) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨49824,1,186864⟩::prior253) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨57994,1,125391⟩::prior253) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨58018,1,125427⟩::prior253) (dest:=prior69) (by decide +kernel) p69),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior254 : List Block := [⟨320,2,123072⟩,⟨10263,1,210492⟩]
private def next254 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨17544,1,23372⟩,⟨17568,1,23408⟩,⟨33928,1,166732⟩,⟨33952,1,166768⟩,⟨49800,1,186828⟩,⟨49824,1,186864⟩]
theorem p254 : CoverBook.AtBlocks record.model prior254 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next254) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨648,1,2508⟩::prior254) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨672,1,2544⟩::prior254) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17544,1,23372⟩::prior254) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨17568,1,23408⟩::prior254) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33928,1,166732⟩::prior254) (dest:=prior73) (by decide +kernel) p73),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨33952,1,166768⟩::prior254) (dest:=prior73) (by decide +kernel) p73),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨49800,1,186828⟩::prior254) (dest:=prior74) (by decide +kernel) p74),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨49824,1,186864⟩::prior254) (dest:=prior74) (by decide +kernel) p74),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior255 : List Block := [⟨320,2,123072⟩,⟨26653,1,218675⟩]
private def next255 : List Block := [⟨1154,1,15171⟩,⟨4610,1,15747⟩,⟨33410,1,178627⟩,⟨37890,1,179971⟩]
theorem p255 : CoverBook.AtBlocks record.model prior255 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next255) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1154,1,15171⟩::prior255) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act1 (prior:=⟨4610,1,15747⟩::prior255) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33410,1,178627⟩::prior255) (dest:=prior75) (by decide +kernel) p75),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨37890,1,179971⟩::prior255) (dest:=prior76) (by decide +kernel) p76),(by simp)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.Grouped.p255
