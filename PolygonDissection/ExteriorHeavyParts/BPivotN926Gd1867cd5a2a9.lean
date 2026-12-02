import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN93G811afb638cf8
import PolygonDissection.ExteriorHeavyParts.BU880To895
import PolygonDissection.ExteriorHeavyParts.BU896To911
import PolygonDissection.ExteriorHeavyParts.BU912To927
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior926 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨16672,2,12528⟩,⟨239701,1,13887⟩]
private def terminal926 : RejectedPartition record.model := ⟨HeavyB.U880To895.c893,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p926 : CoverBook.AtBlocks record.model prior926 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal926.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal926 (by exact fun _ h => h))
def prior939 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨24608,2,208944⟩,⟨231765,1,210687⟩]
private def terminal939 : RejectedPartition record.model := ⟨HeavyB.U880To895.c881,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p939 : CoverBook.AtBlocks record.model prior939 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal939.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal939 (by exact fun _ h => h))
def prior970 : List Block := [⟨642,1,2499⟩,⟨5184,1,28416⟩,⟨8200,2,196620⟩,⟨248117,1,222927⟩]
private def terminal970 : RejectedPartition record.model := ⟨HeavyB.U912To927.c918,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p970 : CoverBook.AtBlocks record.model prior970 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal970.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal970 (by exact fun _ h => h))
def prior984 : List Block := [⟨642,1,2499⟩,⟨5416,1,4092⟩,⟨16384,2,12288⟩,⟨239701,1,13887⟩]
private def terminal984 : RejectedPartition record.model := ⟨HeavyB.U880To895.c894,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p984 : CoverBook.AtBlocks record.model prior984 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal984.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal984 (by exact fun _ h => h))
def prior999 : List Block := [⟨642,1,2499⟩,⟨8200,2,196620⟩,⟨16384,2,12288⟩,⟨231765,1,210687⟩]
private def next999 : List Block := [⟨5152,1,3888⟩]
theorem p999 : CoverBook.AtBlocks record.model prior999 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next999) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior999) (dest:=prior292) (by decide +kernel) p292),(by simp)⟩)
def prior1003 : List Block := [⟨642,1,2499⟩,⟨8200,2,196620⟩,⟨21536,1,16176⟩,⟨231765,1,210687⟩]
private def terminal1003 : RejectedPartition record.model := ⟨HeavyB.U880To895.c882,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p1003 : CoverBook.AtBlocks record.model prior1003 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1003.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1003 (by exact fun _ h => h))
def prior1020 : List Block := [⟨642,1,2499⟩,⟨13352,1,200508⟩,⟨16384,2,12288⟩,⟨231765,1,210687⟩]
private def terminal1020 : RejectedPartition record.model := ⟨HeavyB.U880To895.c883,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p1020 : CoverBook.AtBlocks record.model prior1020 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1020.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1020 (by exact fun _ h => h))
def prior1112 : List Block := [⟨704,1,27072⟩,⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨247829,1,222783⟩]
private def next1112 : List Block := [⟨288,2,240⟩]
theorem p1112 : CoverBook.AtBlocks record.model prior1112 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1112) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨288,2,240⟩::prior1112) (dest:=prior132) (by decide +kernel) p132),(by simp)⟩)
def prior1113 : List Block := [⟨704,1,27072⟩,⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨248117,1,222927⟩]
private def terminal1113 : RejectedPartition record.model := ⟨HeavyB.U912To927.c921,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p1113 : CoverBook.AtBlocks record.model prior1113 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal1113.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1113 (by exact fun _ h => h))
def prior1114 : List Block := [⟨704,1,27072⟩,⟨5122,1,3843⟩,⟨8488,2,196860⟩,⟨247829,1,222783⟩]
private def terminal1114 : RejectedPartition record.model := ⟨HeavyB.U912To927.c914,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p1114 : CoverBook.AtBlocks record.model prior1114 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1114.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1114 (by exact fun _ h => h))
def prior1124 : List Block := [⟨704,1,27072⟩,⟨5386,1,4047⟩,⟨8224,2,196656⟩,⟨247829,1,222783⟩]
private def terminal1124 : RejectedPartition record.model := ⟨HeavyB.U912To927.c916,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p1124 : CoverBook.AtBlocks record.model prior1124 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1124.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1124 (by exact fun _ h => h))
def prior1167 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨8256,2,221184⟩,⟨247829,1,222783⟩]
private def terminal1167 : RejectedPartition record.model := ⟨HeavyB.U896To911.c911,HeavyB.U896To911.rejects _ (by decide +kernel)⟩
theorem p1167 : CoverBook.AtBlocks record.model prior1167 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1167.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1167 (by exact fun _ h => h))
def prior1172 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨16384,2,12288⟩,⟨239701,1,13887⟩]
private def terminal1172 : RejectedPartition record.model := ⟨HeavyB.U880To895.c895,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p1172 : CoverBook.AtBlocks record.model prior1172 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1172.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1172 (by exact fun _ h => h))
def prior1183 : List Block := [⟨906,1,2319⟩,⟨5184,1,28416⟩,⟨8224,2,196656⟩,⟨247829,1,222783⟩]
private def terminal1183 : RejectedPartition record.model := ⟨HeavyB.U912To927.c912,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p1183 : CoverBook.AtBlocks record.model prior1183 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1183.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1183 (by exact fun _ h => h))
def prior1211 : List Block := [⟨962,1,26883⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨247829,1,222783⟩]
private def terminal1211 : RejectedPartition record.model := ⟨HeavyB.U912To927.c913,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p1211 : CoverBook.AtBlocks record.model prior1211 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1211.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1211 (by exact fun _ h => h))
def prior1268 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,196656⟩,⟨215381,1,218879⟩]
private def next1268 : List Block := [⟨32768,2,20480⟩]
theorem p1268 : CoverBook.AtBlocks record.model prior1268 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next1268) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior1268) (dest:=prior368) (by decide +kernel) p368),(by simp)⟩)
def prior1269 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,196656⟩,⟨248149,1,198399⟩]
private def terminal1269 : RejectedPartition record.model := ⟨HeavyB.U912To927.c923,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p1269 : CoverBook.AtBlocks record.model prior1269 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1269.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1269 (by exact fun _ h => h))
def prior1271 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8256,2,221184⟩,⟨248117,1,222927⟩]
private def terminal1271 : RejectedPartition record.model := ⟨HeavyB.U912To927.c919,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p1271 : CoverBook.AtBlocks record.model prior1271 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction8.act) (dest:=terminal1271.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1271 (by exact fun _ h => h))
def prior1276 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨16384,2,12288⟩,⟨231765,1,210687⟩]
private def next1276 : List Block := [⟨8224,2,196656⟩]
theorem p1276 : CoverBook.AtBlocks record.model prior1276 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1276) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8224,2,196656⟩::prior1276) (dest:=prior368) (by decide +kernel) p368),(by simp)⟩)
def prior1277 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨16384,2,12288⟩,⟨239989,1,14031⟩]
private def terminal1277 : RejectedPartition record.model := ⟨HeavyB.U896To911.c897,HeavyB.U896To911.rejects _ (by decide +kernel)⟩
theorem p1277 : CoverBook.AtBlocks record.model prior1277 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction4.act) GBAction8.act) (dest:=terminal1277.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1277 (by exact fun _ h => h))
def prior1282 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨24608,2,208944⟩,⟨231765,1,210687⟩]
private def terminal1282 : RejectedPartition record.model := ⟨HeavyB.U880To895.c885,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p1282 : CoverBook.AtBlocks record.model prior1282 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1282.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1282 (by exact fun _ h => h))
def prior1292 : List Block := [⟨1154,1,2883⟩,⟨4672,1,28032⟩,⟨8200,2,196620⟩,⟨248117,1,222927⟩]
private def terminal1292 : RejectedPartition record.model := ⟨HeavyB.U912To927.c920,HeavyB.U912To927.rejects _ (by decide +kernel)⟩
theorem p1292 : CoverBook.AtBlocks record.model prior1292 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal1292.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1292 (by exact fun _ h => h))
def prior1296 : List Block := [⟨1154,1,2883⟩,⟨8200,2,196620⟩,⟨16384,2,12288⟩,⟨231765,1,210687⟩]
private def next1296 : List Block := [⟨4640,1,3504⟩]
theorem p1296 : CoverBook.AtBlocks record.model prior1296 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1296) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior1296) (dest:=prior368) (by decide +kernel) p368),(by simp)⟩)
def prior1298 : List Block := [⟨1154,1,2883⟩,⟨8200,2,196620⟩,⟨21024,1,15792⟩,⟨231765,1,210687⟩]
private def terminal1298 : RejectedPartition record.model := ⟨HeavyB.U880To895.c886,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p1298 : CoverBook.AtBlocks record.model prior1298 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1298.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1298 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1298
