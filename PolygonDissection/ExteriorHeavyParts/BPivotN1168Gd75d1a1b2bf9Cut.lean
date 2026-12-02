import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BC872To875
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut5
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN310G923b58523a8dCut
import PolygonDissection.ExteriorHeavyParts.BU544To559
import PolygonDissection.ExteriorHeavyParts.BU560To575
import PolygonDissection.ExteriorHeavyParts.BU608To623
import PolygonDissection.ExteriorHeavyParts.BU704To719
import PolygonDissection.ExteriorHeavyParts.BU784To799
import PolygonDissection.ExteriorHeavyParts.BU832To847
import PolygonDissection.ExteriorHeavyParts.BU864To871
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1168 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨10325,1,222783⟩,⟨81920,2,110592⟩]
private def next1168 : List Block := [⟨163840,2,184320⟩]
theorem p1168 : CoverBook.AtBlocks record.model prior1168 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1168) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨163840,2,184320⟩::prior1168) (dest:=prior344) (by decide +kernel) p344),(by simp)⟩)
def prior1169 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨10325,1,222783⟩,⟨245760,2,221184⟩]
private def terminal1169 : RejectedPartition record.model := ⟨HeavyB.U560To575.c573,HeavyB.U560To575.rejects _ (by decide +kernel)⟩
theorem p1169 : CoverBook.AtBlocks record.model prior1169 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1169.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1169 (by exact fun _ h => h))
def prior1170 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨16384,2,12288⟩,⟨67605,1,99903⟩]
theorem p1170 : CoverBook.AtBlocks record.model prior1170 :=
  FamilyAction.fromSubset GBAction8.act (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior1171 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨16384,2,12288⟩,⟨108629,1,177727⟩]
theorem p1171 : CoverBook.AtBlocks record.model prior1171 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction8.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior1173 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨18453,1,13887⟩,⟨65536,2,98304⟩]
theorem p1173 : CoverBook.AtBlocks record.model prior1173 :=
  FamilyAction.fromSubset GBAction8.act (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior1174 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨18453,1,13887⟩,⟨106560,2,176128⟩]
theorem p1174 : CoverBook.AtBlocks record.model prior1174 :=
  FamilyAction.fromSubset GBAction8.act (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior1175 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨18453,1,13887⟩,⟨237632,2,12288⟩]
theorem p1175 : CoverBook.AtBlocks record.model prior1175 :=
  FamilyAction.fromSubset GBAction8.act (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior1176 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨65536,2,98304⟩,⟨157781,1,120383⟩]
theorem p1176 : CoverBook.AtBlocks record.model prior1176 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction8.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior1177 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨65536,2,98304⟩,⟨190549,1,99903⟩]
private def terminal1177 : RejectedPartition record.model := ⟨HeavyB.C872To875.c874,HeavyB.C872To875.rejects _ (by decide +kernel)⟩
theorem p1177 : CoverBook.AtBlocks record.model prior1177 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1177.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1177 (by exact fun _ h => h))
def prior1178 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨67605,1,99903⟩,⟨155712,2,118784⟩]
theorem p1178 : CoverBook.AtBlocks record.model prior1178 :=
  FamilyAction.fromSubset GBAction8.act (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior1179 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨67605,1,99903⟩,⟨188480,2,98304⟩]
theorem p1179 : CoverBook.AtBlocks record.model prior1179 :=
  FamilyAction.fromSubset GBAction8.act (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior1180 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨81920,2,110592⟩,⟨165909,1,185919⟩]
theorem p1180 : CoverBook.AtBlocks record.model prior1180 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction8.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior1181 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨81920,2,110592⟩,⟨174165,1,112191⟩]
theorem p1181 : CoverBook.AtBlocks record.model prior1181 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction8.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior1182 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨83989,1,112191⟩,⟨172096,2,110592⟩]
theorem p1182 : CoverBook.AtBlocks record.model prior1182 :=
  FamilyAction.fromSubset GBAction8.act (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior1184 : List Block := [⟨906,1,2319⟩,⟨5184,1,28416⟩,⟨10293,1,198159⟩,⟨245760,2,221184⟩]
private def terminal1184 : RejectedPartition record.model := ⟨HeavyB.U544To559.c545,HeavyB.U544To559.rejects _ (by decide +kernel)⟩
theorem p1184 : CoverBook.AtBlocks record.model prior1184 :=
  FamilyAction.fromSubset GBAction8.act (dest:=terminal1184.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1184 (by exact fun _ h => h))
def prior1185 : List Block := [⟨906,1,2319⟩,⟨5184,1,28416⟩,⟨65536,2,98304⟩,⟨190517,1,124431⟩]
private def terminal1185 : RejectedPartition record.model := ⟨HeavyB.U864To871.c864,HeavyB.U864To871.rejects _ (by decide +kernel)⟩
theorem p1185 : CoverBook.AtBlocks record.model prior1185 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction8.act) (dest:=terminal1185.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1185 (by exact fun _ h => h))
def prior1186 : List Block := [⟨906,1,2319⟩,⟨5184,1,28416⟩,⟨67605,1,99903⟩,⟨188448,2,122928⟩]
private def terminal1186 : RejectedPartition record.model := ⟨HeavyB.U704To719.c713,HeavyB.U704To719.rejects _ (by decide +kernel)⟩
theorem p1186 : CoverBook.AtBlocks record.model prior1186 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1186.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1186 (by exact fun _ h => h))
def prior1187 : List Block := [⟨906,1,2319⟩,⟨8224,2,196656⟩,⟨18453,1,13887⟩,⟨234560,1,212736⟩]
private def terminal1187 : RejectedPartition record.model := ⟨HeavyB.U608To623.c622,HeavyB.U608To623.rejects _ (by decide +kernel)⟩
theorem p1187 : CoverBook.AtBlocks record.model prior1187 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1187.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1187 (by exact fun _ h => h))
def prior1188 : List Block := [⟨906,1,2319⟩,⟨8256,2,221184⟩,⟨83989,1,112191⟩,⟨168992,1,188208⟩]
private def terminal1188 : RejectedPartition record.model := ⟨HeavyB.U784To799.c786,HeavyB.U784To799.rejects _ (by decide +kernel)⟩
theorem p1188 : CoverBook.AtBlocks record.model prior1188 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1188.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1188 (by exact fun _ h => h))
def prior1189 : List Block := [⟨906,1,2319⟩,⟨10293,1,198159⟩,⟨16384,2,12288⟩,⟨234560,1,212736⟩]
private def terminal1189 : RejectedPartition record.model := ⟨HeavyB.U544To559.c546,HeavyB.U544To559.rejects _ (by decide +kernel)⟩
theorem p1189 : CoverBook.AtBlocks record.model prior1189 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction8.act) (dest:=terminal1189.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1189 (by exact fun _ h => h))
def prior1190 : List Block := [⟨906,1,2319⟩,⟨10325,1,222783⟩,⟨81920,2,110592⟩,⟨168992,1,188208⟩]
private def terminal1190 : RejectedPartition record.model := ⟨HeavyB.U560To575.c574,HeavyB.U560To575.rejects _ (by decide +kernel)⟩
theorem p1190 : CoverBook.AtBlocks record.model prior1190 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1190.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1190 (by exact fun _ h => h))
def prior1191 : List Block := [⟨906,1,2319⟩,⟨13408,1,225072⟩,⟨81920,2,110592⟩,⟨165909,1,185919⟩]
private def terminal1191 : RejectedPartition record.model := ⟨HeavyB.U784To799.c784,HeavyB.U784To799.rejects _ (by decide +kernel)⟩
theorem p1191 : CoverBook.AtBlocks record.model prior1191 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1191.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1191 (by exact fun _ h => h))
def prior1192 : List Block := [⟨906,1,2319⟩,⟨16384,2,12288⟩,⟨67605,1,99903⟩,⟨177248,1,114480⟩]
private def terminal1192 : RejectedPartition record.model := ⟨HeavyB.U704To719.c712,HeavyB.U704To719.rejects _ (by decide +kernel)⟩
theorem p1192 : CoverBook.AtBlocks record.model prior1192 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1192.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1192 (by exact fun _ h => h))
def prior1193 : List Block := [⟨906,1,2319⟩,⟨16384,2,12288⟩,⟨70688,1,102192⟩,⟨174165,1,112191⟩]
private def terminal1193 : RejectedPartition record.model := ⟨HeavyB.U832To847.c836,HeavyB.U832To847.rejects _ (by decide +kernel)⟩
theorem p1193 : CoverBook.AtBlocks record.model prior1193 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1193.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1193 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1193
