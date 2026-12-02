import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L87Data
import PolygonDissection.ExteriorHeavyParts.S2P2L87ZEGL38To2190
import PolygonDissection.ExteriorHeavyParts.S2P2L87ZEGT0To48
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L87G1x2x4x8
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,99903⟩,⟨5128,1,3852⟩]
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT0To48.t0 (fun _ h => h)
def prior1 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,99903⟩,⟨128040,1,126780⟩]
private def terminal1 : RejectedPartition record.model := ⟨HeavyS2P2L87.ZEGL38To2190.c38,HeavyS2P2L87.ZEGL38To2190.rejects _ (by decide +kernel)⟩
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1 (by exact fun _ h => h))
def prior2 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨8928,1,223728⟩,⟨18453,1,112191⟩]
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT0To48.t2 (fun _ h => h)
def prior3 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨18453,1,112191⟩,⟨66240,1,190912⟩]
theorem p3 : CoverBook.AtBlocks record.model prior3 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT0To48.t3 (fun _ h => h)
def prior4 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨18453,1,112191⟩,⟨98976,1,186864⟩]
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT0To48.t4 (fun _ h => h)
def prior5 : List Block := [⟨258,2,195⟩,⟨8904,1,223692⟩,⟨18453,1,112191⟩,⟨103456,1,188208⟩]
private def terminal5 : RejectedPartition record.model := ⟨HeavyS2P2L87.ZEGL38To2190.c677,HeavyS2P2L87.ZEGL38To2190.rejects _ (by decide +kernel)⟩
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal5.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal5 (by exact fun _ h => h))
def prior6 : List Block := [⟨258,2,195⟩,⟨13384,1,225036⟩,⟨18453,1,112191⟩,⟨98976,1,186864⟩]
private def terminal6 : RejectedPartition record.model := ⟨HeavyS2P2L87.ZEGL38To2190.c679,HeavyS2P2L87.ZEGL38To2190.rejects _ (by decide +kernel)⟩
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal6.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal6 (by exact fun _ h => h))
def prior7 : List Block := [⟨258,2,195⟩,⟨18453,1,112191⟩,⟨46120,1,220988⟩,⟨66240,1,190912⟩]
private def terminal7 : RejectedPartition record.model := ⟨HeavyS2P2L87.ZEGL38To2190.c683,HeavyS2P2L87.ZEGL38To2190.rejects _ (by decide +kernel)⟩
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal7.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal7 (by exact fun _ h => h))
def prior8 : List Block := [⟨320,2,24768⟩,⟨2069,1,99903⟩,⟨25738,1,211791⟩,⟨102944,1,187824⟩]
private def terminal8 : RejectedPartition record.model := ⟨HeavyS2P2L87.ZEGL38To2190.c225,HeavyS2P2L87.ZEGL38To2190.rejects _ (by decide +kernel)⟩
theorem p8 : CoverBook.AtBlocks record.model prior8 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal8.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal8 (by exact fun _ h => h))
def prior9 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,196656⟩,⟨117077,1,198399⟩]
private def terminal9 : RejectedPartition record.model := ⟨HeavyS2P2L87.ZEGL38To2190.c2190,HeavyS2P2L87.ZEGL38To2190.rejects _ (by decide +kernel)⟩
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal9.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal9 (by exact fun _ h => h))
def prior10 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8256,2,221184⟩,⟨18741,1,112335⟩]
theorem p10 : CoverBook.AtBlocks record.model prior10 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT0To48.t10 (fun _ h => h)
def prior11 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8256,2,221184⟩,⟨117045,1,222927⟩]
private def terminal11 : RejectedPartition record.model := ⟨HeavyS2P2L87.ZEGL38To2190.c2154,HeavyS2P2L87.ZEGL38To2190.rejects _ (by decide +kernel)⟩
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act2 SelfS2P2L87G1x2x4x8.act4) (dest:=terminal11.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal11 (by exact fun _ h => h))
def prior12 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨18741,1,112335⟩,⟨98304,2,184320⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT0To48.t12 (fun _ h => h)
def prior13 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨18741,1,112335⟩,⟨106560,2,110592⟩]
private def terminal13 : RejectedPartition record.model := ⟨HeavyS2P2L87.ZEGL38To2190.c892,HeavyS2P2L87.ZEGL38To2190.rejects _ (by decide +kernel)⟩
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act2 SelfS2P2L87G1x2x4x8.act4) (dest:=terminal13.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal13 (by exact fun _ h => h))
def prior14 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨26997,1,186063⟩,⟨98304,2,184320⟩]
private def terminal14 : RejectedPartition record.model := ⟨HeavyS2P2L87.ZEGL38To2190.c1125,HeavyS2P2L87.ZEGL38To2190.rejects _ (by decide +kernel)⟩
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act2 SelfS2P2L87G1x2x4x8.act4) (dest:=terminal14.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal14 (by exact fun _ h => h))
def prior15 : List Block := [⟨1154,1,2883⟩,⟨8256,2,221184⟩,⟨18717,1,112371⟩,⟨102944,1,187824⟩]
private def terminal15 : RejectedPartition record.model := ⟨HeavyS2P2L87.ZEGL38To2190.c895,HeavyS2P2L87.ZEGL38To2190.rejects _ (by decide +kernel)⟩
theorem p15 : CoverBook.AtBlocks record.model prior15 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act8 SelfS2P2L87G1x2x4x8.act4) (dest:=terminal15.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal15 (by exact fun _ h => h))
def prior16 : List Block := [⟨1154,1,2883⟩,⟨12872,1,224652⟩,⟨18741,1,112335⟩,⟨98304,2,184320⟩]
private def terminal16 : RejectedPartition record.model := ⟨HeavyS2P2L87.ZEGL38To2190.c893,HeavyS2P2L87.ZEGL38To2190.rejects _ (by decide +kernel)⟩
theorem p16 : CoverBook.AtBlocks record.model prior16 :=
  FamilyAction.fromSubset SelfS2P2L87G1x2x4x8.act8 (dest:=terminal16.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal16 (by exact fun _ h => h))
def prior17 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,99903⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT0To48.t17 (fun _ h => h)
def prior18 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨18453,1,112191⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT0To48.t18 (fun _ h => h)
def prior19 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,99903⟩]
private def next19 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨128040,1,126780⟩]
theorem p19 : CoverBook.AtBlocks record.model prior19 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next19) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5128,1,3852⟩::prior19) (dest:=prior0) (by decide +kernel) p0),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act4 SelfS2P2L87G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior19) (dest:=prior0) (by decide +kernel) p0),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨128040,1,126780⟩::prior19) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)⟩)⟩)
def prior20 : List Block := [⟨258,2,195⟩,⟨2069,1,99903⟩,⟨17032,1,14796⟩]
theorem p20 : CoverBook.AtBlocks record.model prior20 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT0To48.t20 (fun _ h => h)
def prior21 : List Block := [⟨258,2,195⟩,⟨2069,1,99903⟩,⟨90824,1,121292⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT0To48.t21 (fun _ h => h)
def prior22 : List Block := [⟨258,2,195⟩,⟨2069,1,99903⟩,⟨123560,1,125436⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT0To48.t22 (fun _ h => h)
def prior23 : List Block := [⟨258,2,195⟩,⟨2069,1,99903⟩,⟨123592,1,100812⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT0To48.t23 (fun _ h => h)
def prior24 : List Block := [⟨258,2,195⟩,⟨8904,1,223692⟩,⟨18453,1,112191⟩]
private def next24 : List Block := [⟨5152,1,3888⟩,⟨103456,1,188208⟩]
theorem p24 : CoverBook.AtBlocks record.model prior24 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next24) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act4 SelfS2P2L87G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior24) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨103456,1,188208⟩::prior24) (dest:=prior5) (by decide +kernel) p5),(by simp)⟩)⟩)
def prior25 : List Block := [⟨258,2,195⟩,⟨18453,1,112191⟩,⟨41640,1,219644⟩]
theorem p25 : CoverBook.AtBlocks record.model prior25 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT0To48.t25 (fun _ h => h)
def prior26 : List Block := [⟨258,2,195⟩,⟨18453,1,112191⟩,⟨66240,1,190912⟩]
private def next26 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨46120,1,220988⟩]
theorem p26 : CoverBook.AtBlocks record.model prior26 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next26) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5128,1,3852⟩::prior26) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act4 SelfS2P2L87G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior26) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨46120,1,220988⟩::prior26) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)⟩)⟩)
def prior27 : List Block := [⟨258,2,195⟩,⟨18453,1,112191⟩,⟨98952,1,186828⟩]
private def next27 : List Block := [⟨5152,1,3888⟩,⟨13408,1,225072⟩]
theorem p27 : CoverBook.AtBlocks record.model prior27 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next27) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act4 SelfS2P2L87G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior27) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act4 SelfS2P2L87G1x2x4x8.act8) (prior:=⟨13408,1,225072⟩::prior27) (dest:=prior6) (by decide +kernel) p6),(by simp)⟩)⟩)
def prior28 : List Block := [⟨258,2,195⟩,⟨18453,1,112191⟩,⟨107208,1,113100⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT0To48.t28 (fun _ h => h)
def prior29 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨2069,1,99903⟩]
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT0To48.t29 (fun _ h => h)
def prior30 : List Block := [⟨320,2,24768⟩,⟨2069,1,99903⟩,⟨25738,1,211791⟩]
private def next30 : List Block := [⟨102944,1,187824⟩]
theorem p30 : CoverBook.AtBlocks record.model prior30 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next30) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨102944,1,187824⟩::prior30) (dest:=prior8) (by decide +kernel) p8),(by simp)⟩)
def prior31 : List Block := [⟨320,2,24768⟩,⟨2069,1,99903⟩,⟨83074,1,179011⟩]
private def next31 : List Block := [⟨45608,1,220604⟩]
theorem p31 : CoverBook.AtBlocks record.model prior31 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next31) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P2L87G1x2x4x8.act1 SelfS2P2L87G1x2x4x8.act2) SelfS2P2L87G1x2x4x8.act4) (prior:=⟨45608,1,220604⟩::prior31) (dest:=prior8) (by decide +kernel) p8),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.Grouped.p31
