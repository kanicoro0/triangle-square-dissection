import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L12Data
import PolygonDissection.ExteriorHeavyParts.S2P1L12GuidedN0G33d8962ae075CutEmpty
import PolygonDissection.ExteriorHeavyParts.S2P1L12GuidedN24G5bd41ecd244bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L12QGT61To97
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L12G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L12.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior72 : List Block := [⟨16661,1,255⟩,⟨35490,1,114675⟩,⟨70720,1,192256⟩]
theorem p72 : CoverBook.AtBlocks record.model prior72 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT61To97.t72.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT61To97.t72 (by exact fun _ h => h))
def prior73 : List Block := [⟨16661,1,255⟩,⟨37952,1,126720⟩,⟨76458,1,126975⟩]
private def next73 : List Block := []
theorem p73 : CoverBook.AtBlocks record.model prior73 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next73) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next73] at h)
def prior74 : List Block := [⟨18711,1,14076⟩,⟨32768,2,98304⟩,⟨74440,1,113100⟩]
theorem p74 : CoverBook.AtBlocks record.model prior74 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT61To97.t74.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT61To97.t74 (by exact fun _ h => h))
def prior75 : List Block := [⟨18711,1,14076⟩,⟨32768,2,98304⟩,⟨74952,1,113484⟩]
theorem p75 : CoverBook.AtBlocks record.model prior75 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT61To97.t75.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT61To97.t75 (by exact fun _ h => h))
def prior76 : List Block := [⟨18741,1,1743⟩,⟨32768,2,98304⟩,⟨74434,1,121283⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT61To97.t76.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT61To97.t76 (by exact fun _ h => h))
def prior77 : List Block := [⟨18741,1,1743⟩,⟨32768,2,98304⟩,⟨74946,1,121667⟩]
theorem p77 : CoverBook.AtBlocks record.model prior77 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT61To97.t77.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT61To97.t77 (by exact fun _ h => h))
def prior78 : List Block := [⟨18773,1,26367⟩,⟨32768,2,98304⟩,⟨74378,1,125391⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT61To97.t78.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT61To97.t78 (by exact fun _ h => h))
def prior79 : List Block := [⟨18773,1,26367⟩,⟨32768,2,98304⟩,⟨74890,1,125775⟩]
theorem p79 : CoverBook.AtBlocks record.model prior79 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT61To97.t79.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT61To97.t79 (by exact fun _ h => h))
def prior80 : List Block := [⟨24855,1,209148⟩,⟨33416,1,121292⟩,⟨67648,2,189952⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT61To97.t80.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT61To97.t80 (by exact fun _ h => h))
def prior81 : List Block := [⟨24855,1,209148⟩,⟨33952,1,101232⟩,⟨67592,2,185868⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT61To97.t81.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT61To97.t81 (by exact fun _ h => h))
def prior82 : List Block := [⟨24855,1,209148⟩,⟨34880,2,124416⟩,⟨70664,1,188172⟩]
theorem p82 : CoverBook.AtBlocks record.model prior82 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT61To97.t82.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT61To97.t82 (by exact fun _ h => h))
def prior83 : List Block := [⟨24917,1,221439⟩,⟨33952,1,101232⟩,⟨67586,2,177667⟩]
theorem p83 : CoverBook.AtBlocks record.model prior83 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT61To97.t83.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT61To97.t83 (by exact fun _ h => h))
def prior84 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩]
private def next84 : List Block := [⟨1216,1,27456⟩,⟨3680,1,25776⟩,⟨4672,1,28032⟩,⟨6368,1,25200⟩,⟨99904,1,221824⟩,⟨101064,1,212940⟩,⟨101600,1,224624⟩,⟨102592,1,222272⟩,⟨105056,1,224176⟩,⟨105544,1,211212⟩]
theorem p84 : CoverBook.AtBlocks record.model prior84 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next84) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1216,1,27456⟩::prior84) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨3680,1,25776⟩::prior84) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act2 (prior:=⟨4672,1,28032⟩::prior84) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act2 (prior:=⟨6368,1,25200⟩::prior84) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨99904,1,221824⟩::prior84) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨101064,1,212940⟩::prior84) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨101600,1,224624⟩::prior84) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act2 (prior:=⟨102592,1,222272⟩::prior84) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act2 (prior:=⟨105056,1,224176⟩::prior84) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨105544,1,211212⟩::prior84) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior85 : List Block := [⟨258,2,12483⟩,⟨26677,1,198159⟩]
theorem p85 : CoverBook.AtBlocks record.model prior85 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT61To97.t85.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT61To97.t85 (by exact fun _ h => h))
def prior86 : List Block := [⟨258,2,12483⟩,⟨51221,1,99903⟩]
private def next86 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨9384,1,220028⟩,⟨9440,1,224112⟩,⟨12840,1,220604⟩,⟨12896,1,224688⟩]
theorem p86 : CoverBook.AtBlocks record.model prior86 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next86) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior86) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior86) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9384,1,220028⟩::prior86) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9440,1,224112⟩::prior86) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act2 (prior:=⟨12840,1,220604⟩::prior86) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act2 (prior:=⟨12896,1,224688⟩::prior86) (dest:=prior12) (by decide +kernel) p12),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior87 : List Block := [⟨288,2,240⟩,⟨24597,1,196671⟩]
private def next87 : List Block := [⟨642,1,14787⟩,⟨648,1,22988⟩,⟨704,1,27072⟩,⟨101002,1,225231⟩,⟨101058,1,221123⟩,⟨101064,1,212940⟩]
theorem p87 : CoverBook.AtBlocks record.model prior87 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next87) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior87) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act8 (prior:=⟨648,1,22988⟩::prior87) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior87) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨101002,1,225231⟩::prior87) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨101058,1,221123⟩::prior87) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act8 (prior:=⟨101064,1,212940⟩::prior87) (dest:=prior25) (by decide +kernel) p25),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior88 : List Block := [⟨288,2,240⟩,⟨26647,1,210492⟩]
private def next88 : List Block := [⟨33416,1,121292⟩,⟨37896,1,122636⟩,⟨66184,1,186828⟩,⟨70664,1,188172⟩]
theorem p88 : CoverBook.AtBlocks record.model prior88 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next88) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,121292⟩::prior88) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37896,1,122636⟩::prior88) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨66184,1,186828⟩::prior88) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨70664,1,188172⟩::prior88) (dest:=prior27) (by decide +kernel) p27),(by simp)⟩)⟩)⟩)⟩)
def prior89 : List Block := [⟨288,2,240⟩,⟨26709,1,222783⟩]
private def next89 : List Block := [⟨33410,1,113091⟩,⟨33416,1,121292⟩,⟨66178,1,178627⟩,⟨66184,1,186828⟩]
theorem p89 : CoverBook.AtBlocks record.model prior89 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next89) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33410,1,113091⟩::prior89) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act8 (prior:=⟨33416,1,121292⟩::prior89) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨66178,1,178627⟩::prior89) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act8) (prior:=⟨66184,1,186828⟩::prior89) (dest:=prior28) (by decide +kernel) p28),(by simp)⟩)⟩)⟩)⟩)
def prior90 : List Block := [⟨288,2,240⟩,⟨51221,1,99903⟩]
private def next90 : List Block := [⟨642,1,14787⟩,⟨648,1,22988⟩,⟨704,1,27072⟩,⟨74378,1,125391⟩,⟨74434,1,121283⟩,⟨74440,1,113100⟩]
theorem p90 : CoverBook.AtBlocks record.model prior90 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next90) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior90) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act8 (prior:=⟨648,1,22988⟩::prior90) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior90) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨74378,1,125391⟩::prior90) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨74434,1,121283⟩::prior90) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act8) (prior:=⟨74440,1,113100⟩::prior90) (dest:=prior30) (by decide +kernel) p30),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior91 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩]
private def next91 : List Block := [⟨672,1,2544⟩,⟨2080,2,1584⟩,⟨3618,1,13491⟩,⟨3624,1,21692⟩,⟨5152,1,3888⟩,⟨6306,1,12915⟩,⟨6312,1,21116⟩,⟨101538,1,212339⟩,⟨101544,1,220540⟩,⟨104994,1,211891⟩,⟨105000,1,220092⟩]
theorem p91 : CoverBook.AtBlocks record.model prior91 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next91) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior91) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act4 (prior:=⟨2080,2,1584⟩::prior91) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨3618,1,13491⟩::prior91) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act8 (prior:=⟨3624,1,21692⟩::prior91) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior91) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act2 (prior:=⟨6306,1,12915⟩::prior91) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act2 SelfS2P1L12G1x2x4x8.act8) (prior:=⟨6312,1,21116⟩::prior91) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨101538,1,212339⟩::prior91) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act8 (prior:=⟨101544,1,220540⟩::prior91) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act2 (prior:=⟨104994,1,211891⟩::prior91) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act2 SelfS2P1L12G1x2x4x8.act8) (prior:=⟨105000,1,220092⟩::prior91) (dest:=prior37) (by decide +kernel) p37),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior92 : List Block := [⟨320,2,24768⟩,⟨26677,1,198159⟩]
private def next92 : List Block := [⟨33922,1,113475⟩,⟨37378,1,114051⟩,⟨66690,1,179011⟩,⟨70146,1,179587⟩]
theorem p92 : CoverBook.AtBlocks record.model prior92 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next92) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33922,1,113475⟩::prior92) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act2 (prior:=⟨37378,1,114051⟩::prior92) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨66690,1,179011⟩::prior92) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act2) (prior:=⟨70146,1,179587⟩::prior92) (dest:=prior38) (by decide +kernel) p38),(by simp)⟩)⟩)⟩)⟩)
def prior93 : List Block := [⟨320,2,24768⟩,⟨51221,1,99903⟩]
private def next93 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨9378,1,211827⟩,⟨9384,1,220028⟩,⟨12834,1,212403⟩,⟨12840,1,220604⟩]
theorem p93 : CoverBook.AtBlocks record.model prior93 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next93) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior93) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior93) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9378,1,211827⟩::prior93) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act8 (prior:=⟨9384,1,220028⟩::prior93) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act2 (prior:=⟨12834,1,212403⟩::prior93) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act2 SelfS2P1L12G1x2x4x8.act8) (prior:=⟨12840,1,220604⟩::prior93) (dest:=prior36) (by decide +kernel) p36),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior94 : List Block := [⟨642,1,14787⟩,⟨18453,1,1599⟩]
theorem p94 : CoverBook.AtBlocks record.model prior94 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT61To97.t94.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT61To97.t94 (by exact fun _ h => h))
def prior95 : List Block := [⟨672,1,2544⟩,⟨18453,1,1599⟩]
theorem p95 : CoverBook.AtBlocks record.model prior95 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT61To97.t95.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT61To97.t95 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L12.Guided
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L12.Guided.p95
