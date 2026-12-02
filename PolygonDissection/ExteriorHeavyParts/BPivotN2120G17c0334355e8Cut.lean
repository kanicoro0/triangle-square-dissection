import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut1
import PolygonDissection.ExteriorHeavyParts.BPivotCut2
import PolygonDissection.ExteriorHeavyParts.BPivotN1357Gfa1c502f538aCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1409G7b84284423c9Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1466Gc9d4768666e1Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN511G34d16ecf6239Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN649Gb9a653d04a8bCut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2120 : List Block := [⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨230338,1,211203⟩]
private def next2120 : List Block := [⟨5128,1,3852⟩,⟨8200,2,196620⟩,⟨13352,1,200508⟩]
theorem p2120 : CoverBook.AtBlocks record.model prior2120 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2120) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2120) (dest:=prior1357) (by decide +kernel) p1357),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨8200,2,196620⟩::prior2120) (dest:=prior1452) (by decide +kernel) p1452),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨13352,1,200508⟩::prior2120) (dest:=prior1479) (by decide +kernel) p1479),(by simp)⟩)⟩)⟩)
def prior2121 : List Block := [⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨238274,1,14787⟩]
private def next2121 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2121 : CoverBook.AtBlocks record.model prior2121 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2121) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2121) (dest:=prior559) (by decide +kernel) p559),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2121) (dest:=prior1358) (by decide +kernel) p1358),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2121) (dest:=prior1432) (by decide +kernel) p1432),(by simp)⟩)⟩)⟩)
def prior2122 : List Block := [⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨238538,1,14607⟩]
private def next2122 : List Block := [⟨5152,1,3888⟩]
theorem p2122 : CoverBook.AtBlocks record.model prior2122 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2122) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2122) (dest:=prior1359) (by decide +kernel) p1359),(by simp)⟩)
def prior2123 : List Block := [⟨2069,1,1599⟩,⟨16642,2,12483⟩,⟨66184,1,100812⟩]
theorem p2123 : CoverBook.AtBlocks record.model prior2123 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut2.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t0 (by exact fun _ h => h))
def prior2124 : List Block := [⟨2069,1,1599⟩,⟨16642,2,12483⟩,⟨107208,1,178636⟩]
theorem p2124 : CoverBook.AtBlocks record.model prior2124 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut2.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t2 (by exact fun _ h => h))
def prior2125 : List Block := [⟨2069,1,1599⟩,⟨16642,2,12483⟩,⟨230080,1,211392⟩]
private def next2125 : List Block := [⟨5128,1,3852⟩,⟨8200,2,196620⟩,⟨13352,1,200508⟩]
theorem p2125 : CoverBook.AtBlocks record.model prior2125 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2125) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2125) (dest:=prior1362) (by decide +kernel) p1362),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨8200,2,196620⟩::prior2125) (dest:=prior1453) (by decide +kernel) p1453),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨13352,1,200508⟩::prior2125) (dest:=prior1480) (by decide +kernel) p1480),(by simp)⟩)⟩)⟩)
def prior2126 : List Block := [⟨2069,1,1599⟩,⟨16642,2,12483⟩,⟨238280,1,14796⟩]
private def next2126 : List Block := [⟨5152,1,3888⟩]
theorem p2126 : CoverBook.AtBlocks record.model prior2126 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2126) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2126) (dest:=prior1363) (by decide +kernel) p1363),(by simp)⟩)
def prior2127 : List Block := [⟨2069,1,1599⟩,⟨17026,1,14787⟩,⟨65536,2,98304⟩]
theorem p2127 : CoverBook.AtBlocks record.model prior2127 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t2 (by exact fun _ h => h))
def prior2128 : List Block := [⟨2069,1,1599⟩,⟨17026,1,14787⟩,⟨65800,2,98508⟩]
theorem p2128 : CoverBook.AtBlocks record.model prior2128 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t2 (by exact fun _ h => h))
def prior2129 : List Block := [⟨2069,1,1599⟩,⟨17026,1,14787⟩,⟨106560,2,176128⟩]
theorem p2129 : CoverBook.AtBlocks record.model prior2129 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t2 (by exact fun _ h => h))
def prior2130 : List Block := [⟨2069,1,1599⟩,⟨17026,1,14787⟩,⟨106824,2,176332⟩]
theorem p2130 : CoverBook.AtBlocks record.model prior2130 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t2 (by exact fun _ h => h))
def prior2131 : List Block := [⟨2069,1,1599⟩,⟨17026,1,14787⟩,⟨229696,2,209088⟩]
theorem p2131 : CoverBook.AtBlocks record.model prior2131 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t2 (by exact fun _ h => h))
def prior2132 : List Block := [⟨2069,1,1599⟩,⟨17026,1,14787⟩,⟨237632,2,12288⟩]
theorem p2132 : CoverBook.AtBlocks record.model prior2132 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t2 (by exact fun _ h => h))
def prior2133 : List Block := [⟨2069,1,1599⟩,⟨17026,1,14787⟩,⟨237896,2,12492⟩]
theorem p2133 : CoverBook.AtBlocks record.model prior2133 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t2 (by exact fun _ h => h))
def prior2134 : List Block := [⟨2069,1,1599⟩,⟨17290,1,14607⟩,⟨65536,2,98304⟩]
private def next2134 : List Block := [⟨5152,1,3888⟩,⟨177248,1,114480⟩]
theorem p2134 : CoverBook.AtBlocks record.model prior2134 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2134) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2134) (dest:=prior1371) (by decide +kernel) p1371),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨177248,1,114480⟩::prior2134) (dest:=prior1507) (by decide +kernel) p1507),(by simp)⟩)⟩)
def prior2135 : List Block := [⟨2069,1,1599⟩,⟨17290,1,14607⟩,⟨106560,2,176128⟩]
private def next2135 : List Block := [⟨5152,1,3888⟩,⟨136224,1,167728⟩]
theorem p2135 : CoverBook.AtBlocks record.model prior2135 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2135) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2135) (dest:=prior1372) (by decide +kernel) p1372),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136224,1,167728⟩::prior2135) (dest:=prior1508) (by decide +kernel) p1508),(by simp)⟩)⟩)
def prior2136 : List Block := [⟨2069,1,1599⟩,⟨17290,1,14607⟩,⟨237632,2,12288⟩]
private def next2136 : List Block := [⟨5152,1,3888⟩]
theorem p2136 : CoverBook.AtBlocks record.model prior2136 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2136) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2136) (dest:=prior1373) (by decide +kernel) p1373),(by simp)⟩)
def prior2137 : List Block := [⟨2069,1,1599⟩,⟨21506,1,16131⟩,⟨106824,2,176332⟩]
private def next2137 : List Block := [⟨672,1,2544⟩,⟨131744,1,166384⟩]
theorem p2137 : CoverBook.AtBlocks record.model prior2137 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2137) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2137) (dest:=prior789) (by decide +kernel) p789),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction8.act) GBAction16.act) (prior:=⟨131744,1,166384⟩::prior2137) (dest:=prior1513) (by decide +kernel) p1513),(by simp)⟩)⟩)
def prior2138 : List Block := [⟨2069,1,1599⟩,⟨21506,1,16131⟩,⟨237896,2,12492⟩]
private def next2138 : List Block := [⟨672,1,2544⟩]
theorem p2138 : CoverBook.AtBlocks record.model prior2138 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2138) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2138) (dest:=prior792) (by decide +kernel) p792),(by simp)⟩)
def prior2139 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨66240,1,125376⟩]
private def next2139 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩,⟨164104,2,184524⟩,⟨168968,1,188172⟩,⟨169256,1,188412⟩]
theorem p2139 : CoverBook.AtBlocks record.model prior2139 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2139) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2139) (dest:=prior570) (by decide +kernel) p570),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2139) (dest:=prior1374) (by decide +kernel) p1374),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2139) (dest:=prior1436) (by decide +kernel) p1436),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨164104,2,184524⟩::prior2139) (dest:=prior1519) (by decide +kernel) p1519),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168968,1,188172⟩::prior2139) (dest:=prior1520) (by decide +kernel) p1520),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨169256,1,188412⟩::prior2139) (dest:=prior1521) (by decide +kernel) p1521),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior2140 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨66504,1,125196⟩]
private def next2140 : List Block := [⟨5152,1,3888⟩,⟨168992,1,188208⟩]
theorem p2140 : CoverBook.AtBlocks record.model prior2140 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2140) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2140) (dest:=prior1375) (by decide +kernel) p1375),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168992,1,188208⟩::prior2140) (dest:=prior1523) (by decide +kernel) p1523),(by simp)⟩)⟩)
def prior2141 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨98952,1,121292⟩]
theorem p2141 : CoverBook.AtBlocks record.model prior2141 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut2.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t1 (by exact fun _ h => h))
def prior2142 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨99240,1,121148⟩]
private def next2142 : List Block := [⟨136256,1,192256⟩]
theorem p2142 : CoverBook.AtBlocks record.model prior2142 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2142) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136256,1,192256⟩::prior2142) (dest:=prior1524) (by decide +kernel) p1524),(by simp)⟩)
def prior2143 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨230080,1,211392⟩]
private def next2143 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2143 : CoverBook.AtBlocks record.model prior2143 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2143) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2143) (dest:=prior572) (by decide +kernel) p572),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2143) (dest:=prior1377) (by decide +kernel) p1377),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2143) (dest:=prior1437) (by decide +kernel) p1437),(by simp)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2143
