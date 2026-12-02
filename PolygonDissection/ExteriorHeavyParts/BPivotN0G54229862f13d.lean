import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BC0To0
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BU16To31
import PolygonDissection.ExteriorHeavyParts.BU1To15
import PolygonDissection.ExteriorHeavyParts.BU32To47
import PolygonDissection.ExteriorHeavyParts.BU544To559
import PolygonDissection.ExteriorHeavyParts.BU592To607
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨8256,2,221184⟩,⟨81920,2,110592⟩,⟨163840,2,184320⟩]
private def terminal0 : RejectedPartition record.model := ⟨HeavyB.C0To0.c0,HeavyB.C0To0.rejects _ (by decide +kernel)⟩
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal0 (by exact fun _ h => h))
def prior1 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨16384,2,12288⟩,⟨65536,2,98304⟩,⟨172096,2,110592⟩]
private def terminal1 : RejectedPartition record.model := ⟨HeavyB.U1To15.c2,HeavyB.U1To15.rejects _ (by decide +kernel)⟩
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1 (by exact fun _ h => h))
def prior2 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨8256,2,221184⟩,⟨81920,2,110592⟩]
private def next2 : List Block := [⟨163840,2,184320⟩]
theorem p2 : CoverBook.AtBlocks record.model prior2 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next2) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨163840,2,184320⟩::prior2) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior4 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨16384,2,12288⟩,⟨106560,2,176128⟩]
private def next4 : List Block := [⟨131072,2,163840⟩]
theorem p4 : CoverBook.AtBlocks record.model prior4 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next4) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131072,2,163840⟩::prior4) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
def prior5 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨16384,2,12288⟩,⟨237632,2,12288⟩]
private def terminal5 : RejectedPartition record.model := ⟨HeavyB.U1To15.c5,HeavyB.U1To15.rejects _ (by decide +kernel)⟩
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal5.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal5 (by exact fun _ h => h))
def prior6 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨65536,2,98304⟩,⟨155712,2,118784⟩]
private def next6 : List Block := [⟨32768,2,20480⟩]
theorem p6 : CoverBook.AtBlocks record.model prior6 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next6) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior6) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
def prior7 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨65536,2,98304⟩,⟨188480,2,98304⟩]
private def terminal7 : RejectedPartition record.model := ⟨HeavyB.U1To15.c4,HeavyB.U1To15.rejects _ (by decide +kernel)⟩
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal7.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal7 (by exact fun _ h => h))
def prior8 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨81920,2,110592⟩,⟨172096,2,110592⟩]
private def terminal8 : RejectedPartition record.model := ⟨HeavyB.U1To15.c3,HeavyB.U1To15.rejects _ (by decide +kernel)⟩
theorem p8 : CoverBook.AtBlocks record.model prior8 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal8.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal8 (by exact fun _ h => h))
def prior10 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5184,1,28416⟩,⟨65536,2,98304⟩,⟨188448,2,122928⟩]
private def terminal10 : RejectedPartition record.model := ⟨HeavyB.U16To31.c22,HeavyB.U16To31.rejects _ (by decide +kernel)⟩
theorem p10 : CoverBook.AtBlocks record.model prior10 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal10.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal10 (by exact fun _ h => h))
def prior11 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨8224,2,196656⟩,⟨16384,2,12288⟩,⟨234560,1,212736⟩]
private def terminal11 : RejectedPartition record.model := ⟨HeavyB.U1To15.c8,HeavyB.U1To15.rejects _ (by decide +kernel)⟩
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal11.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal11 (by exact fun _ h => h))
def prior12 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨81920,2,110592⟩,⟨168992,1,188208⟩]
private def terminal12 : RejectedPartition record.model := ⟨HeavyB.U16To31.c18,HeavyB.U16To31.rejects _ (by decide +kernel)⟩
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal12.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal12 (by exact fun _ h => h))
def prior13 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨13408,1,225072⟩,⟨81920,2,110592⟩,⟨163840,2,184320⟩]
private def terminal13 : RejectedPartition record.model := ⟨HeavyB.U1To15.c10,HeavyB.U1To15.rejects _ (by decide +kernel)⟩
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal13.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal13 (by exact fun _ h => h))
def prior14 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨65536,2,98304⟩,⟨177248,1,114480⟩]
private def terminal14 : RejectedPartition record.model := ⟨HeavyB.U16To31.c20,HeavyB.U16To31.rejects _ (by decide +kernel)⟩
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal14.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal14 (by exact fun _ h => h))
def prior15 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨70688,1,102192⟩,⟨172096,2,110592⟩]
private def terminal15 : RejectedPartition record.model := ⟨HeavyB.U16To31.c16,HeavyB.U16To31.rejects _ (by decide +kernel)⟩
theorem p15 : CoverBook.AtBlocks record.model prior15 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal15.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal15 (by exact fun _ h => h))
def prior16 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨21536,1,16176⟩,⟨65536,2,98304⟩,⟨172096,2,110592⟩]
private def terminal16 : RejectedPartition record.model := ⟨HeavyB.U1To15.c12,HeavyB.U1To15.rejects _ (by decide +kernel)⟩
theorem p16 : CoverBook.AtBlocks record.model prior16 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal16.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal16 (by exact fun _ h => h))
def prior17 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨24608,2,208944⟩,⟨70720,1,126720⟩,⟨163840,2,184320⟩]
private def terminal17 : RejectedPartition record.model := ⟨HeavyB.U1To15.c14,HeavyB.U1To15.rejects _ (by decide +kernel)⟩
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal17.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal17 (by exact fun _ h => h))
def prior19 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨5152,1,3888⟩,⟨10325,1,222783⟩,⟨81920,2,110592⟩,⟨163840,2,184320⟩]
private def terminal19 : RejectedPartition record.model := ⟨HeavyB.U544To559.c559,HeavyB.U544To559.rejects _ (by decide +kernel)⟩
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal19.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal19 (by exact fun _ h => h))
def prior22 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨5152,1,3888⟩,⟨18453,1,13887⟩,⟨65536,2,98304⟩,⟨172096,2,110592⟩]
private def terminal22 : RejectedPartition record.model := ⟨HeavyB.U592To607.c593,HeavyB.U592To607.rejects _ (by decide +kernel)⟩
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal22.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal22 (by exact fun _ h => h))
def prior23 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨245760,2,221184⟩]
private def terminal23 : RejectedPartition record.model := ⟨HeavyB.U16To31.c29,HeavyB.U16To31.rejects _ (by decide +kernel)⟩
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal23.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal23 (by exact fun _ h => h))
def prior24 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨65536,2,98304⟩,⟨188448,2,122928⟩]
private def terminal24 : RejectedPartition record.model := ⟨HeavyB.U32To47.c44,HeavyB.U32To47.rejects _ (by decide +kernel)⟩
theorem p24 : CoverBook.AtBlocks record.model prior24 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal24.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal24 (by exact fun _ h => h))
def prior25 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def terminal25 : RejectedPartition record.model := ⟨HeavyB.U16To31.c30,HeavyB.U16To31.rejects _ (by decide +kernel)⟩
theorem p25 : CoverBook.AtBlocks record.model prior25 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal25.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal25 (by exact fun _ h => h))
def prior26 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨8256,2,221184⟩,⟨81920,2,110592⟩,⟨164512,1,186864⟩]
private def terminal26 : RejectedPartition record.model := ⟨HeavyB.U32To47.c40,HeavyB.U32To47.rejects _ (by decide +kernel)⟩
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal26.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal26 (by exact fun _ h => h))
def prior27 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨8928,1,223728⟩,⟨81920,2,110592⟩,⟨163840,2,184320⟩]
private def terminal27 : RejectedPartition record.model := ⟨HeavyB.U32To47.c32,HeavyB.U32To47.rejects _ (by decide +kernel)⟩
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal27.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal27 (by exact fun _ h => h))
def prior28 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨65536,2,98304⟩,⟨172768,1,113136⟩]
private def terminal28 : RejectedPartition record.model := ⟨HeavyB.U32To47.c42,HeavyB.U32To47.rejects _ (by decide +kernel)⟩
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal28.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal28 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p28
