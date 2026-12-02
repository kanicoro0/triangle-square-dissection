import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.GS2P1L2Action2
import PolygonDissection.ExteriorHeavyParts.S2P1L2Data
import PolygonDissection.ExteriorHeavyParts.S2P1L2PivotN15Gfe4eec3f0660
import PolygonDissection.ExteriorHeavyParts.S2P1L2T140To161
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior147 : List Block := [⟨258,2,110787⟩,⟨13352,1,220988⟩,⟨18453,1,1599⟩]
private def next147 : List Block := [⟨33472,1,190912⟩]
theorem p147 : CoverBook.AtBlocks record.model prior147 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next147) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33472,1,190912⟩::prior147) (dest:=prior26) (by decide +kernel) p26),(by simp)⟩)
def prior148 : List Block := [⟨258,2,110787⟩,⟨13408,1,225072⟩,⟨18453,1,1599⟩]
private def next148 : List Block := [⟨33416,1,186828⟩]
theorem p148 : CoverBook.AtBlocks record.model prior148 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next148) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,186828⟩::prior148) (dest:=prior27) (by decide +kernel) p27),(by simp)⟩)
def prior149 : List Block := [⟨258,2,110787⟩,⟨26653,1,218675⟩,⟨33952,1,166768⟩]
theorem p149 : CoverBook.AtBlocks record.model prior149 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t149.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t149 (by exact fun _ h => h))
def prior150 : List Block := [⟨258,2,110787⟩,⟨26709,1,222783⟩,⟨33416,1,186828⟩]
private def next150 : List Block := [⟨5152,1,3888⟩]
theorem p150 : CoverBook.AtBlocks record.model prior150 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next150) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior150) (dest:=prior23) (by decide +kernel) p23),(by simp)⟩)
def prior151 : List Block := [⟨258,2,110787⟩,⟨26709,1,222783⟩,⟨37896,1,188172⟩]
private def next151 : List Block := [⟨672,1,2544⟩]
theorem p151 : CoverBook.AtBlocks record.model prior151 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next151) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior151) (dest:=prior15) (by decide +kernel) p15),(by simp)⟩)
def prior152 : List Block := [⟨288,2,98544⟩,⟨642,1,14787⟩,⟨18453,1,1599⟩]
theorem p152 : CoverBook.AtBlocks record.model prior152 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t152.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t152 (by exact fun _ h => h))
def prior153 : List Block := [⟨288,2,98544⟩,⟨5122,1,16131⟩,⟨18453,1,1599⟩]
private def next153 : List Block := [⟨41672,1,113100⟩]
theorem p153 : CoverBook.AtBlocks record.model prior153 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next153) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41672,1,113100⟩::prior153) (dest:=prior30) (by decide +kernel) p30),(by simp)⟩)
def prior154 : List Block := [⟨288,2,98544⟩,⟨18453,1,1599⟩,⟨41610,1,125391⟩]
theorem p154 : CoverBook.AtBlocks record.model prior154 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t154.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t154 (by exact fun _ h => h))
def prior155 : List Block := [⟨288,2,98544⟩,⟨18453,1,1599⟩,⟨41666,1,121283⟩]
theorem p155 : CoverBook.AtBlocks record.model prior155 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t155.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t155 (by exact fun _ h => h))
def prior156 : List Block := [⟨288,2,98544⟩,⟨18453,1,1599⟩,⟨46090,1,126735⟩]
theorem p156 : CoverBook.AtBlocks record.model prior156 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t156.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t156 (by exact fun _ h => h))
def prior157 : List Block := [⟨288,2,98544⟩,⟨18453,1,1599⟩,⟨46146,1,122627⟩]
private def next157 : List Block := [⟨648,1,22988⟩]
theorem p157 : CoverBook.AtBlocks record.model prior157 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next157) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨648,1,22988⟩::prior157) (dest:=prior28) (by decide +kernel) p28),(by simp)⟩)
def prior158 : List Block := [⟨320,2,123072⟩,⟨672,1,2544⟩,⟨18453,1,1599⟩]
theorem p158 : CoverBook.AtBlocks record.model prior158 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t158.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t158 (by exact fun _ h => h))
def prior159 : List Block := [⟨320,2,123072⟩,⟨1154,1,15171⟩,⟨26653,1,218675⟩]
theorem p159 : CoverBook.AtBlocks record.model prior159 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t159.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t159 (by exact fun _ h => h))
def prior160 : List Block := [⟨320,2,123072⟩,⟨5152,1,3888⟩,⟨18453,1,1599⟩]
theorem p160 : CoverBook.AtBlocks record.model prior160 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t160.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t160 (by exact fun _ h => h))
def prior161 : List Block := [⟨320,2,123072⟩,⟨8866,1,211443⟩,⟨18453,1,1599⟩]
theorem p161 : CoverBook.AtBlocks record.model prior161 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T140To161.t161.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T140To161.t161 (by exact fun _ h => h))
def prior162 : List Block := [⟨320,2,123072⟩,⟨13346,1,212787⟩,⟨18453,1,1599⟩]
private def next162 : List Block := [⟨33416,1,186828⟩]
theorem p162 : CoverBook.AtBlocks record.model prior162 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next162) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,186828⟩::prior162) (dest:=prior42) (by decide +kernel) p42),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots.p162
