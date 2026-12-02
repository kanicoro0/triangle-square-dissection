import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.GS2P0L183Action1
import PolygonDissection.ExteriorHeavyParts.GS2P0L183Action16
import PolygonDissection.ExteriorHeavyParts.GS2P0L183Action2
import PolygonDissection.ExteriorHeavyParts.GS2P0L183Action4
import PolygonDissection.ExteriorHeavyParts.GS2P0L183Action8
import PolygonDissection.ExteriorHeavyParts.S2P0L183Data
import PolygonDissection.ExteriorHeavyParts.S2P0L183O0To124
import PolygonDissection.ExteriorHeavyParts.S2P0L183O127To241
import PolygonDissection.ExteriorHeavyParts.S2P0L183T28To85
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior7 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨37920,1,40752⟩,⟨92245,1,38463⟩]
private def terminal7 : RejectedPartition record.model := ⟨HeavyS2P0L183.O127To241.c190,HeavyS2P0L183.O127To241.rejects _ (by decide +kernel)⟩
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  FamilyAction.fromSubset (FamilyAction.comp GS2P0L183Action1.act GS2P0L183Action4.act) (dest:=terminal7.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal7 (by exact fun _ h => h))
def prior23 : List Block := [⟨642,1,2499⟩,⟨8200,2,12300⟩,⟨51541,1,63231⟩,⟨70688,1,53040⟩]
private def terminal23 : RejectedPartition record.model := ⟨HeavyS2P0L183.O0To124.c123,HeavyS2P0L183.O0To124.rejects _ (by decide +kernel)⟩
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal23.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal23 (by exact fun _ h => h))
def prior28 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,12336⟩,⟨51541,1,63231⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t28.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t28 (by exact fun _ h => h))
def prior37 : List Block := [⟨1154,1,2883⟩,⟨8200,2,12300⟩,⟨51541,1,63231⟩,⟨70176,1,52656⟩]
private def terminal37 : RejectedPartition record.model := ⟨HeavyS2P0L183.O127To241.c130,HeavyS2P0L183.O127To241.rejects _ (by decide +kernel)⟩
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal37 (by exact fun _ h => h))
def prior42 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨59477,1,50751⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t42.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t42 (by exact fun _ h => h))
def prior44 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨59477,1,50751⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t44.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t44 (by exact fun _ h => h))
def prior46 : List Block := [⟨258,2,195⟩,⟨33416,1,39372⟩,⟨92245,1,38463⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t46.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t46 (by exact fun _ h => h))
def prior47 : List Block := [⟨258,2,195⟩,⟨37896,1,40716⟩,⟨92245,1,38463⟩]
private def next47 : List Block := [⟨672,1,2544⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next47) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L183Action8.act GS2P0L183Action16.act) (prior:=⟨672,1,2544⟩::prior47) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)
def prior48 : List Block := [⟨642,1,2499⟩,⟨8200,2,12300⟩,⟨51541,1,63231⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t48.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t48 (by exact fun _ h => h))
def prior56 : List Block := [⟨642,1,2499⟩,⟨33032,2,37068⟩,⟨92245,1,38463⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t56.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t56 (by exact fun _ h => h))
def prior57 : List Block := [⟨642,1,2499⟩,⟨34824,2,38412⟩,⟨90453,1,37119⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t57.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t57 (by exact fun _ h => h))
def prior58 : List Block := [⟨642,1,2499⟩,⟨49160,2,61452⟩,⟨76117,1,63231⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t58.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t58 (by exact fun _ h => h))
def prior59 : List Block := [⟨1154,1,2883⟩,⟨8200,2,12300⟩,⟨51541,1,63231⟩]
private def next59 : List Block := [⟨4640,1,3504⟩,⟨70176,1,52656⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next59) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L183Action2.act GS2P0L183Action16.act) (prior:=⟨4640,1,3504⟩::prior59) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70176,1,52656⟩::prior59) (dest:=prior37) (by decide +kernel) p37),(by simp)⟩)⟩)
def prior66 : List Block := [⟨1154,1,2883⟩,⟨49160,2,61452⟩,⟨76117,1,63231⟩]
theorem p66 : CoverBook.AtBlocks record.model prior66 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t66.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t66 (by exact fun _ h => h))
def prior68 : List Block := [⟨8194,2,12291⟩,⟨51541,1,63231⟩,⟨66184,1,51660⟩]
private def next68 : List Block := [⟨5152,1,3888⟩]
theorem p68 : CoverBook.AtBlocks record.model prior68 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next68) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L183Action4.act GS2P0L183Action16.act) (prior:=⟨5152,1,3888⟩::prior68) (dest:=prior23) (by decide +kernel) p23),(by simp)⟩)
def prior69 : List Block := [⟨8194,2,12291⟩,⟨51541,1,63231⟩,⟨66696,1,52044⟩]
theorem p69 : CoverBook.AtBlocks record.model prior69 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t69.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t69 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.Pivots.p69
