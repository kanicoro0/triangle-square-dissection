import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L2Data
import PolygonDissection.ExteriorHeavyParts.S2P1L2PivotN15Gfe4eec3f0660
import PolygonDissection.ExteriorHeavyParts.S2P1L2PivotN99G7e9177972888Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L2T186To231
import PolygonDissection.ExteriorHeavyParts.S2P1L2T232To254
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior217 : List Block := [⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨38154,1,225231⟩]
private def next217 : List Block := [⟨672,1,2544⟩]
theorem p217 : CoverBook.AtBlocks record.model prior217 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next217) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior217) (dest:=prior58) (by decide +kernel) p58),(by simp)⟩)
def prior218 : List Block := [⟨5122,1,16131⟩,⟨8224,2,196656⟩,⟨18453,1,1599⟩]
private def next218 : List Block := [⟨33736,1,211212⟩]
theorem p218 : CoverBook.AtBlocks record.model prior218 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next218) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33736,1,211212⟩::prior218) (dest:=prior119) (by decide +kernel) p119),(by simp)⟩)
def prior219 : List Block := [⟨5122,1,16131⟩,⟨8520,2,176332⟩,⟨18453,1,1599⟩]
theorem p219 : CoverBook.AtBlocks record.model prior219 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t219.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t219 (by exact fun _ h => h))
def prior220 : List Block := [⟨5122,1,16131⟩,⟨8520,2,176332⟩,⟨51221,1,165439⟩]
theorem p220 : CoverBook.AtBlocks record.model prior220 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t220.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t220 (by exact fun _ h => h))
def prior222 : List Block := [⟨5122,1,16131⟩,⟨18453,1,1599⟩,⟨41288,2,12492⟩]
theorem p222 : CoverBook.AtBlocks record.model prior222 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t222.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t222 (by exact fun _ h => h))
def prior223 : List Block := [⟨5122,1,16131⟩,⟨24597,1,196671⟩,⟨35144,2,210636⟩]
theorem p223 : CoverBook.AtBlocks record.model prior223 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t223.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t223 (by exact fun _ h => h))
def prior225 : List Block := [⟨5152,1,3888⟩,⟨8194,2,208899⟩,⟨18453,1,1599⟩]
theorem p225 : CoverBook.AtBlocks record.model prior225 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t225.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t225 (by exact fun _ h => h))
def prior227 : List Block := [⟨5152,1,3888⟩,⟨8256,2,221184⟩,⟨18453,1,1599⟩]
theorem p227 : CoverBook.AtBlocks record.model prior227 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t227.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t227 (by exact fun _ h => h))
def prior228 : List Block := [⟨5152,1,3888⟩,⟨8458,2,188623⟩,⟨18453,1,1599⟩]
theorem p228 : CoverBook.AtBlocks record.model prior228 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t228.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t228 (by exact fun _ h => h))
def prior229 : List Block := [⟨5152,1,3888⟩,⟨8458,2,188623⟩,⟨51221,1,165439⟩]
theorem p229 : CoverBook.AtBlocks record.model prior229 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t229.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t229 (by exact fun _ h => h))
def prior231 : List Block := [⟨5152,1,3888⟩,⟨18453,1,1599⟩,⟨32768,2,163840⟩]
theorem p231 : CoverBook.AtBlocks record.model prior231 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t231.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t231 (by exact fun _ h => h))
def prior232 : List Block := [⟨5152,1,3888⟩,⟨18453,1,1599⟩,⟨41226,2,24783⟩]
theorem p232 : CoverBook.AtBlocks record.model prior232 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T232To254.t232.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T232To254.t232 (by exact fun _ h => h))
def prior233 : List Block := [⟨5152,1,3888⟩,⟨24597,1,196671⟩,⟨35082,2,222927⟩]
theorem p233 : CoverBook.AtBlocks record.model prior233 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T232To254.t233.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T232To254.t233 (by exact fun _ h => h))
def prior235 : List Block := [⟨5410,1,114675⟩,⟨8200,2,217100⟩,⟨18453,1,1599⟩]
private def next235 : List Block := [⟨33472,1,190912⟩]
theorem p235 : CoverBook.AtBlocks record.model prior235 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next235) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33472,1,190912⟩::prior235) (dest:=prior137) (by decide +kernel) p137),(by simp)⟩)
def prior236 : List Block := [⟨5410,1,114675⟩,⟨8256,2,221184⟩,⟨18453,1,1599⟩]
private def next236 : List Block := [⟨33416,1,186828⟩]
theorem p236 : CoverBook.AtBlocks record.model prior236 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next236) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,186828⟩::prior236) (dest:=prior138) (by decide +kernel) p138),(by simp)⟩)
def prior237 : List Block := [⟨5472,1,126960⟩,⟨8194,2,208899⟩,⟨18453,1,1599⟩]
private def next237 : List Block := [⟨33416,1,186828⟩]
theorem p237 : CoverBook.AtBlocks record.model prior237 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next237) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,186828⟩::prior237) (dest:=prior139) (by decide +kernel) p139),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots.p237
