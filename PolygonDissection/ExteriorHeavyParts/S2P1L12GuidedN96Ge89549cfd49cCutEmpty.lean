import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L12Data
import PolygonDissection.ExteriorHeavyParts.S2P1L12GuidedN0G33d8962ae075CutEmpty
import PolygonDissection.ExteriorHeavyParts.S2P1L12GuidedN24G5bd41ecd244bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L12GuidedN48Gb9721aa4957bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L12GuidedN72Ga2ca7e0b203cCutEmpty
import PolygonDissection.ExteriorHeavyParts.S2P1L12QGT61To97
import PolygonDissection.ExteriorHeavyParts.S2P1L12QGT98To137
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L12G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L12.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior96 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩]
private def next96 : List Block := [⟨288,2,240⟩,⟨8224,2,196656⟩,⟨32768,2,98304⟩,⟨33056,2,98544⟩,⟨41226,2,188623⟩,⟨65536,2,163840⟩,⟨65824,2,164080⟩,⟨73994,2,123087⟩,⟨106762,2,24783⟩]
theorem p96 : CoverBook.AtBlocks record.model prior96 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next96) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨288,2,240⟩::prior96) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8224,2,196656⟩::prior96) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,98304⟩::prior96) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33056,2,98544⟩::prior96) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41226,2,188623⟩::prior96) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨65536,2,163840⟩::prior96) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨65824,2,164080⟩::prior96) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨73994,2,123087⟩::prior96) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨106762,2,24783⟩::prior96) (dest:=prior54) (by decide +kernel) p54),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior97 : List Block := [⟨930,1,14643⟩,⟨18453,1,1599⟩]
theorem p97 : CoverBook.AtBlocks record.model prior97 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT61To97.t97.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT61To97.t97 (by exact fun _ h => h))
def prior98 : List Block := [⟨992,1,26928⟩,⟨18453,1,1599⟩]
theorem p98 : CoverBook.AtBlocks record.model prior98 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT98To137.t98.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT98To137.t98 (by exact fun _ h => h))
def prior99 : List Block := [⟨2338,2,14067⟩,⟨24597,1,196671⟩]
private def next99 : List Block := []
theorem p99 : CoverBook.AtBlocks record.model prior99 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next99) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next99] at h)
def prior100 : List Block := [⟨2400,2,26352⟩,⟨24597,1,196671⟩]
private def next100 : List Block := []
theorem p100 : CoverBook.AtBlocks record.model prior100 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next100) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next100] at h)
def prior101 : List Block := [⟨8194,2,208899⟩,⟨18741,1,1743⟩]
private def next101 : List Block := [⟨33416,1,121292⟩,⟨33928,1,121676⟩,⟨37384,1,122252⟩,⟨37896,1,122636⟩,⟨66184,1,186828⟩,⟨66696,1,187212⟩,⟨70152,1,187788⟩,⟨70664,1,188172⟩]
theorem p101 : CoverBook.AtBlocks record.model prior101 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next101) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,121292⟩::prior101) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33928,1,121676⟩::prior101) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act2 (prior:=⟨37384,1,122252⟩::prior101) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act4 (prior:=⟨37896,1,122636⟩::prior101) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨66184,1,186828⟩::prior101) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨66696,1,187212⟩::prior101) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act2) (prior:=⟨70152,1,187788⟩::prior101) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act4) (prior:=⟨70664,1,188172⟩::prior101) (dest:=prior62) (by decide +kernel) p62),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior102 : List Block := [⟨8194,2,208899⟩,⟨51485,1,120563⟩]
private def next102 : List Block := [⟨672,1,2544⟩,⟨1184,1,2928⟩,⟨4640,1,3504⟩,⟨5152,1,3888⟩]
theorem p102 : CoverBook.AtBlocks record.model prior102 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next102) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior102) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1184,1,2928⟩::prior102) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act2 (prior:=⟨4640,1,3504⟩::prior102) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act4 (prior:=⟨5152,1,3888⟩::prior102) (dest:=prior43) (by decide +kernel) p43),(by simp)⟩)⟩)⟩)⟩)
def prior103 : List Block := [⟨8194,2,208899⟩,⟨51541,1,124671⟩]
private def next103 : List Block := [⟨66184,1,186828⟩,⟨66696,1,187212⟩,⟨70152,1,187788⟩,⟨70664,1,188172⟩]
theorem p103 : CoverBook.AtBlocks record.model prior103 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next103) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨66184,1,186828⟩::prior103) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨66696,1,187212⟩::prior103) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act2) (prior:=⟨70152,1,187788⟩::prior103) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act4) (prior:=⟨70664,1,188172⟩::prior103) (dest:=prior64) (by decide +kernel) p64),(by simp)⟩)⟩)⟩)⟩)
def prior104 : List Block := [⟨8224,2,196656⟩,⟨18711,1,14076⟩]
private def next104 : List Block := []
theorem p104 : CoverBook.AtBlocks record.model prior104 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next104) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next104] at h)
def prior105 : List Block := [⟨8224,2,196656⟩,⟨18773,1,26367⟩]
private def next105 : List Block := []
theorem p105 : CoverBook.AtBlocks record.model prior105 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next105) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next105] at h)
def prior106 : List Block := [⟨8256,2,221184⟩,⟨18741,1,1743⟩]
private def next106 : List Block := [⟨33410,1,113091⟩,⟨33922,1,113475⟩,⟨37378,1,114051⟩,⟨37890,1,114435⟩,⟨66178,1,178627⟩,⟨66690,1,179011⟩,⟨70146,1,179587⟩,⟨70658,1,179971⟩]
theorem p106 : CoverBook.AtBlocks record.model prior106 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next106) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33410,1,113091⟩::prior106) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33922,1,113475⟩::prior106) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act2 (prior:=⟨37378,1,114051⟩::prior106) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act4 (prior:=⟨37890,1,114435⟩::prior106) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨66178,1,178627⟩::prior106) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨66690,1,179011⟩::prior106) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act2) (prior:=⟨70146,1,179587⟩::prior106) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act4) (prior:=⟨70658,1,179971⟩::prior106) (dest:=prior66) (by decide +kernel) p66),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior107 : List Block := [⟨8256,2,221184⟩,⟨51479,1,112380⟩]
private def next107 : List Block := [⟨66184,1,186828⟩,⟨66696,1,187212⟩,⟨70152,1,187788⟩,⟨70664,1,188172⟩]
theorem p107 : CoverBook.AtBlocks record.model prior107 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next107) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act8) (prior:=⟨66184,1,186828⟩::prior107) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act8) (prior:=⟨66696,1,187212⟩::prior107) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act2) SelfS2P1L12G1x2x4x8.act8) (prior:=⟨70152,1,187788⟩::prior107) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act4) SelfS2P1L12G1x2x4x8.act8) (prior:=⟨70664,1,188172⟩::prior107) (dest:=prior68) (by decide +kernel) p68),(by simp)⟩)⟩)⟩)⟩)
def prior108 : List Block := [⟨8866,1,211443⟩,⟨18453,1,1599⟩]
theorem p108 : CoverBook.AtBlocks record.model prior108 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT98To137.t108.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT98To137.t108 (by exact fun _ h => h))
def prior109 : List Block := [⟨8928,1,223728⟩,⟨18453,1,1599⟩]
theorem p109 : CoverBook.AtBlocks record.model prior109 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT98To137.t109.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT98To137.t109 (by exact fun _ h => h))
def prior110 : List Block := [⟨16661,1,255⟩,⟨37890,1,114435⟩]
theorem p110 : CoverBook.AtBlocks record.model prior110 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT98To137.t110.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT98To137.t110 (by exact fun _ h => h))
def prior111 : List Block := [⟨16661,1,255⟩,⟨37920,1,102192⟩]
theorem p111 : CoverBook.AtBlocks record.model prior111 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT98To137.t111.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT98To137.t111 (by exact fun _ h => h))
def prior112 : List Block := [⟨16661,1,255⟩,⟨37952,1,126720⟩]
private def next112 : List Block := [⟨672,1,2544⟩,⟨2080,2,1584⟩,⟨8866,1,211443⟩,⟨8872,1,219644⟩,⟨10274,2,210483⟩,⟨10280,2,218684⟩,⟨68258,1,180211⟩,⟨68264,1,188412⟩,⟨76458,1,126975⟩]
theorem p112 : CoverBook.AtBlocks record.model prior112 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next112) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior112) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act4 (prior:=⟨2080,2,1584⟩::prior112) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8866,1,211443⟩::prior112) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act8 (prior:=⟨8872,1,219644⟩::prior112) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act4 (prior:=⟨10274,2,210483⟩::prior112) (dest:=prior70) (by decide +kernel) p70),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act4 SelfS2P1L12G1x2x4x8.act8) (prior:=⟨10280,2,218684⟩::prior112) (dest:=prior70) (by decide +kernel) p70),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨68258,1,180211⟩::prior112) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act8) (prior:=⟨68264,1,188412⟩::prior112) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨76458,1,126975⟩::prior112) (dest:=prior73) (by decide +kernel) p73),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior113 : List Block := [⟨16661,1,255⟩,⟨39970,1,112947⟩]
theorem p113 : CoverBook.AtBlocks record.model prior113 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT98To137.t113.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT98To137.t113 (by exact fun _ h => h))
def prior114 : List Block := [⟨16661,1,255⟩,⟨40032,1,125232⟩]
theorem p114 : CoverBook.AtBlocks record.model prior114 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT98To137.t114.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT98To137.t114 (by exact fun _ h => h))
def prior115 : List Block := [⟨16661,1,255⟩,⟨46090,1,192271⟩]
theorem p115 : CoverBook.AtBlocks record.model prior115 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT98To137.t115.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT98To137.t115 (by exact fun _ h => h))
def prior116 : List Block := [⟨16661,1,255⟩,⟨46146,1,188163⟩]
theorem p116 : CoverBook.AtBlocks record.model prior116 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT98To137.t116.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT98To137.t116 (by exact fun _ h => h))
def prior117 : List Block := [⟨16661,1,255⟩,⟨48170,1,190783⟩]
theorem p117 : CoverBook.AtBlocks record.model prior117 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT98To137.t117.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT98To137.t117 (by exact fun _ h => h))
def prior118 : List Block := [⟨16661,1,255⟩,⟨48202,1,166159⟩]
theorem p118 : CoverBook.AtBlocks record.model prior118 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT98To137.t118.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT98To137.t118 (by exact fun _ h => h))
def prior119 : List Block := [⟨16661,1,255⟩,⟨48226,1,186675⟩]
theorem p119 : CoverBook.AtBlocks record.model prior119 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT98To137.t119.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT98To137.t119 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L12.Guided
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L12.Guided.p119
