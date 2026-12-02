import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut4
import PolygonDissection.ExteriorHeavyParts.BPivotCut5
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN0G54229862f13d
import PolygonDissection.ExteriorHeavyParts.BPivotN29Gfef15f9891f0
import PolygonDissection.ExteriorHeavyParts.BU48To63
import PolygonDissection.ExteriorHeavyParts.BU560To575
import PolygonDissection.ExteriorHeavyParts.BU576To591
import PolygonDissection.ExteriorHeavyParts.BU640To655
import PolygonDissection.ExteriorHeavyParts.BU64To79
import PolygonDissection.ExteriorHeavyParts.BU729To735
import PolygonDissection.ExteriorHeavyParts.BU800To815
import PolygonDissection.ExteriorHeavyParts.BU832To847
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior164 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨8200,2,196620⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def next164 : List Block := [⟨5152,1,3888⟩]
theorem p164 : CoverBook.AtBlocks record.model prior164 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next164) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior164) (dest:=prior25) (by decide +kernel) p25),(by simp)⟩)
def prior166 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨8200,2,196620⟩,⟨21536,1,16176⟩,⟨230080,1,211392⟩]
private def terminal166 : RejectedPartition record.model := ⟨HeavyB.U48To63.c52,HeavyB.U48To63.rejects _ (by decide +kernel)⟩
theorem p166 : CoverBook.AtBlocks record.model prior166 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal166.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal166 (by exact fun _ h => h))
def prior170 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨13352,1,200508⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def terminal170 : RejectedPartition record.model := ⟨HeavyB.U48To63.c61,HeavyB.U48To63.rejects _ (by decide +kernel)⟩
theorem p170 : CoverBook.AtBlocks record.model prior170 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal170.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal170 (by exact fun _ h => h))
def prior178 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨24584,2,208908⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
private def next178 : List Block := [⟨5152,1,3888⟩]
theorem p178 : CoverBook.AtBlocks record.model prior178 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next178) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior178) (dest:=prior31) (by decide +kernel) p31),(by simp)⟩)
def prior179 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨24584,2,208908⟩,⟨66240,1,125376⟩,⟨168992,1,188208⟩]
private def terminal179 : RejectedPartition record.model := ⟨HeavyB.U64To79.c72,HeavyB.U64To79.rejects _ (by decide +kernel)⟩
theorem p179 : CoverBook.AtBlocks record.model prior179 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal179.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal179 (by exact fun _ h => h))
def prior182 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨29736,1,212796⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
private def terminal182 : RejectedPartition record.model := ⟨HeavyB.U64To79.c75,HeavyB.U64To79.rejects _ (by decide +kernel)⟩
theorem p182 : CoverBook.AtBlocks record.model prior182 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal182.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal182 (by exact fun _ h => h))
def prior183 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨18453,1,13887⟩,⟨230080,1,211392⟩]
theorem p183 : CoverBook.AtBlocks record.model prior183 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior184 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨8256,2,221184⟩,⟨82592,1,113136⟩,⟨165909,1,185919⟩]
theorem p184 : CoverBook.AtBlocks record.model prior184 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior185 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨8928,1,223728⟩,⟨81920,2,110592⟩,⟨165909,1,185919⟩]
theorem p185 : CoverBook.AtBlocks record.model prior185 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior186 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨10293,1,198159⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
theorem p186 : CoverBook.AtBlocks record.model prior186 :=
  FamilyAction.fromSubset GBAction16.act (dest:=HeavyB.Cut4.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t1 (by exact fun _ h => h))
def prior187 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨10325,1,222783⟩,⟨81920,2,110592⟩,⟨164512,1,186864⟩]
private def terminal187 : RejectedPartition record.model := ⟨HeavyB.U560To575.c563,HeavyB.U560To575.rejects _ (by decide +kernel)⟩
theorem p187 : CoverBook.AtBlocks record.model prior187 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal187.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal187 (by exact fun _ h => h))
def prior188 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨66208,1,100848⟩,⟨174165,1,112191⟩]
theorem p188 : CoverBook.AtBlocks record.model prior188 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior189 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨67605,1,99903⟩,⟨172768,1,113136⟩]
theorem p189 : CoverBook.AtBlocks record.model prior189 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior190 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨17056,1,14832⟩,⟨65536,2,98304⟩,⟨174165,1,112191⟩]
theorem p190 : CoverBook.AtBlocks record.model prior190 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior191 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨17056,1,14832⟩,⟨67605,1,99903⟩,⟨172096,2,110592⟩]
theorem p191 : CoverBook.AtBlocks record.model prior191 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior192 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨18453,1,13887⟩,⟨65536,2,98304⟩,⟨172768,1,113136⟩]
theorem p192 : CoverBook.AtBlocks record.model prior192 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior193 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨18453,1,13887⟩,⟨66208,1,100848⟩,⟨172096,2,110592⟩]
theorem p193 : CoverBook.AtBlocks record.model prior193 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior194 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨24608,2,208944⟩,⟨66240,1,125376⟩,⟨165909,1,185919⟩]
theorem p194 : CoverBook.AtBlocks record.model prior194 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior195 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨26677,1,210447⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
theorem p195 : CoverBook.AtBlocks record.model prior195 :=
  FamilyAction.fromSubset GBAction16.act (dest:=HeavyB.Cut5.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t3 (by exact fun _ h => h))
def prior294 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨8256,2,221184⟩,⟨81920,2,110592⟩,⟨166197,1,186063⟩]
private def terminal294 : RejectedPartition record.model := ⟨HeavyB.U800To815.c801,HeavyB.U800To815.rejects _ (by decide +kernel)⟩
theorem p294 : CoverBook.AtBlocks record.model prior294 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal294.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal294 (by exact fun _ h => h))
def prior299 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨10613,1,222927⟩,⟨81920,2,110592⟩,⟨163840,2,184320⟩]
private def terminal299 : RejectedPartition record.model := ⟨HeavyB.U576To591.c586,HeavyB.U576To591.rejects _ (by decide +kernel)⟩
theorem p299 : CoverBook.AtBlocks record.model prior299 :=
  FamilyAction.fromSubset GBAction16.act (dest:=terminal299.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal299 (by exact fun _ h => h))
def prior300 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨65536,2,98304⟩,⟨174453,1,112335⟩]
private def terminal300 : RejectedPartition record.model := ⟨HeavyB.U832To847.c843,HeavyB.U832To847.rejects _ (by decide +kernel)⟩
theorem p300 : CoverBook.AtBlocks record.model prior300 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) (dest:=terminal300.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal300 (by exact fun _ h => h))
def prior303 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨67893,1,100047⟩,⟨172096,2,110592⟩]
private def terminal303 : RejectedPartition record.model := ⟨HeavyB.U729To735.c731,HeavyB.U729To735.rejects _ (by decide +kernel)⟩
theorem p303 : CoverBook.AtBlocks record.model prior303 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction16.act) (dest:=terminal303.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal303 (by exact fun _ h => h))
def prior308 : List Block := [⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨18741,1,14031⟩,⟨65536,2,98304⟩,⟨172096,2,110592⟩]
private def terminal308 : RejectedPartition record.model := ⟨HeavyB.U640To655.c646,HeavyB.U640To655.rejects _ (by decide +kernel)⟩
theorem p308 : CoverBook.AtBlocks record.model prior308 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction16.act) (dest:=terminal308.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal308 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p308
