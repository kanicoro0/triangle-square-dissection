import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L22Data
import PolygonDissection.ExteriorHeavyParts.S2P0L22ZEGL329To986
import PolygonDissection.ExteriorHeavyParts.S2P0L22ZEGT4To39
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L22G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,24624⟩,⟨248149,1,26367⟩]
private def terminal0 : RejectedPartition record.model := ⟨HeavyS2P0L22.ZEGL329To986.c986,HeavyS2P0L22.ZEGL329To986.rejects _ (by decide +kernel)⟩
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal0 (by exact fun _ h => h))
def prior1 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨16416,2,196656⟩,⟨239957,1,198399⟩]
private def terminal1 : RejectedPartition record.model := ⟨HeavyS2P0L22.ZEGL329To986.c974,HeavyS2P0L22.ZEGL329To986.rejects _ (by decide +kernel)⟩
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1 (by exact fun _ h => h))
def prior2 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨49184,2,217136⟩,⟨207189,1,218879⟩]
private def terminal2 : RejectedPartition record.model := ⟨HeavyS2P0L22.ZEGL329To986.c878,HeavyS2P0L22.ZEGL329To986.rejects _ (by decide +kernel)⟩
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2 (by exact fun _ h => h))
def prior3 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨92533,1,186063⟩,⟨163840,2,184320⟩]
private def terminal3 : RejectedPartition record.model := ⟨HeavyS2P0L22.ZEGL329To986.c329,HeavyS2P0L22.ZEGL329To986.rejects _ (by decide +kernel)⟩
theorem p3 : CoverBook.AtBlocks record.model prior3 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act2 SelfS2P0L22G1x2x4x8.act4) (dest:=terminal3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal3 (by exact fun _ h => h))
def prior4 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨248149,1,26367⟩]
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t4 (fun _ h => h)
def prior5 : List Block := [⟨642,1,2499⟩,⟨16392,2,196620⟩,⟨239957,1,198399⟩]
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t5 (fun _ h => h)
def prior6 : List Block := [⟨642,1,2499⟩,⟨18773,1,210687⟩,⟨237576,2,208908⟩]
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t6 (fun _ h => h)
def prior7 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨65800,2,110796⟩]
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t7 (fun _ h => h)
def prior8 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨98304,2,118784⟩]
theorem p8 : CoverBook.AtBlocks record.model prior8 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t8 (fun _ h => h)
def prior9 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨229640,2,221388⟩]
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t9 (fun _ h => h)
def prior10 : List Block := [⟨642,1,2499⟩,⟨32768,2,20480⟩,⟨223581,1,22259⟩]
theorem p10 : CoverBook.AtBlocks record.model prior10 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t10 (fun _ h => h)
def prior11 : List Block := [⟨642,1,2499⟩,⟨49160,2,217100⟩,⟨207189,1,218879⟩]
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t11 (fun _ h => h)
def prior12 : List Block := [⟨642,1,2499⟩,⟨65536,2,98304⟩,⟨190813,1,100083⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t12 (fun _ h => h)
def prior13 : List Block := [⟨642,1,2499⟩,⟨73736,2,122892⟩,⟨182613,1,124671⟩]
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t13 (fun _ h => h)
def prior14 : List Block := [⟨642,1,2499⟩,⟨92509,1,186099⟩,⟨163840,2,184320⟩]
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t14 (fun _ h => h)
def prior15 : List Block := [⟨906,1,14607⟩,⟨65536,2,98304⟩,⟨190549,1,112191⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t15 (fun _ h => h)
def prior16 : List Block := [⟨1154,1,2883⟩,⟨8200,2,24588⟩,⟨248149,1,26367⟩]
private def next16 : List Block := [⟨4640,1,3504⟩]
theorem p16 : CoverBook.AtBlocks record.model prior16 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next16) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act2 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior16) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior17 : List Block := [⟨1154,1,2883⟩,⟨16392,2,196620⟩,⟨239957,1,198399⟩]
private def next17 : List Block := [⟨4640,1,3504⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next17) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act2 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior17) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
def prior18 : List Block := [⟨1154,1,2883⟩,⟨18773,1,210687⟩,⟨237576,2,208908⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t18 (fun _ h => h)
def prior19 : List Block := [⟨1154,1,2883⟩,⟨32768,2,20480⟩,⟨223581,1,22259⟩]
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t19 (fun _ h => h)
def prior20 : List Block := [⟨1154,1,2883⟩,⟨49160,2,217100⟩,⟨207189,1,218879⟩]
private def next20 : List Block := [⟨4640,1,3504⟩]
theorem p20 : CoverBook.AtBlocks record.model prior20 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next20) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act2 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior20) (dest:=prior2) (by decide +kernel) p2),(by simp)⟩)
def prior21 : List Block := [⟨1154,1,2883⟩,⟨65536,2,98304⟩,⟨190813,1,100083⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t21 (fun _ h => h)
def prior22 : List Block := [⟨1154,1,2883⟩,⟨73736,2,122892⟩,⟨182613,1,124671⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t22 (fun _ h => h)
def prior23 : List Block := [⟨1154,1,2883⟩,⟨92509,1,186099⟩,⟨163840,2,184320⟩]
private def next23 : List Block := [⟨4640,1,3504⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next23) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act2 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior23) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)
def prior24 : List Block := [⟨8194,2,24579⟩,⟨65536,2,98304⟩,⟨182613,1,124671⟩]
theorem p24 : CoverBook.AtBlocks record.model prior24 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t24 (fun _ h => h)
def prior25 : List Block := [⟨8194,2,24579⟩,⟨66184,1,100812⟩,⟨182613,1,124671⟩]
theorem p25 : CoverBook.AtBlocks record.model prior25 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t25 (fun _ h => h)
def prior26 : List Block := [⟨8194,2,24579⟩,⟨66696,1,101196⟩,⟨182613,1,124671⟩]
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t26 (fun _ h => h)
def prior27 : List Block := [⟨8194,2,24579⟩,⟨70664,1,102156⟩,⟨182613,1,124671⟩]
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t27 (fun _ h => h)
def prior28 : List Block := [⟨16386,2,196611⟩,⟨32768,2,20480⟩,⟨207189,1,218879⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t28 (fun _ h => h)
def prior29 : List Block := [⟨16386,2,196611⟩,⟨33416,1,22988⟩,⟨207189,1,218879⟩]
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t29 (fun _ h => h)
def prior30 : List Block := [⟨16386,2,196611⟩,⟨33928,1,23372⟩,⟨207189,1,218879⟩]
theorem p30 : CoverBook.AtBlocks record.model prior30 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t30 (fun _ h => h)
def prior31 : List Block := [⟨16386,2,196611⟩,⟨37896,1,24332⟩,⟨207189,1,218879⟩]
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t31 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.Grouped.p31
