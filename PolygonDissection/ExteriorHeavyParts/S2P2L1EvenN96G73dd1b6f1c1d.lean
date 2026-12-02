import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L1Data
import PolygonDissection.ExteriorHeavyParts.S2P2L1EvenN64G7f618829351dCut
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L1G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior96 : List Block := [⟨8458,2,188623⟩]
private def next96 : List Block := [⟨2069,1,1599⟩,⟨18453,1,165439⟩]
theorem p96 : CoverBook.AtBlocks record.model prior96 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next96) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2069,1,1599⟩::prior96) (dest:=prior78) (by decide +kernel) p78),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18453,1,165439⟩::prior96) (dest:=prior86) (by decide +kernel) p86),(by simp)⟩)⟩)
def prior97 : List Block := [⟨8514,2,184515⟩]
private def next97 : List Block := [⟨2069,1,1599⟩,⟨18453,1,165439⟩]
theorem p97 : CoverBook.AtBlocks record.model prior97 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next97) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2069,1,1599⟩::prior97) (dest:=prior79) (by decide +kernel) p79),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18453,1,165439⟩::prior97) (dest:=prior87) (by decide +kernel) p87),(by simp)⟩)⟩)
def prior98 : List Block := [⟨16384,2,163840⟩]
private def next98 : List Block := [⟨2069,1,1599⟩,⟨10527,1,190192⟩,⟨10583,1,186108⟩,⟨10589,1,177907⟩]
theorem p98 : CoverBook.AtBlocks record.model prior98 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next98) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2069,1,1599⟩::prior98) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10527,1,190192⟩::prior98) (dest:=prior88) (by decide +kernel) p88),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10583,1,186108⟩::prior98) (dest:=prior89) (by decide +kernel) p89),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨10589,1,177907⟩::prior98) (dest:=prior89) (by decide +kernel) p89),(by simp)⟩)⟩)⟩)⟩)
def prior99 : List Block := [⟨24842,2,24783⟩]
private def next99 : List Block := [⟨2069,1,1599⟩]
theorem p99 : CoverBook.AtBlocks record.model prior99 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next99) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2069,1,1599⟩::prior99) (dest:=prior81) (by decide +kernel) p81),(by simp)⟩)
def prior100 : List Block := [⟨24898,2,20675⟩]
private def next100 : List Block := [⟨2069,1,1599⟩]
theorem p100 : CoverBook.AtBlocks record.model prior100 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next100) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2069,1,1599⟩::prior100) (dest:=prior82) (by decide +kernel) p82),(by simp)⟩)
def prior101 : List Block := []
private def next101 : List Block := [⟨258,2,110787⟩,⟨264,2,118988⟩,⟨288,2,98544⟩,⟨320,2,123072⟩,⟨8194,2,208899⟩,⟨8200,2,217100⟩,⟨8224,2,196656⟩,⟨8256,2,221184⟩,⟨8458,2,188623⟩,⟨8514,2,184515⟩,⟨8520,2,176332⟩,⟨16384,2,163840⟩,⟨24842,2,24783⟩,⟨24898,2,20675⟩,⟨24904,2,12492⟩]
theorem p101 : CoverBook.AtBlocks record.model prior101 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next101) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,110787⟩::prior101) (dest:=prior90) (by decide +kernel) p90),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨264,2,118988⟩::prior101) (dest:=prior90) (by decide +kernel) p90),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨288,2,98544⟩::prior101) (dest:=prior91) (by decide +kernel) p91),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨320,2,123072⟩::prior101) (dest:=prior92) (by decide +kernel) p92),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,208899⟩::prior101) (dest:=prior93) (by decide +kernel) p93),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨8200,2,217100⟩::prior101) (dest:=prior93) (by decide +kernel) p93),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8224,2,196656⟩::prior101) (dest:=prior94) (by decide +kernel) p94),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior101) (dest:=prior95) (by decide +kernel) p95),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8458,2,188623⟩::prior101) (dest:=prior96) (by decide +kernel) p96),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8514,2,184515⟩::prior101) (dest:=prior97) (by decide +kernel) p97),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨8520,2,176332⟩::prior101) (dest:=prior97) (by decide +kernel) p97),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16384,2,163840⟩::prior101) (dest:=prior98) (by decide +kernel) p98),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨24842,2,24783⟩::prior101) (dest:=prior99) (by decide +kernel) p99),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨24898,2,20675⟩::prior101) (dest:=prior100) (by decide +kernel) p100),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨24904,2,12492⟩::prior101) (dest:=prior100) (by decide +kernel) p100),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.Even.p101
