import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.BPivotN29Gfef15f9891f0
import PolygonDissection.ExteriorHeavyParts.BU272To287
import PolygonDissection.ExteriorHeavyParts.BU288To303
import PolygonDissection.ExteriorHeavyParts.BU400To415
import PolygonDissection.ExteriorHeavyParts.BU416To431
import PolygonDissection.ExteriorHeavyParts.BU560To575
import PolygonDissection.ExteriorHeavyParts.BU656To671
import PolygonDissection.ExteriorHeavyParts.BU736To751
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior310 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨24608,2,208944⟩,⟨67925,1,124671⟩,⟨163840,2,184320⟩]
private def terminal310 : RejectedPartition record.model := ⟨HeavyB.U736To751.c745,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p310 : CoverBook.AtBlocks record.model prior310 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal310.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal310 (by exact fun _ h => h))
def prior311 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨26677,1,210447⟩,⟨65856,2,123072⟩,⟨163840,2,184320⟩]
private def terminal311 : RejectedPartition record.model := ⟨HeavyB.U656To671.c667,HeavyB.U656To671.rejects _ (by decide +kernel)⟩
theorem p311 : CoverBook.AtBlocks record.model prior311 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal311.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal311 (by exact fun _ h => h))
def prior317 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨245760,2,221184⟩]
theorem p317 : CoverBook.AtBlocks record.model prior317 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior318 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨246048,2,221424⟩]
theorem p318 : CoverBook.AtBlocks record.model prior318 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior319 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8488,2,196860⟩,⟨245760,2,221184⟩]
theorem p319 : CoverBook.AtBlocks record.model prior319 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior320 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨65536,2,98304⟩,⟨188424,2,122892⟩]
theorem p320 : CoverBook.AtBlocks record.model prior320 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior321 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨65536,2,98304⟩,⟨188712,2,123132⟩]
theorem p321 : CoverBook.AtBlocks record.model prior321 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior322 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨65800,2,98508⟩,⟨188448,2,122928⟩]
theorem p322 : CoverBook.AtBlocks record.model prior322 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior323 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨8224,2,196656⟩,⟨245760,2,221184⟩]
private def terminal323 : RejectedPartition record.model := ⟨HeavyB.U272To287.c277,HeavyB.U272To287.rejects _ (by decide +kernel)⟩
theorem p323 : CoverBook.AtBlocks record.model prior323 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal323.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal323 (by exact fun _ h => h))
def prior324 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨65536,2,98304⟩,⟨188448,2,122928⟩]
private def terminal324 : RejectedPartition record.model := ⟨HeavyB.U288To303.c292,HeavyB.U288To303.rejects _ (by decide +kernel)⟩
theorem p324 : CoverBook.AtBlocks record.model prior324 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal324.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal324 (by exact fun _ h => h))
def prior325 : List Block := [⟨704,1,27072⟩,⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨245760,2,221184⟩]
theorem p325 : CoverBook.AtBlocks record.model prior325 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior326 : List Block := [⟨704,1,27072⟩,⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨65536,2,98304⟩,⟨188448,2,122928⟩]
theorem p326 : CoverBook.AtBlocks record.model prior326 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior344 : List Block := [⟨906,1,2319⟩,⟨5152,1,3888⟩,⟨10325,1,222783⟩,⟨81920,2,110592⟩,⟨163840,2,184320⟩]
private def terminal344 : RejectedPartition record.model := ⟨HeavyB.U560To575.c572,HeavyB.U560To575.rejects _ (by decide +kernel)⟩
theorem p344 : CoverBook.AtBlocks record.model prior344 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal344.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal344 (by exact fun _ h => h))
def prior350 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨8256,2,221184⟩,⟨81920,2,110592⟩]
private def next350 : List Block := [⟨163840,2,184320⟩]
theorem p350 : CoverBook.AtBlocks record.model prior350 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next350) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨163840,2,184320⟩::prior350) (dest:=prior47) (by decide +kernel) p47),(by simp)⟩)
def prior351 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨8256,2,221184⟩,⟨245760,2,221184⟩]
private def terminal351 : RejectedPartition record.model := ⟨HeavyB.U400To415.c406,HeavyB.U400To415.rejects _ (by decide +kernel)⟩
theorem p351 : CoverBook.AtBlocks record.model prior351 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction4.act GBAction16.act) GBAction16.act) (dest:=terminal351.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal351 (by exact fun _ h => h))
def prior352 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨16384,2,12288⟩,⟨106560,2,176128⟩]
private def next352 : List Block := [⟨131072,2,163840⟩]
theorem p352 : CoverBook.AtBlocks record.model prior352 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next352) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131072,2,163840⟩::prior352) (dest:=prior48) (by decide +kernel) p48),(by simp)⟩)
def prior353 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨16384,2,12288⟩,⟨237632,2,12288⟩]
private def terminal353 : RejectedPartition record.model := ⟨HeavyB.U400To415.c410,HeavyB.U400To415.rejects _ (by decide +kernel)⟩
theorem p353 : CoverBook.AtBlocks record.model prior353 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction4.act) GBAction16.act) GBAction16.act) (dest:=terminal353.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal353 (by exact fun _ h => h))
def prior354 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨65536,2,98304⟩,⟨155712,2,118784⟩]
private def next354 : List Block := [⟨32768,2,20480⟩]
theorem p354 : CoverBook.AtBlocks record.model prior354 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next354) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior354) (dest:=prior48) (by decide +kernel) p48),(by simp)⟩)
def prior355 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨65536,2,98304⟩,⟨188480,2,98304⟩]
private def terminal355 : RejectedPartition record.model := ⟨HeavyB.U400To415.c409,HeavyB.U400To415.rejects _ (by decide +kernel)⟩
theorem p355 : CoverBook.AtBlocks record.model prior355 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction4.act) GBAction16.act) GBAction16.act) (dest:=terminal355.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal355 (by exact fun _ h => h))
def prior356 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨81920,2,110592⟩,⟨172096,2,110592⟩]
private def terminal356 : RejectedPartition record.model := ⟨HeavyB.U400To415.c408,HeavyB.U400To415.rejects _ (by decide +kernel)⟩
theorem p356 : CoverBook.AtBlocks record.model prior356 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction4.act) GBAction16.act) GBAction16.act) (dest:=terminal356.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal356 (by exact fun _ h => h))
def prior357 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4672,1,28032⟩,⟨8224,2,196656⟩,⟨245760,2,221184⟩]
private def terminal357 : RejectedPartition record.model := ⟨HeavyB.U400To415.c412,HeavyB.U400To415.rejects _ (by decide +kernel)⟩
theorem p357 : CoverBook.AtBlocks record.model prior357 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal357.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal357 (by exact fun _ h => h))
def prior358 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4672,1,28032⟩,⟨65536,2,98304⟩,⟨188448,2,122928⟩]
private def terminal358 : RejectedPartition record.model := ⟨HeavyB.U416To431.c427,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p358 : CoverBook.AtBlocks record.model prior358 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction8.act) (dest:=terminal358.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal358 (by exact fun _ h => h))
def prior359 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨8224,2,196656⟩,⟨16384,2,12288⟩,⟨234048,1,212352⟩]
private def terminal359 : RejectedPartition record.model := ⟨HeavyB.U400To415.c413,HeavyB.U400To415.rejects _ (by decide +kernel)⟩
theorem p359 : CoverBook.AtBlocks record.model prior359 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction16.act) GBAction8.act) (dest:=terminal359.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal359 (by exact fun _ h => h))
def prior360 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨8256,2,221184⟩,⟨81920,2,110592⟩,⟨168480,1,187824⟩]
private def terminal360 : RejectedPartition record.model := ⟨HeavyB.U416To431.c423,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p360 : CoverBook.AtBlocks record.model prior360 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction8.act) (dest:=terminal360.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal360 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p360
