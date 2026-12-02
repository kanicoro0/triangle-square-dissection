import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.BPivotCut4
import PolygonDissection.ExteriorHeavyParts.BPivotCut5
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN98G9bff7268001fCut
import PolygonDissection.ExteriorHeavyParts.BU448To463
import PolygonDissection.ExteriorHeavyParts.BU480To495
import PolygonDissection.ExteriorHeavyParts.BU80To95
import PolygonDissection.ExteriorHeavyParts.BU864To871
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior414 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨24608,2,208944⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
theorem p414 : CoverBook.AtBlocks record.model prior414 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior415 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨16384,2,12288⟩,⟨34368,1,12928⟩,⟨200864,1,197744⟩]
private def terminal415 : RejectedPartition record.model := ⟨HeavyB.U448To463.c458,HeavyB.U448To463.rejects _ (by decide +kernel)⟩
theorem p415 : CoverBook.AtBlocks record.model prior415 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction4.act) (dest:=terminal415.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal415 (by exact fun _ h => h))
def prior416 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨34368,1,12928⟩,⟨65536,2,98304⟩,⟨143528,1,99452⟩]
private def terminal416 : RejectedPartition record.model := ⟨HeavyB.U480To495.c495,HeavyB.U480To495.rejects _ (by decide +kernel)⟩
theorem p416 : CoverBook.AtBlocks record.model prior416 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction4.act) (dest:=terminal416.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal416 (by exact fun _ h => h))
def prior440 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨5152,1,3888⟩,⟨10325,1,222783⟩]
theorem p440 : CoverBook.AtBlocks record.model prior440 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut4.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t3 (by exact fun _ h => h))
def prior445 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨5152,1,3888⟩,⟨125013,1,165439⟩]
private def next445 : List Block := [⟨131072,2,163840⟩]
theorem p445 : CoverBook.AtBlocks record.model prior445 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next445) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131072,2,163840⟩::prior445) (dest:=prior98) (by decide +kernel) p98),(by simp)⟩)
def prior461 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨10325,1,222783⟩,⟨87072,1,114480⟩]
theorem p461 : CoverBook.AtBlocks record.model prior461 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut4.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t3 (by exact fun _ h => h))
def prior463 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨10325,1,222783⟩,⟨250912,1,225072⟩]
theorem p463 : CoverBook.AtBlocks record.model prior463 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut4.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t3 (by exact fun _ h => h))
def prior476 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨21536,1,16176⟩,⟨108629,1,177727⟩]
theorem p476 : CoverBook.AtBlocks record.model prior476 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut7.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t0 (by exact fun _ h => h))
def prior480 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨26677,1,210447⟩,⟨98304,2,118784⟩]
theorem p480 : CoverBook.AtBlocks record.model prior480 :=
  FamilyAction.fromSubset GBAction16.act (dest:=HeavyB.Cut5.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t3 (by exact fun _ h => h))
def prior484 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨65536,2,98304⟩,⟨190549,1,99903⟩]
private def next484 : List Block := [⟨5152,1,3888⟩]
theorem p484 : CoverBook.AtBlocks record.model prior484 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next484) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior484) (dest:=prior98) (by decide +kernel) p98),(by simp)⟩)
def prior490 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨70688,1,102192⟩,⟨157781,1,120383⟩]
theorem p490 : CoverBook.AtBlocks record.model prior490 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut7.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t0 (by exact fun _ h => h))
def prior491 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨70688,1,102192⟩,⟨190549,1,99903⟩]
private def terminal491 : RejectedPartition record.model := ⟨HeavyB.U864To871.c870,HeavyB.U864To871.rejects _ (by decide +kernel)⟩
theorem p491 : CoverBook.AtBlocks record.model prior491 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal491.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal491 (by exact fun _ h => h))
def prior498 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨87072,1,114480⟩,⟨174165,1,112191⟩]
theorem p498 : CoverBook.AtBlocks record.model prior498 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut7.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t0 (by exact fun _ h => h))
def prior499 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩]
theorem p499 : CoverBook.AtBlocks record.model prior499 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior500 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8200,2,196620⟩]
private def next500 : List Block := [⟨5152,1,3888⟩,⟨250912,1,225072⟩]
theorem p500 : CoverBook.AtBlocks record.model prior500 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next500) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior500) (dest:=prior121) (by decide +kernel) p121),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨250912,1,225072⟩::prior500) (dest:=prior127) (by decide +kernel) p127),(by simp)⟩)⟩)
def prior501 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨13352,1,200508⟩]
private def next501 : List Block := [⟨245760,2,221184⟩]
theorem p501 : CoverBook.AtBlocks record.model prior501 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 14)) (next:=next501) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨245760,2,221184⟩::prior501) (dest:=prior128) (by decide +kernel) p128),(by simp)⟩)
def prior502 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨65536,2,98304⟩]
private def next502 : List Block := [⟨5128,1,3852⟩,⟨188424,2,122892⟩,⟨193576,1,126780⟩]
theorem p502 : CoverBook.AtBlocks record.model prior502 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next502) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior502) (dest:=prior122) (by decide +kernel) p122),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188424,2,122892⟩::prior502) (dest:=prior129) (by decide +kernel) p129),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨193576,1,126780⟩::prior502) (dest:=prior130) (by decide +kernel) p130),(by simp)⟩)⟩)⟩)
def prior503 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨70664,1,102156⟩]
private def next503 : List Block := [⟨188448,2,122928⟩]
theorem p503 : CoverBook.AtBlocks record.model prior503 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next503) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188448,2,122928⟩::prior503) (dest:=prior131) (by decide +kernel) p131),(by simp)⟩)
def prior504 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨122888,2,188428⟩]
private def next504 : List Block := [⟨5152,1,3888⟩,⟨136224,1,167728⟩]
theorem p504 : CoverBook.AtBlocks record.model prior504 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next504) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior504) (dest:=prior123) (by decide +kernel) p123),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction8.act) GBAction16.act) (prior:=⟨136224,1,167728⟩::prior504) (dest:=prior131) (by decide +kernel) p131),(by simp)⟩)⟩)
def prior505 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨128040,1,192316⟩]
private def next505 : List Block := [⟨131072,2,163840⟩]
theorem p505 : CoverBook.AtBlocks record.model prior505 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next505) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131072,2,163840⟩::prior505) (dest:=prior130) (by decide +kernel) p130),(by simp)⟩)
def prior506 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨245760,2,221184⟩]
private def next506 : List Block := [⟨5128,1,3852⟩,⟨8200,2,196620⟩,⟨13352,1,200508⟩]
theorem p506 : CoverBook.AtBlocks record.model prior506 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next506) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior506) (dest:=prior124) (by decide +kernel) p124),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior506) (dest:=prior126) (by decide +kernel) p126),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13352,1,200508⟩::prior506) (dest:=prior128) (by decide +kernel) p128),(by simp)⟩)⟩)⟩)
def prior507 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨250888,1,225036⟩]
private def next507 : List Block := [⟨8224,2,196656⟩]
theorem p507 : CoverBook.AtBlocks record.model prior507 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next507) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨8224,2,196656⟩::prior507) (dest:=prior127) (by decide +kernel) p127),(by simp)⟩)
def prior508 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨253960,2,24588⟩]
private def next508 : List Block := [⟨5152,1,3888⟩]
theorem p508 : CoverBook.AtBlocks record.model prior508 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next508) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior508) (dest:=prior125) (by decide +kernel) p125),(by simp)⟩)
def prior509 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨259112,1,28476⟩]
private def terminal509 : RejectedPartition record.model := ⟨HeavyB.U80To95.c91,HeavyB.U80To95.rejects _ (by decide +kernel)⟩
theorem p509 : CoverBook.AtBlocks record.model prior509 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal509.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal509 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p509
