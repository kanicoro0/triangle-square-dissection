import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.BPivotCut4
import PolygonDissection.ExteriorHeavyParts.BU272To287
import PolygonDissection.ExteriorHeavyParts.BU400To415
import PolygonDissection.ExteriorHeavyParts.BU416To431
import PolygonDissection.ExteriorHeavyParts.BU512To527
import PolygonDissection.ExteriorHeavyParts.BU576To591
import PolygonDissection.ExteriorHeavyParts.BU640To655
import PolygonDissection.ExteriorHeavyParts.BU736To751
import PolygonDissection.ExteriorHeavyParts.BU800To815
import PolygonDissection.ExteriorHeavyParts.BU832To847
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior361 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨12896,1,224688⟩,⟨81920,2,110592⟩,⟨163840,2,184320⟩]
private def terminal361 : RejectedPartition record.model := ⟨HeavyB.U400To415.c415,HeavyB.U400To415.rejects _ (by decide +kernel)⟩
theorem p361 : CoverBook.AtBlocks record.model prior361 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal361.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal361 (by exact fun _ h => h))
def prior362 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨16384,2,12288⟩,⟨65536,2,98304⟩,⟨176736,1,114096⟩]
private def terminal362 : RejectedPartition record.model := ⟨HeavyB.U416To431.c425,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p362 : CoverBook.AtBlocks record.model prior362 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction8.act) (dest:=terminal362.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal362 (by exact fun _ h => h))
def prior363 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨16384,2,12288⟩,⟨70176,1,101808⟩,⟨172096,2,110592⟩]
private def terminal363 : RejectedPartition record.model := ⟨HeavyB.U416To431.c421,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p363 : CoverBook.AtBlocks record.model prior363 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction16.act) GBAction8.act) (dest:=terminal363.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal363 (by exact fun _ h => h))
def prior364 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨21024,1,15792⟩,⟨65536,2,98304⟩,⟨172096,2,110592⟩]
private def terminal364 : RejectedPartition record.model := ⟨HeavyB.U416To431.c417,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p364 : CoverBook.AtBlocks record.model prior364 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction8.act) (dest:=terminal364.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal364 (by exact fun _ h => h))
def prior365 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨24608,2,208944⟩,⟨70208,1,126336⟩,⟨163840,2,184320⟩]
private def terminal365 : RejectedPartition record.model := ⟨HeavyB.U416To431.c419,HeavyB.U416To431.rejects _ (by decide +kernel)⟩
theorem p365 : CoverBook.AtBlocks record.model prior365 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal365.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal365 (by exact fun _ h => h))
def prior366 : List Block := [⟨1154,1,2883⟩,⟨2389,1,26367⟩,⟨4616,1,3468⟩,⟨8224,2,196656⟩,⟨245760,2,221184⟩]
private def terminal366 : RejectedPartition record.model := ⟨HeavyB.U512To527.c513,HeavyB.U512To527.rejects _ (by decide +kernel)⟩
theorem p366 : CoverBook.AtBlocks record.model prior366 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal366.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal366 (by exact fun _ h => h))
def prior367 : List Block := [⟨1154,1,2883⟩,⟨2389,1,26367⟩,⟨4616,1,3468⟩,⟨65536,2,98304⟩,⟨188448,2,122928⟩]
theorem p367 : CoverBook.AtBlocks record.model prior367 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction8.act) (dest:=HeavyB.Cut4.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t0 (by exact fun _ h => h))
def prior369 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8256,2,221184⟩,⟨81920,2,110592⟩,⟨166197,1,186063⟩]
private def terminal369 : RejectedPartition record.model := ⟨HeavyB.U800To815.c806,HeavyB.U800To815.rejects _ (by decide +kernel)⟩
theorem p369 : CoverBook.AtBlocks record.model prior369 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction4.act) GBAction8.act) (dest:=terminal369.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal369 (by exact fun _ h => h))
def prior370 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨10613,1,222927⟩,⟨81920,2,110592⟩,⟨163840,2,184320⟩]
private def terminal370 : RejectedPartition record.model := ⟨HeavyB.U576To591.c589,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p370 : CoverBook.AtBlocks record.model prior370 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction8.act) (dest:=terminal370.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal370 (by exact fun _ h => h))
def prior371 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨16384,2,12288⟩,⟨65536,2,98304⟩,⟨174453,1,112335⟩]
private def terminal371 : RejectedPartition record.model := ⟨HeavyB.U832To847.c847,HeavyB.U832To847.rejects _ (by decide +kernel)⟩
theorem p371 : CoverBook.AtBlocks record.model prior371 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction4.act) GBAction8.act) (dest:=terminal371.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal371 (by exact fun _ h => h))
def prior372 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨16384,2,12288⟩,⟨67893,1,100047⟩,⟨172096,2,110592⟩]
private def terminal372 : RejectedPartition record.model := ⟨HeavyB.U736To751.c736,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p372 : CoverBook.AtBlocks record.model prior372 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction4.act) GBAction8.act) (dest:=terminal372.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal372 (by exact fun _ h => h))
def prior373 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨18741,1,14031⟩,⟨65536,2,98304⟩,⟨172096,2,110592⟩]
private def terminal373 : RejectedPartition record.model := ⟨HeavyB.U640To655.c651,HeavyB.U640To655.rejects _ (by decide +kernel)⟩
theorem p373 : CoverBook.AtBlocks record.model prior373 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction4.act) GBAction8.act) (dest:=terminal373.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal373 (by exact fun _ h => h))
def prior374 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨24608,2,208944⟩,⟨67925,1,124671⟩,⟨163840,2,184320⟩]
private def terminal374 : RejectedPartition record.model := ⟨HeavyB.U736To751.c749,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p374 : CoverBook.AtBlocks record.model prior374 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal374.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal374 (by exact fun _ h => h))
def prior375 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
theorem p375 : CoverBook.AtBlocks record.model prior375 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior376 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨16384,2,12288⟩,⟨230368,1,211248⟩]
theorem p376 : CoverBook.AtBlocks record.model prior376 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior377 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨16672,2,12528⟩,⟨230080,1,211392⟩]
theorem p377 : CoverBook.AtBlocks record.model prior377 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior381 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8488,2,196860⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
theorem p381 : CoverBook.AtBlocks record.model prior381 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior396 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨24584,2,208908⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
theorem p396 : CoverBook.AtBlocks record.model prior396 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior397 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨24584,2,208908⟩,⟨66240,1,125376⟩,⟨164128,2,184560⟩]
theorem p397 : CoverBook.AtBlocks record.model prior397 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior398 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨24584,2,208908⟩,⟨66528,1,125232⟩,⟨163840,2,184320⟩]
theorem p398 : CoverBook.AtBlocks record.model prior398 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior399 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨24872,2,209148⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
theorem p399 : CoverBook.AtBlocks record.model prior399 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior401 : List Block := [⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨8224,2,196656⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def terminal401 : RejectedPartition record.model := ⟨HeavyB.U272To287.c278,HeavyB.U272To287.rejects _ (by decide +kernel)⟩
theorem p401 : CoverBook.AtBlocks record.model prior401 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal401.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal401 (by exact fun _ h => h))
def prior407 : List Block := [⟨2069,1,1599⟩,⟨5386,1,4047⟩,⟨24608,2,208944⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
private def terminal407 : RejectedPartition record.model := ⟨HeavyB.U272To287.c284,HeavyB.U272To287.rejects _ (by decide +kernel)⟩
theorem p407 : CoverBook.AtBlocks record.model prior407 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal407.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal407 (by exact fun _ h => h))
def prior408 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
theorem p408 : CoverBook.AtBlocks record.model prior408 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p408
