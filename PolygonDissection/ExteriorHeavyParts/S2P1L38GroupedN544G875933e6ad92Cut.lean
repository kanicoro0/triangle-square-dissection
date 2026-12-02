import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN160G2cf7cb1b74faCut
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN192Gc86862422163Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN224G902b517c5e7eCut
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN256G3a02576d3920Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN288Gcfac0aa0a9b7CutEmpty
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN352Ga2cfe7543fd4Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN384G76f9f00fb12eCut
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN96G69b435085b58Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L38ZEGT529To576
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L38G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior544 : List Block := [⟨57365,1,217151⟩,⟨65794,2,110787⟩]
private def next544 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨7208,1,2364⟩,⟨136256,1,192256⟩,⟨138312,1,190732⟩,⟨138336,1,190768⟩]
theorem p544 : CoverBook.AtBlocks record.model prior544 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next544) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨5128,1,3852⟩::prior544) (dest:=prior163) (by decide +kernel) p163),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act4 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior544) (dest:=prior163) (by decide +kernel) p163),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨7208,1,2364⟩::prior544) (dest:=prior198) (by decide +kernel) p198),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨136256,1,192256⟩::prior544) (dest:=prior386) (by decide +kernel) p386),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨138312,1,190732⟩::prior544) (dest:=prior387) (by decide +kernel) p387),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨138336,1,190768⟩::prior544) (dest:=prior387) (by decide +kernel) p387),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior545 : List Block := [⟨57365,1,217151⟩,⟨65856,2,123072⟩]
private def next545 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨2728,1,4092⟩,⟨131714,1,178627⟩,⟨133770,1,180175⟩,⟨133794,1,180211⟩]
theorem p545 : CoverBook.AtBlocks record.model prior545 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next545) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior545) (dest:=prior162) (by decide +kernel) p162),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior545) (dest:=prior162) (by decide +kernel) p162),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2728,1,4092⟩::prior545) (dest:=prior252) (by decide +kernel) p252),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨131714,1,178627⟩::prior545) (dest:=prior388) (by decide +kernel) p388),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨133770,1,180175⟩::prior545) (dest:=prior389) (by decide +kernel) p389),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨133794,1,180211⟩::prior545) (dest:=prior389) (by decide +kernel) p389),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior546 : List Block := [⟨57365,1,217151⟩,⟨67850,2,112335⟩]
private def next546 : List Block := [⟨672,1,2544⟩,⟨1184,1,2928⟩,⟨4640,1,3504⟩,⟨5152,1,3888⟩]
theorem p546 : CoverBook.AtBlocks record.model prior546 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next546) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior546) (dest:=prior164) (by decide +kernel) p164),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨1184,1,2928⟩::prior546) (dest:=prior225) (by decide +kernel) p225),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act2 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior546) (dest:=prior225) (by decide +kernel) p225),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act4 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior546) (dest:=prior164) (by decide +kernel) p164),(by simp)⟩)⟩)⟩)⟩)
def prior547 : List Block := [⟨57365,1,217151⟩,⟨67912,2,124620⟩]
private def next547 : List Block := [⟨131714,1,178627⟩,⟨132226,1,179011⟩,⟨135682,1,179587⟩,⟨136194,1,179971⟩]
theorem p547 : CoverBook.AtBlocks record.model prior547 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next547) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨131714,1,178627⟩::prior547) (dest:=prior390) (by decide +kernel) p390),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨132226,1,179011⟩::prior547) (dest:=prior391) (by decide +kernel) p391),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act1 SelfS2P1L38G1x2x4x8.act2) (prior:=⟨135682,1,179587⟩::prior547) (dest:=prior391) (by decide +kernel) p391),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act1 SelfS2P1L38G1x2x4x8.act4) (prior:=⟨136194,1,179971⟩::prior547) (dest:=prior390) (by decide +kernel) p390),(by simp)⟩)⟩)⟩)⟩)
def prior548 : List Block := [⟨57365,1,217151⟩,⟨198978,2,218819⟩]
private def next548 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p548 : CoverBook.AtBlocks record.model prior548 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next548) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior548) (dest:=prior165) (by decide +kernel) p165),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior548) (dest:=prior226) (by decide +kernel) p226),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act2 (prior:=⟨4616,1,3468⟩::prior548) (dest:=prior226) (by decide +kernel) p226),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨5128,1,3852⟩::prior548) (dest:=prior165) (by decide +kernel) p165),(by simp)⟩)⟩)⟩)⟩)
def prior549 : List Block := [⟨57629,1,217331⟩,⟨67586,2,112131⟩]
private def next549 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨132256,1,166768⟩,⟨135712,1,167344⟩]
theorem p549 : CoverBook.AtBlocks record.model prior549 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next549) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior549) (dest:=prior166) (by decide +kernel) p166),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act4 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior549) (dest:=prior167) (by decide +kernel) p167),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨132256,1,166768⟩::prior549) (dest:=prior393) (by decide +kernel) p393),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act1 SelfS2P1L38G1x2x4x8.act2) (prior:=⟨135712,1,167344⟩::prior549) (dest:=prior393) (by decide +kernel) p393),(by simp)⟩)⟩)⟩)⟩)
def prior550 : List Block := [⟨57629,1,217331⟩,⟨67648,2,124416⟩]
private def next550 : List Block := [⟨1154,1,15171⟩,⟨4610,1,15747⟩,⟨131714,1,178627⟩,⟨136194,1,179971⟩]
theorem p550 : CoverBook.AtBlocks record.model prior550 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next550) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior550) (dest:=prior209) (by decide +kernel) p209),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act2 (prior:=⟨4610,1,15747⟩::prior550) (dest:=prior209) (by decide +kernel) p209),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨131714,1,178627⟩::prior550) (dest:=prior392) (by decide +kernel) p392),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨136194,1,179971⟩::prior550) (dest:=prior394) (by decide +kernel) p394),(by simp)⟩)⟩)⟩)⟩)
def prior551 : List Block := [⟨65536,2,98304⟩,⟨158039,1,120572⟩]
theorem p551 : CoverBook.AtBlocks record.model prior551 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT529To576.t551.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT529To576.t551 (by exact fun _ h => h))
def prior552 : List Block := [⟨65536,2,98304⟩,⟨190751,1,124656⟩]
theorem p552 : CoverBook.AtBlocks record.model prior552 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT529To576.t552.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT529To576.t552 (by exact fun _ h => h))
def prior553 : List Block := [⟨65536,2,98304⟩,⟨190807,1,100092⟩]
private def next553 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p553 : CoverBook.AtBlocks record.model prior553 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next553) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior553) (dest:=prior168) (by decide +kernel) p168),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior553) (dest:=prior227) (by decide +kernel) p227),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act2 (prior:=⟨4616,1,3468⟩::prior553) (dest:=prior227) (by decide +kernel) p227),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨5128,1,3852⟩::prior553) (dest:=prior168) (by decide +kernel) p168),(by simp)⟩)⟩)⟩)⟩)
def prior554 : List Block := [⟨65536,2,98304⟩,⟨190813,1,112371⟩]
private def next554 : List Block := [⟨642,1,14787⟩,⟨1154,1,15171⟩,⟨4610,1,15747⟩,⟨5122,1,16131⟩]
theorem p554 : CoverBook.AtBlocks record.model prior554 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next554) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior554) (dest:=prior125) (by decide +kernel) p125),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior554) (dest:=prior210) (by decide +kernel) p210),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act2 (prior:=⟨4610,1,15747⟩::prior554) (dest:=prior210) (by decide +kernel) p210),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨5122,1,16131⟩::prior554) (dest:=prior125) (by decide +kernel) p125),(by simp)⟩)⟩)⟩)⟩)
def prior555 : List Block := [⟨65794,2,110787⟩,⟨182293,1,185919⟩]
private def next555 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1216,1,27456⟩,⟨8904,1,223692⟩,⟨8928,1,223728⟩,⟨9384,1,199548⟩]
theorem p555 : CoverBook.AtBlocks record.model prior555 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next555) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior555) (dest:=prior169) (by decide +kernel) p169),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior555) (dest:=prior169) (by decide +kernel) p169),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1216,1,27456⟩::prior555) (dest:=prior236) (by decide +kernel) p236),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8904,1,223692⟩::prior555) (dest:=prior299) (by decide +kernel) p299),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨8928,1,223728⟩::prior555) (dest:=prior299) (by decide +kernel) p299),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9384,1,199548⟩::prior555) (dest:=prior304) (by decide +kernel) p304),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior556 : List Block := [⟨65856,2,123072⟩,⟨182293,1,185919⟩]
private def next556 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1154,1,15171⟩,⟨8842,1,211407⟩,⟨8866,1,211443⟩,⟨9384,1,199548⟩]
theorem p556 : CoverBook.AtBlocks record.model prior556 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next556) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior556) (dest:=prior170) (by decide +kernel) p170),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior556) (dest:=prior170) (by decide +kernel) p170),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior556) (dest:=prior211) (by decide +kernel) p211),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8842,1,211407⟩::prior556) (dest:=prior297) (by decide +kernel) p297),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨8866,1,211443⟩::prior556) (dest:=prior297) (by decide +kernel) p297),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9384,1,199548⟩::prior556) (dest:=prior305) (by decide +kernel) p305),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior557 : List Block := [⟨66178,1,113091⟩,⟨190549,1,112191⟩]
theorem p557 : CoverBook.AtBlocks record.model prior557 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT529To576.t557.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT529To576.t557 (by exact fun _ h => h))
def prior558 : List Block := [⟨66184,1,100812⟩,⟨190487,1,124476⟩]
theorem p558 : CoverBook.AtBlocks record.model prior558 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT529To576.t558.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT529To576.t558 (by exact fun _ h => h))
def prior559 : List Block := [⟨66184,1,100812⟩,⟨190549,1,112191⟩]
theorem p559 : CoverBook.AtBlocks record.model prior559 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT529To576.t559.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT529To576.t559 (by exact fun _ h => h))
def prior560 : List Block := [⟨66240,1,125376⟩,⟨190487,1,124476⟩]
theorem p560 : CoverBook.AtBlocks record.model prior560 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT529To576.t560.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT529To576.t560 (by exact fun _ h => h))
def prior561 : List Block := [⟨66442,1,112911⟩,⟨190549,1,112191⟩]
theorem p561 : CoverBook.AtBlocks record.model prior561 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT529To576.t561.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT529To576.t561 (by exact fun _ h => h))
def prior562 : List Block := [⟨66472,1,100668⟩,⟨190487,1,124476⟩]
theorem p562 : CoverBook.AtBlocks record.model prior562 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT529To576.t562.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT529To576.t562 (by exact fun _ h => h))
def prior563 : List Block := [⟨66472,1,100668⟩,⟨190549,1,112191⟩]
theorem p563 : CoverBook.AtBlocks record.model prior563 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT529To576.t563.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT529To576.t563 (by exact fun _ h => h))
def prior564 : List Block := [⟨66504,1,125196⟩,⟨190487,1,124476⟩]
theorem p564 : CoverBook.AtBlocks record.model prior564 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT529To576.t564.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT529To576.t564 (by exact fun _ h => h))
def prior565 : List Block := [⟨74050,2,184515⟩,⟨149525,1,165439⟩]
private def next565 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨33416,1,22988⟩,⟨33440,1,23024⟩]
theorem p565 : CoverBook.AtBlocks record.model prior565 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next565) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior565) (dest:=prior171) (by decide +kernel) p171),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior565) (dest:=prior171) (by decide +kernel) p171),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,22988⟩::prior565) (dest:=prior371) (by decide +kernel) p371),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨33440,1,23024⟩::prior565) (dest:=prior371) (by decide +kernel) p371),(by simp)⟩)⟩)⟩)⟩)
def prior566 : List Block := [⟨74050,2,184515⟩,⟨182293,1,185919⟩]
private def next566 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p566 : CoverBook.AtBlocks record.model prior566 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next566) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior566) (dest:=prior172) (by decide +kernel) p172),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior566) (dest:=prior172) (by decide +kernel) p172),(by simp)⟩)⟩)
def prior567 : List Block := [⟨82197,1,98559⟩,⟨172034,2,122883⟩]
private def next567 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨5184,1,28416⟩,⟨7208,1,2364⟩,⟨7240,1,26892⟩,⟨7264,1,26928⟩]
theorem p567 : CoverBook.AtBlocks record.model prior567 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next567) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨5128,1,3852⟩::prior567) (dest:=prior174) (by decide +kernel) p174),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act4 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior567) (dest:=prior174) (by decide +kernel) p174),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨5184,1,28416⟩::prior567) (dest:=prior191) (by decide +kernel) p191),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨7208,1,2364⟩::prior567) (dest:=prior199) (by decide +kernel) p199),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨7240,1,26892⟩::prior567) (dest:=prior201) (by decide +kernel) p201),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act4 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨7264,1,26928⟩::prior567) (dest:=prior201) (by decide +kernel) p201),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior568 : List Block := [⟨82197,1,98559⟩,⟨172096,2,110592⟩]
theorem p568 : CoverBook.AtBlocks record.model prior568 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT529To576.t568.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT529To576.t568 (by exact fun _ h => h))
def prior569 : List Block := [⟨82197,1,98559⟩,⟨174090,2,124431⟩]
theorem p569 : CoverBook.AtBlocks record.model prior569 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT529To576.t569.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT529To576.t569 (by exact fun _ h => h))
def prior570 : List Block := [⟨82197,1,98559⟩,⟨174146,2,99843⟩]
private def next570 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p570 : CoverBook.AtBlocks record.model prior570 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next570) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior570) (dest:=prior173) (by decide +kernel) p173),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior570) (dest:=prior173) (by decide +kernel) p173),(by simp)⟩)⟩)
def prior571 : List Block := [⟨82197,1,98559⟩,⟨174152,2,112140⟩]
private def next571 : List Block := [⟨642,1,14787⟩,⟨5122,1,16131⟩]
theorem p571 : CoverBook.AtBlocks record.model prior571 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next571) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior571) (dest:=prior126) (by decide +kernel) p126),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨5122,1,16131⟩::prior571) (dest:=prior127) (by decide +kernel) p127),(by simp)⟩)⟩)
def prior572 : List Block := [⟨84247,1,112380⟩,⟨163840,2,184320⟩]
private def next572 : List Block := [⟨8256,2,221184⟩,⟨8904,1,223692⟩,⟨8928,1,223728⟩,⟨9416,1,224076⟩,⟨9440,1,224112⟩,⟨12872,1,224652⟩,⟨12896,1,224688⟩,⟨13384,1,225036⟩,⟨13408,1,225072⟩]
theorem p572 : CoverBook.AtBlocks record.model prior572 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next572) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior572) (dest:=prior287) (by decide +kernel) p287),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8904,1,223692⟩::prior572) (dest:=prior300) (by decide +kernel) p300),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨8928,1,223728⟩::prior572) (dest:=prior300) (by decide +kernel) p300),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9416,1,224076⟩::prior572) (dest:=prior308) (by decide +kernel) p308),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨9440,1,224112⟩::prior572) (dest:=prior308) (by decide +kernel) p308),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act2 (prior:=⟨12872,1,224652⟩::prior572) (dest:=prior308) (by decide +kernel) p308),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act2 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨12896,1,224688⟩::prior572) (dest:=prior308) (by decide +kernel) p308),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨13384,1,225036⟩::prior572) (dest:=prior300) (by decide +kernel) p300),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act4 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨13408,1,225072⟩::prior572) (dest:=prior300) (by decide +kernel) p300),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior573 : List Block := [⟨84247,1,112380⟩,⟨172096,2,110592⟩]
private def next573 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p573 : CoverBook.AtBlocks record.model prior573 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next573) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior573) (dest:=prior175) (by decide +kernel) p175),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior573) (dest:=prior228) (by decide +kernel) p228),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act2 (prior:=⟨4616,1,3468⟩::prior573) (dest:=prior228) (by decide +kernel) p228),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨5128,1,3852⟩::prior573) (dest:=prior175) (by decide +kernel) p175),(by simp)⟩)⟩)⟩)⟩)
def prior574 : List Block := [⟨84253,1,100083⟩,⟨172034,2,122883⟩]
private def next574 : List Block := [⟨704,1,27072⟩,⟨1216,1,27456⟩,⟨4672,1,28032⟩,⟨5184,1,28416⟩]
theorem p574 : CoverBook.AtBlocks record.model prior574 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next574) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior574) (dest:=prior192) (by decide +kernel) p192),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1216,1,27456⟩::prior574) (dest:=prior237) (by decide +kernel) p237),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act2 (prior:=⟨4672,1,28032⟩::prior574) (dest:=prior237) (by decide +kernel) p237),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨5184,1,28416⟩::prior574) (dest:=prior192) (by decide +kernel) p192),(by simp)⟩)⟩)⟩)⟩)
def prior575 : List Block := [⟨84253,1,100083⟩,⟨172096,2,110592⟩]
theorem p575 : CoverBook.AtBlocks record.model prior575 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT529To576.t575.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT529To576.t575 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped.p575
