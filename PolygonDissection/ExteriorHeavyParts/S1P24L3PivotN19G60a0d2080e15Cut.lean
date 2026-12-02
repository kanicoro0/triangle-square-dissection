import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P24L3Data
import PolygonDissection.ExteriorHeavyParts.S1P24L3L168To191
import PolygonDissection.ExteriorHeavyParts.S1P24L3L20To163
import PolygonDissection.ExteriorHeavyParts.S1P24L3T32To132
import PolygonDissection.ExteriorHeavyParts.SelfS1P24L3G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior19 : List Block := [⟨258,2,387⟩,⟨704,1,5088⟩,⟨10285,1,44155⟩,⟨21520,1,48664⟩]
private def terminal19 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c83,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (dest:=terminal19.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal19 (by exact fun _ h => h))
def prior32 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨5122,1,7683⟩,⟨10285,1,44155⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t32.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t32 (by exact fun _ h => h))
def prior33 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨5122,1,7683⟩,⟨26669,1,3195⟩]
private def terminal33 : RejectedPartition record.model := ⟨HeavyS1P24L3.L168To191.c191,HeavyS1P24L3.L168To191.rejects _ (by decide +kernel)⟩
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (dest:=terminal33.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal33 (by exact fun _ h => h))
def prior34 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨5124,1,7686⟩,⟨10283,1,44158⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t34 (by exact fun _ h => h))
def prior35 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨5124,1,7686⟩,⟨26667,1,3198⟩]
private def terminal35 : RejectedPartition record.model := ⟨HeavyS1P24L3.L168To191.c190,HeavyS1P24L3.L168To191.rejects _ (by decide +kernel)⟩
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal35.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal35 (by exact fun _ h => h))
def prior36 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨10283,1,44158⟩,⟨21508,1,48646⟩]
private def terminal36 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c110,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal36.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal36 (by exact fun _ h => h))
def prior37 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨10285,1,44155⟩,⟨21506,1,48643⟩]
private def terminal37 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c111,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (dest:=terminal37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal37 (by exact fun _ h => h))
def prior44 : List Block := [⟨272,2,408⟩,⟨2089,1,27773⟩,⟨13378,1,56931⟩,⟨17028,1,45958⟩]
private def terminal44 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c33,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal44.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal44 (by exact fun _ h => h))
def prior45 : List Block := [⟨272,2,408⟩,⟨2089,1,27773⟩,⟨13380,1,56934⟩,⟨17026,1,45955⟩]
private def terminal45 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c31,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (dest:=terminal45.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal45 (by exact fun _ h => h))
def prior46 : List Block := [⟨272,2,408⟩,⟨5122,1,7683⟩,⟨10285,1,44155⟩,⟨17088,1,46048⟩]
private def terminal46 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c103,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (dest:=terminal46.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal46 (by exact fun _ h => h))
def prior47 : List Block := [⟨272,2,408⟩,⟨5124,1,7686⟩,⟨10283,1,44158⟩,⟨17088,1,46048⟩]
private def terminal47 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c98,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal47.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal47 (by exact fun _ h => h))
def prior50 : List Block := [⟨642,1,4995⟩,⟨5136,1,7704⟩,⟨8256,2,49248⟩,⟨18733,1,52731⟩]
private def terminal50 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c163,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p50 : CoverBook.AtBlocks record.model prior50 :=
  FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (dest:=terminal50.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal50 (by exact fun _ h => h))
def prior54 : List Block := [⟨642,1,4995⟩,⟨5184,1,7776⟩,⟨8208,2,49176⟩,⟨18733,1,52731⟩]
private def terminal54 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c162,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p54 : CoverBook.AtBlocks record.model prior54 :=
  FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (dest:=terminal54.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal54 (by exact fun _ h => h))
def prior65 : List Block := [⟨656,1,5016⟩,⟨2089,1,27773⟩,⟨8514,2,49635⟩,⟨21508,1,48646⟩]
private def terminal65 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c25,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p65 : CoverBook.AtBlocks record.model prior65 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal65.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal65 (by exact fun _ h => h))
def prior66 : List Block := [⟨656,1,5016⟩,⟨2089,1,27773⟩,⟨8516,2,49638⟩,⟨21506,1,48643⟩]
private def terminal66 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c21,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p66 : CoverBook.AtBlocks record.model prior66 :=
  FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (dest:=terminal66.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal66 (by exact fun _ h => h))
def prior67 : List Block := [⟨656,1,5016⟩,⟨2089,1,27773⟩,⟨13378,1,56931⟩,⟨16644,2,41350⟩]
private def terminal67 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c32,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p67 : CoverBook.AtBlocks record.model prior67 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal67.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal67 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots.p67
