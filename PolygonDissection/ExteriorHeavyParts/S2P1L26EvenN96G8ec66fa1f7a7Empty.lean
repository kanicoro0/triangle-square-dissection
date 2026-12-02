import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L26Data
import PolygonDissection.ExteriorHeavyParts.S2P1L26EvenN32G54ccfa872435Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L26EvenN64G7f618829351dCutEmpty
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L26G1x2x4
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior96 : List Block := [⟨26967,1,22268⟩]
private def next96 : List Block := [⟨32768,2,20480⟩]
theorem p96 : CoverBook.AtBlocks record.model prior96 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next96) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,20480⟩::prior96) (dest:=prior93) (by decide +kernel) p93),(by simp)⟩)
def prior97 : List Block := [⟨49429,1,119039⟩]
private def next97 : List Block := [⟨2050,2,177667⟩,⟨2112,2,189952⟩,⟨8194,2,208899⟩,⟨8256,2,221184⟩,⟨10306,2,120323⟩]
theorem p97 : CoverBook.AtBlocks record.model prior97 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next97) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨2050,2,177667⟩::prior97) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨2112,2,189952⟩::prior97) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,208899⟩::prior97) (dest:=prior77) (by decide +kernel) p77),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior97) (dest:=prior81) (by decide +kernel) p81),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨10306,2,120323⟩::prior97) (dest:=prior84) (by decide +kernel) p84),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior98 : List Block := [⟨51479,1,222972⟩]
private def next98 : List Block := [⟨8200,2,196620⟩,⟨8224,2,196656⟩,⟨8256,2,221184⟩]
theorem p98 : CoverBook.AtBlocks record.model prior98 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next98) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior98) (dest:=prior79) (by decide +kernel) p79),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨8224,2,196656⟩::prior98) (dest:=prior79) (by decide +kernel) p79),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior98) (dest:=prior82) (by decide +kernel) p82),(by simp)⟩)⟩)⟩)
def prior99 : List Block := [⟨51541,1,210687⟩]
private def next99 : List Block := [⟨8194,2,208899⟩,⟨8200,2,196620⟩,⟨8224,2,196656⟩]
theorem p99 : CoverBook.AtBlocks record.model prior99 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next99) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,208899⟩::prior99) (dest:=prior78) (by decide +kernel) p78),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior99) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨8224,2,196656⟩::prior99) (dest:=prior80) (by decide +kernel) p80),(by simp)⟩)⟩)⟩)
def prior100 : List Block := [⟨57365,1,217151⟩]
private def next100 : List Block := [⟨258,2,110787⟩,⟨320,2,123072⟩,⟨2050,2,177667⟩,⟨2112,2,189952⟩,⟨2370,2,218819⟩]
theorem p100 : CoverBook.AtBlocks record.model prior100 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next100) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,110787⟩::prior100) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨320,2,123072⟩::prior100) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨2050,2,177667⟩::prior100) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨2112,2,189952⟩::prior100) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2370,2,218819⟩::prior100) (dest:=prior76) (by decide +kernel) p76),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior101 : List Block := [⟨57623,1,188668⟩]
private def next101 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨5184,1,28416⟩,⟨7208,1,166204⟩,⟨7240,1,190732⟩,⟨7264,1,190768⟩]
theorem p101 : CoverBook.AtBlocks record.model prior101 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next101) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5128,1,3852⟩::prior101) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L26G1x2x4.act2 SelfS2P1L26G1x2x4.act4) (prior:=⟨5152,1,3888⟩::prior101) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5184,1,28416⟩::prior101) (dest:=prior70) (by decide +kernel) p70),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨7208,1,166204⟩::prior101) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨7240,1,190732⟩::prior101) (dest:=prior74) (by decide +kernel) p74),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L26G1x2x4.act2 SelfS2P1L26G1x2x4.act4) (prior:=⟨7264,1,190768⟩::prior101) (dest:=prior74) (by decide +kernel) p74),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior102 : List Block := [⟨57685,1,176383⟩]
private def next102 : List Block := [⟨5122,1,16131⟩,⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨7178,1,178447⟩,⟨7202,1,178483⟩,⟨7208,1,166204⟩]
theorem p102 : CoverBook.AtBlocks record.model prior102 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next102) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5122,1,16131⟩::prior102) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5128,1,3852⟩::prior102) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L26G1x2x4.act2 SelfS2P1L26G1x2x4.act4) (prior:=⟨5152,1,3888⟩::prior102) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨7178,1,178447⟩::prior102) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L26G1x2x4.act2 SelfS2P1L26G1x2x4.act4) (prior:=⟨7202,1,178483⟩::prior102) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨7208,1,166204⟩::prior102) (dest:=prior73) (by decide +kernel) p73),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior103 : List Block := [⟨59679,1,26352⟩]
private def next103 : List Block := []
theorem p103 : CoverBook.AtBlocks record.model prior103 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next103) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next103] at h)
def prior104 : List Block := [⟨59735,1,1788⟩]
private def next104 : List Block := []
theorem p104 : CoverBook.AtBlocks record.model prior104 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next104) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next104] at h)
def prior105 : List Block := [⟨59741,1,14067⟩]
private def next105 : List Block := []
theorem p105 : CoverBook.AtBlocks record.model prior105 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next105) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next105] at h)
def prior106 : List Block := []
private def next106 : List Block := [⟨16661,1,98559⟩,⟨18453,1,165439⟩,⟨24597,1,196671⟩,⟨26967,1,22268⟩,⟨49429,1,119039⟩,⟨51221,1,185919⟩,⟨51479,1,222972⟩,⟨51541,1,210687⟩,⟨57365,1,217151⟩,⟨57623,1,188668⟩,⟨57685,1,176383⟩,⟨59415,1,124476⟩,⟨59477,1,112191⟩,⟨59679,1,26352⟩,⟨59703,1,26316⟩,⟨59735,1,1788⟩,⟨59741,1,14067⟩,⟨59765,1,14031⟩]
theorem p106 : CoverBook.AtBlocks record.model prior106 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next106) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16661,1,98559⟩::prior106) (dest:=prior94) (by decide +kernel) p94),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨18453,1,165439⟩::prior106) (dest:=prior94) (by decide +kernel) p94),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨24597,1,196671⟩::prior106) (dest:=prior95) (by decide +kernel) p95),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26967,1,22268⟩::prior106) (dest:=prior96) (by decide +kernel) p96),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨49429,1,119039⟩::prior106) (dest:=prior97) (by decide +kernel) p97),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨51221,1,185919⟩::prior106) (dest:=prior97) (by decide +kernel) p97),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨51479,1,222972⟩::prior106) (dest:=prior98) (by decide +kernel) p98),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨51541,1,210687⟩::prior106) (dest:=prior99) (by decide +kernel) p99),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57365,1,217151⟩::prior106) (dest:=prior100) (by decide +kernel) p100),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57623,1,188668⟩::prior106) (dest:=prior101) (by decide +kernel) p101),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57685,1,176383⟩::prior106) (dest:=prior102) (by decide +kernel) p102),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨59415,1,124476⟩::prior106) (dest:=prior101) (by decide +kernel) p101),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨59477,1,112191⟩::prior106) (dest:=prior102) (by decide +kernel) p102),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨59679,1,26352⟩::prior106) (dest:=prior103) (by decide +kernel) p103),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨59703,1,26316⟩::prior106) (dest:=prior103) (by decide +kernel) p103),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨59735,1,1788⟩::prior106) (dest:=prior104) (by decide +kernel) p104),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨59741,1,14067⟩::prior106) (dest:=prior105) (by decide +kernel) p105),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨59765,1,14031⟩::prior106) (dest:=prior105) (by decide +kernel) p105),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.Even.p106
