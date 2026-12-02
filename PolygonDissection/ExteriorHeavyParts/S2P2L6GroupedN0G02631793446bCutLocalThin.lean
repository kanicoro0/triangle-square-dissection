import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L6Data
import PolygonDissection.ExteriorHeavyParts.S2P2L6ZEGL297To441
import PolygonDissection.ExteriorHeavyParts.S2P2L6ZEGT4To36
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L6G1x2x4
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨288,2,240⟩,⟨704,1,27072⟩,⟨18453,1,99903⟩,⟨46090,1,126735⟩]
private def terminal0 : RejectedPartition record.model := ⟨HeavyS2P2L6.ZEGL297To441.c432,HeavyS2P2L6.ZEGL297To441.rejects _ (by decide +kernel)⟩
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal0 (by exact fun _ h => h))
def prior1 : List Block := [⟨1184,1,2928⟩,⟨8194,2,208899⟩,⟨18717,1,120563⟩,⟨37440,1,191872⟩]
private def terminal1 : RejectedPartition record.model := ⟨HeavyS2P2L6.ZEGL297To441.c437,HeavyS2P2L6.ZEGL297To441.rejects _ (by decide +kernel)⟩
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (dest:=terminal1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1 (by exact fun _ h => h))
def prior2 : List Block := [⟨1184,1,2928⟩,⟨8256,2,221184⟩,⟨18711,1,112380⟩,⟨37384,1,187788⟩]
private def terminal2 : RejectedPartition record.model := ⟨HeavyS2P2L6.ZEGL297To441.c441,HeavyS2P2L6.ZEGL297To441.rejects _ (by decide +kernel)⟩
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  FamilyAction.fromSubset SelfS2P2L6G1x2x4.act2 (dest:=terminal2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2 (by exact fun _ h => h))
def prior3 : List Block := [⟨2357,1,1743⟩,⟨8256,2,221184⟩,⟨17538,1,113475⟩,⟨37384,1,187788⟩]
private def terminal3 : RejectedPartition record.model := ⟨HeavyS2P2L6.ZEGL297To441.c297,HeavyS2P2L6.ZEGL297To441.rejects _ (by decide +kernel)⟩
theorem p3 : CoverBook.AtBlocks record.model prior3 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal3 (by exact fun _ h => h))
def prior4 : List Block := [⟨258,2,12483⟩,⟨672,1,2544⟩,⟨18453,1,99903⟩]
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t4 (fun _ h => h)
def prior5 : List Block := [⟨258,2,12483⟩,⟨2069,1,1599⟩,⟨25288,1,178636⟩]
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t5 (fun _ h => h)
def prior6 : List Block := [⟨258,2,12483⟩,⟨2069,1,1599⟩,⟨29768,1,179980⟩]
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t6 (fun _ h => h)
def prior7 : List Block := [⟨258,2,12483⟩,⟨2069,1,1599⟩,⟨58056,1,14796⟩]
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t7 (fun _ h => h)
def prior8 : List Block := [⟨258,2,12483⟩,⟨2069,1,1599⟩,⟨62536,1,16140⟩]
theorem p8 : CoverBook.AtBlocks record.model prior8 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t8 (fun _ h => h)
def prior9 : List Block := [⟨258,2,12483⟩,⟨5152,1,3888⟩,⟨18453,1,99903⟩]
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t9 (fun _ h => h)
def prior10 : List Block := [⟨258,2,12483⟩,⟨9384,1,220028⟩,⟨18453,1,99903⟩]
theorem p10 : CoverBook.AtBlocks record.model prior10 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t10 (fun _ h => h)
def prior11 : List Block := [⟨258,2,12483⟩,⟨9440,1,224112⟩,⟨18453,1,99903⟩]
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t11 (fun _ h => h)
def prior12 : List Block := [⟨288,2,240⟩,⟨642,1,14787⟩,⟨2069,1,1599⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t12 (fun _ h => h)
def prior13 : List Block := [⟨288,2,240⟩,⟨642,1,14787⟩,⟨18453,1,99903⟩]
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t13 (fun _ h => h)
def prior14 : List Block := [⟨288,2,240⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩]
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t14 (fun _ h => h)
def prior15 : List Block := [⟨288,2,240⟩,⟨704,1,27072⟩,⟨18453,1,99903⟩]
private def next15 : List Block := [⟨46090,1,126735⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next15) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨46090,1,126735⟩::prior15) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior16 : List Block := [⟨288,2,240⟩,⟨2069,1,1599⟩,⟨17026,1,113091⟩]
theorem p16 : CoverBook.AtBlocks record.model prior16 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t16 (fun _ h => h)
def prior17 : List Block := [⟨288,2,240⟩,⟨2069,1,1599⟩,⟨17088,1,125376⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t17 (fun _ h => h)
def prior18 : List Block := [⟨288,2,240⟩,⟨2069,1,1599⟩,⟨25226,1,190927⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t18 (fun _ h => h)
def prior19 : List Block := [⟨288,2,240⟩,⟨2069,1,1599⟩,⟨25282,1,186819⟩]
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t19 (fun _ h => h)
def prior20 : List Block := [⟨288,2,240⟩,⟨2069,1,1599⟩,⟨57994,1,27087⟩]
theorem p20 : CoverBook.AtBlocks record.model prior20 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t20 (fun _ h => h)
def prior21 : List Block := [⟨288,2,240⟩,⟨2069,1,1599⟩,⟨58050,1,22979⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t21 (fun _ h => h)
def prior22 : List Block := [⟨288,2,240⟩,⟨10263,1,210492⟩,⟨17032,1,121292⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t22 (fun _ h => h)
def prior23 : List Block := [⟨288,2,240⟩,⟨10263,1,210492⟩,⟨21512,1,122636⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t23 (fun _ h => h)
def prior24 : List Block := [⟨288,2,240⟩,⟨10325,1,222783⟩,⟨17026,1,113091⟩]
theorem p24 : CoverBook.AtBlocks record.model prior24 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t24 (fun _ h => h)
def prior25 : List Block := [⟨288,2,240⟩,⟨18453,1,99903⟩,⟨41610,1,125391⟩]
theorem p25 : CoverBook.AtBlocks record.model prior25 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t25 (fun _ h => h)
def prior26 : List Block := [⟨288,2,240⟩,⟨18453,1,99903⟩,⟨41666,1,121283⟩]
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t26 (fun _ h => h)
def prior27 : List Block := [⟨320,2,24768⟩,⟨672,1,2544⟩,⟨2069,1,1599⟩]
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t27 (fun _ h => h)
def prior28 : List Block := [⟨320,2,24768⟩,⟨672,1,2544⟩,⟨18453,1,99903⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t28 (fun _ h => h)
def prior29 : List Block := [⟨320,2,24768⟩,⟨2069,1,1599⟩,⟨17056,1,100848⟩]
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t29 (fun _ h => h)
def prior30 : List Block := [⟨320,2,24768⟩,⟨2069,1,1599⟩,⟨25226,1,190927⟩]
theorem p30 : CoverBook.AtBlocks record.model prior30 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t30 (fun _ h => h)
def prior31 : List Block := [⟨320,2,24768⟩,⟨2069,1,1599⟩,⟨57994,1,27087⟩]
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT4To36.t31 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.Grouped.p31
