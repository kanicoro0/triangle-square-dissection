import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L2Data
import PolygonDissection.ExteriorHeavyParts.S2P1L2L153To201
import PolygonDissection.ExteriorHeavyParts.S2P1L2L33To150
import PolygonDissection.ExteriorHeavyParts.S2P1L2T140To161
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior99 : List Block := [⟨1154,1,15171⟩,⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨37672,1,220540⟩]
private def terminal99 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c150,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p99 : CoverBook.AtBlocks record.model prior99 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal99.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal99 (by exact fun _ h => h))
def prior109 : List Block := [⟨2050,2,13827⟩,⟨5152,1,3888⟩,⟨24597,1,196671⟩,⟨33736,1,211212⟩]
private def terminal109 : RejectedPartition record.model := ⟨HeavyS2P1L2.L153To201.c153,HeavyS2P1L2.L153To201.rejects _ (by decide +kernel)⟩
theorem p109 : CoverBook.AtBlocks record.model prior109 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal109.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal109 (by exact fun _ h => h))
def prior113 : List Block := [⟨2080,2,1584⟩,⟨5122,1,16131⟩,⟨24597,1,196671⟩,⟨33736,1,211212⟩]
private def terminal113 : RejectedPartition record.model := ⟨HeavyS2P1L2.L153To201.c160,HeavyS2P1L2.L153To201.rejects _ (by decide +kernel)⟩
theorem p113 : CoverBook.AtBlocks record.model prior113 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal113.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal113 (by exact fun _ h => h))
def prior115 : List Block := [⟨2080,2,1584⟩,⟨5184,1,28416⟩,⟨24597,1,196671⟩,⟨33674,1,223503⟩]
private def terminal115 : RejectedPartition record.model := ⟨HeavyS2P1L2.L153To201.c162,HeavyS2P1L2.L153To201.rejects _ (by decide +kernel)⟩
theorem p115 : CoverBook.AtBlocks record.model prior115 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal115.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal115 (by exact fun _ h => h))
def prior117 : List Block := [⟨2112,2,26112⟩,⟨5152,1,3888⟩,⟨24597,1,196671⟩,⟨33674,1,223503⟩]
private def terminal117 : RejectedPartition record.model := ⟨HeavyS2P1L2.L153To201.c163,HeavyS2P1L2.L153To201.rejects _ (by decide +kernel)⟩
theorem p117 : CoverBook.AtBlocks record.model prior117 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal117.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal117 (by exact fun _ h => h))
def prior119 : List Block := [⟨5122,1,16131⟩,⟨8224,2,196656⟩,⟨18453,1,1599⟩,⟨33736,1,211212⟩]
private def terminal119 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c51,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p119 : CoverBook.AtBlocks record.model prior119 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal119.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal119 (by exact fun _ h => h))
def prior137 : List Block := [⟨5410,1,114675⟩,⟨8200,2,217100⟩,⟨18453,1,1599⟩,⟨33472,1,190912⟩]
private def terminal137 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c54,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p137 : CoverBook.AtBlocks record.model prior137 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal137.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal137 (by exact fun _ h => h))
def prior138 : List Block := [⟨5410,1,114675⟩,⟨8256,2,221184⟩,⟨18453,1,1599⟩,⟨33416,1,186828⟩]
private def terminal138 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c55,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p138 : CoverBook.AtBlocks record.model prior138 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal138.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal138 (by exact fun _ h => h))
def prior139 : List Block := [⟨5472,1,126960⟩,⟨8194,2,208899⟩,⟨18453,1,1599⟩,⟨33416,1,186828⟩]
private def terminal139 : RejectedPartition record.model := ⟨HeavyS2P1L2.L33To150.c61,HeavyS2P1L2.L33To150.rejects _ (by decide +kernel)⟩
theorem p139 : CoverBook.AtBlocks record.model prior139 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal139.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal139 (by exact fun _ h => h))
def prior140 : List Block := [⟨258,2,110787⟩,⟨672,1,2544⟩,⟨18453,1,1599⟩]
theorem p140 : CoverBook.AtBlocks record.model prior140 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t140.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t140 (by exact fun _ h => h))
def prior141 : List Block := [⟨258,2,110787⟩,⟨672,1,2544⟩,⟨26653,1,218675⟩]
theorem p141 : CoverBook.AtBlocks record.model prior141 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t141.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t141 (by exact fun _ h => h))
def prior142 : List Block := [⟨258,2,110787⟩,⟨1160,1,23372⟩,⟨26709,1,222783⟩]
theorem p142 : CoverBook.AtBlocks record.model prior142 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t142.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t142 (by exact fun _ h => h))
def prior143 : List Block := [⟨258,2,110787⟩,⟨5152,1,3888⟩,⟨18453,1,1599⟩]
theorem p143 : CoverBook.AtBlocks record.model prior143 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t143.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t143 (by exact fun _ h => h))
def prior144 : List Block := [⟨258,2,110787⟩,⟨5152,1,3888⟩,⟨26653,1,218675⟩]
theorem p144 : CoverBook.AtBlocks record.model prior144 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t144.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t144 (by exact fun _ h => h))
def prior145 : List Block := [⟨258,2,110787⟩,⟨8872,1,219644⟩,⟨18453,1,1599⟩]
theorem p145 : CoverBook.AtBlocks record.model prior145 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t145.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t145 (by exact fun _ h => h))
def prior146 : List Block := [⟨258,2,110787⟩,⟨8928,1,223728⟩,⟨18453,1,1599⟩]
theorem p146 : CoverBook.AtBlocks record.model prior146 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t146.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t146 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots.p146
