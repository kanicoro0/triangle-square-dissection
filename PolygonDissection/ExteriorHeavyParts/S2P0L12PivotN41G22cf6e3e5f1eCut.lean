import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.GS2P0L12Action4
import PolygonDissection.ExteriorHeavyParts.GS2P0L12Action8
import PolygonDissection.ExteriorHeavyParts.S2P0L12Data
import PolygonDissection.ExteriorHeavyParts.S2P0L12PivotN7Gfa6c8639c917Cut
import PolygonDissection.ExteriorHeavyParts.S2P0L12T28To53
import PolygonDissection.ExteriorHeavyParts.S2P0L12T54To82
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior41 : List Block := [⟨258,2,12483⟩,⟨5128,1,3852⟩,⟨59477,1,177727⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T28To53.t41.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T28To53.t41 (by exact fun _ h => h))
def prior42 : List Block := [⟨258,2,12483⟩,⟨5128,1,3852⟩,⟨125013,1,13887⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T28To53.t42.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T28To53.t42 (by exact fun _ h => h))
def prior43 : List Block := [⟨258,2,12483⟩,⟨59477,1,177727⟩,⟨66184,1,166348⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T28To53.t43.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T28To53.t43 (by exact fun _ h => h))
def prior44 : List Block := [⟨258,2,12483⟩,⟨59477,1,177727⟩,⟨70664,1,167692⟩]
private def next44 : List Block := [⟨672,1,2544⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next44) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action4.act GS2P0L12Action8.act) (prior:=⟨672,1,2544⟩::prior44) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)
def prior45 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨51541,1,190207⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T28To53.t45.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T28To53.t45 (by exact fun _ h => h))
def prior46 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨117077,1,26367⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T28To53.t46.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T28To53.t46 (by exact fun _ h => h))
def prior47 : List Block := [⟨642,1,2499⟩,⟨16392,2,196620⟩,⟨76117,1,218879⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T28To53.t47.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T28To53.t47 (by exact fun _ h => h))
def prior48 : List Block := [⟨642,1,2499⟩,⟨16392,2,196620⟩,⟨108885,1,198399⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T28To53.t48.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T28To53.t48 (by exact fun _ h => h))
def prior51 : List Block := [⟨642,1,2499⟩,⟨26973,1,186099⟩,⟨98304,2,184320⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T28To53.t51.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T28To53.t51 (by exact fun _ h => h))
def prior53 : List Block := [⟨642,1,2499⟩,⟨32768,2,20480⟩,⟨90453,1,119039⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T28To53.t53.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T28To53.t53 (by exact fun _ h => h))
def prior54 : List Block := [⟨642,1,2499⟩,⟨32768,2,20480⟩,⟨92509,1,22259⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T54To82.t54.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T54To82.t54 (by exact fun _ h => h))
def prior55 : List Block := [⟨642,1,2499⟩,⟨34824,2,120332⟩,⟨90453,1,119039⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T54To82.t55.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T54To82.t55 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.Pivots.p55
