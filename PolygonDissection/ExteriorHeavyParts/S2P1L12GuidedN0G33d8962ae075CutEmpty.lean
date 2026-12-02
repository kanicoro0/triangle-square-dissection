import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L12Data
import PolygonDissection.ExteriorHeavyParts.S2P1L12QGL559To889
import PolygonDissection.ExteriorHeavyParts.S2P1L12QGT7To35
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L12G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L12.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨258,2,12483⟩,⟨672,1,2544⟩,⟨24597,1,196671⟩,⟨105544,1,211212⟩]
private def terminal0 : RejectedPartition record.model := ⟨HeavyS2P1L12.QGL559To889.c605,HeavyS2P1L12.QGL559To889.rejects _ (by decide +kernel)⟩
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal0 (by exact fun _ h => h))
def prior1 : List Block := [⟨288,2,240⟩,⟨704,1,27072⟩,⟨24597,1,196671⟩,⟨105482,1,223503⟩]
private def terminal1 : RejectedPartition record.model := ⟨HeavyS2P1L12.QGL559To889.c640,HeavyS2P1L12.QGL559To889.rejects _ (by decide +kernel)⟩
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act4 (dest:=terminal1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1 (by exact fun _ h => h))
def prior2 : List Block := [⟨288,2,240⟩,⟨704,1,27072⟩,⟨46090,1,192271⟩,⟨83989,1,165439⟩]
private def terminal2 : RejectedPartition record.model := ⟨HeavyS2P1L12.QGL559To889.c842,HeavyS2P1L12.QGL559To889.rejects _ (by decide +kernel)⟩
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act4) (dest:=terminal2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2 (by exact fun _ h => h))
def prior3 : List Block := [⟨288,2,240⟩,⟨5122,1,16131⟩,⟨24597,1,196671⟩,⟨101064,1,212940⟩]
private def terminal3 : RejectedPartition record.model := ⟨HeavyS2P1L12.QGL559To889.c607,HeavyS2P1L12.QGL559To889.rejects _ (by decide +kernel)⟩
theorem p3 : CoverBook.AtBlocks record.model prior3 :=
  FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act4 (dest:=terminal3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal3 (by exact fun _ h => h))
def prior4 : List Block := [⟨1184,1,2928⟩,⟨8194,2,208899⟩,⟨37440,1,126336⟩,⟨84253,1,186099⟩]
private def terminal4 : RejectedPartition record.model := ⟨HeavyS2P1L12.QGL559To889.c885,HeavyS2P1L12.QGL559To889.rejects _ (by decide +kernel)⟩
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act8) (dest:=terminal4.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal4 (by exact fun _ h => h))
def prior5 : List Block := [⟨1184,1,2928⟩,⟨8256,2,221184⟩,⟨37378,1,114051⟩,⟨84253,1,186099⟩]
private def terminal5 : RejectedPartition record.model := ⟨HeavyS2P1L12.QGL559To889.c889,HeavyS2P1L12.QGL559To889.rejects _ (by decide +kernel)⟩
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L12G1x2x4x8.act1 SelfS2P1L12G1x2x4x8.act2) SelfS2P1L12G1x2x4x8.act8) (dest:=terminal5.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal5 (by exact fun _ h => h))
def prior6 : List Block := [⟨8256,2,221184⟩,⟨18741,1,1743⟩,⟨33922,1,113475⟩,⟨70152,1,187788⟩]
private def terminal6 : RejectedPartition record.model := ⟨HeavyS2P1L12.QGL559To889.c559,HeavyS2P1L12.QGL559To889.rejects _ (by decide +kernel)⟩
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal6.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal6 (by exact fun _ h => h))
def prior7 : List Block := [⟨258,2,12483⟩,⟨672,1,2544⟩,⟨51221,1,99903⟩]
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t7.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t7 (by exact fun _ h => h))
def prior8 : List Block := [⟨258,2,12483⟩,⟨1216,1,27456⟩,⟨24597,1,196671⟩]
theorem p8 : CoverBook.AtBlocks record.model prior8 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t8.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t8 (by exact fun _ h => h))
def prior9 : List Block := [⟨258,2,12483⟩,⟨3680,1,25776⟩,⟨24597,1,196671⟩]
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t9.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t9 (by exact fun _ h => h))
def prior10 : List Block := [⟨258,2,12483⟩,⟨5152,1,3888⟩,⟨51221,1,99903⟩]
theorem p10 : CoverBook.AtBlocks record.model prior10 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t10.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t10 (by exact fun _ h => h))
def prior11 : List Block := [⟨258,2,12483⟩,⟨9384,1,220028⟩,⟨51221,1,99903⟩]
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t11.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t11 (by exact fun _ h => h))
def prior12 : List Block := [⟨258,2,12483⟩,⟨9440,1,224112⟩,⟨51221,1,99903⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t12.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t12 (by exact fun _ h => h))
def prior13 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨99904,1,221824⟩]
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t13.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t13 (by exact fun _ h => h))
def prior14 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨101064,1,212940⟩]
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t14.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t14 (by exact fun _ h => h))
def prior15 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨101600,1,224624⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t15.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t15 (by exact fun _ h => h))
def prior16 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨105544,1,211212⟩]
private def next16 : List Block := [⟨672,1,2544⟩]
theorem p16 : CoverBook.AtBlocks record.model prior16 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next16) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior16) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior17 : List Block := [⟨288,2,240⟩,⟨642,1,14787⟩,⟨24597,1,196671⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t17.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t17 (by exact fun _ h => h))
def prior18 : List Block := [⟨288,2,240⟩,⟨642,1,14787⟩,⟨51221,1,99903⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t18.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t18 (by exact fun _ h => h))
def prior19 : List Block := [⟨288,2,240⟩,⟨704,1,27072⟩,⟨18453,1,1599⟩]
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t19.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t19 (by exact fun _ h => h))
def prior20 : List Block := [⟨288,2,240⟩,⟨704,1,27072⟩,⟨24597,1,196671⟩]
private def next20 : List Block := [⟨105482,1,223503⟩]
theorem p20 : CoverBook.AtBlocks record.model prior20 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next20) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨105482,1,223503⟩::prior20) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
def prior21 : List Block := [⟨288,2,240⟩,⟨704,1,27072⟩,⟨51221,1,99903⟩]
private def next21 : List Block := [⟨78858,1,126735⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next21) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act1 (prior:=⟨78858,1,126735⟩::prior21) (dest:=prior2) (by decide +kernel) p2),(by simp)⟩)
def prior22 : List Block := [⟨288,2,240⟩,⟨2112,2,26112⟩,⟨24597,1,196671⟩]
private def next22 : List Block := []
theorem p22 : CoverBook.AtBlocks record.model prior22 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next22) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next22] at h)
def prior23 : List Block := [⟨288,2,240⟩,⟨18453,1,1599⟩,⟨33472,1,125376⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t23.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t23 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L12.Guided
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L12.Guided.p23
