import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L156C11ZEGL174To494
import PolygonDissection.ExteriorHeavyParts.S2P1L156C11ZEGT3To18
import PolygonDissection.ExteriorHeavyParts.S2P1L156Charge11
import PolygonDissection.ExteriorHeavyParts.S2P1L156Data
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L156G16
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L156G1x2x4x8
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L156.GroupedCharge11
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨320,2,123072⟩,⟨5122,1,3843⟩,⟨35496,1,180220⟩,⟨90133,1,217151⟩]
private def terminal0 : RejectedPartition record.model := ⟨HeavyS2P1L156.C11ZEGL174To494.c494,HeavyS2P1L156.C11ZEGL174To494.rejects _ (by decide +kernel)⟩
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G1x2x4x8.act4) (dest:=terminal0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal0 (by exact fun _ h => h))
def prior1 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨73064,1,211452⟩]
private def terminal1 : RejectedPartition record.model := ⟨HeavyS2P1L156.C11ZEGL174To494.c174,HeavyS2P1L156.C11ZEGL174To494.rejects _ (by decide +kernel)⟩
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act1 (dest:=terminal1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1 (by exact fun _ h => h))
def prior2 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨72552,1,211836⟩]
private def terminal2 : RejectedPartition record.model := ⟨HeavyS2P1L156.C11ZEGL174To494.c187,HeavyS2P1L156.C11ZEGL174To494.rejects _ (by decide +kernel)⟩
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act1 (dest:=terminal2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2 (by exact fun _ h => h))
def prior3 : List Block := [⟨320,2,123072⟩,⟨642,1,2499⟩,⟨57365,1,208959⟩]
theorem p3 : CoverBook.AtBlocks record.model prior3 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L156.C11ZEGT3To18.t3 (fun _ h => h)
def prior4 : List Block := [⟨320,2,123072⟩,⟨35466,1,180175⟩,⟨90133,1,217151⟩]
private def next4 : List Block := [⟨5152,1,3888⟩]
theorem p4 : CoverBook.AtBlocks record.model prior4 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next4) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act8 (prior:=⟨5152,1,3888⟩::prior4) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior5 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨100648,2,222972⟩]
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L156.C11ZEGT3To18.t5 (fun _ h => h)
def prior6 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨100680,2,198348⟩]
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L156.C11ZEGT3To18.t6 (fun _ h => h)
def prior7 : List Block := [⟨642,1,2499⟩,⟨34824,2,177676⟩,⟨90133,1,217151⟩]
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L156.C11ZEGT3To18.t7 (fun _ h => h)
def prior8 : List Block := [⟨642,1,2499⟩,⟨35144,2,218828⟩,⟨90133,1,217151⟩]
theorem p8 : CoverBook.AtBlocks record.model prior8 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L156.C11ZEGT3To18.t8 (fun _ h => h)
def prior9 : List Block := [⟨962,1,125187⟩,⟨34824,2,177676⟩,⟨90133,1,217151⟩]
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L156.C11ZEGT3To18.t9 (fun _ h => h)
def prior10 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨100648,2,222972⟩]
theorem p10 : CoverBook.AtBlocks record.model prior10 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L156.C11ZEGT3To18.t10 (fun _ h => h)
def prior11 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨100680,2,198348⟩]
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L156.C11ZEGT3To18.t11 (fun _ h => h)
def prior12 : List Block := [⟨1154,1,2883⟩,⟨35144,2,218828⟩,⟨90133,1,217151⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L156.C11ZEGT3To18.t12 (fun _ h => h)
def prior13 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨67136,1,12928⟩]
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L156.C11ZEGT3To18.t13 (fun _ h => h)
def prior14 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨67906,2,210627⟩]
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L156.C11ZEGT3To18.t14 (fun _ h => h)
def prior15 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨68554,1,212751⟩]
private def next15 : List Block := [⟨5152,1,3888⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next15) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act4 SelfS2P1L156G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior15) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
def prior16 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨69066,1,212367⟩]
private def next16 : List Block := [⟨4640,1,3504⟩]
theorem p16 : CoverBook.AtBlocks record.model prior16 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next16) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act2 SelfS2P1L156G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior16) (dest:=prior2) (by decide +kernel) p2),(by simp)⟩)
def prior17 : List Block := [⟨24597,1,196671⟩,⟨33410,1,14787⟩,⟨67912,2,210636⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L156.C11ZEGT3To18.t17 (fun _ h => h)
def prior18 : List Block := [⟨24597,1,196671⟩,⟨33922,1,15171⟩,⟨67912,2,210636⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L156.C11ZEGT3To18.t18 (fun _ h => h)
def prior19 : List Block := [⟨320,2,123072⟩,⟨57365,1,208959⟩]
private def next19 : List Block := [⟨642,1,2499⟩,⟨648,1,2508⟩,⟨672,1,2544⟩,⟨68234,1,188367⟩,⟨68258,1,188403⟩,⟨68264,1,188412⟩]
theorem p19 : CoverBook.AtBlocks record.model prior19 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next19) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨642,1,2499⟩::prior19) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G16.act16 SelfS2P1L156G16.act16) (prior:=⟨648,1,2508⟩::prior19) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior19) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act1 (prior:=⟨68234,1,188367⟩::prior19) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G16.act16) (prior:=⟨68258,1,188403⟩::prior19) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G1x2x4x8.act8) (prior:=⟨68264,1,188412⟩::prior19) (dest:=prior4) (by decide +kernel) p4),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior20 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩]
private def next20 : List Block := [⟨67136,1,12928⟩,⟨67906,2,210627⟩,⟨67912,2,210636⟩,⟨67936,2,210672⟩,⟨68554,1,212751⟩,⟨68578,1,212787⟩,⟨68584,1,212796⟩,⟨69066,1,212367⟩,⟨69090,1,212403⟩,⟨69096,1,212412⟩,⟨69824,1,13376⟩,⟨72522,1,211791⟩,⟨72546,1,211827⟩,⟨72552,1,211836⟩,⟨73034,1,211407⟩,⟨73058,1,211443⟩,⟨73064,1,211452⟩]
theorem p20 : CoverBook.AtBlocks record.model prior20 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next20) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨67136,1,12928⟩::prior20) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨67906,2,210627⟩::prior20) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G16.act16 SelfS2P1L156G16.act16) (prior:=⟨67912,2,210636⟩::prior20) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act8 (prior:=⟨67936,2,210672⟩::prior20) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨68554,1,212751⟩::prior20) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G16.act16 (prior:=⟨68578,1,212787⟩::prior20) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act8 (prior:=⟨68584,1,212796⟩::prior20) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨69066,1,212367⟩::prior20) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G16.act16 (prior:=⟨69090,1,212403⟩::prior20) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act8 (prior:=⟨69096,1,212412⟩::prior20) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act2 (prior:=⟨69824,1,13376⟩::prior20) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act2 (prior:=⟨72522,1,211791⟩::prior20) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act2 SelfS2P1L156G16.act16) (prior:=⟨72546,1,211827⟩::prior20) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act2 SelfS2P1L156G1x2x4x8.act8) (prior:=⟨72552,1,211836⟩::prior20) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act4 (prior:=⟨73034,1,211407⟩::prior20) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act4 SelfS2P1L156G16.act16) (prior:=⟨73058,1,211443⟩::prior20) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act4 SelfS2P1L156G1x2x4x8.act8) (prior:=⟨73064,1,211452⟩::prior20) (dest:=prior15) (by decide +kernel) p15),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior21 : List Block := [⟨24597,1,196671⟩,⟨35138,2,218819⟩]
private def next21 : List Block := [⟨65536,2,20480⟩,⟨66184,1,22988⟩,⟨66208,1,23024⟩,⟨66696,1,23372⟩,⟨66720,1,23408⟩,⟨70152,1,23948⟩,⟨70176,1,23984⟩,⟨70664,1,24332⟩,⟨70688,1,24368⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 16)) (next:=next21) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act1 (prior:=⟨65536,2,20480⟩::prior21) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G16.act16) SelfS2P1L156G1x2x4x8.act8) (prior:=⟨66184,1,22988⟩::prior21) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G16.act16) (prior:=⟨66208,1,23024⟩::prior21) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G16.act16) SelfS2P1L156G1x2x4x8.act8) (prior:=⟨66696,1,23372⟩::prior21) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G16.act16) (prior:=⟨66720,1,23408⟩::prior21) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G1x2x4x8.act2) SelfS2P1L156G16.act16) SelfS2P1L156G1x2x4x8.act8) (prior:=⟨70152,1,23948⟩::prior21) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G1x2x4x8.act2) SelfS2P1L156G16.act16) (prior:=⟨70176,1,23984⟩::prior21) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G1x2x4x8.act4) SelfS2P1L156G16.act16) SelfS2P1L156G1x2x4x8.act8) (prior:=⟨70664,1,24332⟩::prior21) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G1x2x4x8.act4) SelfS2P1L156G16.act16) (prior:=⟨70688,1,24368⟩::prior21) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior22 : List Block := [⟨24597,1,196671⟩,⟨100618,2,222927⟩]
private def next22 : List Block := [⟨672,1,2544⟩,⟨1184,1,2928⟩,⟨4640,1,3504⟩,⟨5152,1,3888⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next22) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior22) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act8 (prior:=⟨1184,1,2928⟩::prior22) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act2 SelfS2P1L156G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior22) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act4 SelfS2P1L156G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior22) (dest:=prior5) (by decide +kernel) p5),(by simp)⟩)⟩)⟩)⟩)
def prior23 : List Block := [⟨24597,1,196671⟩,⟨100674,2,198339⟩]
private def next23 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next23) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G16.act16 SelfS2P1L156G1x2x4x8.act8) (prior:=⟨648,1,2508⟩::prior23) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G16.act16 SelfS2P1L156G1x2x4x8.act8) (prior:=⟨1160,1,2892⟩::prior23) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act2 SelfS2P1L156G16.act16) SelfS2P1L156G1x2x4x8.act8) (prior:=⟨4616,1,3468⟩::prior23) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act4 SelfS2P1L156G16.act16) SelfS2P1L156G1x2x4x8.act8) (prior:=⟨5128,1,3852⟩::prior23) (dest:=prior6) (by decide +kernel) p6),(by simp)⟩)⟩)⟩)⟩)
def prior24 : List Block := [⟨33026,2,110787⟩,⟨90133,1,217151⟩]
private def next24 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨7240,1,190732⟩,⟨7264,1,190768⟩]
theorem p24 : CoverBook.AtBlocks record.model prior24 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next24) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act4 SelfS2P1L156G16.act16) SelfS2P1L156G1x2x4x8.act8) (prior:=⟨5128,1,3852⟩::prior24) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act4 SelfS2P1L156G16.act16) (prior:=⟨5152,1,3888⟩::prior24) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act4 SelfS2P1L156G16.act16) SelfS2P1L156G1x2x4x8.act8) (prior:=⟨7240,1,190732⟩::prior24) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act4 SelfS2P1L156G16.act16) (prior:=⟨7264,1,190768⟩::prior24) (dest:=prior9) (by decide +kernel) p9),(by simp)⟩)⟩)⟩)⟩)
def prior25 : List Block := [⟨35138,2,218819⟩,⟨90133,1,217151⟩]
private def next25 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p25 : CoverBook.AtBlocks record.model prior25 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next25) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G16.act16 SelfS2P1L156G1x2x4x8.act8) (prior:=⟨648,1,2508⟩::prior25) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G16.act16 SelfS2P1L156G1x2x4x8.act8) (prior:=⟨1160,1,2892⟩::prior25) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act2 SelfS2P1L156G16.act16) SelfS2P1L156G1x2x4x8.act8) (prior:=⟨4616,1,3468⟩::prior25) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act4 SelfS2P1L156G16.act16) SelfS2P1L156G1x2x4x8.act8) (prior:=⟨5128,1,3852⟩::prior25) (dest:=prior8) (by decide +kernel) p8),(by simp)⟩)⟩)⟩)⟩)
def prior26 : List Block := [⟨16661,1,98559⟩]
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  FamilyAction.pull SelfS2P1L156G1x2x4x8.act4 prior26 (S2P1L156Charge11.closed (by decide +kernel))
def prior27 : List Block := [⟨24597,1,196671⟩]
private def next27 : List Block := [⟨32768,2,12288⟩,⟨35138,2,218819⟩,⟨35144,2,218828⟩,⟨35168,2,218864⟩,⟨65536,2,20480⟩,⟨67906,2,210627⟩,⟨67912,2,210636⟩,⟨67936,2,210672⟩,⟨100618,2,222927⟩,⟨100642,2,222963⟩,⟨100648,2,222972⟩,⟨100674,2,198339⟩,⟨100680,2,198348⟩,⟨100704,2,198384⟩]
theorem p27 : CoverBook.AtBlocks record.model prior27 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next27) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨32768,2,12288⟩::prior27) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨35138,2,218819⟩::prior27) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G16.act16 SelfS2P1L156G16.act16) (prior:=⟨35144,2,218828⟩::prior27) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act8 (prior:=⟨35168,2,218864⟩::prior27) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act1 (prior:=⟨65536,2,20480⟩::prior27) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act1 (prior:=⟨67906,2,210627⟩::prior27) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G16.act16) SelfS2P1L156G16.act16) (prior:=⟨67912,2,210636⟩::prior27) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G1x2x4x8.act8) (prior:=⟨67936,2,210672⟩::prior27) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨100618,2,222927⟩::prior27) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G16.act16 (prior:=⟨100642,2,222963⟩::prior27) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act8 (prior:=⟨100648,2,222972⟩::prior27) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨100674,2,198339⟩::prior27) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G16.act16 SelfS2P1L156G16.act16) (prior:=⟨100680,2,198348⟩::prior27) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act8 (prior:=⟨100704,2,198384⟩::prior27) (dest:=prior23) (by decide +kernel) p23),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior28 : List Block := [⟨49429,1,110847⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  FamilyAction.pull SelfS2P1L156G1x2x4x8.act4 prior28 (S2P1L156Charge11.closed (by decide +kernel))
def prior29 : List Block := [⟨51541,1,218879⟩]
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  FamilyAction.pull (FamilyAction.id record.model) prior29 (S2P1L156Charge11.closed (by decide +kernel))
def prior30 : List Block := [⟨57365,1,208959⟩]
private def next30 : List Block := [⟨320,2,123072⟩,⟨2112,2,189952⟩,⟨65794,2,118979⟩,⟨65800,2,118988⟩,⟨65824,2,119024⟩,⟨67586,2,185859⟩,⟨67592,2,185868⟩,⟨67616,2,185904⟩,⟨67906,2,210627⟩,⟨67912,2,210636⟩,⟨67936,2,210672⟩]
theorem p30 : CoverBook.AtBlocks record.model prior30 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next30) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨320,2,123072⟩::prior30) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act4 (prior:=⟨2112,2,189952⟩::prior30) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act1 (prior:=⟨65794,2,118979⟩::prior30) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G16.act16) SelfS2P1L156G16.act16) (prior:=⟨65800,2,118988⟩::prior30) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G1x2x4x8.act8) (prior:=⟨65824,2,119024⟩::prior30) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G1x2x4x8.act4) (prior:=⟨67586,2,185859⟩::prior30) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G1x2x4x8.act4) SelfS2P1L156G16.act16) SelfS2P1L156G16.act16) (prior:=⟨67592,2,185868⟩::prior30) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G1x2x4x8.act4) SelfS2P1L156G1x2x4x8.act8) (prior:=⟨67616,2,185904⟩::prior30) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L156G1x2x4x8.act1 (prior:=⟨67906,2,210627⟩::prior30) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G16.act16) SelfS2P1L156G16.act16) (prior:=⟨67912,2,210636⟩::prior30) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L156G1x2x4x8.act1 SelfS2P1L156G1x2x4x8.act8) (prior:=⟨67936,2,210672⟩::prior30) (dest:=prior25) (by decide +kernel) p25),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior31 : List Block := [⟨57685,1,184575⟩]
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  FamilyAction.pull SelfS2P1L156G1x2x4x8.act4 prior31 (S2P1L156Charge11.closed (by decide +kernel))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L156.GroupedCharge11
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L156.GroupedCharge11.p31
