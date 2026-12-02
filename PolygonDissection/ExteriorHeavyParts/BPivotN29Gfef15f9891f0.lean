import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN0G54229862f13d
import PolygonDissection.ExteriorHeavyParts.BPivotN3G870faccd0bc0
import PolygonDissection.ExteriorHeavyParts.BU112To127
import PolygonDissection.ExteriorHeavyParts.BU176To191
import PolygonDissection.ExteriorHeavyParts.BU32To47
import PolygonDissection.ExteriorHeavyParts.BU368To383
import PolygonDissection.ExteriorHeavyParts.BU400To415
import PolygonDissection.ExteriorHeavyParts.BU80To95
import PolygonDissection.ExteriorHeavyParts.BU96To111
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior29 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨66208,1,100848⟩,⟨172096,2,110592⟩]
private def terminal29 : RejectedPartition record.model := ⟨HeavyB.U32To47.c38,HeavyB.U32To47.rejects _ (by decide +kernel)⟩
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal29.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal29 (by exact fun _ h => h))
def prior30 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨17056,1,14832⟩,⟨65536,2,98304⟩,⟨172096,2,110592⟩]
private def terminal30 : RejectedPartition record.model := ⟨HeavyB.U32To47.c34,HeavyB.U32To47.rejects _ (by decide +kernel)⟩
theorem p30 : CoverBook.AtBlocks record.model prior30 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal30.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal30 (by exact fun _ h => h))
def prior31 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨24608,2,208944⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
private def terminal31 : RejectedPartition record.model := ⟨HeavyB.U32To47.c36,HeavyB.U32To47.rejects _ (by decide +kernel)⟩
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal31.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal31 (by exact fun _ h => h))
def prior32 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨245760,2,221184⟩]
private def terminal32 : RejectedPartition record.model := ⟨HeavyB.U80To95.c92,HeavyB.U80To95.rejects _ (by decide +kernel)⟩
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal32.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal32 (by exact fun _ h => h))
def prior33 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨65536,2,98304⟩,⟨188448,2,122928⟩]
private def terminal33 : RejectedPartition record.model := ⟨HeavyB.U96To111.c107,HeavyB.U96To111.rejects _ (by decide +kernel)⟩
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal33.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal33 (by exact fun _ h => h))
def prior34 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨16384,2,12288⟩,⟨229696,2,209088⟩]
private def terminal34 : RejectedPartition record.model := ⟨HeavyB.U80To95.c93,HeavyB.U80To95.rejects _ (by decide +kernel)⟩
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal34 (by exact fun _ h => h))
def prior35 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨8256,2,221184⟩,⟨81920,2,110592⟩,⟨164128,2,184560⟩]
private def terminal35 : RejectedPartition record.model := ⟨HeavyB.U96To111.c103,HeavyB.U96To111.rejects _ (by decide +kernel)⟩
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal35.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal35 (by exact fun _ h => h))
def prior36 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨8544,2,221424⟩,⟨81920,2,110592⟩,⟨163840,2,184320⟩]
private def terminal36 : RejectedPartition record.model := ⟨HeavyB.U80To95.c95,HeavyB.U80To95.rejects _ (by decide +kernel)⟩
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal36.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal36 (by exact fun _ h => h))
def prior37 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨65536,2,98304⟩,⟨172384,2,110832⟩]
private def terminal37 : RejectedPartition record.model := ⟨HeavyB.U96To111.c105,HeavyB.U96To111.rejects _ (by decide +kernel)⟩
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal37 (by exact fun _ h => h))
def prior38 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨65824,2,98544⟩,⟨172096,2,110592⟩]
private def terminal38 : RejectedPartition record.model := ⟨HeavyB.U96To111.c101,HeavyB.U96To111.rejects _ (by decide +kernel)⟩
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal38.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal38 (by exact fun _ h => h))
def prior39 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨16672,2,12528⟩,⟨65536,2,98304⟩,⟨172096,2,110592⟩]
private def terminal39 : RejectedPartition record.model := ⟨HeavyB.U96To111.c97,HeavyB.U96To111.rejects _ (by decide +kernel)⟩
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal39 (by exact fun _ h => h))
def prior40 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨24608,2,208944⟩,⟨65856,2,123072⟩,⟨163840,2,184320⟩]
private def terminal40 : RejectedPartition record.model := ⟨HeavyB.U96To111.c99,HeavyB.U96To111.rejects _ (by decide +kernel)⟩
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal40.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal40 (by exact fun _ h => h))
def prior41 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨5416,1,4092⟩,⟨8256,2,221184⟩,⟨81920,2,110592⟩,⟨163840,2,184320⟩]
private def terminal41 : RejectedPartition record.model := ⟨HeavyB.U112To127.c114,HeavyB.U112To127.rejects _ (by decide +kernel)⟩
theorem p41 : CoverBook.AtBlocks record.model prior41 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal41.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal41 (by exact fun _ h => h))
def prior42 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨5416,1,4092⟩,⟨16384,2,12288⟩,⟨65536,2,98304⟩,⟨172096,2,110592⟩]
private def terminal42 : RejectedPartition record.model := ⟨HeavyB.U112To127.c116,HeavyB.U112To127.rejects _ (by decide +kernel)⟩
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal42.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal42 (by exact fun _ h => h))
def prior43 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨5152,1,3888⟩,⟨8256,2,221184⟩,⟨81920,2,110592⟩,⟨163840,2,184320⟩]
private def terminal43 : RejectedPartition record.model := ⟨HeavyB.U368To383.c377,HeavyB.U368To383.rejects _ (by decide +kernel)⟩
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal43.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal43 (by exact fun _ h => h))
def prior44 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨5152,1,3888⟩,⟨16384,2,12288⟩,⟨65536,2,98304⟩,⟨172096,2,110592⟩]
private def terminal44 : RejectedPartition record.model := ⟨HeavyB.U368To383.c379,HeavyB.U368To383.rejects _ (by decide +kernel)⟩
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction8.act) (dest:=terminal44.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal44 (by exact fun _ h => h))
def prior45 : List Block := [⟨906,1,2319⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨8256,2,221184⟩,⟨81920,2,110592⟩,⟨163840,2,184320⟩]
private def terminal45 : RejectedPartition record.model := ⟨HeavyB.U176To191.c183,HeavyB.U176To191.rejects _ (by decide +kernel)⟩
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal45.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal45 (by exact fun _ h => h))
def prior46 : List Block := [⟨906,1,2319⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨16384,2,12288⟩,⟨65536,2,98304⟩,⟨172096,2,110592⟩]
private def terminal46 : RejectedPartition record.model := ⟨HeavyB.U176To191.c185,HeavyB.U176To191.rejects _ (by decide +kernel)⟩
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal46.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal46 (by exact fun _ h => h))
def prior47 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨8256,2,221184⟩,⟨81920,2,110592⟩,⟨163840,2,184320⟩]
private def terminal47 : RejectedPartition record.model := ⟨HeavyB.U400To415.c405,HeavyB.U400To415.rejects _ (by decide +kernel)⟩
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction4.act GBAction16.act) GBAction16.act) (dest:=terminal47.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal47 (by exact fun _ h => h))
def prior48 : List Block := [⟨1154,1,2883⟩,⟨2333,1,1779⟩,⟨4640,1,3504⟩,⟨16384,2,12288⟩,⟨65536,2,98304⟩,⟨172096,2,110592⟩]
private def terminal48 : RejectedPartition record.model := ⟨HeavyB.U400To415.c407,HeavyB.U400To415.rejects _ (by decide +kernel)⟩
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction4.act) GBAction16.act) GBAction16.act) (dest:=terminal48.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal48 (by exact fun _ h => h))
def prior49 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨8256,2,221184⟩]
private def next49 : List Block := [⟨81920,2,110592⟩,⟨147456,2,176128⟩,⟨245760,2,221184⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 14)) (next:=next49) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨81920,2,110592⟩::prior49) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨147456,2,176128⟩::prior49) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨245760,2,221184⟩::prior49) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)⟩)⟩)
def prior50 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨16384,2,12288⟩]
private def next50 : List Block := [⟨106560,2,176128⟩,⟨172096,2,110592⟩,⟨237632,2,12288⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next50) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨106560,2,176128⟩::prior50) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨172096,2,110592⟩::prior50) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨237632,2,12288⟩::prior50) (dest:=prior5) (by decide +kernel) p5),(by simp)⟩)⟩)⟩)
def prior51 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨65536,2,98304⟩]
private def next51 : List Block := [⟨155712,2,118784⟩,⟨172096,2,110592⟩,⟨188480,2,98304⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next51) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨155712,2,118784⟩::prior51) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨172096,2,110592⟩::prior51) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188480,2,98304⟩::prior51) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)⟩)⟩)
def prior52 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨81920,2,110592⟩]
private def next52 : List Block := [⟨8256,2,221184⟩,⟨172096,2,110592⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next52) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior52) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨172096,2,110592⟩::prior52) (dest:=prior8) (by decide +kernel) p8),(by simp)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p52
