import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.GS2P0L12Action1
import PolygonDissection.ExteriorHeavyParts.GS2P0L12Action2
import PolygonDissection.ExteriorHeavyParts.GS2P0L12Action4
import PolygonDissection.ExteriorHeavyParts.S2P0L12Data
import PolygonDissection.ExteriorHeavyParts.S2P0L12L5To278
import PolygonDissection.ExteriorHeavyParts.S2P0L12T28To53
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior7 : List Block := [⟨258,2,12483⟩,⟨648,1,2508⟩,⟨59477,1,177727⟩,⟨70688,1,167728⟩]
private def terminal7 : RejectedPartition record.model := ⟨HeavyS2P0L12.L5To278.c133,HeavyS2P0L12.L5To278.rejects _ (by decide +kernel)⟩
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal7.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal7 (by exact fun _ h => h))
def prior19 : List Block := [⟨642,1,2499⟩,⟨5416,1,16380⟩,⟨59477,1,177727⟩,⟨65536,2,163840⟩]
private def terminal19 : RejectedPartition record.model := ⟨HeavyS2P0L12.L5To278.c142,HeavyS2P0L12.L5To278.rejects _ (by decide +kernel)⟩
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal19.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal19 (by exact fun _ h => h))
def prior21 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨51541,1,190207⟩,⟨70688,1,167728⟩]
private def terminal21 : RejectedPartition record.model := ⟨HeavyS2P0L12.L5To278.c75,HeavyS2P0L12.L5To278.rejects _ (by decide +kernel)⟩
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal21.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal21 (by exact fun _ h => h))
def prior24 : List Block := [⟨642,1,2499⟩,⟨16392,2,196620⟩,⟨37920,1,24368⟩,⟨76117,1,218879⟩]
private def terminal24 : RejectedPartition record.model := ⟨HeavyS2P0L12.L5To278.c96,HeavyS2P0L12.L5To278.rejects _ (by decide +kernel)⟩
theorem p24 : CoverBook.AtBlocks record.model prior24 :=
  FamilyAction.fromSubset GS2P0L12Action2.act (dest:=terminal24.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal24 (by exact fun _ h => h))
def prior28 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,24624⟩,⟨51541,1,190207⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T28To53.t28.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T28To53.t28 (by exact fun _ h => h))
def prior29 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,24624⟩,⟨117077,1,26367⟩]
private def terminal29 : RejectedPartition record.model := ⟨HeavyS2P0L12.L5To278.c278,HeavyS2P0L12.L5To278.rejects _ (by decide +kernel)⟩
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  FamilyAction.fromSubset GS2P0L12Action2.act (dest:=terminal29.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal29 (by exact fun _ h => h))
def prior31 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨26997,1,186063⟩,⟨98304,2,184320⟩]
private def terminal31 : RejectedPartition record.model := ⟨HeavyS2P0L12.L5To278.c5,HeavyS2P0L12.L5To278.rejects _ (by decide +kernel)⟩
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action1.act GS2P0L12Action4.act) (dest:=terminal31.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal31 (by exact fun _ h => h))
def prior33 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨32768,2,20480⟩,⟨92533,1,22223⟩]
private def terminal33 : RejectedPartition record.model := ⟨HeavyS2P0L12.L5To278.c163,HeavyS2P0L12.L5To278.rejects _ (by decide +kernel)⟩
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L12Action1.act GS2P0L12Action2.act) GS2P0L12Action4.act) (dest:=terminal33.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal33 (by exact fun _ h => h))
def prior34 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨49184,2,217136⟩,⟨76117,1,218879⟩]
private def terminal34 : RejectedPartition record.model := ⟨HeavyS2P0L12.L5To278.c80,HeavyS2P0L12.L5To278.rejects _ (by decide +kernel)⟩
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset GS2P0L12Action2.act (dest:=terminal34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal34 (by exact fun _ h => h))
def prior36 : List Block := [⟨1154,1,2883⟩,⟨8200,2,24588⟩,⟨51541,1,190207⟩,⟨70176,1,167344⟩]
private def terminal36 : RejectedPartition record.model := ⟨HeavyS2P0L12.L5To278.c82,HeavyS2P0L12.L5To278.rejects _ (by decide +kernel)⟩
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal36.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal36 (by exact fun _ h => h))
def prior39 : List Block := [⟨258,2,12483⟩,⟨648,1,2508⟩,⟨59477,1,177727⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T28To53.t39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T28To53.t39 (by exact fun _ h => h))
def prior40 : List Block := [⟨258,2,12483⟩,⟨648,1,2508⟩,⟨125013,1,13887⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T28To53.t40.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T28To53.t40 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.Pivots.p40
