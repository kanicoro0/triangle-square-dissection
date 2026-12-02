import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L6Data
import PolygonDissection.ExteriorHeavyParts.S2P2L6GroupedN128G80ca0aac5d9bCutLocalThinEmpty
import PolygonDissection.ExteriorHeavyParts.S2P2L6GroupedN96G69b435085b58CutLocalThin
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L6G1x2x4
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior160 : List Block := [⟨8224,2,196656⟩]
private def next160 : List Block := [⟨2069,1,1599⟩,⟨2327,1,14076⟩,⟨2333,1,22259⟩,⟨2389,1,26367⟩]
theorem p160 : CoverBook.AtBlocks record.model prior160 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next160) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior160) (dest:=prior127) (by decide +kernel) p127),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2327,1,14076⟩::prior160) (dest:=prior139) (by decide +kernel) p139),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨2333,1,22259⟩::prior160) (dest:=prior139) (by decide +kernel) p139),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2389,1,26367⟩::prior160) (dest:=prior144) (by decide +kernel) p144),(by simp)⟩)⟩)⟩)⟩)
def prior161 : List Block := [⟨8256,2,221184⟩]
private def next161 : List Block := [⟨2069,1,1599⟩,⟨2357,1,1743⟩,⟨18711,1,112380⟩,⟨18717,1,120563⟩,⟨35095,1,177916⟩,⟨35101,1,186099⟩]
theorem p161 : CoverBook.AtBlocks record.model prior161 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next161) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior161) (dest:=prior128) (by decide +kernel) p128),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2357,1,1743⟩::prior161) (dest:=prior142) (by decide +kernel) p142),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨18711,1,112380⟩::prior161) (dest:=prior148) (by decide +kernel) p148),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨18717,1,120563⟩::prior161) (dest:=prior148) (by decide +kernel) p148),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨35095,1,177916⟩::prior161) (dest:=prior148) (by decide +kernel) p148),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act4) (prior:=⟨35101,1,186099⟩::prior161) (dest:=prior148) (by decide +kernel) p148),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior162 : List Block := [⟨8482,2,209139⟩]
private def next162 : List Block := [⟨2069,1,1599⟩]
theorem p162 : CoverBook.AtBlocks record.model prior162 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next162) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior162) (dest:=prior129) (by decide +kernel) p129),(by simp)⟩)
def prior163 : List Block := [⟨8544,2,221424⟩]
private def next163 : List Block := [⟨2069,1,1599⟩]
theorem p163 : CoverBook.AtBlocks record.model prior163 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next163) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior163) (dest:=prior130) (by decide +kernel) p130),(by simp)⟩)
def prior164 : List Block := [⟨16384,2,98304⟩]
private def next164 : List Block := [⟨2069,1,1599⟩,⟨2327,1,14076⟩,⟨2333,1,22259⟩,⟨2357,1,1743⟩,⟨2389,1,26367⟩,⟨43295,1,124656⟩,⟨43351,1,120572⟩,⟨43357,1,112371⟩]
theorem p164 : CoverBook.AtBlocks record.model prior164 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next164) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior164) (dest:=prior131) (by decide +kernel) p131),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2327,1,14076⟩::prior164) (dest:=prior140) (by decide +kernel) p140),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨2333,1,22259⟩::prior164) (dest:=prior140) (by decide +kernel) p140),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2357,1,1743⟩::prior164) (dest:=prior143) (by decide +kernel) p143),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2389,1,26367⟩::prior164) (dest:=prior145) (by decide +kernel) p145),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨43295,1,124656⟩::prior164) (dest:=prior152) (by decide +kernel) p152),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨43351,1,120572⟩::prior164) (dest:=prior153) (by decide +kernel) p153),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨43357,1,112371⟩::prior164) (dest:=prior153) (by decide +kernel) p153),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior165 : List Block := [⟨16642,2,110787⟩]
private def next165 : List Block := [⟨2069,1,1599⟩,⟨10269,1,218675⟩,⟨10325,1,222783⟩]
theorem p165 : CoverBook.AtBlocks record.model prior165 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next165) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior165) (dest:=prior132) (by decide +kernel) p132),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨10269,1,218675⟩::prior165) (dest:=prior149) (by decide +kernel) p149),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨10325,1,222783⟩::prior165) (dest:=prior151) (by decide +kernel) p151),(by simp)⟩)⟩)⟩)
def prior166 : List Block := [⟨16672,2,98544⟩]
private def next166 : List Block := [⟨2069,1,1599⟩]
theorem p166 : CoverBook.AtBlocks record.model prior166 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next166) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior166) (dest:=prior133) (by decide +kernel) p133),(by simp)⟩)
def prior167 : List Block := [⟨16704,2,123072⟩]
private def next167 : List Block := [⟨2069,1,1599⟩,⟨10263,1,210492⟩,⟨10269,1,218675⟩]
theorem p167 : CoverBook.AtBlocks record.model prior167 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next167) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior167) (dest:=prior134) (by decide +kernel) p134),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨10263,1,210492⟩::prior167) (dest:=prior150) (by decide +kernel) p150),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨10269,1,218675⟩::prior167) (dest:=prior150) (by decide +kernel) p150),(by simp)⟩)⟩)⟩)
def prior168 : List Block := [⟨24842,2,188623⟩]
private def next168 : List Block := [⟨2069,1,1599⟩,⟨34837,1,165439⟩]
theorem p168 : CoverBook.AtBlocks record.model prior168 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next168) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior168) (dest:=prior135) (by decide +kernel) p135),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨34837,1,165439⟩::prior168) (dest:=prior154) (by decide +kernel) p154),(by simp)⟩)⟩)
def prior169 : List Block := [⟨24898,2,184515⟩]
private def next169 : List Block := [⟨2069,1,1599⟩,⟨34837,1,165439⟩]
theorem p169 : CoverBook.AtBlocks record.model prior169 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next169) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior169) (dest:=prior136) (by decide +kernel) p136),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨34837,1,165439⟩::prior169) (dest:=prior155) (by decide +kernel) p155),(by simp)⟩)⟩)
def prior170 : List Block := [⟨57610,2,24783⟩]
private def next170 : List Block := [⟨2069,1,1599⟩]
theorem p170 : CoverBook.AtBlocks record.model prior170 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next170) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior170) (dest:=prior137) (by decide +kernel) p137),(by simp)⟩)
def prior171 : List Block := [⟨57666,2,20675⟩]
private def next171 : List Block := [⟨2069,1,1599⟩]
theorem p171 : CoverBook.AtBlocks record.model prior171 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next171) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2069,1,1599⟩::prior171) (dest:=prior138) (by decide +kernel) p138),(by simp)⟩)
def prior172 : List Block := []
private def next172 : List Block := [⟨258,2,12483⟩,⟨264,2,20684⟩,⟨288,2,240⟩,⟨320,2,24768⟩,⟨8194,2,208899⟩,⟨8200,2,217100⟩,⟨8224,2,196656⟩,⟨8256,2,221184⟩,⟨8482,2,209139⟩,⟨8488,2,217340⟩,⟨8544,2,221424⟩,⟨16384,2,98304⟩,⟨16642,2,110787⟩,⟨16648,2,118988⟩,⟨16672,2,98544⟩,⟨16704,2,123072⟩,⟨24842,2,188623⟩,⟨24898,2,184515⟩,⟨24904,2,176332⟩,⟨32768,2,163840⟩,⟨33026,2,176323⟩,⟨33032,2,184524⟩,⟨33056,2,164080⟩,⟨33088,2,188608⟩,⟨41226,2,123087⟩,⟨41282,2,118979⟩,⟨41288,2,110796⟩,⟨57610,2,24783⟩,⟨57666,2,20675⟩,⟨57672,2,12492⟩]
theorem p172 : CoverBook.AtBlocks record.model prior172 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next172) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨258,2,12483⟩::prior172) (dest:=prior156) (by decide +kernel) p156),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨264,2,20684⟩::prior172) (dest:=prior156) (by decide +kernel) p156),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨288,2,240⟩::prior172) (dest:=prior157) (by decide +kernel) p157),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨320,2,24768⟩::prior172) (dest:=prior158) (by decide +kernel) p158),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8194,2,208899⟩::prior172) (dest:=prior159) (by decide +kernel) p159),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨8200,2,217100⟩::prior172) (dest:=prior159) (by decide +kernel) p159),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8224,2,196656⟩::prior172) (dest:=prior160) (by decide +kernel) p160),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8256,2,221184⟩::prior172) (dest:=prior161) (by decide +kernel) p161),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8482,2,209139⟩::prior172) (dest:=prior162) (by decide +kernel) p162),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨8488,2,217340⟩::prior172) (dest:=prior162) (by decide +kernel) p162),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8544,2,221424⟩::prior172) (dest:=prior163) (by decide +kernel) p163),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨16384,2,98304⟩::prior172) (dest:=prior164) (by decide +kernel) p164),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨16642,2,110787⟩::prior172) (dest:=prior165) (by decide +kernel) p165),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨16648,2,118988⟩::prior172) (dest:=prior165) (by decide +kernel) p165),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨16672,2,98544⟩::prior172) (dest:=prior166) (by decide +kernel) p166),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨16704,2,123072⟩::prior172) (dest:=prior167) (by decide +kernel) p167),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨24842,2,188623⟩::prior172) (dest:=prior168) (by decide +kernel) p168),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨24898,2,184515⟩::prior172) (dest:=prior169) (by decide +kernel) p169),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨24904,2,176332⟩::prior172) (dest:=prior169) (by decide +kernel) p169),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨32768,2,163840⟩::prior172) (dest:=prior164) (by decide +kernel) p164),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33026,2,176323⟩::prior172) (dest:=prior165) (by decide +kernel) p165),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act4) (prior:=⟨33032,2,184524⟩::prior172) (dest:=prior165) (by decide +kernel) p165),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33056,2,164080⟩::prior172) (dest:=prior166) (by decide +kernel) p166),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33088,2,188608⟩::prior172) (dest:=prior167) (by decide +kernel) p167),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨41226,2,123087⟩::prior172) (dest:=prior168) (by decide +kernel) p168),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨41282,2,118979⟩::prior172) (dest:=prior169) (by decide +kernel) p169),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act4) (prior:=⟨41288,2,110796⟩::prior172) (dest:=prior169) (by decide +kernel) p169),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨57610,2,24783⟩::prior172) (dest:=prior170) (by decide +kernel) p170),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨57666,2,20675⟩::prior172) (dest:=prior171) (by decide +kernel) p171),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨57672,2,12492⟩::prior172) (dest:=prior171) (by decide +kernel) p171),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.Grouped.p172
