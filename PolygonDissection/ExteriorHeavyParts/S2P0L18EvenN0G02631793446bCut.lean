import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L18Data
import PolygonDissection.ExteriorHeavyParts.S2P0L18EGL98To278
import PolygonDissection.ExteriorHeavyParts.S2P0L18EGT5To51
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L18G1x2x4
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,24624⟩,⟨117077,1,26367⟩]
private def terminal0 : RejectedPartition record.model := ⟨HeavyS2P0L18.EGL98To278.c278,HeavyS2P0L18.EGL98To278.rejects _ (by decide +kernel)⟩
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal0 (by exact fun _ h => h))
def prior1 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨16416,2,196656⟩,⟨108885,1,198399⟩]
private def terminal1 : RejectedPartition record.model := ⟨HeavyS2P0L18.EGL98To278.c266,HeavyS2P0L18.EGL98To278.rejects _ (by decide +kernel)⟩
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1 (by exact fun _ h => h))
def prior2 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨32768,2,118784⟩,⟨92533,1,120527⟩]
private def terminal2 : RejectedPartition record.model := ⟨HeavyS2P0L18.EGL98To278.c253,HeavyS2P0L18.EGL98To278.rejects _ (by decide +kernel)⟩
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act1 SelfS2P0L18G1x2x4.act2) (dest:=terminal2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2 (by exact fun _ h => h))
def prior3 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨51541,1,190207⟩,⟨73760,2,188464⟩]
private def terminal3 : RejectedPartition record.model := ⟨HeavyS2P0L18.EGL98To278.c98,HeavyS2P0L18.EGL98To278.rejects _ (by decide +kernel)⟩
theorem p3 : CoverBook.AtBlocks record.model prior3 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal3 (by exact fun _ h => h))
def prior4 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨59765,1,165583⟩,⟨65536,2,163840⟩]
private def terminal4 : RejectedPartition record.model := ⟨HeavyS2P0L18.EGL98To278.c211,HeavyS2P0L18.EGL98To278.rejects _ (by decide +kernel)⟩
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act1 SelfS2P0L18G1x2x4.act2) (dest:=terminal4.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal4 (by exact fun _ h => h))
def prior5 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨117077,1,26367⟩]
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t5.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t5 (by exact fun _ h => h))
def prior6 : List Block := [⟨642,1,2499⟩,⟨16392,2,196620⟩,⟨108885,1,198399⟩]
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t6.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t6 (by exact fun _ h => h))
def prior7 : List Block := [⟨642,1,2499⟩,⟨18773,1,210687⟩,⟨106504,2,208908⟩]
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t7.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t7 (by exact fun _ h => h))
def prior8 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨32768,2,118784⟩]
theorem p8 : CoverBook.AtBlocks record.model prior8 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t8.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t8 (by exact fun _ h => h))
def prior9 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨65800,2,176332⟩]
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t9.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t9 (by exact fun _ h => h))
def prior10 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨98568,2,221388⟩]
theorem p10 : CoverBook.AtBlocks record.model prior10 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t10.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t10 (by exact fun _ h => h))
def prior11 : List Block := [⟨642,1,2499⟩,⟨32768,2,118784⟩,⟨92509,1,120563⟩]
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t11.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t11 (by exact fun _ h => h))
def prior12 : List Block := [⟨642,1,2499⟩,⟨51541,1,190207⟩,⟨73736,2,188428⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t12.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t12 (by exact fun _ h => h))
def prior13 : List Block := [⟨642,1,2499⟩,⟨59741,1,165619⟩,⟨65536,2,163840⟩]
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t13.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t13 (by exact fun _ h => h))
def prior14 : List Block := [⟨906,1,14607⟩,⟨59477,1,177727⟩,⟨65536,2,163840⟩]
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t14.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t14 (by exact fun _ h => h))
def prior15 : List Block := [⟨1154,1,2883⟩,⟨8200,2,24588⟩,⟨117077,1,26367⟩]
private def next15 : List Block := [⟨4640,1,3504⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next15) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act1 SelfS2P0L18G1x2x4.act4) (prior:=⟨4640,1,3504⟩::prior15) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior16 : List Block := [⟨1154,1,2883⟩,⟨16392,2,196620⟩,⟨108885,1,198399⟩]
private def next16 : List Block := [⟨4640,1,3504⟩]
theorem p16 : CoverBook.AtBlocks record.model prior16 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next16) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act1 SelfS2P0L18G1x2x4.act4) (prior:=⟨4640,1,3504⟩::prior16) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
def prior17 : List Block := [⟨1154,1,2883⟩,⟨18773,1,210687⟩,⟨106504,2,208908⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t17.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t17 (by exact fun _ h => h))
def prior18 : List Block := [⟨1154,1,2883⟩,⟨32768,2,118784⟩,⟨92509,1,120563⟩]
private def next18 : List Block := [⟨4640,1,3504⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next18) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act1 SelfS2P0L18G1x2x4.act4) (prior:=⟨4640,1,3504⟩::prior18) (dest:=prior2) (by decide +kernel) p2),(by simp)⟩)
def prior19 : List Block := [⟨1154,1,2883⟩,⟨51541,1,190207⟩,⟨73736,2,188428⟩]
private def next19 : List Block := [⟨4640,1,3504⟩]
theorem p19 : CoverBook.AtBlocks record.model prior19 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next19) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act1 SelfS2P0L18G1x2x4.act4) (prior:=⟨4640,1,3504⟩::prior19) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)
def prior20 : List Block := [⟨1154,1,2883⟩,⟨59741,1,165619⟩,⟨65536,2,163840⟩]
private def next20 : List Block := [⟨4640,1,3504⟩]
theorem p20 : CoverBook.AtBlocks record.model prior20 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next20) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act1 SelfS2P0L18G1x2x4.act4) (prior:=⟨4640,1,3504⟩::prior20) (dest:=prior4) (by decide +kernel) p4),(by simp)⟩)
def prior21 : List Block := [⟨8194,2,24579⟩,⟨51541,1,190207⟩,⟨65536,2,163840⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t21.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t21 (by exact fun _ h => h))
def prior22 : List Block := [⟨8194,2,24579⟩,⟨51541,1,190207⟩,⟨66184,1,166348⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t22.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t22 (by exact fun _ h => h))
def prior23 : List Block := [⟨8194,2,24579⟩,⟨51541,1,190207⟩,⟨66696,1,166732⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t23.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t23 (by exact fun _ h => h))
def prior24 : List Block := [⟨8194,2,24579⟩,⟨51541,1,190207⟩,⟨70664,1,167692⟩]
theorem p24 : CoverBook.AtBlocks record.model prior24 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t24.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t24 (by exact fun _ h => h))
def prior25 : List Block := [⟨18773,1,210687⟩,⟨32768,2,118784⟩,⟨73730,2,188419⟩]
theorem p25 : CoverBook.AtBlocks record.model prior25 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t25.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t25 (by exact fun _ h => h))
def prior26 : List Block := [⟨18773,1,210687⟩,⟨33410,1,121283⟩,⟨73736,2,188428⟩]
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t26.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t26 (by exact fun _ h => h))
def prior27 : List Block := [⟨18773,1,210687⟩,⟨33922,1,121667⟩,⟨73736,2,188428⟩]
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t27.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t27 (by exact fun _ h => h))
def prior28 : List Block := [⟨18773,1,210687⟩,⟨37890,1,122627⟩,⟨73736,2,188428⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t28.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t28 (by exact fun _ h => h))
def prior29 : List Block := [⟨26709,1,222783⟩,⟨32768,2,118784⟩,⟨66442,1,178447⟩]
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t29.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t29 (by exact fun _ h => h))
def prior30 : List Block := [⟨26709,1,222783⟩,⟨33410,1,121283⟩,⟨65800,2,176332⟩]
theorem p30 : CoverBook.AtBlocks record.model prior30 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t30.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t30 (by exact fun _ h => h))
def prior31 : List Block := [⟨642,1,2499⟩,⟨59477,1,177727⟩]
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t31.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t31 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.Even.p31
