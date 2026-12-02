import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L4Data
import PolygonDissection.ExteriorHeavyParts.S2P0L4PivotN6Gec742ba54b67Cut
import PolygonDissection.ExteriorHeavyParts.S2P0L4T22To56
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L4G1x2x4
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior39 : List Block := [⟨642,1,2499⟩,⟨2056,2,99852⟩,⟨57685,1,98559⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t39 (by exact fun _ h => h))
def prior40 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨18773,1,190207⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t40.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t40 (by exact fun _ h => h))
def prior41 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨51541,1,26367⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t41.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t41 (by exact fun _ h => h))
def prior42 : List Block := [⟨642,1,2499⟩,⟨16392,2,217100⟩,⟨43349,1,218879⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t42.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t42 (by exact fun _ h => h))
def prior44 : List Block := [⟨642,1,2499⟩,⟨18773,1,190207⟩,⟨40968,2,188428⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t44.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t44 (by exact fun _ h => h))
def prior45 : List Block := [⟨642,1,2499⟩,⟨26709,1,177727⟩,⟨32768,2,163840⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t45.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t45 (by exact fun _ h => h))
def prior46 : List Block := [⟨642,1,2499⟩,⟨26709,1,177727⟩,⟨33032,2,176332⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t46.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t46 (by exact fun _ h => h))
def prior47 : List Block := [⟨642,1,2499⟩,⟨26973,1,165619⟩,⟨32768,2,163840⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t47.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t47 (by exact fun _ h => h))
def prior48 : List Block := [⟨906,1,14607⟩,⟨26709,1,177727⟩,⟨32768,2,163840⟩]
private def next48 : List Block := [⟨5152,1,3888⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next48) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior48) (dest:=prior21) (by decide +kernel) p21),(by simp)⟩)
def prior49 : List Block := [⟨1154,1,2883⟩,⟨8200,2,24588⟩,⟨18773,1,190207⟩]
private def next49 : List Block := [⟨4640,1,3504⟩,⟨37408,1,167344⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next49) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act1 SelfS2P0L4G1x2x4.act4) (prior:=⟨4640,1,3504⟩::prior49) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37408,1,167344⟩::prior49) (dest:=prior29) (by decide +kernel) p29),(by simp)⟩)⟩)
def prior50 : List Block := [⟨1154,1,2883⟩,⟨8200,2,24588⟩,⟨51541,1,26367⟩]
private def next50 : List Block := [⟨4640,1,3504⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next50) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act1 SelfS2P0L4G1x2x4.act4) (prior:=⟨4640,1,3504⟩::prior50) (dest:=prior23) (by decide +kernel) p23),(by simp)⟩)
def prior51 : List Block := [⟨1154,1,2883⟩,⟨16392,2,217100⟩,⟨43349,1,218879⟩]
private def next51 : List Block := [⟨4640,1,3504⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next51) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act1 SelfS2P0L4G1x2x4.act4) (prior:=⟨4640,1,3504⟩::prior51) (dest:=prior24) (by decide +kernel) p24),(by simp)⟩)
def prior53 : List Block := [⟨1154,1,2883⟩,⟨18773,1,190207⟩,⟨40968,2,188428⟩]
private def next53 : List Block := [⟨4640,1,3504⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next53) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act1 SelfS2P0L4G1x2x4.act4) (prior:=⟨4640,1,3504⟩::prior53) (dest:=prior26) (by decide +kernel) p26),(by simp)⟩)
def prior54 : List Block := [⟨1154,1,2883⟩,⟨26973,1,165619⟩,⟨32768,2,163840⟩]
private def next54 : List Block := [⟨4640,1,3504⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next54) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act1 SelfS2P0L4G1x2x4.act4) (prior:=⟨4640,1,3504⟩::prior54) (dest:=prior27) (by decide +kernel) p27),(by simp)⟩)
def prior55 : List Block := [⟨2050,2,99843⟩,⟨5128,1,3852⟩,⟨57685,1,98559⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t55.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t55 (by exact fun _ h => h))
def prior56 : List Block := [⟨5122,1,3843⟩,⟨8200,2,24588⟩,⟨18773,1,190207⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T22To56.t56.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T22To56.t56 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.Pivots.p56
