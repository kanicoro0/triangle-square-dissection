import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotCut4
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotN164Ga5551b3f2b4aCut
import PolygonDissection.ExteriorHeavyParts.BPivotN98G9bff7268001fCut
import PolygonDissection.ExteriorHeavyParts.BU48To63
import PolygonDissection.ExteriorHeavyParts.BU64To79
import PolygonDissection.ExteriorHeavyParts.BU688To703
import PolygonDissection.ExteriorHeavyParts.BU80To95
import PolygonDissection.ExteriorHeavyParts.BU848To863
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior511 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨67605,1,99903⟩]
theorem p511 : CoverBook.AtBlocks record.model prior511 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior512 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨124981,1,189967⟩]
private def next512 : List Block := [⟨131072,2,163840⟩]
theorem p512 : CoverBook.AtBlocks record.model prior512 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next512) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131072,2,163840⟩::prior512) (dest:=prior134) (by decide +kernel) p134),(by simp)⟩)
def prior516 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨10269,1,198195⟩,⟨245760,2,221184⟩]
theorem p516 : CoverBook.AtBlocks record.model prior516 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut4.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t1 (by exact fun _ h => h))
def prior519 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨65536,2,98304⟩,⟨190493,1,124467⟩]
private def next519 : List Block := [⟨5152,1,3888⟩]
theorem p519 : CoverBook.AtBlocks record.model prior519 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next519) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior519) (dest:=prior134) (by decide +kernel) p134),(by simp)⟩)
def prior520 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨67605,1,99903⟩,⟨188424,2,122892⟩]
private def next520 : List Block := [⟨5152,1,3888⟩]
theorem p520 : CoverBook.AtBlocks record.model prior520 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next520) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior520) (dest:=prior135) (by decide +kernel) p135),(by simp)⟩)
def prior521 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨67605,1,99903⟩,⟨193576,1,126780⟩]
private def terminal521 : RejectedPartition record.model := ⟨HeavyB.U688To703.c695,HeavyB.U688To703.rejects _ (by decide +kernel)⟩
theorem p521 : CoverBook.AtBlocks record.model prior521 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal521.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal521 (by exact fun _ h => h))
def prior522 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨70664,1,102156⟩,⟨190517,1,124431⟩]
private def terminal522 : RejectedPartition record.model := ⟨HeavyB.U848To863.c858,HeavyB.U848To863.rejects _ (by decide +kernel)⟩
theorem p522 : CoverBook.AtBlocks record.model prior522 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction16.act) (dest:=terminal522.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal522 (by exact fun _ h => h))
def prior526 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨66240,1,125376⟩]
theorem p526 : CoverBook.AtBlocks record.model prior526 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior529 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨123616,1,166384⟩]
theorem p529 : CoverBook.AtBlocks record.model prior529 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior530 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨213696,1,219584⟩]
theorem p530 : CoverBook.AtBlocks record.model prior530 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior531 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨221920,1,23024⟩]
theorem p531 : CoverBook.AtBlocks record.model prior531 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior533 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨246464,1,199104⟩]
theorem p533 : CoverBook.AtBlocks record.model prior533 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior534 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨254688,1,2544⟩]
theorem p534 : CoverBook.AtBlocks record.model prior534 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior537 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5184,1,28416⟩,⟨254632,1,27132⟩]
private def terminal537 : RejectedPartition record.model := ⟨HeavyB.U80To95.c90,HeavyB.U80To95.rejects _ (by decide +kernel)⟩
theorem p537 : CoverBook.AtBlocks record.model prior537 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal537.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal537 (by exact fun _ h => h))
def prior539 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨8200,2,196620⟩,⟨213696,1,219584⟩]
private def next539 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p539 : CoverBook.AtBlocks record.model prior539 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next539) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior539) (dest:=prior136) (by decide +kernel) p136),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨37920,1,24368⟩::prior539) (dest:=prior166) (by decide +kernel) p166),(by simp)⟩)⟩)
def prior541 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨8200,2,196620⟩,⟨246464,1,199104⟩]
private def next541 : List Block := [⟨5152,1,3888⟩]
theorem p541 : CoverBook.AtBlocks record.model prior541 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next541) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior541) (dest:=prior137) (by decide +kernel) p137),(by simp)⟩)
def prior552 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨13352,1,200508⟩,⟨213696,1,219584⟩]
private def next552 : List Block := [⟨32768,2,20480⟩]
theorem p552 : CoverBook.AtBlocks record.model prior552 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next552) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior552) (dest:=prior170) (by decide +kernel) p170),(by simp)⟩)
def prior553 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨13352,1,200508⟩,⟨246464,1,199104⟩]
private def terminal553 : RejectedPartition record.model := ⟨HeavyB.U48To63.c62,HeavyB.U48To63.rejects _ (by decide +kernel)⟩
theorem p553 : CoverBook.AtBlocks record.model prior553 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal553.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal553 (by exact fun _ h => h))
def prior558 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def next558 : List Block := [⟨5128,1,3852⟩,⟨8200,2,196620⟩,⟨13352,1,200508⟩]
theorem p558 : CoverBook.AtBlocks record.model prior558 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next558) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior558) (dest:=prior144) (by decide +kernel) p144),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior558) (dest:=prior164) (by decide +kernel) p164),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13352,1,200508⟩::prior558) (dest:=prior170) (by decide +kernel) p170),(by simp)⟩)⟩)⟩)
def prior559 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨238280,1,14796⟩]
private def next559 : List Block := [⟨5152,1,3888⟩]
theorem p559 : CoverBook.AtBlocks record.model prior559 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next559) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior559) (dest:=prior145) (by decide +kernel) p145),(by simp)⟩)
def prior568 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨21512,1,16140⟩,⟨230080,1,211392⟩]
private def next568 : List Block := [⟨8224,2,196656⟩]
theorem p568 : CoverBook.AtBlocks record.model prior568 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next568) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨8224,2,196656⟩::prior568) (dest:=prior166) (by decide +kernel) p166),(by simp)⟩)
def prior569 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨21512,1,16140⟩,⟨238304,1,14832⟩]
private def terminal569 : RejectedPartition record.model := ⟨HeavyB.U64To79.c70,HeavyB.U64To79.rejects _ (by decide +kernel)⟩
theorem p569 : CoverBook.AtBlocks record.model prior569 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal569.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal569 (by exact fun _ h => h))
def prior570 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨24584,2,208908⟩,⟨66240,1,125376⟩]
private def next570 : List Block := [⟨5152,1,3888⟩,⟨168992,1,188208⟩]
theorem p570 : CoverBook.AtBlocks record.model prior570 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next570) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior570) (dest:=prior149) (by decide +kernel) p149),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168992,1,188208⟩::prior570) (dest:=prior179) (by decide +kernel) p179),(by simp)⟩)⟩)
def prior572 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨24584,2,208908⟩,⟨230080,1,211392⟩]
private def next572 : List Block := [⟨5152,1,3888⟩]
theorem p572 : CoverBook.AtBlocks record.model prior572 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next572) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior572) (dest:=prior150) (by decide +kernel) p150),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p572
