import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L9Data
import PolygonDissection.ExteriorHeavyParts.S2P0L9ZEGL121To278
import PolygonDissection.ExteriorHeavyParts.S2P0L9ZEGT3To32
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L9G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L9.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,24624⟩,⟨117077,1,26367⟩]
private def terminal0 : RejectedPartition record.model := ⟨HeavyS2P0L9.ZEGL121To278.c278,HeavyS2P0L9.ZEGL121To278.rejects _ (by decide +kernel)⟩
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal0 (by exact fun _ h => h))
def prior1 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨16416,2,217136⟩,⟨108885,1,218879⟩]
private def terminal1 : RejectedPartition record.model := ⟨HeavyS2P0L9.ZEGL121To278.c266,HeavyS2P0L9.ZEGL121To278.rejects _ (by decide +kernel)⟩
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1 (by exact fun _ h => h))
def prior2 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨32768,2,98304⟩,⟨92533,1,100047⟩]
private def terminal2 : RejectedPartition record.model := ⟨HeavyS2P0L9.ZEGL121To278.c121,HeavyS2P0L9.ZEGL121To278.rejects _ (by decide +kernel)⟩
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L9G1x2x4x8.act1 SelfS2P0L9G1x2x4x8.act2) SelfS2P0L9G1x2x4x8.act4) (dest:=terminal2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2 (by exact fun _ h => h))
def prior3 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨117077,1,26367⟩]
theorem p3 : CoverBook.AtBlocks record.model prior3 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t3 (by exact fun _ h => h))
def prior4 : List Block := [⟨642,1,2499⟩,⟨16392,2,217100⟩,⟨108885,1,218879⟩]
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t4.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t4 (by exact fun _ h => h))
def prior5 : List Block := [⟨642,1,2499⟩,⟨32768,2,98304⟩,⟨92509,1,100083⟩]
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t5.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t5 (by exact fun _ h => h))
def prior6 : List Block := [⟨642,1,2499⟩,⟨40968,2,122892⟩,⟨84309,1,124671⟩]
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t6.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t6 (by exact fun _ h => h))
def prior7 : List Block := [⟨906,1,14607⟩,⟨32768,2,98304⟩,⟨92245,1,112191⟩]
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t7.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t7 (by exact fun _ h => h))
def prior8 : List Block := [⟨1154,1,2883⟩,⟨8200,2,24588⟩,⟨117077,1,26367⟩]
private def next8 : List Block := [⟨4640,1,3504⟩]
theorem p8 : CoverBook.AtBlocks record.model prior8 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next8) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L9G1x2x4x8.act2 SelfS2P0L9G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior8) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior9 : List Block := [⟨1154,1,2883⟩,⟨16392,2,217100⟩,⟨108885,1,218879⟩]
private def next9 : List Block := [⟨4640,1,3504⟩]
theorem p9 : CoverBook.AtBlocks record.model prior9 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next9) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L9G1x2x4x8.act2 SelfS2P0L9G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior9) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
def prior10 : List Block := [⟨1154,1,2883⟩,⟨32768,2,98304⟩,⟨92509,1,100083⟩]
private def next10 : List Block := [⟨4640,1,3504⟩]
theorem p10 : CoverBook.AtBlocks record.model prior10 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next10) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L9G1x2x4x8.act2 SelfS2P0L9G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior10) (dest:=prior2) (by decide +kernel) p2),(by simp)⟩)
def prior11 : List Block := [⟨1154,1,2883⟩,⟨40968,2,122892⟩,⟨84309,1,124671⟩]
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t11.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t11 (by exact fun _ h => h))
def prior12 : List Block := [⟨8194,2,24579⟩,⟨32768,2,98304⟩,⟨84309,1,124671⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t12.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t12 (by exact fun _ h => h))
def prior13 : List Block := [⟨8194,2,24579⟩,⟨33416,1,100812⟩,⟨84309,1,124671⟩]
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t13.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t13 (by exact fun _ h => h))
def prior14 : List Block := [⟨8194,2,24579⟩,⟨33928,1,101196⟩,⟨84309,1,124671⟩]
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t14.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t14 (by exact fun _ h => h))
def prior15 : List Block := [⟨8194,2,24579⟩,⟨37896,1,102156⟩,⟨84309,1,124671⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t15.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t15 (by exact fun _ h => h))
def prior16 : List Block := [⟨642,1,2499⟩,⟨59477,1,177727⟩]
theorem p16 : CoverBook.AtBlocks record.model prior16 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t16.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t16 (by exact fun _ h => h))
def prior17 : List Block := [⟨642,1,2499⟩,⟨125013,1,13887⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t17.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t17 (by exact fun _ h => h))
def prior18 : List Block := [⟨906,1,14607⟩,⟨59477,1,177727⟩]
private def next18 : List Block := [⟨65536,2,163840⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next18) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L9G1x2x4x8.act1 (prior:=⟨65536,2,163840⟩::prior18) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)
def prior19 : List Block := [⟨906,1,14607⟩,⟨125013,1,13887⟩]
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t19.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t19 (by exact fun _ h => h))
def prior20 : List Block := [⟨5122,1,3843⟩,⟨57685,1,164095⟩]
theorem p20 : CoverBook.AtBlocks record.model prior20 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t20.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t20 (by exact fun _ h => h))
def prior21 : List Block := [⟨5122,1,3843⟩,⟨123221,1,255⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t21.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t21 (by exact fun _ h => h))
def prior22 : List Block := [⟨7178,1,2319⟩,⟨57685,1,164095⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t22.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t22 (by exact fun _ h => h))
def prior23 : List Block := [⟨7178,1,2319⟩,⟨123221,1,255⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t23.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t23 (by exact fun _ h => h))
def prior24 : List Block := [⟨8194,2,24579⟩,⟨51541,1,190207⟩]
private def next24 : List Block := [⟨65536,2,163840⟩,⟨66184,1,166348⟩,⟨66208,1,166384⟩,⟨66696,1,166732⟩,⟨66720,1,166768⟩,⟨70152,1,167308⟩,⟨70176,1,167344⟩,⟨70664,1,167692⟩,⟨70688,1,167728⟩]
theorem p24 : CoverBook.AtBlocks record.model prior24 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 16)) (next:=next24) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L9G1x2x4x8.act1 (prior:=⟨65536,2,163840⟩::prior24) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L9G1x2x4x8.act1 (prior:=⟨66184,1,166348⟩::prior24) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L9G1x2x4x8.act1 SelfS2P0L9G1x2x4x8.act4) SelfS2P0L9G1x2x4x8.act8) (prior:=⟨66208,1,166384⟩::prior24) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L9G1x2x4x8.act1 (prior:=⟨66696,1,166732⟩::prior24) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L9G1x2x4x8.act1 SelfS2P0L9G1x2x4x8.act4) SelfS2P0L9G1x2x4x8.act8) (prior:=⟨66720,1,166768⟩::prior24) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L9G1x2x4x8.act1 SelfS2P0L9G1x2x4x8.act2) (prior:=⟨70152,1,167308⟩::prior24) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp SelfS2P0L9G1x2x4x8.act1 SelfS2P0L9G1x2x4x8.act2) SelfS2P0L9G1x2x4x8.act4) SelfS2P0L9G1x2x4x8.act8) (prior:=⟨70176,1,167344⟩::prior24) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L9G1x2x4x8.act1 (prior:=⟨70664,1,167692⟩::prior24) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L9G1x2x4x8.act1 SelfS2P0L9G1x2x4x8.act4) SelfS2P0L9G1x2x4x8.act8) (prior:=⟨70688,1,167728⟩::prior24) (dest:=prior15) (by decide +kernel) p15),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior25 : List Block := [⟨8194,2,24579⟩,⟨117077,1,26367⟩]
private def next25 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p25 : CoverBook.AtBlocks record.model prior25 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next25) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L9G1x2x4x8.act8 SelfS2P0L9G1x2x4x8.act4) (prior:=⟨648,1,2508⟩::prior25) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L9G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior25) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L9G1x2x4x8.act8 SelfS2P0L9G1x2x4x8.act4) (prior:=⟨1160,1,2892⟩::prior25) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L9G1x2x4x8.act8 (prior:=⟨1184,1,2928⟩::prior25) (dest:=prior8) (by decide +kernel) p8),(by simp)⟩)⟩)⟩)⟩)
def prior26 : List Block := [⟨16386,2,217091⟩,⟨108885,1,218879⟩]
private def next26 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p26 : CoverBook.AtBlocks record.model prior26 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next26) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L9G1x2x4x8.act8 SelfS2P0L9G1x2x4x8.act4) (prior:=⟨648,1,2508⟩::prior26) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L9G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior26) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L9G1x2x4x8.act8 SelfS2P0L9G1x2x4x8.act4) (prior:=⟨1160,1,2892⟩::prior26) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L9G1x2x4x8.act8 (prior:=⟨1184,1,2928⟩::prior26) (dest:=prior9) (by decide +kernel) p9),(by simp)⟩)⟩)⟩)⟩)
def prior27 : List Block := [⟨32768,2,98304⟩,⟨84309,1,124671⟩]
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t27.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t27 (by exact fun _ h => h))
def prior28 : List Block := [⟨32768,2,98304⟩,⟨92503,1,100092⟩]
private def next28 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next28) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L9G1x2x4x8.act8 SelfS2P0L9G1x2x4x8.act4) (prior:=⟨648,1,2508⟩::prior28) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L9G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior28) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L9G1x2x4x8.act8 SelfS2P0L9G1x2x4x8.act4) (prior:=⟨1160,1,2892⟩::prior28) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L9G1x2x4x8.act8 (prior:=⟨1184,1,2928⟩::prior28) (dest:=prior10) (by decide +kernel) p10),(by simp)⟩)⟩)⟩)⟩)
def prior29 : List Block := [⟨33410,1,100803⟩,⟨92245,1,112191⟩]
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t29.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t29 (by exact fun _ h => h))
def prior30 : List Block := [⟨33674,1,112911⟩,⟨92245,1,112191⟩]
theorem p30 : CoverBook.AtBlocks record.model prior30 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t30.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t30 (by exact fun _ h => h))
def prior31 : List Block := [⟨37890,1,102147⟩,⟨90453,1,98559⟩]
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L9.ZEGT3To32.t31.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L9.ZEGT3To32.t31 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L9.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L9.Grouped.p31
