import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BC872To875
import PolygonDissection.ExteriorHeavyParts.BC876To879
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut4
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN164Ga5551b3f2b4aCut
import PolygonDissection.ExteriorHeavyParts.BPivotN310G923b58523a8dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN98G9bff7268001fCut
import PolygonDissection.ExteriorHeavyParts.BU576To591
import PolygonDissection.ExteriorHeavyParts.BU656To671
import PolygonDissection.ExteriorHeavyParts.BU729To735
import PolygonDissection.ExteriorHeavyParts.BU736To751
import PolygonDissection.ExteriorHeavyParts.BU800To815
import PolygonDissection.ExteriorHeavyParts.BU832To847
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior941 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨26677,1,210447⟩,⟨98304,2,118784⟩]
private def next941 : List Block := [⟨131392,2,188608⟩]
theorem p941 : CoverBook.AtBlocks record.model prior941 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next941) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131392,2,188608⟩::prior941) (dest:=prior311) (by decide +kernel) p311),(by simp)⟩)
def prior942 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨26677,1,210447⟩,⟨229696,2,209088⟩]
private def terminal942 : RejectedPartition record.model := ⟨HeavyB.U656To671.c668,HeavyB.U656To671.rejects _ (by decide +kernel)⟩
theorem p942 : CoverBook.AtBlocks record.model prior942 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal942.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal942 (by exact fun _ h => h))
def prior944 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨65536,2,98304⟩,⟨158069,1,120527⟩]
private def next944 : List Block := [⟨32768,2,20480⟩]
theorem p944 : CoverBook.AtBlocks record.model prior944 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next944) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior944) (dest:=prior300) (by decide +kernel) p300),(by simp)⟩)
def prior946 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨65536,2,98304⟩,⟨190549,1,99903⟩]
private def next946 : List Block := [⟨288,2,240⟩]
theorem p946 : CoverBook.AtBlocks record.model prior946 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next946) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨288,2,240⟩::prior946) (dest:=prior98) (by decide +kernel) p98),(by simp)⟩)
def prior947 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨65536,2,98304⟩,⟨190837,1,100047⟩]
private def terminal947 : RejectedPartition record.model := ⟨HeavyB.C876To879.c878,HeavyB.C876To879.rejects _ (by decide +kernel)⟩
theorem p947 : CoverBook.AtBlocks record.model prior947 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction16.act) (dest:=terminal947.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal947 (by exact fun _ h => h))
def prior949 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨65824,2,98544⟩,⟨190549,1,99903⟩]
private def terminal949 : RejectedPartition record.model := ⟨HeavyB.C872To875.c872,HeavyB.C872To875.rejects _ (by decide +kernel)⟩
theorem p949 : CoverBook.AtBlocks record.model prior949 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal949.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal949 (by exact fun _ h => h))
def prior951 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨65856,2,123072⟩,⟨190517,1,124431⟩]
theorem p951 : CoverBook.AtBlocks record.model prior951 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction16.act) (dest:=HeavyB.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t2 (by exact fun _ h => h))
def prior957 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨67893,1,100047⟩,⟨155712,2,118784⟩]
private def next957 : List Block := [⟨32768,2,20480⟩]
theorem p957 : CoverBook.AtBlocks record.model prior957 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next957) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨32768,2,20480⟩::prior957) (dest:=prior303) (by decide +kernel) p303),(by simp)⟩)
def prior958 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨67893,1,100047⟩,⟨188480,2,98304⟩]
private def terminal958 : RejectedPartition record.model := ⟨HeavyB.U729To735.c732,HeavyB.U729To735.rejects _ (by decide +kernel)⟩
theorem p958 : CoverBook.AtBlocks record.model prior958 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal958.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal958 (by exact fun _ h => h))
def prior959 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨67925,1,124671⟩,⟨147456,2,176128⟩]
private def next959 : List Block := [⟨40992,2,217136⟩]
theorem p959 : CoverBook.AtBlocks record.model prior959 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next959) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨40992,2,217136⟩::prior959) (dest:=prior310) (by decide +kernel) p310),(by simp)⟩)
def prior960 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨67925,1,124671⟩,⟨188448,2,122928⟩]
private def terminal960 : RejectedPartition record.model := ⟨HeavyB.U736To751.c746,HeavyB.U736To751.rejects _ (by decide +kernel)⟩
theorem p960 : CoverBook.AtBlocks record.model prior960 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal960.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal960 (by exact fun _ h => h))
def prior962 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨81920,2,110592⟩,⟨166197,1,186063⟩]
private def next962 : List Block := [⟨8256,2,221184⟩]
theorem p962 : CoverBook.AtBlocks record.model prior962 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next962) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior962) (dest:=prior294) (by decide +kernel) p294),(by simp)⟩)
def prior964 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨81920,2,110592⟩,⟨174453,1,112335⟩]
private def terminal964 : RejectedPartition record.model := ⟨HeavyB.U832To847.c844,HeavyB.U832To847.rejects _ (by decide +kernel)⟩
theorem p964 : CoverBook.AtBlocks record.model prior964 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal964.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal964 (by exact fun _ h => h))
def prior969 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨84277,1,112335⟩,⟨172096,2,110592⟩]
private def terminal969 : RejectedPartition record.model := ⟨HeavyB.U800To815.c802,HeavyB.U800To815.rejects _ (by decide +kernel)⟩
theorem p969 : CoverBook.AtBlocks record.model prior969 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal969.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal969 (by exact fun _ h => h))
def prior973 : List Block := [⟨642,1,2499⟩,⟨5184,1,28416⟩,⟨10557,1,198339⟩,⟨245760,2,221184⟩]
private def terminal973 : RejectedPartition record.model := ⟨HeavyB.U576To591.c579,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p973 : CoverBook.AtBlocks record.model prior973 :=
  FamilyAction.fromSubset GBAction8.act (dest:=terminal973.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal973 (by exact fun _ h => h))
def prior974 : List Block := [⟨642,1,2499⟩,⟨5184,1,28416⟩,⟨65536,2,98304⟩,⟨190781,1,124611⟩]
private def terminal974 : RejectedPartition record.model := ⟨HeavyB.C872To875.c875,HeavyB.C872To875.rejects _ (by decide +kernel)⟩
theorem p974 : CoverBook.AtBlocks record.model prior974 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction8.act) (dest:=terminal974.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal974 (by exact fun _ h => h))
def prior977 : List Block := [⟨642,1,2499⟩,⟨5184,1,28416⟩,⟨67869,1,100083⟩,⟨188448,2,122928⟩]
private def terminal977 : RejectedPartition record.model := ⟨HeavyB.U729To735.c735,HeavyB.U729To735.rejects _ (by decide +kernel)⟩
theorem p977 : CoverBook.AtBlocks record.model prior977 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal977.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal977 (by exact fun _ h => h))
def prior989 : List Block := [⟨642,1,2499⟩,⟨5416,1,4092⟩,⟨65536,2,98304⟩,⟨190549,1,99903⟩]
private def terminal989 : RejectedPartition record.model := ⟨HeavyB.C872To875.c873,HeavyB.C872To875.rejects _ (by decide +kernel)⟩
theorem p989 : CoverBook.AtBlocks record.model prior989 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal989.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal989 (by exact fun _ h => h))
def prior1007 : List Block := [⟨642,1,2499⟩,⟨8256,2,221184⟩,⟨84253,1,112371⟩,⟨168992,1,188208⟩]
private def terminal1007 : RejectedPartition record.model := ⟨HeavyB.U800To815.c805,HeavyB.U800To815.rejects _ (by decide +kernel)⟩
theorem p1007 : CoverBook.AtBlocks record.model prior1007 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal1007.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1007 (by exact fun _ h => h))
def prior1010 : List Block := [⟨642,1,2499⟩,⟨8520,2,221388⟩,⟨83989,1,112191⟩,⟨168992,1,188208⟩]
theorem p1010 : CoverBook.AtBlocks record.model prior1010 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t2 (by exact fun _ h => h))
def prior1013 : List Block := [⟨642,1,2499⟩,⟨10269,1,198195⟩,⟨21536,1,16176⟩,⟨229696,2,209088⟩]
theorem p1013 : CoverBook.AtBlocks record.model prior1013 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut4.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t2 (by exact fun _ h => h))
def prior1017 : List Block := [⟨642,1,2499⟩,⟨10325,1,222783⟩,⟨82184,2,110796⟩,⟨168992,1,188208⟩]
theorem p1017 : CoverBook.AtBlocks record.model prior1017 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut4.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t3 (by exact fun _ h => h))
def prior1018 : List Block := [⟨642,1,2499⟩,⟨10557,1,198339⟩,⟨16384,2,12288⟩,⟨234560,1,212736⟩]
private def terminal1018 : RejectedPartition record.model := ⟨HeavyB.U576To591.c580,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p1018 : CoverBook.AtBlocks record.model prior1018 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction8.act) (dest:=terminal1018.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1018 (by exact fun _ h => h))
def prior1019 : List Block := [⟨642,1,2499⟩,⟨10589,1,222963⟩,⟨81920,2,110592⟩,⟨168992,1,188208⟩]
private def terminal1019 : RejectedPartition record.model := ⟨HeavyB.U576To591.c588,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p1019 : CoverBook.AtBlocks record.model prior1019 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction8.act) (dest:=terminal1019.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1019 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1019
