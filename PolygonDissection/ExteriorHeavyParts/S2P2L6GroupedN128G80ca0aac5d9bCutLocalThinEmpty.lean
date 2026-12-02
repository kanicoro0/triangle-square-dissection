import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L6Data
import PolygonDissection.ExteriorHeavyParts.S2P2L6GroupedN32G54ccfa872435CutLocalThin
import PolygonDissection.ExteriorHeavyParts.S2P2L6GroupedN64G7f618829351dCutLocalThin
import PolygonDissection.ExteriorHeavyParts.S2P2L6GroupedN96G69b435085b58CutLocalThin
import PolygonDissection.ExteriorHeavyParts.S2P2L6ZEGT103To154
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L6G1x2x4
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior128 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩]
private def next128 : List Block := [⟨672,1,2544⟩,⟨17026,1,113091⟩,⟨17032,1,121292⟩,⟨17314,1,112947⟩,⟨17320,1,121148⟩,⟨33410,1,178627⟩,⟨33416,1,186828⟩,⟨33698,1,178483⟩,⟨33704,1,186684⟩,⟨50058,1,223503⟩]
theorem p128 : CoverBook.AtBlocks record.model prior128 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next128) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨672,1,2544⟩::prior128) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17026,1,113091⟩::prior128) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨17032,1,121292⟩::prior128) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17314,1,112947⟩::prior128) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨17320,1,121148⟩::prior128) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33410,1,178627⟩::prior128) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act4) (prior:=⟨33416,1,186828⟩::prior128) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33698,1,178483⟩::prior128) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act4) (prior:=⟨33704,1,186684⟩::prior128) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨50058,1,223503⟩::prior128) (dest:=prior69) (by decide +kernel) p69),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior129 : List Block := [⟨2069,1,1599⟩,⟨8482,2,209139⟩]
theorem p129 : CoverBook.AtBlocks record.model prior129 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t129 (fun _ h => h)
def prior130 : List Block := [⟨2069,1,1599⟩,⟨8544,2,221424⟩]
theorem p130 : CoverBook.AtBlocks record.model prior130 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t130 (fun _ h => h)
def prior131 : List Block := [⟨2069,1,1599⟩,⟨16384,2,98304⟩]
private def next131 : List Block := [⟨642,1,14787⟩,⟨648,1,22988⟩,⟨672,1,2544⟩,⟨704,1,27072⟩,⟨930,1,14643⟩,⟨936,1,22844⟩,⟨992,1,26928⟩,⟨41610,1,125391⟩,⟨41666,1,121283⟩,⟨41672,1,113100⟩,⟨41898,1,125247⟩,⟨41930,1,100623⟩,⟨41954,1,121139⟩,⟨41960,1,112956⟩]
theorem p131 : CoverBook.AtBlocks record.model prior131 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next131) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨642,1,14787⟩::prior131) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨648,1,22988⟩::prior131) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨672,1,2544⟩::prior131) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨704,1,27072⟩::prior131) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨930,1,14643⟩::prior131) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨936,1,22844⟩::prior131) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨992,1,26928⟩::prior131) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41610,1,125391⟩::prior131) (dest:=prior73) (by decide +kernel) p73),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41666,1,121283⟩::prior131) (dest:=prior74) (by decide +kernel) p74),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨41672,1,113100⟩::prior131) (dest:=prior74) (by decide +kernel) p74),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41898,1,125247⟩::prior131) (dest:=prior75) (by decide +kernel) p75),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41930,1,100623⟩::prior131) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41954,1,121139⟩::prior131) (dest:=prior77) (by decide +kernel) p77),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨41960,1,112956⟩::prior131) (dest:=prior77) (by decide +kernel) p77),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior132 : List Block := [⟨2069,1,1599⟩,⟨16642,2,110787⟩]
private def next132 : List Block := [⟨8200,2,217100⟩,⟨8872,1,219644⟩,⟨13352,1,220988⟩,⟨33416,1,186828⟩,⟨37896,1,188172⟩,⟨41672,1,113100⟩,⟨46152,1,114444⟩]
theorem p132 : CoverBook.AtBlocks record.model prior132 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next132) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨8200,2,217100⟩::prior132) (dest:=prior58) (by decide +kernel) p58),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨8872,1,219644⟩::prior132) (dest:=prior70) (by decide +kernel) p70),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨13352,1,220988⟩::prior132) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33416,1,186828⟩::prior132) (dest:=prior78) (by decide +kernel) p78),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨37896,1,188172⟩::prior132) (dest:=prior79) (by decide +kernel) p79),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41672,1,113100⟩::prior132) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨46152,1,114444⟩::prior132) (dest:=prior81) (by decide +kernel) p81),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior133 : List Block := [⟨2069,1,1599⟩,⟨16672,2,98544⟩]
theorem p133 : CoverBook.AtBlocks record.model prior133 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t133 (fun _ h => h)
def prior134 : List Block := [⟨2069,1,1599⟩,⟨16704,2,123072⟩]
private def next134 : List Block := [⟨672,1,2544⟩,⟨8866,1,211443⟩,⟨8872,1,219644⟩,⟨33410,1,178627⟩,⟨33416,1,186828⟩,⟨41610,1,125391⟩]
theorem p134 : CoverBook.AtBlocks record.model prior134 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next134) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨672,1,2544⟩::prior134) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8866,1,211443⟩::prior134) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨8872,1,219644⟩::prior134) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33410,1,178627⟩::prior134) (dest:=prior82) (by decide +kernel) p82),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨33416,1,186828⟩::prior134) (dest:=prior82) (by decide +kernel) p82),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41610,1,125391⟩::prior134) (dest:=prior83) (by decide +kernel) p83),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior135 : List Block := [⟨2069,1,1599⟩,⟨24842,2,188623⟩]
theorem p135 : CoverBook.AtBlocks record.model prior135 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t135 (fun _ h => h)
def prior136 : List Block := [⟨2069,1,1599⟩,⟨24898,2,184515⟩]
private def next136 : List Block := [⟨648,1,22988⟩,⟨5128,1,24332⟩,⟨33416,1,186828⟩,⟨37896,1,188172⟩]
theorem p136 : CoverBook.AtBlocks record.model prior136 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next136) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨648,1,22988⟩::prior136) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨5128,1,24332⟩::prior136) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act4) (prior:=⟨33416,1,186828⟩::prior136) (dest:=prior84) (by decide +kernel) p84),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act4) (prior:=⟨37896,1,188172⟩::prior136) (dest:=prior85) (by decide +kernel) p85),(by simp)⟩)⟩)⟩)⟩)
def prior137 : List Block := [⟨2069,1,1599⟩,⟨57610,2,24783⟩]
theorem p137 : CoverBook.AtBlocks record.model prior137 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t137 (fun _ h => h)
def prior138 : List Block := [⟨2069,1,1599⟩,⟨57666,2,20675⟩]
private def next138 : List Block := [⟨648,1,22988⟩,⟨5128,1,24332⟩]
theorem p138 : CoverBook.AtBlocks record.model prior138 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next138) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨648,1,22988⟩::prior138) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨5128,1,24332⟩::prior138) (dest:=prior57) (by decide +kernel) p57),(by simp)⟩)⟩)
def prior139 : List Block := [⟨2327,1,14076⟩,⟨8224,2,196656⟩]
private def next139 : List Block := []
theorem p139 : CoverBook.AtBlocks record.model prior139 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next139) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next139] at h)
def prior140 : List Block := [⟨2327,1,14076⟩,⟨16384,2,98304⟩]
private def next140 : List Block := [⟨41672,1,113100⟩,⟨42184,1,113484⟩,⟨45640,1,114060⟩,⟨46152,1,114444⟩]
theorem p140 : CoverBook.AtBlocks record.model prior140 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next140) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41672,1,113100⟩::prior140) (dest:=prior86) (by decide +kernel) p86),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨42184,1,113484⟩::prior140) (dest:=prior87) (by decide +kernel) p87),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act2 (prior:=⟨45640,1,114060⟩::prior140) (dest:=prior87) (by decide +kernel) p87),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨46152,1,114444⟩::prior140) (dest:=prior88) (by decide +kernel) p88),(by simp)⟩)⟩)⟩)⟩)
def prior141 : List Block := [⟨2357,1,1743⟩,⟨8194,2,208899⟩]
private def next141 : List Block := [⟨17032,1,121292⟩,⟨17544,1,121676⟩,⟨21000,1,122252⟩,⟨21512,1,122636⟩,⟨33416,1,186828⟩,⟨33928,1,187212⟩,⟨37384,1,187788⟩,⟨37896,1,188172⟩]
theorem p141 : CoverBook.AtBlocks record.model prior141 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next141) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17032,1,121292⟩::prior141) (dest:=prior90) (by decide +kernel) p90),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17544,1,121676⟩::prior141) (dest:=prior91) (by decide +kernel) p91),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act2 (prior:=⟨21000,1,122252⟩::prior141) (dest:=prior91) (by decide +kernel) p91),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨21512,1,122636⟩::prior141) (dest:=prior92) (by decide +kernel) p92),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33416,1,186828⟩::prior141) (dest:=prior90) (by decide +kernel) p90),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33928,1,187212⟩::prior141) (dest:=prior91) (by decide +kernel) p91),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act2) (prior:=⟨37384,1,187788⟩::prior141) (dest:=prior91) (by decide +kernel) p91),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨37896,1,188172⟩::prior141) (dest:=prior92) (by decide +kernel) p92),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior142 : List Block := [⟨2357,1,1743⟩,⟨8256,2,221184⟩]
private def next142 : List Block := [⟨17026,1,113091⟩,⟨17032,1,121292⟩,⟨17538,1,113475⟩,⟨17544,1,121676⟩,⟨33410,1,178627⟩,⟨33416,1,186828⟩,⟨33922,1,179011⟩,⟨33928,1,187212⟩]
theorem p142 : CoverBook.AtBlocks record.model prior142 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next142) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17026,1,113091⟩::prior142) (dest:=prior93) (by decide +kernel) p93),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨17032,1,121292⟩::prior142) (dest:=prior93) (by decide +kernel) p93),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17538,1,113475⟩::prior142) (dest:=prior94) (by decide +kernel) p94),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨17544,1,121676⟩::prior142) (dest:=prior94) (by decide +kernel) p94),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33410,1,178627⟩::prior142) (dest:=prior93) (by decide +kernel) p93),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act4) (prior:=⟨33416,1,186828⟩::prior142) (dest:=prior93) (by decide +kernel) p93),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33922,1,179011⟩::prior142) (dest:=prior94) (by decide +kernel) p94),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act4) (prior:=⟨33928,1,187212⟩::prior142) (dest:=prior94) (by decide +kernel) p94),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior143 : List Block := [⟨2357,1,1743⟩,⟨16384,2,98304⟩]
private def next143 : List Block := [⟨704,1,27072⟩,⟨1216,1,27456⟩,⟨4672,1,28032⟩,⟨5184,1,28416⟩,⟨41666,1,121283⟩,⟨41672,1,113100⟩,⟨42178,1,121667⟩,⟨42184,1,113484⟩,⟨45634,1,122243⟩,⟨45640,1,114060⟩,⟨46146,1,122627⟩,⟨46152,1,114444⟩]
theorem p143 : CoverBook.AtBlocks record.model prior143 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next143) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨704,1,27072⟩::prior143) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1216,1,27456⟩::prior143) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act2 (prior:=⟨4672,1,28032⟩::prior143) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5184,1,28416⟩::prior143) (dest:=prior89) (by decide +kernel) p89),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41666,1,121283⟩::prior143) (dest:=prior95) (by decide +kernel) p95),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨41672,1,113100⟩::prior143) (dest:=prior95) (by decide +kernel) p95),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨42178,1,121667⟩::prior143) (dest:=prior96) (by decide +kernel) p96),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨42184,1,113484⟩::prior143) (dest:=prior96) (by decide +kernel) p96),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act2 (prior:=⟨45634,1,122243⟩::prior143) (dest:=prior96) (by decide +kernel) p96),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act2 SelfS2P2L6G1x2x4.act4) (prior:=⟨45640,1,114060⟩::prior143) (dest:=prior96) (by decide +kernel) p96),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨46146,1,122627⟩::prior143) (dest:=prior97) (by decide +kernel) p97),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨46152,1,114444⟩::prior143) (dest:=prior97) (by decide +kernel) p97),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior144 : List Block := [⟨2389,1,26367⟩,⟨8224,2,196656⟩]
private def next144 : List Block := []
theorem p144 : CoverBook.AtBlocks record.model prior144 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next144) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next144] at h)
def prior145 : List Block := [⟨2389,1,26367⟩,⟨16384,2,98304⟩]
private def next145 : List Block := [⟨41610,1,125391⟩,⟨42122,1,125775⟩,⟨45578,1,126351⟩,⟨46090,1,126735⟩]
theorem p145 : CoverBook.AtBlocks record.model prior145 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next145) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41610,1,125391⟩::prior145) (dest:=prior98) (by decide +kernel) p98),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨42122,1,125775⟩::prior145) (dest:=prior99) (by decide +kernel) p99),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act2 (prior:=⟨45578,1,126351⟩::prior145) (dest:=prior99) (by decide +kernel) p99),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨46090,1,126735⟩::prior145) (dest:=prior100) (by decide +kernel) p100),(by simp)⟩)⟩)⟩)⟩)
def prior146 : List Block := [⟨8194,2,208899⟩,⟨18717,1,120563⟩]
private def next146 : List Block := [⟨672,1,2544⟩,⟨1184,1,2928⟩,⟨4640,1,3504⟩,⟨5152,1,3888⟩]
theorem p146 : CoverBook.AtBlocks record.model prior146 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next146) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨672,1,2544⟩::prior146) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1184,1,2928⟩::prior146) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act2 (prior:=⟨4640,1,3504⟩::prior146) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5152,1,3888⟩::prior146) (dest:=prior103) (by decide +kernel) p103),(by simp)⟩)⟩)⟩)⟩)
def prior147 : List Block := [⟨8194,2,208899⟩,⟨18773,1,124671⟩]
private def next147 : List Block := [⟨33416,1,186828⟩,⟨33928,1,187212⟩,⟨37384,1,187788⟩,⟨37896,1,188172⟩]
theorem p147 : CoverBook.AtBlocks record.model prior147 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next147) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33416,1,186828⟩::prior147) (dest:=prior106) (by decide +kernel) p106),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33928,1,187212⟩::prior147) (dest:=prior107) (by decide +kernel) p107),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act2) (prior:=⟨37384,1,187788⟩::prior147) (dest:=prior107) (by decide +kernel) p107),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨37896,1,188172⟩::prior147) (dest:=prior108) (by decide +kernel) p108),(by simp)⟩)⟩)⟩)⟩)
def prior148 : List Block := [⟨8256,2,221184⟩,⟨18711,1,112380⟩]
private def next148 : List Block := [⟨33416,1,186828⟩,⟨33928,1,187212⟩,⟨37384,1,187788⟩,⟨37896,1,188172⟩]
theorem p148 : CoverBook.AtBlocks record.model prior148 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next148) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act4) (prior:=⟨33416,1,186828⟩::prior148) (dest:=prior109) (by decide +kernel) p109),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act4) (prior:=⟨33928,1,187212⟩::prior148) (dest:=prior110) (by decide +kernel) p110),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act2) SelfS2P2L6G1x2x4.act4) (prior:=⟨37384,1,187788⟩::prior148) (dest:=prior110) (by decide +kernel) p110),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨37896,1,188172⟩::prior148) (dest:=prior111) (by decide +kernel) p111),(by simp)⟩)⟩)⟩)⟩)
def prior149 : List Block := [⟨10263,1,210492⟩,⟨16648,2,118988⟩]
private def next149 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨33952,1,166768⟩,⟨37408,1,167344⟩]
theorem p149 : CoverBook.AtBlocks record.model prior149 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next149) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨672,1,2544⟩::prior149) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5152,1,3888⟩::prior149) (dest:=prior104) (by decide +kernel) p104),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33952,1,166768⟩::prior149) (dest:=prior112) (by decide +kernel) p112),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act2 (prior:=⟨37408,1,167344⟩::prior149) (dest:=prior112) (by decide +kernel) p112),(by simp)⟩)⟩)⟩)⟩)
def prior150 : List Block := [⟨10263,1,210492⟩,⟨16704,2,123072⟩]
private def next150 : List Block := [⟨1160,1,23372⟩,⟨4616,1,23948⟩,⟨33416,1,186828⟩,⟨37896,1,188172⟩]
theorem p150 : CoverBook.AtBlocks record.model prior150 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next150) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨1160,1,23372⟩::prior150) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act2 SelfS2P2L6G1x2x4.act4) (prior:=⟨4616,1,23948⟩::prior150) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33416,1,186828⟩::prior150) (dest:=prior113) (by decide +kernel) p113),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨37896,1,188172⟩::prior150) (dest:=prior114) (by decide +kernel) p114),(by simp)⟩)⟩)⟩)⟩)
def prior151 : List Block := [⟨10325,1,222783⟩,⟨16642,2,110787⟩]
private def next151 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨33952,1,166768⟩,⟨37408,1,167344⟩]
theorem p151 : CoverBook.AtBlocks record.model prior151 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next151) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨672,1,2544⟩::prior151) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5152,1,3888⟩::prior151) (dest:=prior105) (by decide +kernel) p105),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33952,1,166768⟩::prior151) (dest:=prior115) (by decide +kernel) p115),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act2 (prior:=⟨37408,1,167344⟩::prior151) (dest:=prior115) (by decide +kernel) p115),(by simp)⟩)⟩)⟩)⟩)
def prior152 : List Block := [⟨16384,2,98304⟩,⟨43295,1,124656⟩]
theorem p152 : CoverBook.AtBlocks record.model prior152 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t152 (fun _ h => h)
def prior153 : List Block := [⟨16384,2,98304⟩,⟨43351,1,120572⟩]
private def next153 : List Block := [⟨648,1,22988⟩,⟨1160,1,23372⟩,⟨4616,1,23948⟩,⟨5128,1,24332⟩]
theorem p153 : CoverBook.AtBlocks record.model prior153 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next153) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨648,1,22988⟩::prior153) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨1160,1,23372⟩::prior153) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act2 SelfS2P2L6G1x2x4.act4) (prior:=⟨4616,1,23948⟩::prior153) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨5128,1,24332⟩::prior153) (dest:=prior101) (by decide +kernel) p101),(by simp)⟩)⟩)⟩)⟩)
def prior154 : List Block := [⟨18453,1,99903⟩,⟨41226,2,123087⟩]
theorem p154 : CoverBook.AtBlocks record.model prior154 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t154 (fun _ h => h)
def prior155 : List Block := [⟨18453,1,99903⟩,⟨41282,2,118979⟩]
private def next155 : List Block := [⟨648,1,22988⟩,⟨5128,1,24332⟩]
theorem p155 : CoverBook.AtBlocks record.model prior155 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next155) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨648,1,22988⟩::prior155) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨5128,1,24332⟩::prior155) (dest:=prior102) (by decide +kernel) p102),(by simp)⟩)⟩)
def prior156 : List Block := [⟨258,2,12483⟩]
private def next156 : List Block := [⟨2069,1,1599⟩,⟨10293,1,198159⟩,⟨18453,1,99903⟩,⟨34837,1,165439⟩]
theorem p156 : CoverBook.AtBlocks record.model prior156 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next156) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior156) (dest:=prior116) (by decide +kernel) p116),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨10293,1,198159⟩::prior156) (dest:=prior117) (by decide +kernel) p117),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨18453,1,99903⟩::prior156) (dest:=prior118) (by decide +kernel) p118),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨34837,1,165439⟩::prior156) (dest:=prior118) (by decide +kernel) p118),(by simp)⟩)⟩)⟩)⟩)
def prior157 : List Block := [⟨288,2,240⟩]
private def next157 : List Block := [⟨2069,1,1599⟩,⟨10263,1,210492⟩,⟨10269,1,218675⟩,⟨10325,1,222783⟩,⟨18453,1,99903⟩,⟨34837,1,165439⟩]
theorem p157 : CoverBook.AtBlocks record.model prior157 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next157) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior157) (dest:=prior119) (by decide +kernel) p119),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨10263,1,210492⟩::prior157) (dest:=prior120) (by decide +kernel) p120),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨10269,1,218675⟩::prior157) (dest:=prior120) (by decide +kernel) p120),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨10325,1,222783⟩::prior157) (dest:=prior121) (by decide +kernel) p121),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨18453,1,99903⟩::prior157) (dest:=prior122) (by decide +kernel) p122),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨34837,1,165439⟩::prior157) (dest:=prior122) (by decide +kernel) p122),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior158 : List Block := [⟨320,2,24768⟩]
private def next158 : List Block := [⟨2069,1,1599⟩,⟨10293,1,198159⟩,⟨18453,1,99903⟩,⟨34837,1,165439⟩]
theorem p158 : CoverBook.AtBlocks record.model prior158 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next158) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior158) (dest:=prior123) (by decide +kernel) p123),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨10293,1,198159⟩::prior158) (dest:=prior124) (by decide +kernel) p124),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨18453,1,99903⟩::prior158) (dest:=prior125) (by decide +kernel) p125),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨34837,1,165439⟩::prior158) (dest:=prior125) (by decide +kernel) p125),(by simp)⟩)⟩)⟩)⟩)
def prior159 : List Block := [⟨8194,2,208899⟩]
private def next159 : List Block := [⟨2069,1,1599⟩,⟨2357,1,1743⟩,⟨18717,1,120563⟩,⟨18773,1,124671⟩,⟨35101,1,186099⟩,⟨35157,1,190207⟩]
theorem p159 : CoverBook.AtBlocks record.model prior159 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next159) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior159) (dest:=prior126) (by decide +kernel) p126),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2357,1,1743⟩::prior159) (dest:=prior141) (by decide +kernel) p141),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨18717,1,120563⟩::prior159) (dest:=prior146) (by decide +kernel) p146),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨18773,1,124671⟩::prior159) (dest:=prior147) (by decide +kernel) p147),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨35101,1,186099⟩::prior159) (dest:=prior146) (by decide +kernel) p146),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨35157,1,190207⟩::prior159) (dest:=prior147) (by decide +kernel) p147),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.Grouped.p159
