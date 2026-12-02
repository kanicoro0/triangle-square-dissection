import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P24L3Data
import PolygonDissection.ExteriorHeavyParts.S1P24L3L168To191
import PolygonDissection.ExteriorHeavyParts.S1P24L3L20To163
import PolygonDissection.ExteriorHeavyParts.S1P24L3PivotN19G60a0d2080e15Cut
import PolygonDissection.ExteriorHeavyParts.S1P24L3T32To132
import PolygonDissection.ExteriorHeavyParts.SelfS1P24L3G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior71 : List Block := [⟨656,1,5016⟩,⟨5122,1,7683⟩,⟨8256,2,49248⟩,⟨18733,1,52731⟩]
private def terminal71 : RejectedPartition record.model := ⟨HeavyS1P24L3.L168To191.c169,HeavyS1P24L3.L168To191.rejects _ (by decide +kernel)⟩
theorem p71 : CoverBook.AtBlocks record.model prior71 :=
  FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (dest:=terminal71.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal71 (by exact fun _ h => h))
def prior73 : List Block := [⟨656,1,5016⟩,⟨5122,1,7683⟩,⟨10285,1,44155⟩,⟨16704,2,41440⟩]
private def terminal73 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c102,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p73 : CoverBook.AtBlocks record.model prior73 :=
  FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (dest:=terminal73.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal73 (by exact fun _ h => h))
def prior75 : List Block := [⟨656,1,5016⟩,⟨5124,1,7686⟩,⟨8256,2,49248⟩,⟨18731,1,52734⟩]
private def terminal75 : RejectedPartition record.model := ⟨HeavyS1P24L3.L168To191.c168,HeavyS1P24L3.L168To191.rejects _ (by decide +kernel)⟩
theorem p75 : CoverBook.AtBlocks record.model prior75 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal75.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal75 (by exact fun _ h => h))
def prior77 : List Block := [⟨656,1,5016⟩,⟨5124,1,7686⟩,⟨10283,1,44158⟩,⟨16704,2,41440⟩]
private def terminal77 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c100,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p77 : CoverBook.AtBlocks record.model prior77 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal77.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal77 (by exact fun _ h => h))
def prior105 : List Block := [⟨2089,1,27773⟩,⟨5136,1,7704⟩,⟨8514,2,49635⟩,⟨17028,1,45958⟩]
private def terminal105 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c24,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p105 : CoverBook.AtBlocks record.model prior105 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal105.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal105 (by exact fun _ h => h))
def prior106 : List Block := [⟨2089,1,27773⟩,⟨5136,1,7704⟩,⟨8516,2,49638⟩,⟨17026,1,45955⟩]
private def terminal106 : RejectedPartition record.model := ⟨HeavyS1P24L3.L20To163.c20,HeavyS1P24L3.L20To163.rejects _ (by decide +kernel)⟩
theorem p106 : CoverBook.AtBlocks record.model prior106 :=
  FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (dest:=terminal106.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal106 (by exact fun _ h => h))
def prior112 : List Block := [⟨258,2,387⟩,⟨656,1,5016⟩,⟨10285,1,44155⟩]
theorem p112 : CoverBook.AtBlocks record.model prior112 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t112.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t112 (by exact fun _ h => h))
def prior113 : List Block := [⟨258,2,387⟩,⟨656,1,5016⟩,⟨26669,1,3195⟩]
theorem p113 : CoverBook.AtBlocks record.model prior113 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t113.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t113 (by exact fun _ h => h))
def prior114 : List Block := [⟨258,2,387⟩,⟨5136,1,7704⟩,⟨10285,1,44155⟩]
theorem p114 : CoverBook.AtBlocks record.model prior114 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t114.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t114 (by exact fun _ h => h))
def prior115 : List Block := [⟨258,2,387⟩,⟨5136,1,7704⟩,⟨26669,1,3195⟩]
theorem p115 : CoverBook.AtBlocks record.model prior115 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t115.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t115 (by exact fun _ h => h))
def prior116 : List Block := [⟨258,2,387⟩,⟨10285,1,44155⟩,⟨17040,1,45976⟩]
theorem p116 : CoverBook.AtBlocks record.model prior116 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t116.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t116 (by exact fun _ h => h))
def prior117 : List Block := [⟨258,2,387⟩,⟨10285,1,44155⟩,⟨21520,1,48664⟩]
private def next117 : List Block := [⟨704,1,5088⟩]
theorem p117 : CoverBook.AtBlocks record.model prior117 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next117) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior117) (dest:=prior19) (by decide +kernel) p19),(by simp)⟩)
def prior118 : List Block := [⟨272,2,408⟩,⟨642,1,4995⟩,⟨10285,1,44155⟩]
theorem p118 : CoverBook.AtBlocks record.model prior118 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t118.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t118 (by exact fun _ h => h))
def prior119 : List Block := [⟨272,2,408⟩,⟨642,1,4995⟩,⟨26669,1,3195⟩]
theorem p119 : CoverBook.AtBlocks record.model prior119 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t119.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t119 (by exact fun _ h => h))
def prior120 : List Block := [⟨272,2,408⟩,⟨644,1,4998⟩,⟨10283,1,44158⟩]
theorem p120 : CoverBook.AtBlocks record.model prior120 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t120.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t120 (by exact fun _ h => h))
def prior121 : List Block := [⟨272,2,408⟩,⟨644,1,4998⟩,⟨26667,1,3198⟩]
theorem p121 : CoverBook.AtBlocks record.model prior121 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t121.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t121 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots.p121
