import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotN310G923b58523a8dCut
import PolygonDissection.ExteriorHeavyParts.BU400To415
import PolygonDissection.ExteriorHeavyParts.BU432To447
import PolygonDissection.ExteriorHeavyParts.BU544To559
import PolygonDissection.ExteriorHeavyParts.BU608To623
import PolygonDissection.ExteriorHeavyParts.BU624To639
import PolygonDissection.ExteriorHeavyParts.BU672To687
import PolygonDissection.ExteriorHeavyParts.BU704To719
import PolygonDissection.ExteriorHeavyParts.BU784To799
import PolygonDissection.ExteriorHeavyParts.BU832To847
import PolygonDissection.ExteriorHeavyParts.BU864To871
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1194 : List Block := [⟨906,1,2319⟩,⟨18453,1,13887⟩,⟨65536,2,98304⟩,⟨177248,1,114480⟩]
private def terminal1194 : RejectedPartition record.model := ⟨HeavyB.U624To639.c624,HeavyB.U624To639.rejects _ (by decide +kernel)⟩
theorem p1194 : CoverBook.AtBlocks record.model prior1194 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal1194.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1194 (by exact fun _ h => h))
def prior1195 : List Block := [⟨906,1,2319⟩,⟨18453,1,13887⟩,⟨70688,1,102192⟩,⟨172096,2,110592⟩]
private def terminal1195 : RejectedPartition record.model := ⟨HeavyB.U608To623.c623,HeavyB.U608To623.rejects _ (by decide +kernel)⟩
theorem p1195 : CoverBook.AtBlocks record.model prior1195 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1195.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1195 (by exact fun _ h => h))
def prior1196 : List Block := [⟨906,1,2319⟩,⟨21536,1,16176⟩,⟨65536,2,98304⟩,⟨174165,1,112191⟩]
private def terminal1196 : RejectedPartition record.model := ⟨HeavyB.U832To847.c835,HeavyB.U832To847.rejects _ (by decide +kernel)⟩
theorem p1196 : CoverBook.AtBlocks record.model prior1196 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1196.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1196 (by exact fun _ h => h))
def prior1197 : List Block := [⟨906,1,2319⟩,⟨21536,1,16176⟩,⟨67605,1,99903⟩,⟨172096,2,110592⟩]
private def terminal1197 : RejectedPartition record.model := ⟨HeavyB.U704To719.c711,HeavyB.U704To719.rejects _ (by decide +kernel)⟩
theorem p1197 : CoverBook.AtBlocks record.model prior1197 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1197.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1197 (by exact fun _ h => h))
def prior1198 : List Block := [⟨906,1,2319⟩,⟨24608,2,208944⟩,⟨70720,1,126720⟩,⟨165909,1,185919⟩]
private def terminal1198 : RejectedPartition record.model := ⟨HeavyB.U784To799.c785,HeavyB.U784To799.rejects _ (by decide +kernel)⟩
theorem p1198 : CoverBook.AtBlocks record.model prior1198 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1198.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1198 (by exact fun _ h => h))
def prior1199 : List Block := [⟨906,1,2319⟩,⟨26677,1,210447⟩,⟨70720,1,126720⟩,⟨163840,2,184320⟩]
private def terminal1199 : RejectedPartition record.model := ⟨HeavyB.U672To687.c672,HeavyB.U672To687.rejects _ (by decide +kernel)⟩
theorem p1199 : CoverBook.AtBlocks record.model prior1199 :=
  FamilyAction.fromSubset GBAction8.act (dest:=terminal1199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1199 (by exact fun _ h => h))
def prior1212 : List Block := [⟨962,1,26883⟩,⟨5128,1,3852⟩,⟨10293,1,198159⟩,⟨245760,2,221184⟩]
private def terminal1212 : RejectedPartition record.model := ⟨HeavyB.U544To559.c547,HeavyB.U544To559.rejects _ (by decide +kernel)⟩
theorem p1212 : CoverBook.AtBlocks record.model prior1212 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal1212.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1212 (by exact fun _ h => h))
def prior1213 : List Block := [⟨962,1,26883⟩,⟨5128,1,3852⟩,⟨65536,2,98304⟩,⟨190517,1,124431⟩]
private def terminal1213 : RejectedPartition record.model := ⟨HeavyB.U864To871.c865,HeavyB.U864To871.rejects _ (by decide +kernel)⟩
theorem p1213 : CoverBook.AtBlocks record.model prior1213 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction16.act) (dest:=terminal1213.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1213 (by exact fun _ h => h))
def prior1214 : List Block := [⟨962,1,26883⟩,⟨5128,1,3852⟩,⟨67605,1,99903⟩,⟨188448,2,122928⟩]
theorem p1214 : CoverBook.AtBlocks record.model prior1214 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior1215 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨8256,2,221184⟩]
private def next1215 : List Block := [⟨81920,2,110592⟩,⟨147456,2,176128⟩,⟨245760,2,221184⟩]
theorem p1215 : CoverBook.AtBlocks record.model prior1215 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 14)) (next:=next1215) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨81920,2,110592⟩::prior1215) (dest:=prior350) (by decide +kernel) p350),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨147456,2,176128⟩::prior1215) (dest:=prior350) (by decide +kernel) p350),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨245760,2,221184⟩::prior1215) (dest:=prior351) (by decide +kernel) p351),(by simp)⟩)⟩)⟩)
def prior1216 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨16384,2,12288⟩]
private def next1216 : List Block := [⟨106560,2,176128⟩,⟨172096,2,110592⟩,⟨237632,2,12288⟩]
theorem p1216 : CoverBook.AtBlocks record.model prior1216 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1216) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨106560,2,176128⟩::prior1216) (dest:=prior352) (by decide +kernel) p352),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨172096,2,110592⟩::prior1216) (dest:=prior352) (by decide +kernel) p352),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨237632,2,12288⟩::prior1216) (dest:=prior353) (by decide +kernel) p353),(by simp)⟩)⟩)⟩)
def prior1217 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨65536,2,98304⟩]
private def next1217 : List Block := [⟨155712,2,118784⟩,⟨172096,2,110592⟩,⟨188480,2,98304⟩]
theorem p1217 : CoverBook.AtBlocks record.model prior1217 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1217) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨155712,2,118784⟩::prior1217) (dest:=prior354) (by decide +kernel) p354),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨172096,2,110592⟩::prior1217) (dest:=prior354) (by decide +kernel) p354),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188480,2,98304⟩::prior1217) (dest:=prior355) (by decide +kernel) p355),(by simp)⟩)⟩)⟩)
def prior1218 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨81920,2,110592⟩]
private def next1218 : List Block := [⟨8256,2,221184⟩,⟨172096,2,110592⟩]
theorem p1218 : CoverBook.AtBlocks record.model prior1218 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1218) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior1218) (dest:=prior350) (by decide +kernel) p350),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨172096,2,110592⟩::prior1218) (dest:=prior356) (by decide +kernel) p356),(by simp)⟩)⟩)
def prior1219 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨90176,2,184320⟩]
private def next1219 : List Block := [⟨32768,2,20480⟩,⟨163840,2,184320⟩]
theorem p1219 : CoverBook.AtBlocks record.model prior1219 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1219) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior1219) (dest:=prior352) (by decide +kernel) p352),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (prior:=⟨163840,2,184320⟩::prior1219) (dest:=prior356) (by decide +kernel) p356),(by simp)⟩)⟩)
def prior1220 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨122944,2,163840⟩]
private def next1220 : List Block := [⟨131072,2,163840⟩]
theorem p1220 : CoverBook.AtBlocks record.model prior1220 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next1220) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131072,2,163840⟩::prior1220) (dest:=prior355) (by decide +kernel) p355),(by simp)⟩)
def prior1221 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨221248,2,20480⟩]
private def next1221 : List Block := [⟨32768,2,20480⟩]
theorem p1221 : CoverBook.AtBlocks record.model prior1221 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1221) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior1221) (dest:=prior353) (by decide +kernel) p353),(by simp)⟩)
def prior1222 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨245760,2,221184⟩]
private def next1222 : List Block := [⟨8256,2,221184⟩]
theorem p1222 : CoverBook.AtBlocks record.model prior1222 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1222) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior1222) (dest:=prior351) (by decide +kernel) p351),(by simp)⟩)
def prior1223 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨254016,2,0⟩]
private def terminal1223 : RejectedPartition record.model := ⟨HeavyB.U400To415.c411,HeavyB.U400To415.rejects _ (by decide +kernel)⟩
theorem p1223 : CoverBook.AtBlocks record.model prior1223 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction4.act GBAction16.act) GBAction16.act) (dest:=terminal1223.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1223 (by exact fun _ h => h))
def prior1224 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4672,1,28032⟩,⟨8224,2,196656⟩]
private def next1224 : List Block := [⟨245760,2,221184⟩]
theorem p1224 : CoverBook.AtBlocks record.model prior1224 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 14)) (next:=next1224) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨245760,2,221184⟩::prior1224) (dest:=prior357) (by decide +kernel) p357),(by simp)⟩)
def prior1225 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4672,1,28032⟩,⟨65536,2,98304⟩]
private def next1225 : List Block := [⟨188448,2,122928⟩]
theorem p1225 : CoverBook.AtBlocks record.model prior1225 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1225) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188448,2,122928⟩::prior1225) (dest:=prior358) (by decide +kernel) p358),(by simp)⟩)
def prior1226 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4672,1,28032⟩,⟨122912,2,188464⟩]
private def next1226 : List Block := [⟨131072,2,163840⟩]
theorem p1226 : CoverBook.AtBlocks record.model prior1226 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next1226) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131072,2,163840⟩::prior1226) (dest:=prior358) (by decide +kernel) p358),(by simp)⟩)
def prior1227 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4672,1,28032⟩,⟨245760,2,221184⟩]
private def next1227 : List Block := [⟨8224,2,196656⟩]
theorem p1227 : CoverBook.AtBlocks record.model prior1227 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1227) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8224,2,196656⟩::prior1227) (dest:=prior357) (by decide +kernel) p357),(by simp)⟩)
def prior1228 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4672,1,28032⟩,⟨253984,2,24624⟩]
private def terminal1228 : RejectedPartition record.model := ⟨HeavyB.U432To447.c432,HeavyB.U432To447.rejects _ (by decide +kernel)⟩
theorem p1228 : CoverBook.AtBlocks record.model prior1228 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1228.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1228 (by exact fun _ h => h))
def prior1229 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨8224,2,196656⟩,⟨16384,2,12288⟩]
private def next1229 : List Block := [⟨234048,1,212352⟩]
theorem p1229 : CoverBook.AtBlocks record.model prior1229 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1229) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234048,1,212352⟩::prior1229) (dest:=prior359) (by decide +kernel) p359),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1229
