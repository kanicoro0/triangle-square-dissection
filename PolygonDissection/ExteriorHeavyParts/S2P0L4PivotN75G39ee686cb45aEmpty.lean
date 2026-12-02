import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L4Data
import PolygonDissection.ExteriorHeavyParts.S2P0L4PivotN39G30b2e2773643Cut
import PolygonDissection.ExteriorHeavyParts.S2P0L4PivotN57Ga9b41511cc62Cut
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L4G1x2x4
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior75 : List Block := [⟨26709,1,177727⟩,⟨32768,2,163840⟩]
private def next75 : List Block := [⟨642,1,2499⟩,⟨648,1,2508⟩,⟨672,1,2544⟩,⟨906,1,14607⟩,⟨930,1,14643⟩,⟨936,1,14652⟩]
theorem p75 : CoverBook.AtBlocks record.model prior75 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next75) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,2499⟩::prior75) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act4) (prior:=⟨648,1,2508⟩::prior75) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act2 (prior:=⟨672,1,2544⟩::prior75) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨906,1,14607⟩::prior75) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act4 (prior:=⟨930,1,14643⟩::prior75) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act2 (prior:=⟨936,1,14652⟩::prior75) (dest:=prior48) (by decide +kernel) p48),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior76 : List Block := [⟨26709,1,177727⟩,⟨33026,2,176323⟩]
private def next76 : List Block := [⟨648,1,2508⟩,⟨5128,1,3852⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next76) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior76) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨5128,1,3852⟩::prior76) (dest:=prior60) (by decide +kernel) p60),(by simp)⟩)⟩)
def prior77 : List Block := [⟨26967,1,165628⟩,⟨32768,2,163840⟩]
private def next77 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p77 : CoverBook.AtBlocks record.model prior77 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next77) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior77) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior77) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L4G1x2x4.act1 SelfS2P0L4G1x2x4.act4) SelfS2P0L4G1x2x4.act2) (prior:=⟨4616,1,3468⟩::prior77) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨5128,1,3852⟩::prior77) (dest:=prior61) (by decide +kernel) p61),(by simp)⟩)⟩)⟩)⟩)
def prior78 : List Block := [⟨18773,1,190207⟩]
private def next78 : List Block := [⟨8194,2,24579⟩,⟨8200,2,24588⟩,⟨8224,2,24624⟩,⟨32768,2,163840⟩,⟨40962,2,188419⟩,⟨40968,2,188428⟩,⟨40992,2,188464⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next78) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,24579⟩::prior78) (dest:=prior70) (by decide +kernel) p70),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act4) (prior:=⟨8200,2,24588⟩::prior78) (dest:=prior70) (by decide +kernel) p70),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act2 (prior:=⟨8224,2,24624⟩::prior78) (dest:=prior70) (by decide +kernel) p70),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,163840⟩::prior78) (dest:=prior73) (by decide +kernel) p73),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨40962,2,188419⟩::prior78) (dest:=prior74) (by decide +kernel) p74),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act4) (prior:=⟨40968,2,188428⟩::prior78) (dest:=prior74) (by decide +kernel) p74),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act2 (prior:=⟨40992,2,188464⟩::prior78) (dest:=prior74) (by decide +kernel) p74),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior79 : List Block := [⟨26709,1,177727⟩]
private def next79 : List Block := [⟨258,2,12483⟩,⟨264,2,12492⟩,⟨288,2,12528⟩,⟨32768,2,163840⟩,⟨33026,2,176323⟩,⟨33032,2,176332⟩,⟨33056,2,176368⟩]
theorem p79 : CoverBook.AtBlocks record.model prior79 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next79) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,12483⟩::prior79) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act4) (prior:=⟨264,2,12492⟩::prior79) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act2 (prior:=⟨288,2,12528⟩::prior79) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,163840⟩::prior79) (dest:=prior75) (by decide +kernel) p75),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33026,2,176323⟩::prior79) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act4) (prior:=⟨33032,2,176332⟩::prior79) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act2 (prior:=⟨33056,2,176368⟩::prior79) (dest:=prior76) (by decide +kernel) p76),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior80 : List Block := [⟨26967,1,165628⟩]
private def next80 : List Block := [⟨32768,2,163840⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next80) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,163840⟩::prior80) (dest:=prior77) (by decide +kernel) p77),(by simp)⟩)
def prior81 : List Block := [⟨43349,1,218879⟩]
private def next81 : List Block := [⟨16386,2,217091⟩,⟨16392,2,217100⟩,⟨16416,2,217136⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next81) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16386,2,217091⟩::prior81) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act4) (prior:=⟨16392,2,217100⟩::prior81) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act2 (prior:=⟨16416,2,217136⟩::prior81) (dest:=prior72) (by decide +kernel) p72),(by simp)⟩)⟩)⟩)
def prior82 : List Block := [⟨51541,1,26367⟩]
private def next82 : List Block := [⟨8194,2,24579⟩,⟨8200,2,24588⟩,⟨8224,2,24624⟩]
theorem p82 : CoverBook.AtBlocks record.model prior82 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next82) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,24579⟩::prior82) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act4) (prior:=⟨8200,2,24588⟩::prior82) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act2 (prior:=⟨8224,2,24624⟩::prior82) (dest:=prior71) (by decide +kernel) p71),(by simp)⟩)⟩)⟩)
def prior83 : List Block := [⟨57685,1,98559⟩]
private def next83 : List Block := [⟨2050,2,99843⟩,⟨2056,2,99852⟩,⟨2080,2,99888⟩]
theorem p83 : CoverBook.AtBlocks record.model prior83 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next83) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2050,2,99843⟩::prior83) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act4) (prior:=⟨2056,2,99852⟩::prior83) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act2 (prior:=⟨2080,2,99888⟩::prior83) (dest:=prior69) (by decide +kernel) p69),(by simp)⟩)⟩)⟩)
def prior84 : List Block := [⟨59477,1,13887⟩]
private def next84 : List Block := [⟨258,2,12483⟩,⟨264,2,12492⟩,⟨288,2,12528⟩]
theorem p84 : CoverBook.AtBlocks record.model prior84 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next84) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,12483⟩::prior84) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act4) (prior:=⟨264,2,12492⟩::prior84) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act2 (prior:=⟨288,2,12528⟩::prior84) (dest:=prior68) (by decide +kernel) p68),(by simp)⟩)⟩)⟩)
def prior85 : List Block := [⟨59735,1,1788⟩]
private def next85 : List Block := []
theorem p85 : CoverBook.AtBlocks record.model prior85 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next85) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next85] at h)
def prior86 : List Block := []
private def next86 : List Block := [⟨18773,1,190207⟩,⟨26709,1,177727⟩,⟨26967,1,165628⟩,⟨26973,1,165619⟩,⟨26997,1,165583⟩,⟨43349,1,218879⟩,⟨51541,1,26367⟩,⟨57685,1,98559⟩,⟨59477,1,13887⟩,⟨59735,1,1788⟩,⟨59741,1,1779⟩,⟨59765,1,1743⟩]
theorem p86 : CoverBook.AtBlocks record.model prior86 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next86) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18773,1,190207⟩::prior86) (dest:=prior78) (by decide +kernel) p78),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26709,1,177727⟩::prior86) (dest:=prior79) (by decide +kernel) p79),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26967,1,165628⟩::prior86) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act4) (prior:=⟨26973,1,165619⟩::prior86) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act2 (prior:=⟨26997,1,165583⟩::prior86) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43349,1,218879⟩::prior86) (dest:=prior81) (by decide +kernel) p81),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨51541,1,26367⟩::prior86) (dest:=prior82) (by decide +kernel) p82),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57685,1,98559⟩::prior86) (dest:=prior83) (by decide +kernel) p83),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨59477,1,13887⟩::prior86) (dest:=prior84) (by decide +kernel) p84),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨59735,1,1788⟩::prior86) (dest:=prior85) (by decide +kernel) p85),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act4) (prior:=⟨59741,1,1779⟩::prior86) (dest:=prior85) (by decide +kernel) p85),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act2 (prior:=⟨59765,1,1743⟩::prior86) (dest:=prior85) (by decide +kernel) p85),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.Pivots.p86
