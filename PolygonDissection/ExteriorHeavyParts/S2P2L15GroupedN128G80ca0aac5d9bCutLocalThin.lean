import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L15Data
import PolygonDissection.ExteriorHeavyParts.S2P2L15GroupedN0G02631793446bCutLocal
import PolygonDissection.ExteriorHeavyParts.S2P2L15ZEGT118To159
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L15G1x2
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior128 : List Block := [⟨968,1,125196⟩,⟨2069,1,1599⟩,⟨8194,2,208899⟩]
theorem p128 : CoverBook.AtBlocks record.model prior128 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t128 (fun _ h => h)
def prior129 : List Block := [⟨968,1,125196⟩,⟨2069,1,1599⟩,⟨24608,2,217136⟩]
theorem p129 : CoverBook.AtBlocks record.model prior129 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t129 (fun _ h => h)
def prior130 : List Block := [⟨968,1,125196⟩,⟨2069,1,1599⟩,⟨49152,2,184320⟩]
theorem p130 : CoverBook.AtBlocks record.model prior130 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t130 (fun _ h => h)
def prior131 : List Block := [⟨968,1,125196⟩,⟨2069,1,1599⟩,⟨57346,2,122883⟩]
theorem p131 : CoverBook.AtBlocks record.model prior131 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t131 (fun _ h => h)
def prior132 : List Block := [⟨968,1,125196⟩,⟨8194,2,208899⟩,⟨51221,1,185919⟩]
theorem p132 : CoverBook.AtBlocks record.model prior132 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t132 (fun _ h => h)
def prior133 : List Block := [⟨1154,1,15171⟩,⟨8200,2,196620⟩,⟨18453,1,22079⟩]
theorem p133 : CoverBook.AtBlocks record.model prior133 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t133 (fun _ h => h)
def prior134 : List Block := [⟨1154,1,15171⟩,⟨8200,2,196620⟩,⟨51541,1,210687⟩]
theorem p134 : CoverBook.AtBlocks record.model prior134 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t134 (fun _ h => h)
def prior135 : List Block := [⟨1154,1,15171⟩,⟨18453,1,22079⟩,⟨32768,2,163840⟩]
theorem p135 : CoverBook.AtBlocks record.model prior135 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t135 (fun _ h => h)
def prior136 : List Block := [⟨1154,1,15171⟩,⟨26973,1,177907⟩,⟨32768,2,163840⟩]
theorem p136 : CoverBook.AtBlocks record.model prior136 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t136 (fun _ h => h)
def prior137 : List Block := [⟨1160,1,2892⟩,⟨2327,1,112380⟩,⟨8256,2,221184⟩]
private def next137 : List Block := [⟨4640,1,3504⟩,⟨53792,1,187824⟩]
theorem p137 : CoverBook.AtBlocks record.model prior137 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next137) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4640,1,3504⟩::prior137) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨53792,1,187824⟩::prior137) (dest:=prior11) (by decide +kernel) p11),(by simp)⟩)⟩)
def prior138 : List Block := [⟨1160,1,2892⟩,⟨2327,1,112380⟩,⟨24608,2,217136⟩]
private def next138 : List Block := [⟨37440,1,191872⟩]
theorem p138 : CoverBook.AtBlocks record.model prior138 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next138) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨37440,1,191872⟩::prior138) (dest:=prior13) (by decide +kernel) p13),(by simp)⟩)
def prior139 : List Block := [⟨1160,1,2892⟩,⟨2327,1,112380⟩,⟨49152,2,184320⟩]
private def next139 : List Block := [⟨4640,1,3504⟩,⟨12896,1,224688⟩]
theorem p139 : CoverBook.AtBlocks record.model prior139 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next139) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4640,1,3504⟩::prior139) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨12896,1,224688⟩::prior139) (dest:=prior12) (by decide +kernel) p12),(by simp)⟩)⟩)
def prior140 : List Block := [⟨1160,1,2892⟩,⟨2327,1,112380⟩,⟨57408,2,110592⟩]
private def next140 : List Block := [⟨4640,1,3504⟩]
theorem p140 : CoverBook.AtBlocks record.model prior140 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next140) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4640,1,3504⟩::prior140) (dest:=prior10) (by decide +kernel) p10),(by simp)⟩)
def prior141 : List Block := [⟨1160,1,2892⟩,⟨2389,1,124671⟩,⟨57346,2,122883⟩]
private def next141 : List Block := [⟨4640,1,3504⟩]
theorem p141 : CoverBook.AtBlocks record.model prior141 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next141) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4640,1,3504⟩::prior141) (dest:=prior14) (by decide +kernel) p14),(by simp)⟩)
def prior142 : List Block := [⟨1160,1,2892⟩,⟨8194,2,208899⟩,⟨51541,1,210687⟩]
private def next142 : List Block := [⟨4640,1,3504⟩]
theorem p142 : CoverBook.AtBlocks record.model prior142 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next142) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4640,1,3504⟩::prior142) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)
def prior143 : List Block := [⟨1160,1,2892⟩,⟨8224,2,196656⟩,⟨51479,1,222972⟩]
private def next143 : List Block := [⟨4672,1,28032⟩]
theorem p143 : CoverBook.AtBlocks record.model prior143 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next143) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4672,1,28032⟩::prior143) (dest:=prior19) (by decide +kernel) p19),(by simp)⟩)
def prior144 : List Block := [⟨1160,1,2892⟩,⟨8256,2,221184⟩,⟨51479,1,222972⟩]
private def next144 : List Block := [⟨4640,1,3504⟩]
theorem p144 : CoverBook.AtBlocks record.model prior144 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next144) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4640,1,3504⟩::prior144) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)
def prior145 : List Block := [⟨1160,1,2892⟩,⟨10583,1,186108⟩,⟨49152,2,184320⟩]
private def next145 : List Block := [⟨4640,1,3504⟩]
theorem p145 : CoverBook.AtBlocks record.model prior145 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next145) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4640,1,3504⟩::prior145) (dest:=prior18) (by decide +kernel) p18),(by simp)⟩)
def prior146 : List Block := [⟨1160,1,2892⟩,⟨26967,1,165628⟩,⟨32768,2,163840⟩]
theorem p146 : CoverBook.AtBlocks record.model prior146 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t146 (fun _ h => h)
def prior147 : List Block := [⟨1216,1,27456⟩,⟨2333,1,100083⟩,⟨57346,2,122883⟩]
theorem p147 : CoverBook.AtBlocks record.model prior147 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t147 (fun _ h => h)
def prior148 : List Block := [⟨1216,1,27456⟩,⟨18453,1,22079⟩,⟨32768,2,163840⟩]
theorem p148 : CoverBook.AtBlocks record.model prior148 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t148 (fun _ h => h)
def prior149 : List Block := [⟨1474,1,121731⟩,⟨16384,2,20480⟩,⟨34837,1,165439⟩]
theorem p149 : CoverBook.AtBlocks record.model prior149 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t149 (fun _ h => h)
def prior150 : List Block := [⟨1832,1,98940⟩,⟨16384,2,20480⟩,⟨34837,1,165439⟩]
theorem p150 : CoverBook.AtBlocks record.model prior150 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t150 (fun _ h => h)
def prior151 : List Block := [⟨2069,1,1599⟩,⟨5122,1,16131⟩,⟨57672,2,12492⟩]
theorem p151 : CoverBook.AtBlocks record.model prior151 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t151 (fun _ h => h)
def prior152 : List Block := [⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨8514,2,184515⟩]
theorem p152 : CoverBook.AtBlocks record.model prior152 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t152 (fun _ h => h)
def prior153 : List Block := [⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨24898,2,164035⟩]
theorem p153 : CoverBook.AtBlocks record.model prior153 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t153 (fun _ h => h)
def prior154 : List Block := [⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨24928,2,176368⟩]
theorem p154 : CoverBook.AtBlocks record.model prior154 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t154 (fun _ h => h)
def prior155 : List Block := [⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨41282,2,20675⟩]
theorem p155 : CoverBook.AtBlocks record.model prior155 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t155 (fun _ h => h)
def prior156 : List Block := [⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨49410,2,221379⟩]
theorem p156 : CoverBook.AtBlocks record.model prior156 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t156 (fun _ h => h)
def prior157 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨17320,1,121148⟩]
theorem p157 : CoverBook.AtBlocks record.model prior157 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t157 (fun _ h => h)
def prior158 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨33472,1,190912⟩]
private def next158 : List Block := [⟨16648,2,118988⟩,⟨16672,2,119024⟩,⟨21800,1,122876⟩]
theorem p158 : CoverBook.AtBlocks record.model prior158 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 8)) (next:=next158) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨16648,2,118988⟩::prior158) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨16672,2,119024⟩::prior158) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨21800,1,122876⟩::prior158) (dest:=prior23) (by decide +kernel) p23),(by simp)⟩)⟩)⟩)
def prior159 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨49800,1,186828⟩]
theorem p159 : CoverBook.AtBlocks record.model prior159 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT118To159.t159 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.Grouped.p159
