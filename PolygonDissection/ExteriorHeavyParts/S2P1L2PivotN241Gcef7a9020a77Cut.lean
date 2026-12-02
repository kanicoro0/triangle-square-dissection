import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.GS2P1L2Action1
import PolygonDissection.ExteriorHeavyParts.GS2P1L2Action2
import PolygonDissection.ExteriorHeavyParts.S2P1L2Data
import PolygonDissection.ExteriorHeavyParts.S2P1L2PivotN147G10b7c6d11162Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L2PivotN15Gfe4eec3f0660
import PolygonDissection.ExteriorHeavyParts.S2P1L2PivotN99G7e9177972888Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L2T232To254
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior241 : List Block := [⟨8224,2,196656⟩,⟨18453,1,1599⟩,⟨33674,1,223503⟩]
theorem p241 : CoverBook.AtBlocks record.model prior241 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T232To254.t241.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T232To254.t241 (by exact fun _ h => h))
def prior242 : List Block := [⟨8224,2,196656⟩,⟨18453,1,1599⟩,⟨33730,1,219395⟩]
theorem p242 : CoverBook.AtBlocks record.model prior242 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T232To254.t242.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T232To254.t242 (by exact fun _ h => h))
def prior243 : List Block := [⟨8224,2,196656⟩,⟨18453,1,1599⟩,⟨38154,1,225231⟩]
private def next243 : List Block := [⟨704,1,27072⟩]
theorem p243 : CoverBook.AtBlocks record.model prior243 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next243) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior243) (dest:=prior92) (by decide +kernel) p92),(by simp)⟩)
def prior244 : List Block := [⟨8224,2,196656⟩,⟨18453,1,1599⟩,⟨38210,1,221123⟩]
private def next244 : List Block := [⟨648,1,22988⟩]
theorem p244 : CoverBook.AtBlocks record.model prior244 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next244) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨648,1,22988⟩::prior244) (dest:=prior52) (by decide +kernel) p52),(by simp)⟩)
def prior248 : List Block := [⟨8458,2,188623⟩,⟨18453,1,1599⟩,⟨33440,1,166384⟩]
theorem p248 : CoverBook.AtBlocks record.model prior248 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T232To254.t248.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T232To254.t248 (by exact fun _ h => h))
def prior249 : List Block := [⟨8458,2,188623⟩,⟨18453,1,1599⟩,⟨37920,1,167728⟩]
theorem p249 : CoverBook.AtBlocks record.model prior249 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T232To254.t249.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T232To254.t249 (by exact fun _ h => h))
def prior250 : List Block := [⟨8514,2,184515⟩,⟨18453,1,1599⟩,⟨33416,1,186828⟩]
theorem p250 : CoverBook.AtBlocks record.model prior250 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T232To254.t250.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T232To254.t250 (by exact fun _ h => h))
def prior251 : List Block := [⟨8514,2,184515⟩,⟨18453,1,1599⟩,⟨37896,1,188172⟩]
private def next251 : List Block := [⟨672,1,2544⟩]
theorem p251 : CoverBook.AtBlocks record.model prior251 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next251) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior251) (dest:=prior82) (by decide +kernel) p82),(by simp)⟩)
def prior252 : List Block := [⟨9130,1,190783⟩,⟨18453,1,1599⟩,⟨32768,2,163840⟩]
theorem p252 : CoverBook.AtBlocks record.model prior252 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T232To254.t252.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T232To254.t252 (by exact fun _ h => h))
def prior253 : List Block := [⟨9186,1,186675⟩,⟨18453,1,1599⟩,⟨32768,2,163840⟩]
theorem p253 : CoverBook.AtBlocks record.model prior253 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T232To254.t253.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T232To254.t253 (by exact fun _ h => h))
def prior254 : List Block := [⟨13610,1,192511⟩,⟨18453,1,1599⟩,⟨32768,2,163840⟩]
theorem p254 : CoverBook.AtBlocks record.model prior254 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T232To254.t254.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T232To254.t254 (by exact fun _ h => h))
def prior255 : List Block := [⟨13666,1,188403⟩,⟨18453,1,1599⟩,⟨32768,2,163840⟩]
private def next255 : List Block := [⟨648,1,22988⟩]
theorem p255 : CoverBook.AtBlocks record.model prior255 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next255) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨648,1,22988⟩::prior255) (dest:=prior54) (by decide +kernel) p54),(by simp)⟩)
def prior256 : List Block := [⟨258,2,110787⟩,⟨18453,1,1599⟩]
private def next256 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨8872,1,219644⟩,⟨8928,1,223728⟩,⟨13352,1,220988⟩,⟨13408,1,225072⟩]
theorem p256 : CoverBook.AtBlocks record.model prior256 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next256) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior256) (dest:=prior140) (by decide +kernel) p140),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior256) (dest:=prior143) (by decide +kernel) p143),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8872,1,219644⟩::prior256) (dest:=prior145) (by decide +kernel) p145),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8928,1,223728⟩::prior256) (dest:=prior146) (by decide +kernel) p146),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13352,1,220988⟩::prior256) (dest:=prior147) (by decide +kernel) p147),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13408,1,225072⟩::prior256) (dest:=prior148) (by decide +kernel) p148),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior257 : List Block := [⟨258,2,110787⟩,⟨26653,1,218675⟩]
private def next257 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨33952,1,166768⟩,⟨37408,1,167344⟩]
theorem p257 : CoverBook.AtBlocks record.model prior257 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next257) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior257) (dest:=prior141) (by decide +kernel) p141),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior257) (dest:=prior144) (by decide +kernel) p144),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33952,1,166768⟩::prior257) (dest:=prior149) (by decide +kernel) p149),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action1.act (prior:=⟨37408,1,167344⟩::prior257) (dest:=prior149) (by decide +kernel) p149),(by simp)⟩)⟩)⟩)⟩)
def prior258 : List Block := [⟨258,2,110787⟩,⟨26709,1,222783⟩]
private def next258 : List Block := [⟨1160,1,23372⟩,⟨4616,1,23948⟩,⟨33416,1,186828⟩,⟨37896,1,188172⟩]
theorem p258 : CoverBook.AtBlocks record.model prior258 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next258) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,23372⟩::prior258) (dest:=prior142) (by decide +kernel) p142),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action1.act (prior:=⟨4616,1,23948⟩::prior258) (dest:=prior142) (by decide +kernel) p142),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,186828⟩::prior258) (dest:=prior150) (by decide +kernel) p150),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37896,1,188172⟩::prior258) (dest:=prior151) (by decide +kernel) p151),(by simp)⟩)⟩)⟩)⟩)
def prior259 : List Block := [⟨288,2,98544⟩,⟨18453,1,1599⟩]
private def next259 : List Block := [⟨642,1,14787⟩,⟨5122,1,16131⟩,⟨41610,1,125391⟩,⟨41666,1,121283⟩,⟨46090,1,126735⟩,⟨46146,1,122627⟩]
theorem p259 : CoverBook.AtBlocks record.model prior259 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next259) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior259) (dest:=prior152) (by decide +kernel) p152),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,16131⟩::prior259) (dest:=prior153) (by decide +kernel) p153),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41610,1,125391⟩::prior259) (dest:=prior154) (by decide +kernel) p154),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41666,1,121283⟩::prior259) (dest:=prior155) (by decide +kernel) p155),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨46090,1,126735⟩::prior259) (dest:=prior156) (by decide +kernel) p156),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨46146,1,122627⟩::prior259) (dest:=prior157) (by decide +kernel) p157),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots.p259
