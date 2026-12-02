import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L4Data
import PolygonDissection.ExteriorHeavyParts.S2P0L4L3To116
import PolygonDissection.ExteriorHeavyParts.S2P0L4T22To56
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L4G1x2x4
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior6 : List Block := [⟨258,2,12483⟩,⟨648,1,2508⟩,⟨26709,1,177727⟩,⟨37920,1,167728⟩]
private def terminal6 : RejectedPartition record.model := ⟨HeavyS2P0L4.L3To116.c61,HeavyS2P0L4.L3To116.rejects _ (by decide +kernel)⟩
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal6.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal6 (by exact fun _ h => h))
def prior19 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨18773,1,190207⟩,⟨37920,1,167728⟩]
private def terminal19 : RejectedPartition record.model := ⟨HeavyS2P0L4.L3To116.c3,HeavyS2P0L4.L3To116.rejects _ (by decide +kernel)⟩
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal19.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal19 (by exact fun _ h => h))
def prior21 : List Block := [⟨906,1,14607⟩,⟨5152,1,3888⟩,⟨26709,1,177727⟩,⟨32768,2,163840⟩]
private def terminal21 : RejectedPartition record.model := ⟨HeavyS2P0L4.L3To116.c73,HeavyS2P0L4.L3To116.rejects _ (by decide +kernel)⟩
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal21.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal21 (by exact fun _ h => h))
def prior22 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,24624⟩,⟨18773,1,190207⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t22.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t22 (by exact fun _ h => h))
def prior23 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,24624⟩,⟨51541,1,26367⟩]
private def terminal23 : RejectedPartition record.model := ⟨HeavyS2P0L4.L3To116.c116,HeavyS2P0L4.L3To116.rejects _ (by decide +kernel)⟩
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal23.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal23 (by exact fun _ h => h))
def prior24 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨16416,2,217136⟩,⟨43349,1,218879⟩]
private def terminal24 : RejectedPartition record.model := ⟨HeavyS2P0L4.L3To116.c104,HeavyS2P0L4.L3To116.rejects _ (by decide +kernel)⟩
theorem p24 : CoverBook.AtBlocks record.model prior24 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal24.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal24 (by exact fun _ h => h))
def prior26 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨18773,1,190207⟩,⟨40992,2,188464⟩]
private def terminal26 : RejectedPartition record.model := ⟨HeavyS2P0L4.L3To116.c8,HeavyS2P0L4.L3To116.rejects _ (by decide +kernel)⟩
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal26.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal26 (by exact fun _ h => h))
def prior27 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨26997,1,165583⟩,⟨32768,2,163840⟩]
private def terminal27 : RejectedPartition record.model := ⟨HeavyS2P0L4.L3To116.c91,HeavyS2P0L4.L3To116.rejects _ (by decide +kernel)⟩
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act1 SelfS2P0L4G1x2x4.act2) (dest:=terminal27.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal27 (by exact fun _ h => h))
def prior29 : List Block := [⟨1154,1,2883⟩,⟨8200,2,24588⟩,⟨18773,1,190207⟩,⟨37408,1,167344⟩]
private def terminal29 : RejectedPartition record.model := ⟨HeavyS2P0L4.L3To116.c10,HeavyS2P0L4.L3To116.rejects _ (by decide +kernel)⟩
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal29.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal29 (by exact fun _ h => h))
def prior31 : List Block := [⟨5122,1,3843⟩,⟨8200,2,24588⟩,⟨18773,1,190207⟩,⟨33440,1,166384⟩]
private def terminal31 : RejectedPartition record.model := ⟨HeavyS2P0L4.L3To116.c24,HeavyS2P0L4.L3To116.rejects _ (by decide +kernel)⟩
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal31.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal31 (by exact fun _ h => h))
def prior33 : List Block := [⟨258,2,12483⟩,⟨648,1,2508⟩,⟨26709,1,177727⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t33.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t33 (by exact fun _ h => h))
def prior34 : List Block := [⟨258,2,12483⟩,⟨648,1,2508⟩,⟨59477,1,13887⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t34 (by exact fun _ h => h))
def prior35 : List Block := [⟨258,2,12483⟩,⟨5128,1,3852⟩,⟨26709,1,177727⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t35.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t35 (by exact fun _ h => h))
def prior36 : List Block := [⟨258,2,12483⟩,⟨5128,1,3852⟩,⟨59477,1,13887⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t36.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t36 (by exact fun _ h => h))
def prior37 : List Block := [⟨258,2,12483⟩,⟨26709,1,177727⟩,⟨33416,1,166348⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t37 (by exact fun _ h => h))
def prior38 : List Block := [⟨258,2,12483⟩,⟨26709,1,177727⟩,⟨37896,1,167692⟩]
private def next38 : List Block := [⟨672,1,2544⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next38) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act2 SelfS2P0L4G1x2x4.act4) (prior:=⟨672,1,2544⟩::prior38) (dest:=prior6) (by decide +kernel) p6),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.Pivots.p38
