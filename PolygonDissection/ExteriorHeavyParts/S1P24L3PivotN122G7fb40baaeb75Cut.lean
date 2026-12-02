import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P24L3Data
import PolygonDissection.ExteriorHeavyParts.S1P24L3PivotN19G60a0d2080e15Cut
import PolygonDissection.ExteriorHeavyParts.S1P24L3T134To154
import PolygonDissection.ExteriorHeavyParts.S1P24L3T32To132
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior122 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨2089,1,27773⟩]
theorem p122 : CoverBook.AtBlocks record.model prior122 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t122.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t122 (by exact fun _ h => h))
def prior123 : List Block := [⟨272,2,408⟩,⟨2089,1,27773⟩,⟨5184,1,7776⟩]
theorem p123 : CoverBook.AtBlocks record.model prior123 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t123.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t123 (by exact fun _ h => h))
def prior124 : List Block := [⟨272,2,408⟩,⟨2089,1,27773⟩,⟨8898,1,54243⟩]
theorem p124 : CoverBook.AtBlocks record.model prior124 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t124.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t124 (by exact fun _ h => h))
def prior125 : List Block := [⟨272,2,408⟩,⟨2089,1,27773⟩,⟨8900,1,54246⟩]
theorem p125 : CoverBook.AtBlocks record.model prior125 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t125.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t125 (by exact fun _ h => h))
def prior126 : List Block := [⟨272,2,408⟩,⟨2089,1,27773⟩,⟨13378,1,56931⟩]
private def next126 : List Block := [⟨17028,1,45958⟩]
theorem p126 : CoverBook.AtBlocks record.model prior126 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next126) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17028,1,45958⟩::prior126) (dest:=prior44) (by decide +kernel) p44),(by simp)⟩)
def prior127 : List Block := [⟨272,2,408⟩,⟨2089,1,27773⟩,⟨13380,1,56934⟩]
private def next127 : List Block := [⟨17026,1,45955⟩]
theorem p127 : CoverBook.AtBlocks record.model prior127 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next127) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17026,1,45955⟩::prior127) (dest:=prior45) (by decide +kernel) p45),(by simp)⟩)
def prior128 : List Block := [⟨272,2,408⟩,⟨5122,1,7683⟩,⟨10285,1,44155⟩]
private def next128 : List Block := [⟨704,1,5088⟩,⟨17088,1,46048⟩]
theorem p128 : CoverBook.AtBlocks record.model prior128 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next128) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior128) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17088,1,46048⟩::prior128) (dest:=prior46) (by decide +kernel) p46),(by simp)⟩)⟩)
def prior129 : List Block := [⟨272,2,408⟩,⟨5122,1,7683⟩,⟨26669,1,3195⟩]
private def next129 : List Block := [⟨704,1,5088⟩]
theorem p129 : CoverBook.AtBlocks record.model prior129 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next129) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior129) (dest:=prior33) (by decide +kernel) p33),(by simp)⟩)
def prior130 : List Block := [⟨272,2,408⟩,⟨5124,1,7686⟩,⟨10283,1,44158⟩]
private def next130 : List Block := [⟨704,1,5088⟩,⟨17088,1,46048⟩]
theorem p130 : CoverBook.AtBlocks record.model prior130 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next130) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior130) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17088,1,46048⟩::prior130) (dest:=prior47) (by decide +kernel) p47),(by simp)⟩)⟩)
def prior131 : List Block := [⟨272,2,408⟩,⟨5124,1,7686⟩,⟨26667,1,3198⟩]
private def next131 : List Block := [⟨704,1,5088⟩]
theorem p131 : CoverBook.AtBlocks record.model prior131 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next131) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior131) (dest:=prior35) (by decide +kernel) p35),(by simp)⟩)
def prior132 : List Block := [⟨272,2,408⟩,⟨10283,1,44158⟩,⟨17028,1,45958⟩]
theorem p132 : CoverBook.AtBlocks record.model prior132 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T32To132.t132.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T32To132.t132 (by exact fun _ h => h))
def prior133 : List Block := [⟨272,2,408⟩,⟨10283,1,44158⟩,⟨21508,1,48646⟩]
private def next133 : List Block := [⟨704,1,5088⟩]
theorem p133 : CoverBook.AtBlocks record.model prior133 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next133) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior133) (dest:=prior36) (by decide +kernel) p36),(by simp)⟩)
def prior134 : List Block := [⟨272,2,408⟩,⟨10285,1,44155⟩,⟨17026,1,45955⟩]
theorem p134 : CoverBook.AtBlocks record.model prior134 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T134To154.t134.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T134To154.t134 (by exact fun _ h => h))
def prior135 : List Block := [⟨272,2,408⟩,⟨10285,1,44155⟩,⟨21506,1,48643⟩]
private def next135 : List Block := [⟨704,1,5088⟩]
theorem p135 : CoverBook.AtBlocks record.model prior135 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next135) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior135) (dest:=prior37) (by decide +kernel) p37),(by simp)⟩)
def prior136 : List Block := [⟨642,1,4995⟩,⟨8208,2,49176⟩,⟨18733,1,52731⟩]
private def next136 : List Block := [⟨5184,1,7776⟩]
theorem p136 : CoverBook.AtBlocks record.model prior136 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next136) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,7776⟩::prior136) (dest:=prior54) (by decide +kernel) p54),(by simp)⟩)
def prior137 : List Block := [⟨642,1,4995⟩,⟨8256,2,49248⟩,⟨18733,1,52731⟩]
private def next137 : List Block := [⟨5136,1,7704⟩]
theorem p137 : CoverBook.AtBlocks record.model prior137 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next137) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior137) (dest:=prior50) (by decide +kernel) p50),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots.p137
