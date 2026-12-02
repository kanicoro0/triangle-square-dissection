import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotN310G923b58523a8dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN98G9bff7268001fCut
import PolygonDissection.ExteriorHeavyParts.BU288To303
import PolygonDissection.ExteriorHeavyParts.BU304To319
import PolygonDissection.ExteriorHeavyParts.BU320To335
import PolygonDissection.ExteriorHeavyParts.BU368To383
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1071 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨65800,2,98508⟩]
theorem p1071 : CoverBook.AtBlocks record.model prior1071 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1072 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨122888,2,188428⟩]
theorem p1072 : CoverBook.AtBlocks record.model prior1072 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1074 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨245760,2,221184⟩]
theorem p1074 : CoverBook.AtBlocks record.model prior1074 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1075 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨246024,2,221388⟩]
theorem p1075 : CoverBook.AtBlocks record.model prior1075 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1076 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨253960,2,24588⟩]
theorem p1076 : CoverBook.AtBlocks record.model prior1076 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior1078 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨8224,2,196656⟩]
private def next1078 : List Block := [⟨245760,2,221184⟩]
theorem p1078 : CoverBook.AtBlocks record.model prior1078 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 14)) (next:=next1078) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨245760,2,221184⟩::prior1078) (dest:=prior323) (by decide +kernel) p323),(by simp)⟩)
def prior1079 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨65536,2,98304⟩]
private def next1079 : List Block := [⟨188448,2,122928⟩]
theorem p1079 : CoverBook.AtBlocks record.model prior1079 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1079) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188448,2,122928⟩::prior1079) (dest:=prior324) (by decide +kernel) p324),(by simp)⟩)
def prior1080 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨122912,2,188464⟩]
private def next1080 : List Block := [⟨131072,2,163840⟩]
theorem p1080 : CoverBook.AtBlocks record.model prior1080 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next1080) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131072,2,163840⟩::prior1080) (dest:=prior324) (by decide +kernel) p324),(by simp)⟩)
def prior1081 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨245760,2,221184⟩]
private def next1081 : List Block := [⟨8224,2,196656⟩]
theorem p1081 : CoverBook.AtBlocks record.model prior1081 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1081) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8224,2,196656⟩::prior1081) (dest:=prior323) (by decide +kernel) p323),(by simp)⟩)
def prior1082 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨253984,2,24624⟩]
private def terminal1082 : RejectedPartition record.model := ⟨HeavyB.U288To303.c297,HeavyB.U288To303.rejects _ (by decide +kernel)⟩
theorem p1082 : CoverBook.AtBlocks record.model prior1082 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1082.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1082 (by exact fun _ h => h))
def prior1083 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨245760,2,221184⟩]
private def next1083 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p1083 : CoverBook.AtBlocks record.model prior1083 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1083) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior1083) (dest:=prior126) (by decide +kernel) p126),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior1083) (dest:=prior317) (by decide +kernel) p317),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior1083) (dest:=prior323) (by decide +kernel) p323),(by simp)⟩)⟩)⟩)
def prior1084 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨246024,2,221388⟩]
private def next1084 : List Block := [⟨5152,1,3888⟩]
theorem p1084 : CoverBook.AtBlocks record.model prior1084 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1084) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior1084) (dest:=prior318) (by decide +kernel) p318),(by simp)⟩)
def prior1085 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨250888,1,225036⟩]
private def next1085 : List Block := [⟨288,2,240⟩]
theorem p1085 : CoverBook.AtBlocks record.model prior1085 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1085) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨288,2,240⟩::prior1085) (dest:=prior127) (by decide +kernel) p127),(by simp)⟩)
def prior1086 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨251176,1,225276⟩]
private def terminal1086 : RejectedPartition record.model := ⟨HeavyB.U304To319.c307,HeavyB.U304To319.rejects _ (by decide +kernel)⟩
theorem p1086 : CoverBook.AtBlocks record.model prior1086 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1086.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1086 (by exact fun _ h => h))
def prior1087 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8458,2,196815⟩,⟨245760,2,221184⟩]
private def next1087 : List Block := [⟨5152,1,3888⟩]
theorem p1087 : CoverBook.AtBlocks record.model prior1087 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1087) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior1087) (dest:=prior319) (by decide +kernel) p319),(by simp)⟩)
def prior1088 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8458,2,196815⟩,⟨250912,1,225072⟩]
private def terminal1088 : RejectedPartition record.model := ⟨HeavyB.U304To319.c311,HeavyB.U304To319.rejects _ (by decide +kernel)⟩
theorem p1088 : CoverBook.AtBlocks record.model prior1088 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1088.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1088 (by exact fun _ h => h))
def prior1089 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨13322,1,200463⟩,⟨245760,2,221184⟩]
private def next1089 : List Block := [⟨288,2,240⟩]
theorem p1089 : CoverBook.AtBlocks record.model prior1089 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1089) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨288,2,240⟩::prior1089) (dest:=prior128) (by decide +kernel) p128),(by simp)⟩)
def prior1090 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨13322,1,200463⟩,⟨246048,2,221424⟩]
private def terminal1090 : RejectedPartition record.model := ⟨HeavyB.U320To335.c326,HeavyB.U320To335.rejects _ (by decide +kernel)⟩
theorem p1090 : CoverBook.AtBlocks record.model prior1090 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1090.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1090 (by exact fun _ h => h))
def prior1091 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨13610,1,200703⟩,⟨245760,2,221184⟩]
private def terminal1091 : RejectedPartition record.model := ⟨HeavyB.U320To335.c330,HeavyB.U320To335.rejects _ (by decide +kernel)⟩
theorem p1091 : CoverBook.AtBlocks record.model prior1091 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1091.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1091 (by exact fun _ h => h))
def prior1092 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨65536,2,98304⟩,⟨188418,2,122883⟩]
private def next1092 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p1092 : CoverBook.AtBlocks record.model prior1092 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1092) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior1092) (dest:=prior129) (by decide +kernel) p129),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior1092) (dest:=prior320) (by decide +kernel) p320),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior1092) (dest:=prior324) (by decide +kernel) p324),(by simp)⟩)⟩)⟩)
def prior1093 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨65536,2,98304⟩,⟨188682,2,123087⟩]
private def next1093 : List Block := [⟨5152,1,3888⟩]
theorem p1093 : CoverBook.AtBlocks record.model prior1093 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1093) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior1093) (dest:=prior321) (by decide +kernel) p321),(by simp)⟩)
def prior1094 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨65536,2,98304⟩,⟨193546,1,126735⟩]
private def next1094 : List Block := [⟨288,2,240⟩]
theorem p1094 : CoverBook.AtBlocks record.model prior1094 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1094) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨288,2,240⟩::prior1094) (dest:=prior130) (by decide +kernel) p130),(by simp)⟩)
def prior1095 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨65536,2,98304⟩,⟨193834,1,126975⟩]
private def terminal1095 : RejectedPartition record.model := ⟨HeavyB.U368To383.c376,HeavyB.U368To383.rejects _ (by decide +kernel)⟩
theorem p1095 : CoverBook.AtBlocks record.model prior1095 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1095.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1095 (by exact fun _ h => h))
def prior1096 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨65794,2,98499⟩,⟨188424,2,122892⟩]
private def next1096 : List Block := [⟨5152,1,3888⟩]
theorem p1096 : CoverBook.AtBlocks record.model prior1096 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1096) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior1096) (dest:=prior322) (by decide +kernel) p322),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1096
