import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L2Data
import PolygonDissection.ExteriorHeavyParts.S2P1L2L153To201
import PolygonDissection.ExteriorHeavyParts.S2P1L2L33To150
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior15 : List Block := [⟨258,2,110787⟩,⟨672,1,2544⟩,⟨26709,1,222783⟩,⟨37896,1,188172⟩]
private def terminal15 : RejectedPartition record.model := ⟨HeavyS2P1L2.L153To201.c201,HeavyS2P1L2.L153To201.rejects _ (by decide +kernel)⟩
theorem p15 : CoverBook.AtBlocks record.model prior15 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal15.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal15 (by exact fun _ h => h))
def prior23 : List Block := [⟨258,2,110787⟩,⟨5152,1,3888⟩,⟨26709,1,222783⟩,⟨33416,1,186828⟩]
private def terminal23 : RejectedPartition record.model := ⟨HeavyS2P1L2.L153To201.c200,HeavyS2P1L2.L153To201.rejects _ (by decide +kernel)⟩
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal23.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal23 (by exact fun _ h => h))
def prior26 : List Block := [⟨258,2,110787⟩,⟨13352,1,220988⟩,⟨18453,1,1599⟩,⟨33472,1,190912⟩]
private def terminal26 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c33,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal26.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal26 (by exact fun _ h => h))
def prior27 : List Block := [⟨258,2,110787⟩,⟨13408,1,225072⟩,⟨18453,1,1599⟩,⟨33416,1,186828⟩]
private def terminal27 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c35,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal27.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal27 (by exact fun _ h => h))
def prior28 : List Block := [⟨288,2,98544⟩,⟨642,1,14787⟩,⟨18453,1,1599⟩,⟨46152,1,114444⟩]
private def terminal28 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c45,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal28.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal28 (by exact fun _ h => h))
def prior30 : List Block := [⟨288,2,98544⟩,⟨5122,1,16131⟩,⟨18453,1,1599⟩,⟨41672,1,113100⟩]
private def terminal30 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c53,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p30 : CoverBook.AtBlocks record.model prior30 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal30.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal30 (by exact fun _ h => h))
def prior42 : List Block := [⟨320,2,123072⟩,⟨13346,1,212787⟩,⟨18453,1,1599⟩,⟨33416,1,186828⟩]
private def terminal42 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c84,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal42.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal42 (by exact fun _ h => h))
def prior44 : List Block := [⟨642,1,14787⟩,⟨2080,2,1584⟩,⟨24597,1,196671⟩,⟨38216,1,212940⟩]
private def terminal44 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c147,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal44.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal44 (by exact fun _ h => h))
def prior52 : List Block := [⟨642,1,14787⟩,⟨8224,2,196656⟩,⟨18453,1,1599⟩,⟨38216,1,212940⟩]
private def terminal52 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c43,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p52 : CoverBook.AtBlocks record.model prior52 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal52.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal52 (by exact fun _ h => h))
def prior54 : List Block := [⟨642,1,14787⟩,⟨13672,1,180220⟩,⟨18453,1,1599⟩,⟨32768,2,163840⟩]
private def terminal54 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c42,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p54 : CoverBook.AtBlocks record.model prior54 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal54.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal54 (by exact fun _ h => h))
def prior56 : List Block := [⟨672,1,2544⟩,⟨2050,2,13827⟩,⟨24597,1,196671⟩,⟨38216,1,212940⟩]
private def terminal56 : RejectedPartition record.model := ⟨HeavyS2P1L2.L153To201.c156,HeavyS2P1L2.L153To201.rejects _ (by decide +kernel)⟩
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal56.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal56 (by exact fun _ h => h))
def prior58 : List Block := [⟨672,1,2544⟩,⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨38154,1,225231⟩]
private def terminal58 : RejectedPartition record.model := ⟨HeavyS2P1L2.L153To201.c178,HeavyS2P1L2.L153To201.rejects _ (by decide +kernel)⟩
theorem p58 : CoverBook.AtBlocks record.model prior58 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal58.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal58 (by exact fun _ h => h))
def prior82 : List Block := [⟨672,1,2544⟩,⟨8514,2,184515⟩,⟨18453,1,1599⟩,⟨37896,1,188172⟩]
private def terminal82 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c77,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p82 : CoverBook.AtBlocks record.model prior82 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal82.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal82 (by exact fun _ h => h))
def prior85 : List Block := [⟨704,1,27072⟩,⟨2080,2,1584⟩,⟨24597,1,196671⟩,⟨38154,1,225231⟩]
private def terminal85 : RejectedPartition record.model := ⟨HeavyS2P1L2.L153To201.c179,HeavyS2P1L2.L153To201.rejects _ (by decide +kernel)⟩
theorem p85 : CoverBook.AtBlocks record.model prior85 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal85.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal85 (by exact fun _ h => h))
def prior92 : List Block := [⟨704,1,27072⟩,⟨8224,2,196656⟩,⟨18453,1,1599⟩,⟨38154,1,225231⟩]
private def terminal92 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c107,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p92 : CoverBook.AtBlocks record.model prior92 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal92.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal92 (by exact fun _ h => h))
def prior96 : List Block := [⟨930,1,112947⟩,⟨8256,2,221184⟩,⟨18453,1,1599⟩,⟨37896,1,188172⟩]
private def terminal96 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c47,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p96 : CoverBook.AtBlocks record.model prior96 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal96.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal96 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots.p96
