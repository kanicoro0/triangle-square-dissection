import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L2Data
import PolygonDissection.ExteriorHeavyParts.S2P1L2T163To184
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior163 : List Block := [⟨320,2,123072⟩,⟨26647,1,210492⟩,⟨33416,1,186828⟩]
theorem p163 : CoverBook.AtBlocks record.model prior163 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t163.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t163 (by exact fun _ h => h))
def prior164 : List Block := [⟨320,2,123072⟩,⟨26647,1,210492⟩,⟨37896,1,188172⟩]
theorem p164 : CoverBook.AtBlocks record.model prior164 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t164.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t164 (by exact fun _ h => h))
def prior166 : List Block := [⟨642,1,14787⟩,⟨2080,2,1584⟩,⟨24597,1,196671⟩]
theorem p166 : CoverBook.AtBlocks record.model prior166 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t166.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t166 (by exact fun _ h => h))
def prior167 : List Block := [⟨642,1,14787⟩,⟨8224,2,196656⟩,⟨18453,1,1599⟩]
theorem p167 : CoverBook.AtBlocks record.model prior167 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t167.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t167 (by exact fun _ h => h))
def prior168 : List Block := [⟨642,1,14787⟩,⟨8520,2,176332⟩,⟨18453,1,1599⟩]
theorem p168 : CoverBook.AtBlocks record.model prior168 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t168.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t168 (by exact fun _ h => h))
def prior169 : List Block := [⟨642,1,14787⟩,⟨8520,2,176332⟩,⟨51221,1,165439⟩]
theorem p169 : CoverBook.AtBlocks record.model prior169 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t169.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t169 (by exact fun _ h => h))
def prior171 : List Block := [⟨642,1,14787⟩,⟨18453,1,1599⟩,⟨41288,2,12492⟩]
theorem p171 : CoverBook.AtBlocks record.model prior171 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t171.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t171 (by exact fun _ h => h))
def prior172 : List Block := [⟨642,1,14787⟩,⟨24597,1,196671⟩,⟨35144,2,210636⟩]
theorem p172 : CoverBook.AtBlocks record.model prior172 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t172.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t172 (by exact fun _ h => h))
def prior174 : List Block := [⟨672,1,2544⟩,⟨8194,2,208899⟩,⟨18453,1,1599⟩]
theorem p174 : CoverBook.AtBlocks record.model prior174 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t174.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t174 (by exact fun _ h => h))
def prior176 : List Block := [⟨672,1,2544⟩,⟨8256,2,221184⟩,⟨18453,1,1599⟩]
theorem p176 : CoverBook.AtBlocks record.model prior176 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t176.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t176 (by exact fun _ h => h))
def prior177 : List Block := [⟨672,1,2544⟩,⟨8458,2,188623⟩,⟨18453,1,1599⟩]
theorem p177 : CoverBook.AtBlocks record.model prior177 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t177.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t177 (by exact fun _ h => h))
def prior178 : List Block := [⟨672,1,2544⟩,⟨8458,2,188623⟩,⟨51221,1,165439⟩]
theorem p178 : CoverBook.AtBlocks record.model prior178 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t178.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t178 (by exact fun _ h => h))
def prior180 : List Block := [⟨672,1,2544⟩,⟨18453,1,1599⟩,⟨32768,2,163840⟩]
theorem p180 : CoverBook.AtBlocks record.model prior180 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t180.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t180 (by exact fun _ h => h))
def prior181 : List Block := [⟨672,1,2544⟩,⟨18453,1,1599⟩,⟨41226,2,24783⟩]
theorem p181 : CoverBook.AtBlocks record.model prior181 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t181.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t181 (by exact fun _ h => h))
def prior182 : List Block := [⟨672,1,2544⟩,⟨24597,1,196671⟩,⟨35082,2,222927⟩]
theorem p182 : CoverBook.AtBlocks record.model prior182 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t182.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t182 (by exact fun _ h => h))
def prior184 : List Block := [⟨930,1,112947⟩,⟨8200,2,217100⟩,⟨18453,1,1599⟩]
theorem p184 : CoverBook.AtBlocks record.model prior184 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T163To184.t184.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T163To184.t184 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots.p184
