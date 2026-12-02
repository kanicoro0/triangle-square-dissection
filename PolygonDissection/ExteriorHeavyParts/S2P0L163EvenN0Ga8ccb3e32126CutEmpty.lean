import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L163Data
import PolygonDissection.ExteriorHeavyParts.S2P0L163EGL104To104
import PolygonDissection.ExteriorHeavyParts.S2P0L163EGT1To26
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L163G1x2x4
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L163.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨16416,2,24624⟩,⟨43349,1,26367⟩]
private def terminal0 : RejectedPartition record.model := ⟨HeavyS2P0L163.EGL104To104.c104,HeavyS2P0L163.EGL104To104.rejects _ (by decide +kernel)⟩
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal0 (by exact fun _ h => h))
def prior1 : List Block := [⟨642,1,2499⟩,⟨16392,2,24588⟩,⟨43349,1,26367⟩]
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t1 (by exact fun _ h => h))
def prior2 : List Block := [⟨642,1,2499⟩,⟨18773,1,63231⟩,⟨40968,2,61452⟩]
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t2 (by exact fun _ h => h))
def prior3 : List Block := [⟨1154,1,2883⟩,⟨16392,2,24588⟩,⟨43349,1,26367⟩]
private def next3 : List Block := [⟨4640,1,3504⟩]
theorem p3 : CoverBook.AtBlocks record.model prior3 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next3) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act1 SelfS2P0L163G1x2x4.act4) (prior:=⟨4640,1,3504⟩::prior3) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior4 : List Block := [⟨1154,1,2883⟩,⟨18773,1,63231⟩,⟨40968,2,61452⟩]
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t4.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t4 (by exact fun _ h => h))
def prior5 : List Block := [⟨8194,2,12291⟩,⟨18773,1,63231⟩,⟨32768,2,49152⟩]
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t5.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t5 (by exact fun _ h => h))
def prior6 : List Block := [⟨8194,2,12291⟩,⟨18773,1,63231⟩,⟨33416,1,51660⟩]
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t6.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t6 (by exact fun _ h => h))
def prior7 : List Block := [⟨8194,2,12291⟩,⟨18773,1,63231⟩,⟨33928,1,52044⟩]
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t7.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t7 (by exact fun _ h => h))
def prior8 : List Block := [⟨8194,2,12291⟩,⟨18773,1,63231⟩,⟨37896,1,53004⟩]
theorem p8 : CoverBook.AtBlocks record.model prior8 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t8.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t8 (by exact fun _ h => h))
def prior9 : List Block := [⟨642,1,2499⟩,⟨59477,1,38463⟩]
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t9.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t9 (by exact fun _ h => h))
def prior10 : List Block := [⟨906,1,39183⟩,⟨59477,1,38463⟩]
theorem p10 : CoverBook.AtBlocks record.model prior10 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t10.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t10 (by exact fun _ h => h))
def prior11 : List Block := [⟨5122,1,3843⟩,⟨24917,1,49407⟩]
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t11.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t11 (by exact fun _ h => h))
def prior12 : List Block := [⟨5122,1,3843⟩,⟨57685,1,255⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t12.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t12 (by exact fun _ h => h))
def prior13 : List Block := [⟨7178,1,2319⟩,⟨24917,1,49407⟩]
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t13.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t13 (by exact fun _ h => h))
def prior14 : List Block := [⟨7178,1,2319⟩,⟨57685,1,255⟩]
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t14.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t14 (by exact fun _ h => h))
def prior15 : List Block := [⟨8194,2,12291⟩,⟨18773,1,63231⟩]
private def next15 : List Block := [⟨32768,2,49152⟩,⟨33416,1,51660⟩,⟨33440,1,51696⟩,⟨33928,1,52044⟩,⟨33952,1,52080⟩,⟨37384,1,52620⟩,⟨37408,1,52656⟩,⟨37896,1,53004⟩,⟨37920,1,53040⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next15) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,49152⟩::prior15) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,51660⟩::prior15) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act2 SelfS2P0L163G1x2x4.act4) (prior:=⟨33440,1,51696⟩::prior15) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33928,1,52044⟩::prior15) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act2 SelfS2P0L163G1x2x4.act4) (prior:=⟨33952,1,52080⟩::prior15) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act1 (prior:=⟨37384,1,52620⟩::prior15) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L163G1x2x4.act1 SelfS2P0L163G1x2x4.act2) SelfS2P0L163G1x2x4.act4) (prior:=⟨37408,1,52656⟩::prior15) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37896,1,53004⟩::prior15) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act2 SelfS2P0L163G1x2x4.act4) (prior:=⟨37920,1,53040⟩::prior15) (dest:=prior8) (by decide +kernel) p8),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior16 : List Block := [⟨16386,2,24579⟩,⟨43349,1,26367⟩]
private def next16 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p16 : CoverBook.AtBlocks record.model prior16 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next16) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act4 SelfS2P0L163G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior16) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior16) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act4 SelfS2P0L163G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior16) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior16) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)⟩)⟩)⟩)
def prior17 : List Block := [⟨18773,1,63231⟩,⟨32768,2,49152⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t17.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t17 (by exact fun _ h => h))
def prior18 : List Block := [⟨18773,1,63231⟩,⟨40962,2,61443⟩]
private def next18 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next18) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act4 SelfS2P0L163G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior18) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior18) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act4 SelfS2P0L163G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior18) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior18) (dest:=prior4) (by decide +kernel) p4),(by simp)⟩)⟩)⟩)⟩)
def prior19 : List Block := [⟨24917,1,49407⟩,⟨37890,1,52995⟩]
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t19.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t19 (by exact fun _ h => h))
def prior20 : List Block := [⟨24917,1,49407⟩,⟨39946,1,51471⟩]
theorem p20 : CoverBook.AtBlocks record.model prior20 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t20.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t20 (by exact fun _ h => h))
def prior21 : List Block := [⟨26967,1,50940⟩,⟨32768,2,49152⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t21.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t21 (by exact fun _ h => h))
def prior22 : List Block := [⟨18773,1,63231⟩]
private def next22 : List Block := [⟨8194,2,12291⟩,⟨8200,2,12300⟩,⟨8224,2,12336⟩,⟨32768,2,49152⟩,⟨40962,2,61443⟩,⟨40968,2,61452⟩,⟨40992,2,61488⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next22) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,12291⟩::prior22) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act4 SelfS2P0L163G1x2x4.act4) (prior:=⟨8200,2,12300⟩::prior22) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act2 (prior:=⟨8224,2,12336⟩::prior22) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,49152⟩::prior22) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨40962,2,61443⟩::prior22) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act4 SelfS2P0L163G1x2x4.act4) (prior:=⟨40968,2,61452⟩::prior22) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act2 (prior:=⟨40992,2,61488⟩::prior22) (dest:=prior18) (by decide +kernel) p18),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior23 : List Block := [⟨24917,1,49407⟩]
private def next23 : List Block := [⟨5122,1,3843⟩,⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨7178,1,2319⟩,⟨7202,1,2355⟩,⟨7208,1,2364⟩,⟨37890,1,52995⟩,⟨37896,1,53004⟩,⟨37920,1,53040⟩,⟨39946,1,51471⟩,⟨39970,1,51507⟩,⟨39976,1,51516⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next23) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,3843⟩::prior23) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act4 SelfS2P0L163G1x2x4.act4) (prior:=⟨5128,1,3852⟩::prior23) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act2 (prior:=⟨5152,1,3888⟩::prior23) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7178,1,2319⟩::prior23) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act4 (prior:=⟨7202,1,2355⟩::prior23) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act2 (prior:=⟨7208,1,2364⟩::prior23) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37890,1,52995⟩::prior23) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act4 SelfS2P0L163G1x2x4.act4) (prior:=⟨37896,1,53004⟩::prior23) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act2 (prior:=⟨37920,1,53040⟩::prior23) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨39946,1,51471⟩::prior23) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act4 (prior:=⟨39970,1,51507⟩::prior23) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act2 (prior:=⟨39976,1,51516⟩::prior23) (dest:=prior20) (by decide +kernel) p20),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior24 : List Block := [⟨26967,1,50940⟩]
private def next24 : List Block := [⟨32768,2,49152⟩]
theorem p24 : CoverBook.AtBlocks record.model prior24 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next24) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,49152⟩::prior24) (dest:=prior21) (by decide +kernel) p21),(by simp)⟩)
def prior25 : List Block := [⟨43349,1,26367⟩]
private def next25 : List Block := [⟨16386,2,24579⟩,⟨16392,2,24588⟩,⟨16416,2,24624⟩]
theorem p25 : CoverBook.AtBlocks record.model prior25 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next25) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16386,2,24579⟩::prior25) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act4 SelfS2P0L163G1x2x4.act4) (prior:=⟨16392,2,24588⟩::prior25) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act2 (prior:=⟨16416,2,24624⟩::prior25) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)⟩)⟩)
def prior26 : List Block := [⟨51541,1,14079⟩]
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L163.EGT1To26.t26.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L163.EGT1To26.t26 (by exact fun _ h => h))
def prior27 : List Block := [⟨57685,1,255⟩]
private def next27 : List Block := [⟨5122,1,3843⟩,⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨7178,1,2319⟩,⟨7202,1,2355⟩,⟨7208,1,2364⟩]
theorem p27 : CoverBook.AtBlocks record.model prior27 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next27) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,3843⟩::prior27) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act4 SelfS2P0L163G1x2x4.act4) (prior:=⟨5128,1,3852⟩::prior27) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act2 (prior:=⟨5152,1,3888⟩::prior27) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7178,1,2319⟩::prior27) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act4 (prior:=⟨7202,1,2355⟩::prior27) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act2 (prior:=⟨7208,1,2364⟩::prior27) (dest:=prior14) (by decide +kernel) p14),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior28 : List Block := [⟨59477,1,38463⟩]
private def next28 : List Block := [⟨642,1,2499⟩,⟨648,1,2508⟩,⟨672,1,2544⟩,⟨906,1,39183⟩,⟨930,1,39219⟩,⟨936,1,39228⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next28) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,2499⟩::prior28) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act4 SelfS2P0L163G1x2x4.act4) (prior:=⟨648,1,2508⟩::prior28) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act2 (prior:=⟨672,1,2544⟩::prior28) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨906,1,39183⟩::prior28) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act4 (prior:=⟨930,1,39219⟩::prior28) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act2 (prior:=⟨936,1,39228⟩::prior28) (dest:=prior10) (by decide +kernel) p10),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior29 : List Block := [⟨59735,1,1788⟩]
private def next29 : List Block := []
theorem p29 : CoverBook.AtBlocks record.model prior29 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next29) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next29] at h)
def prior30 : List Block := []
private def next30 : List Block := [⟨18773,1,63231⟩,⟨24917,1,49407⟩,⟨26967,1,50940⟩,⟨26973,1,50931⟩,⟨26997,1,50895⟩,⟨43349,1,26367⟩,⟨51541,1,14079⟩,⟨57685,1,255⟩,⟨59477,1,38463⟩,⟨59735,1,1788⟩,⟨59741,1,1779⟩,⟨59765,1,1743⟩]
theorem p30 : CoverBook.AtBlocks record.model prior30 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next30) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18773,1,63231⟩::prior30) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨24917,1,49407⟩::prior30) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26967,1,50940⟩::prior30) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act4 SelfS2P0L163G1x2x4.act4) (prior:=⟨26973,1,50931⟩::prior30) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act2 (prior:=⟨26997,1,50895⟩::prior30) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43349,1,26367⟩::prior30) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨51541,1,14079⟩::prior30) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57685,1,255⟩::prior30) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨59477,1,38463⟩::prior30) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨59735,1,1788⟩::prior30) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L163G1x2x4.act4 SelfS2P0L163G1x2x4.act4) (prior:=⟨59741,1,1779⟩::prior30) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L163G1x2x4.act2 (prior:=⟨59765,1,1743⟩::prior30) (dest:=prior29) (by decide +kernel) p29),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L163.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L163.Even.p30
