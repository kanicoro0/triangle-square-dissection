import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotCut5
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN310G923b58523a8dCut
import PolygonDissection.ExteriorHeavyParts.BU640To655
import PolygonDissection.ExteriorHeavyParts.BU656To671
import PolygonDissection.ExteriorHeavyParts.BU672To687
import PolygonDissection.ExteriorHeavyParts.BU729To735
import PolygonDissection.ExteriorHeavyParts.BU736To751
import PolygonDissection.ExteriorHeavyParts.BU800To815
import PolygonDissection.ExteriorHeavyParts.BU832To847
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1023 : List Block := [⟨642,1,2499⟩,⟨13384,1,225036⟩,⟨81920,2,110592⟩,⟨166197,1,186063⟩]
private def terminal1023 : RejectedPartition record.model := ⟨HeavyB.U800To815.c803,HeavyB.U800To815.rejects _ (by decide +kernel)⟩
theorem p1023 : CoverBook.AtBlocks record.model prior1023 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal1023.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1023 (by exact fun _ h => h))
def prior1024 : List Block := [⟨642,1,2499⟩,⟨13384,1,225036⟩,⟨82208,2,110832⟩,⟨165909,1,185919⟩]
theorem p1024 : CoverBook.AtBlocks record.model prior1024 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut6.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t2 (by exact fun _ h => h))
def prior1030 : List Block := [⟨642,1,2499⟩,⟨16384,2,12288⟩,⟨67869,1,100083⟩,⟨177248,1,114480⟩]
private def terminal1030 : RejectedPartition record.model := ⟨HeavyB.U729To735.c734,HeavyB.U729To735.rejects _ (by decide +kernel)⟩
theorem p1030 : CoverBook.AtBlocks record.model prior1030 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction16.act) GBAction8.act) (dest:=terminal1030.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1030 (by exact fun _ h => h))
def prior1032 : List Block := [⟨642,1,2499⟩,⟨16384,2,12288⟩,⟨70664,1,102156⟩,⟨174453,1,112335⟩]
private def terminal1032 : RejectedPartition record.model := ⟨HeavyB.U832To847.c846,HeavyB.U832To847.rejects _ (by decide +kernel)⟩
theorem p1032 : CoverBook.AtBlocks record.model prior1032 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal1032.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1032 (by exact fun _ h => h))
def prior1036 : List Block := [⟨642,1,2499⟩,⟨16648,2,12492⟩,⟨67605,1,99903⟩,⟨177248,1,114480⟩]
theorem p1036 : CoverBook.AtBlocks record.model prior1036 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t0 (by exact fun _ h => h))
def prior1037 : List Block := [⟨642,1,2499⟩,⟨16648,2,12492⟩,⟨70688,1,102192⟩,⟨174165,1,112191⟩]
theorem p1037 : CoverBook.AtBlocks record.model prior1037 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut7.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t0 (by exact fun _ h => h))
def prior1042 : List Block := [⟨642,1,2499⟩,⟨18453,1,13887⟩,⟨65800,2,98508⟩,⟨177248,1,114480⟩]
theorem p1042 : CoverBook.AtBlocks record.model prior1042 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t0 (by exact fun _ h => h))
def prior1044 : List Block := [⟨642,1,2499⟩,⟨18453,1,13887⟩,⟨70664,1,102156⟩,⟨172384,2,110832⟩]
theorem p1044 : CoverBook.AtBlocks record.model prior1044 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t0 (by exact fun _ h => h))
def prior1046 : List Block := [⟨642,1,2499⟩,⟨18717,1,14067⟩,⟨65536,2,98304⟩,⟨177248,1,114480⟩]
private def terminal1046 : RejectedPartition record.model := ⟨HeavyB.U640To655.c650,HeavyB.U640To655.rejects _ (by decide +kernel)⟩
theorem p1046 : CoverBook.AtBlocks record.model prior1046 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction8.act) (dest:=terminal1046.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1046 (by exact fun _ h => h))
def prior1047 : List Block := [⟨642,1,2499⟩,⟨18717,1,14067⟩,⟨70688,1,102192⟩,⟨172096,2,110592⟩]
private def terminal1047 : RejectedPartition record.model := ⟨HeavyB.U640To655.c649,HeavyB.U640To655.rejects _ (by decide +kernel)⟩
theorem p1047 : CoverBook.AtBlocks record.model prior1047 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1047.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1047 (by exact fun _ h => h))
def prior1049 : List Block := [⟨642,1,2499⟩,⟨21512,1,16140⟩,⟨65536,2,98304⟩,⟨174453,1,112335⟩]
private def terminal1049 : RejectedPartition record.model := ⟨HeavyB.U832To847.c845,HeavyB.U832To847.rejects _ (by decide +kernel)⟩
theorem p1049 : CoverBook.AtBlocks record.model prior1049 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal1049.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1049 (by exact fun _ h => h))
def prior1050 : List Block := [⟨642,1,2499⟩,⟨21512,1,16140⟩,⟨65824,2,98544⟩,⟨174165,1,112191⟩]
theorem p1050 : CoverBook.AtBlocks record.model prior1050 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut7.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t0 (by exact fun _ h => h))
def prior1052 : List Block := [⟨642,1,2499⟩,⟨21512,1,16140⟩,⟨67605,1,99903⟩,⟨172384,2,110832⟩]
theorem p1052 : CoverBook.AtBlocks record.model prior1052 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t0 (by exact fun _ h => h))
def prior1053 : List Block := [⟨642,1,2499⟩,⟨21512,1,16140⟩,⟨67893,1,100047⟩,⟨172096,2,110592⟩]
private def terminal1053 : RejectedPartition record.model := ⟨HeavyB.U729To735.c733,HeavyB.U729To735.rejects _ (by decide +kernel)⟩
theorem p1053 : CoverBook.AtBlocks record.model prior1053 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal1053.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1053 (by exact fun _ h => h))
def prior1057 : List Block := [⟨642,1,2499⟩,⟨24584,2,208908⟩,⟨67925,1,124671⟩,⟨163840,2,184320⟩]
private def next1057 : List Block := [⟨5152,1,3888⟩]
theorem p1057 : CoverBook.AtBlocks record.model prior1057 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1057) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1057) (dest:=prior310) (by decide +kernel) p310),(by simp)⟩)
def prior1058 : List Block := [⟨642,1,2499⟩,⟨24584,2,208908⟩,⟨67925,1,124671⟩,⟨168992,1,188208⟩]
private def terminal1058 : RejectedPartition record.model := ⟨HeavyB.U736To751.c747,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p1058 : CoverBook.AtBlocks record.model prior1058 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1058.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1058 (by exact fun _ h => h))
def prior1059 : List Block := [⟨642,1,2499⟩,⟨24584,2,208908⟩,⟨70720,1,126720⟩,⟨166197,1,186063⟩]
private def terminal1059 : RejectedPartition record.model := ⟨HeavyB.U800To815.c804,HeavyB.U800To815.rejects _ (by decide +kernel)⟩
theorem p1059 : CoverBook.AtBlocks record.model prior1059 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal1059.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1059 (by exact fun _ h => h))
def prior1062 : List Block := [⟨642,1,2499⟩,⟨26653,1,210483⟩,⟨65856,2,123072⟩,⟨168992,1,188208⟩]
private def terminal1062 : RejectedPartition record.model := ⟨HeavyB.U656To671.c671,HeavyB.U656To671.rejects _ (by decide +kernel)⟩
theorem p1062 : CoverBook.AtBlocks record.model prior1062 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction8.act) (dest:=terminal1062.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1062 (by exact fun _ h => h))
def prior1063 : List Block := [⟨642,1,2499⟩,⟨26653,1,210483⟩,⟨70720,1,126720⟩,⟨164128,2,184560⟩]
private def terminal1063 : RejectedPartition record.model := ⟨HeavyB.U656To671.c670,HeavyB.U656To671.rejects _ (by decide +kernel)⟩
theorem p1063 : CoverBook.AtBlocks record.model prior1063 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction8.act) (dest:=terminal1063.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1063 (by exact fun _ h => h))
def prior1064 : List Block := [⟨642,1,2499⟩,⟨26653,1,210483⟩,⟨71008,1,126960⟩,⟨163840,2,184320⟩]
private def terminal1064 : RejectedPartition record.model := ⟨HeavyB.U656To671.c669,HeavyB.U656To671.rejects _ (by decide +kernel)⟩
theorem p1064 : CoverBook.AtBlocks record.model prior1064 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1064.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1064 (by exact fun _ h => h))
def prior1065 : List Block := [⟨642,1,2499⟩,⟨26941,1,210627⟩,⟨70720,1,126720⟩,⟨163840,2,184320⟩]
private def terminal1065 : RejectedPartition record.model := ⟨HeavyB.U672To687.c679,HeavyB.U672To687.rejects _ (by decide +kernel)⟩
theorem p1065 : CoverBook.AtBlocks record.model prior1065 :=
  FamilyAction.fromSubset GBAction8.act (dest:=terminal1065.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1065 (by exact fun _ h => h))
def prior1067 : List Block := [⟨642,1,2499⟩,⟨29736,1,212796⟩,⟨67925,1,124671⟩,⟨163840,2,184320⟩]
private def terminal1067 : RejectedPartition record.model := ⟨HeavyB.U736To751.c748,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p1067 : CoverBook.AtBlocks record.model prior1067 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1067.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1067 (by exact fun _ h => h))
def prior1068 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8200,2,196620⟩]
theorem p1068 : CoverBook.AtBlocks record.model prior1068 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1070 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨65536,2,98304⟩]
theorem p1070 : CoverBook.AtBlocks record.model prior1070 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1070
