import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action1
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action2
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action4
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action8
import PolygonDissection.ExteriorHeavyParts.S1P17L12Data
import PolygonDissection.ExteriorHeavyParts.S1P17L12O0To103
import PolygonDissection.ExteriorHeavyParts.S1P17L12O105To312
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨258,2,195⟩,⟨704,1,53696⟩,⟨4104,2,3084⟩,⟨17429,1,25407⟩,⟨43040,1,48688⟩]
private def terminal0 : RejectedPartition record.model := ⟨HeavyS1P17L12.O105To312.c248,HeavyS1P17L12.O105To312.rejects _ (by decide +kernel)⟩
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS1P17L12Action2.act GS1P17L12Action8.act) GS1P17L12Action4.act) (dest:=terminal0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal0 (by exact fun _ h => h))
def prior1 : List Block := [⟨1045,1,831⟩,⟨2562,1,1923⟩,⟨4392,2,3324⟩,⟨16384,2,24576⟩,⟨41152,1,26688⟩]
private def terminal1 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c0,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset GS1P17L12Action1.act (dest:=terminal1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1 (by exact fun _ h => h))
def prior2 : List Block := [⟨258,2,195⟩,⟨704,1,53696⟩,⟨4104,2,3084⟩,⟨17429,1,25407⟩]
private def next2 : List Block := [⟨43040,1,48688⟩]
theorem p2 : CoverBook.AtBlocks record.model prior2 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43040,1,48688⟩::prior2) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior3 : List Block := [⟨258,2,195⟩,⟨704,1,53696⟩,⟨17429,1,25407⟩,⟨43016,1,48652⟩]
private def next3 : List Block := [⟨4128,2,3120⟩]
theorem p3 : CoverBook.AtBlocks record.model prior3 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next3) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action4.act GS1P17L12Action8.act) (prior:=⟨4128,2,3120⟩::prior3) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior4 : List Block := [⟨258,2,195⟩,⟨704,1,53696⟩,⟨17429,1,25407⟩,⟨47144,1,45628⟩]
private def terminal4 : RejectedPartition record.model := ⟨HeavyS1P17L12.O105To312.c257,HeavyS1P17L12.O105To312.rejects _ (by decide +kernel)⟩
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal4.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal4 (by exact fun _ h => h))
def prior5 : List Block := [⟨258,2,195⟩,⟨704,1,53696⟩,⟨21533,1,28467⟩,⟨43040,1,48688⟩]
private def terminal5 : RejectedPartition record.model := ⟨HeavyS1P17L12.O105To312.c311,HeavyS1P17L12.O105To312.rejects _ (by decide +kernel)⟩
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS1P17L12Action2.act GS1P17L12Action8.act) GS1P17L12Action4.act) (dest:=terminal5.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal5 (by exact fun _ h => h))
def prior6 : List Block := [⟨258,2,195⟩,⟨4808,1,56780⟩,⟨17429,1,25407⟩,⟨43040,1,48688⟩]
private def terminal6 : RejectedPartition record.model := ⟨HeavyS1P17L12.O105To312.c250,HeavyS1P17L12.O105To312.rejects _ (by decide +kernel)⟩
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal6.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal6 (by exact fun _ h => h))
def prior7 : List Block := [⟨258,2,195⟩,⟨5205,1,53055⟩,⟨17032,1,29132⟩,⟨43040,1,48688⟩]
private def terminal7 : RejectedPartition record.model := ⟨HeavyS1P17L12.O105To312.c158,HeavyS1P17L12.O105To312.rejects _ (by decide +kernel)⟩
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action2.act) GS1P17L12Action4.act) GS1P17L12Action8.act) (dest:=terminal7.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal7 (by exact fun _ h => h))
def prior8 : List Block := [⟨258,2,195⟩,⟨10304,1,56832⟩,⟨17032,1,29132⟩,⟨33813,1,41791⟩]
private def next8 : List Block := [⟨4128,2,3120⟩]
theorem p8 : CoverBook.AtBlocks record.model prior8 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next8) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action2.act) GS1P17L12Action8.act) (prior:=⟨4128,2,3120⟩::prior8) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior9 : List Block := [⟨258,2,195⟩,⟨10304,1,56832⟩,⟨17032,1,29132⟩,⟨37941,1,44815⟩]
private def terminal9 : RejectedPartition record.model := ⟨HeavyS1P17L12.O105To312.c312,HeavyS1P17L12.O105To312.rejects _ (by decide +kernel)⟩
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action2.act) GS1P17L12Action8.act) (dest:=terminal9.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal9 (by exact fun _ h => h))
def prior10 : List Block := [⟨258,2,195⟩,⟨10304,1,56832⟩,⟨17429,1,25407⟩,⟨37544,1,48636⟩]
private def terminal10 : RejectedPartition record.model := ⟨HeavyS1P17L12.O105To312.c254,HeavyS1P17L12.O105To312.rejects _ (by decide +kernel)⟩
theorem p10 : CoverBook.AtBlocks record.model prior10 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal10.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal10 (by exact fun _ h => h))
def prior11 : List Block := [⟨258,2,195⟩,⟨14408,1,53772⟩,⟨17056,1,29168⟩,⟨33813,1,41791⟩]
private def terminal11 : RejectedPartition record.model := ⟨HeavyS1P17L12.O105To312.c251,HeavyS1P17L12.O105To312.rejects _ (by decide +kernel)⟩
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  FamilyAction.fromSubset GS1P17L12Action1.act (dest:=terminal11.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal11 (by exact fun _ h => h))
def prior12 : List Block := [⟨320,2,49344⟩,⟨1045,1,831⟩,⟨18946,1,26499⟩,⟨45224,1,42108⟩]
private def terminal12 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c49,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  FamilyAction.fromSubset GS1P17L12Action2.act (dest:=terminal12.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal12 (by exact fun _ h => h))
def prior13 : List Block := [⟨320,2,49344⟩,⟨5143,1,3900⟩,⟨18568,1,30284⟩,⟨41504,1,47536⟩]
private def terminal13 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c103,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action2.act) GS1P17L12Action4.act) GS1P17L12Action8.act) (dest:=terminal13.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal13 (by exact fun _ h => h))
def prior14 : List Block := [⟨704,1,53696⟩,⟨4362,2,3279⟩,⟨17429,1,25407⟩,⟨43040,1,48688⟩]
private def terminal14 : RejectedPartition record.model := ⟨HeavyS1P17L12.O105To312.c272,HeavyS1P17L12.O105To312.rejects _ (by decide +kernel)⟩
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  FamilyAction.fromSubset GS1P17L12Action2.act (dest:=terminal14.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal14 (by exact fun _ h => h))
def prior15 : List Block := [⟨1045,1,831⟩,⟨2562,1,1923⟩,⟨4392,2,3324⟩,⟨24768,1,43072⟩]
private def next15 : List Block := [⟨32768,2,40960⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next15) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨32768,2,40960⟩::prior15) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots.p15
