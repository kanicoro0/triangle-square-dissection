import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.BPivotCut4
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN164Ga5551b3f2b4aCut
import PolygonDissection.ExteriorHeavyParts.BPivotN310G923b58523a8dCut
import PolygonDissection.ExteriorHeavyParts.BU576To591
import PolygonDissection.ExteriorHeavyParts.BU640To655
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior865 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨8256,2,221184⟩,⟨250912,1,225072⟩]
theorem p865 : CoverBook.AtBlocks record.model prior865 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior872 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨21536,1,16176⟩,⟨106560,2,176128⟩]
theorem p872 : CoverBook.AtBlocks record.model prior872 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior873 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨21536,1,16176⟩,⟨237632,2,12288⟩]
theorem p873 : CoverBook.AtBlocks record.model prior873 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior880 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨70688,1,102192⟩,⟨155712,2,118784⟩]
theorem p880 : CoverBook.AtBlocks record.model prior880 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior881 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨70688,1,102192⟩,⟨188480,2,98304⟩]
theorem p881 : CoverBook.AtBlocks record.model prior881 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior885 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨87072,1,114480⟩,⟨172096,2,110592⟩]
theorem p885 : CoverBook.AtBlocks record.model prior885 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior886 : List Block := [⟨642,1,2499⟩,⟨2389,1,26367⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩]
theorem p886 : CoverBook.AtBlocks record.model prior886 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t3 (by exact fun _ h => h))
def prior890 : List Block := [⟨642,1,2499⟩,⟨2389,1,26367⟩,⟨5128,1,3852⟩,⟨253984,2,24624⟩]
theorem p890 : CoverBook.AtBlocks record.model prior890 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t3 (by exact fun _ h => h))
def prior892 : List Block := [⟨642,1,2499⟩,⟨2389,1,26367⟩,⟨8200,2,196620⟩,⟨250912,1,225072⟩]
theorem p892 : CoverBook.AtBlocks record.model prior892 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t3 (by exact fun _ h => h))
def prior902 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨8256,2,221184⟩,⟨84277,1,112335⟩]
private def next902 : List Block := [⟨163840,2,184320⟩]
theorem p902 : CoverBook.AtBlocks record.model prior902 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next902) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (prior:=⟨163840,2,184320⟩::prior902) (dest:=prior294) (by decide +kernel) p294),(by simp)⟩)
def prior906 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨8544,2,221424⟩,⟨247829,1,222783⟩]
theorem p906 : CoverBook.AtBlocks record.model prior906 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut7.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t3 (by exact fun _ h => h))
def prior908 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨10293,1,198159⟩,⟨213312,2,217280⟩]
theorem p908 : CoverBook.AtBlocks record.model prior908 :=
  FamilyAction.fromSubset GBAction16.act (dest:=HeavyB.Cut4.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t2 (by exact fun _ h => h))
def prior910 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨10293,1,198159⟩,⟨246080,2,196800⟩]
theorem p910 : CoverBook.AtBlocks record.model prior910 :=
  FamilyAction.fromSubset GBAction16.act (dest:=HeavyB.Cut4.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t2 (by exact fun _ h => h))
def prior912 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨10325,1,222783⟩,⟨82208,2,110832⟩]
theorem p912 : CoverBook.AtBlocks record.model prior912 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut4.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t3 (by exact fun _ h => h))
def prior914 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨10325,1,222783⟩,⟨246048,2,221424⟩]
theorem p914 : CoverBook.AtBlocks record.model prior914 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut4.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t3 (by exact fun _ h => h))
def prior915 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨10613,1,222927⟩,⟨81920,2,110592⟩]
private def next915 : List Block := [⟨163840,2,184320⟩]
theorem p915 : CoverBook.AtBlocks record.model prior915 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next915) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨163840,2,184320⟩::prior915) (dest:=prior299) (by decide +kernel) p299),(by simp)⟩)
def prior916 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨10613,1,222927⟩,⟨245760,2,221184⟩]
private def terminal916 : RejectedPartition record.model := ⟨HeavyB.U576To591.c587,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p916 : CoverBook.AtBlocks record.model prior916 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal916.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal916 (by exact fun _ h => h))
def prior918 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨67893,1,100047⟩]
private def next918 : List Block := [⟨172096,2,110592⟩]
theorem p918 : CoverBook.AtBlocks record.model prior918 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next918) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨172096,2,110592⟩::prior918) (dest:=prior303) (by decide +kernel) p303),(by simp)⟩)
def prior920 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨108917,1,177871⟩]
private def next920 : List Block := [⟨131072,2,163840⟩]
theorem p920 : CoverBook.AtBlocks record.model prior920 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next920) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131072,2,163840⟩::prior920) (dest:=prior300) (by decide +kernel) p300),(by simp)⟩)
def prior934 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨18741,1,14031⟩,⟨65536,2,98304⟩]
private def next934 : List Block := [⟨172096,2,110592⟩]
theorem p934 : CoverBook.AtBlocks record.model prior934 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next934) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨172096,2,110592⟩::prior934) (dest:=prior308) (by decide +kernel) p308),(by simp)⟩)
def prior935 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨18741,1,14031⟩,⟨106560,2,176128⟩]
private def next935 : List Block := [⟨131072,2,163840⟩]
theorem p935 : CoverBook.AtBlocks record.model prior935 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next935) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131072,2,163840⟩::prior935) (dest:=prior308) (by decide +kernel) p308),(by simp)⟩)
def prior936 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨18741,1,14031⟩,⟨237632,2,12288⟩]
private def terminal936 : RejectedPartition record.model := ⟨HeavyB.U640To655.c647,HeavyB.U640To655.rejects _ (by decide +kernel)⟩
theorem p936 : CoverBook.AtBlocks record.model prior936 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal936.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal936 (by exact fun _ h => h))
def prior937 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨24608,2,208944⟩,⟨67925,1,124671⟩]
private def next937 : List Block := [⟨163840,2,184320⟩]
theorem p937 : CoverBook.AtBlocks record.model prior937 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next937) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨163840,2,184320⟩::prior937) (dest:=prior310) (by decide +kernel) p310),(by simp)⟩)
def prior940 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨26677,1,210447⟩,⟨65856,2,123072⟩]
private def next940 : List Block := [⟨163840,2,184320⟩]
theorem p940 : CoverBook.AtBlocks record.model prior940 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next940) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨163840,2,184320⟩::prior940) (dest:=prior311) (by decide +kernel) p311),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p940
