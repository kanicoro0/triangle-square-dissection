import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BC876To879
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotN310G923b58523a8dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN98G9bff7268001fCut
import PolygonDissection.ExteriorHeavyParts.BU352To367
import PolygonDissection.ExteriorHeavyParts.BU368To383
import PolygonDissection.ExteriorHeavyParts.BU448To463
import PolygonDissection.ExteriorHeavyParts.BU464To479
import PolygonDissection.ExteriorHeavyParts.BU480To495
import PolygonDissection.ExteriorHeavyParts.BU496To511
import PolygonDissection.ExteriorHeavyParts.BU544To559
import PolygonDissection.ExteriorHeavyParts.BU576To591
import PolygonDissection.ExteriorHeavyParts.BU720To727
import PolygonDissection.ExteriorHeavyParts.BU736To751
import PolygonDissection.ExteriorHeavyParts.BU864To871
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1097 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨65794,2,98499⟩,⟨193576,1,126780⟩]
private def terminal1097 : RejectedPartition record.model := ⟨HeavyB.U352To367.c362,HeavyB.U352To367.rejects _ (by decide +kernel)⟩
theorem p1097 : CoverBook.AtBlocks record.model prior1097 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1097.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1097 (by exact fun _ h => h))
def prior1098 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨70658,1,102147⟩,⟨188424,2,122892⟩]
private def next1098 : List Block := [⟨288,2,240⟩]
theorem p1098 : CoverBook.AtBlocks record.model prior1098 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1098) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨288,2,240⟩::prior1098) (dest:=prior131) (by decide +kernel) p131),(by simp)⟩)
def prior1099 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨70658,1,102147⟩,⟨188712,2,123132⟩]
private def terminal1099 : RejectedPartition record.model := ⟨HeavyB.U368To383.c369,HeavyB.U368To383.rejects _ (by decide +kernel)⟩
theorem p1099 : CoverBook.AtBlocks record.model prior1099 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1099.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1099 (by exact fun _ h => h))
def prior1100 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨70922,1,102351⟩,⟨188448,2,122928⟩]
private def terminal1100 : RejectedPartition record.model := ⟨HeavyB.U368To383.c372,HeavyB.U368To383.rejects _ (by decide +kernel)⟩
theorem p1100 : CoverBook.AtBlocks record.model prior1100 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1100.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1100 (by exact fun _ h => h))
def prior1102 : List Block := [⟨704,1,27072⟩,⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨65536,2,98304⟩]
theorem p1102 : CoverBook.AtBlocks record.model prior1102 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1104 : List Block := [⟨704,1,27072⟩,⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨245760,2,221184⟩]
theorem p1104 : CoverBook.AtBlocks record.model prior1104 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior1106 : List Block := [⟨704,1,27072⟩,⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨245760,2,221184⟩]
private def next1106 : List Block := [⟨5152,1,3888⟩]
theorem p1106 : CoverBook.AtBlocks record.model prior1106 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1106) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1106) (dest:=prior325) (by decide +kernel) p325),(by simp)⟩)
def prior1107 : List Block := [⟨704,1,27072⟩,⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨250912,1,225072⟩]
private def terminal1107 : RejectedPartition record.model := ⟨HeavyB.U448To463.c463,HeavyB.U448To463.rejects _ (by decide +kernel)⟩
theorem p1107 : CoverBook.AtBlocks record.model prior1107 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1107.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1107 (by exact fun _ h => h))
def prior1108 : List Block := [⟨704,1,27072⟩,⟨2327,1,1788⟩,⟨13352,1,200508⟩,⟨245760,2,221184⟩]
private def terminal1108 : RejectedPartition record.model := ⟨HeavyB.U464To479.c470,HeavyB.U464To479.rejects _ (by decide +kernel)⟩
theorem p1108 : CoverBook.AtBlocks record.model prior1108 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1108.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1108 (by exact fun _ h => h))
def prior1109 : List Block := [⟨704,1,27072⟩,⟨2327,1,1788⟩,⟨65536,2,98304⟩,⟨188424,2,122892⟩]
private def next1109 : List Block := [⟨5152,1,3888⟩]
theorem p1109 : CoverBook.AtBlocks record.model prior1109 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1109) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1109) (dest:=prior326) (by decide +kernel) p326),(by simp)⟩)
def prior1110 : List Block := [⟨704,1,27072⟩,⟨2327,1,1788⟩,⟨65536,2,98304⟩,⟨193576,1,126780⟩]
private def terminal1110 : RejectedPartition record.model := ⟨HeavyB.U496To511.c504,HeavyB.U496To511.rejects _ (by decide +kernel)⟩
theorem p1110 : CoverBook.AtBlocks record.model prior1110 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1110.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1110 (by exact fun _ h => h))
def prior1111 : List Block := [⟨704,1,27072⟩,⟨2327,1,1788⟩,⟨70664,1,102156⟩,⟨188448,2,122928⟩]
private def terminal1111 : RejectedPartition record.model := ⟨HeavyB.U480To495.c494,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p1111 : CoverBook.AtBlocks record.model prior1111 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1111.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1111 (by exact fun _ h => h))
def prior1115 : List Block := [⟨704,1,27072⟩,⟨5122,1,3843⟩,⟨10269,1,198195⟩,⟨245760,2,221184⟩]
private def next1115 : List Block := [⟨288,2,240⟩]
theorem p1115 : CoverBook.AtBlocks record.model prior1115 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1115) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨288,2,240⟩::prior1115) (dest:=prior133) (by decide +kernel) p133),(by simp)⟩)
def prior1116 : List Block := [⟨704,1,27072⟩,⟨5122,1,3843⟩,⟨10269,1,198195⟩,⟨246048,2,221424⟩]
private def terminal1116 : RejectedPartition record.model := ⟨HeavyB.U544To559.c551,HeavyB.U544To559.rejects _ (by decide +kernel)⟩
theorem p1116 : CoverBook.AtBlocks record.model prior1116 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1116.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1116 (by exact fun _ h => h))
def prior1117 : List Block := [⟨704,1,27072⟩,⟨5122,1,3843⟩,⟨10557,1,198339⟩,⟨245760,2,221184⟩]
private def terminal1117 : RejectedPartition record.model := ⟨HeavyB.U576To591.c583,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p1117 : CoverBook.AtBlocks record.model prior1117 :=
  FamilyAction.fromSubset GBAction8.act (dest:=terminal1117.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1117 (by exact fun _ h => h))
def prior1118 : List Block := [⟨704,1,27072⟩,⟨5122,1,3843⟩,⟨65536,2,98304⟩,⟨190493,1,124467⟩]
private def next1118 : List Block := [⟨288,2,240⟩]
theorem p1118 : CoverBook.AtBlocks record.model prior1118 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1118) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨288,2,240⟩::prior1118) (dest:=prior134) (by decide +kernel) p134),(by simp)⟩)
def prior1119 : List Block := [⟨704,1,27072⟩,⟨5122,1,3843⟩,⟨65536,2,98304⟩,⟨190781,1,124611⟩]
private def terminal1119 : RejectedPartition record.model := ⟨HeavyB.C876To879.c877,HeavyB.C876To879.rejects _ (by decide +kernel)⟩
theorem p1119 : CoverBook.AtBlocks record.model prior1119 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction8.act) (dest:=terminal1119.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1119 (by exact fun _ h => h))
def prior1120 : List Block := [⟨704,1,27072⟩,⟨5122,1,3843⟩,⟨65800,2,98508⟩,⟨190517,1,124431⟩]
private def terminal1120 : RejectedPartition record.model := ⟨HeavyB.U864To871.c866,HeavyB.U864To871.rejects _ (by decide +kernel)⟩
theorem p1120 : CoverBook.AtBlocks record.model prior1120 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction16.act) (dest:=terminal1120.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1120 (by exact fun _ h => h))
def prior1121 : List Block := [⟨704,1,27072⟩,⟨5122,1,3843⟩,⟨67605,1,99903⟩,⟨188424,2,122892⟩]
theorem p1121 : CoverBook.AtBlocks record.model prior1121 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior1123 : List Block := [⟨704,1,27072⟩,⟨5122,1,3843⟩,⟨67869,1,100083⟩,⟨188448,2,122928⟩]
private def terminal1123 : RejectedPartition record.model := ⟨HeavyB.U736To751.c743,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p1123 : CoverBook.AtBlocks record.model prior1123 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1123.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1123 (by exact fun _ h => h))
def prior1125 : List Block := [⟨704,1,27072⟩,⟨5386,1,4047⟩,⟨10293,1,198159⟩,⟨245760,2,221184⟩]
private def terminal1125 : RejectedPartition record.model := ⟨HeavyB.U544To559.c553,HeavyB.U544To559.rejects _ (by decide +kernel)⟩
theorem p1125 : CoverBook.AtBlocks record.model prior1125 :=
  FamilyAction.fromSubset GBAction8.act (dest:=terminal1125.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1125 (by exact fun _ h => h))
def prior1126 : List Block := [⟨704,1,27072⟩,⟨5386,1,4047⟩,⟨65536,2,98304⟩,⟨190517,1,124431⟩]
private def terminal1126 : RejectedPartition record.model := ⟨HeavyB.U864To871.c868,HeavyB.U864To871.rejects _ (by decide +kernel)⟩
theorem p1126 : CoverBook.AtBlocks record.model prior1126 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction8.act) (dest:=terminal1126.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1126 (by exact fun _ h => h))
def prior1127 : List Block := [⟨704,1,27072⟩,⟨5386,1,4047⟩,⟨67605,1,99903⟩,⟨188448,2,122928⟩]
private def terminal1127 : RejectedPartition record.model := ⟨HeavyB.U720To727.c723,HeavyB.U720To727.rejects _ (by decide +kernel)⟩
theorem p1127 : CoverBook.AtBlocks record.model prior1127 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1127.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1127 (by exact fun _ h => h))
def prior1166 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨8256,2,221184⟩,⟨83989,1,112191⟩]
theorem p1166 : CoverBook.AtBlocks record.model prior1166 :=
  FamilyAction.fromSubset GBAction8.act (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1166
