import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut2
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.BPivotN1097Gd55ede9753e2Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1357Gfa1c502f538aCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1409G7b84284423c9Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1466Gc9d4768666e1Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1526Ge3d4957b602dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN576Gad9ee3f393adCut
import PolygonDissection.ExteriorHeavyParts.BPivotN649Gb9a653d04a8bCut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2168 : List Block := [⟨2069,1,1599⟩,⟨66178,1,100803⟩,⟨188744,2,98508⟩]
theorem p2168 : CoverBook.AtBlocks record.model prior2168 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut2.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t0 (by exact fun _ h => h))
def prior2169 : List Block := [⟨2069,1,1599⟩,⟨66240,1,125376⟩,⟨147456,2,176128⟩]
private def next2169 : List Block := [⟨258,2,195⟩,⟨5122,1,3843⟩,⟨5386,1,4047⟩,⟨5410,1,4083⟩,⟨40962,2,217091⟩,⟨41226,2,217295⟩,⟨41250,2,217331⟩,⟨46090,1,220943⟩,⟨46114,1,220979⟩,⟨46378,1,221183⟩]
theorem p2169 : CoverBook.AtBlocks record.model prior2169 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next2169) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,195⟩::prior2169) (dest:=prior586) (by decide +kernel) p586),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,3843⟩::prior2169) (dest:=prior1398) (by decide +kernel) p1398),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5386,1,4047⟩::prior2169) (dest:=prior1442) (by decide +kernel) p1442),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5410,1,4083⟩::prior2169) (dest:=prior1442) (by decide +kernel) p1442),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨40962,2,217091⟩::prior2169) (dest:=prior1518) (by decide +kernel) p1518),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨41226,2,217295⟩::prior2169) (dest:=prior1526) (by decide +kernel) p1526),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction16.act) (prior:=⟨41250,2,217331⟩::prior2169) (dest:=prior1526) (by decide +kernel) p1526),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨46090,1,220943⟩::prior2169) (dest:=prior1534) (by decide +kernel) p1534),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction16.act) (prior:=⟨46114,1,220979⟩::prior2169) (dest:=prior1534) (by decide +kernel) p1534),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨46378,1,221183⟩::prior2169) (dest:=prior1537) (by decide +kernel) p1537),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior2170 : List Block := [⟨2069,1,1599⟩,⟨66240,1,125376⟩,⟨147714,2,176323⟩]
private def next2170 : List Block := [⟨5128,1,3852⟩,⟨40968,2,217100⟩,⟨46120,1,220988⟩]
theorem p2170 : CoverBook.AtBlocks record.model prior2170 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2170) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2170) (dest:=prior1399) (by decide +kernel) p1399),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction16.act) GBAction8.act) (prior:=⟨40968,2,217100⟩::prior2170) (dest:=prior1519) (by decide +kernel) p1519),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction8.act) (prior:=⟨46120,1,220988⟩::prior2170) (dest:=prior1535) (by decide +kernel) p1535),(by simp)⟩)⟩)⟩)
def prior2171 : List Block := [⟨2069,1,1599⟩,⟨66240,1,125376⟩,⟨188418,2,122883⟩]
private def next2171 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2171 : CoverBook.AtBlocks record.model prior2171 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2171) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2171) (dest:=prior588) (by decide +kernel) p588),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2171) (dest:=prior1400) (by decide +kernel) p1400),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2171) (dest:=prior1443) (by decide +kernel) p1443),(by simp)⟩)⟩)⟩)
def prior2172 : List Block := [⟨2069,1,1599⟩,⟨66442,1,100623⟩,⟨155712,2,118784⟩]
private def next2172 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p2172 : CoverBook.AtBlocks record.model prior2172 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2172) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2172) (dest:=prior1402) (by decide +kernel) p1402),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction8.act) (prior:=⟨37920,1,24368⟩::prior2172) (dest:=prior1514) (by decide +kernel) p1514),(by simp)⟩)⟩)
def prior2173 : List Block := [⟨2069,1,1599⟩,⟨66442,1,100623⟩,⟨188448,2,122928⟩]
private def next2173 : List Block := [⟨5184,1,28416⟩]
theorem p2173 : CoverBook.AtBlocks record.model prior2173 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2173) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior2173) (dest:=prior1422) (by decide +kernel) p1422),(by simp)⟩)
def prior2174 : List Block := [⟨2069,1,1599⟩,⟨66442,1,100623⟩,⟨188480,2,98304⟩]
private def next2174 : List Block := [⟨5152,1,3888⟩]
theorem p2174 : CoverBook.AtBlocks record.model prior2174 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2174) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2174) (dest:=prior1403) (by decide +kernel) p1403),(by simp)⟩)
def prior2175 : List Block := [⟨2069,1,1599⟩,⟨66498,1,125187⟩,⟨147456,2,176128⟩]
private def next2175 : List Block := [⟨5128,1,3852⟩,⟨40968,2,217100⟩,⟨46120,1,220988⟩]
theorem p2175 : CoverBook.AtBlocks record.model prior2175 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2175) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2175) (dest:=prior1404) (by decide +kernel) p1404),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction16.act) GBAction8.act) (prior:=⟨40968,2,217100⟩::prior2175) (dest:=prior1522) (by decide +kernel) p1522),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction8.act) (prior:=⟨46120,1,220988⟩::prior2175) (dest:=prior1536) (by decide +kernel) p1536),(by simp)⟩)⟩)⟩)
def prior2176 : List Block := [⟨2069,1,1599⟩,⟨66498,1,125187⟩,⟨188424,2,122892⟩]
private def next2176 : List Block := [⟨5152,1,3888⟩]
theorem p2176 : CoverBook.AtBlocks record.model prior2176 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2176) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2176) (dest:=prior1405) (by decide +kernel) p1405),(by simp)⟩)
def prior2177 : List Block := [⟨2069,1,1599⟩,⟨70658,1,102147⟩,⟨155976,2,118988⟩]
private def next2177 : List Block := [⟨672,1,2544⟩,⟨33440,1,23024⟩]
theorem p2177 : CoverBook.AtBlocks record.model prior2177 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2177) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2177) (dest:=prior827) (by decide +kernel) p827),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction16.act) (prior:=⟨33440,1,23024⟩::prior2177) (dest:=prior1505) (by decide +kernel) p1505),(by simp)⟩)⟩)
def prior2178 : List Block := [⟨2069,1,1599⟩,⟨70658,1,102147⟩,⟨188712,2,123132⟩]
private def next2178 : List Block := [⟨704,1,27072⟩]
theorem p2178 : CoverBook.AtBlocks record.model prior2178 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2178) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior2178) (dest:=prior1099) (by decide +kernel) p1099),(by simp)⟩)
def prior2179 : List Block := [⟨2069,1,1599⟩,⟨70658,1,102147⟩,⟨188744,2,98508⟩]
private def next2179 : List Block := [⟨672,1,2544⟩]
theorem p2179 : CoverBook.AtBlocks record.model prior2179 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2179) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2179) (dest:=prior830) (by decide +kernel) p830),(by simp)⟩)
def prior2180 : List Block := [⟨2069,1,1599⟩,⟨81920,2,110592⟩,⟨164482,1,186819⟩]
theorem p2180 : CoverBook.AtBlocks record.model prior2180 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut2.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t1 (by exact fun _ h => h))
def prior2181 : List Block := [⟨2069,1,1599⟩,⟨81920,2,110592⟩,⟨164746,1,186639⟩]
private def next2181 : List Block := [⟨5152,1,3888⟩,⟨13408,1,225072⟩]
theorem p2181 : CoverBook.AtBlocks record.model prior2181 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2181) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2181) (dest:=prior1407) (by decide +kernel) p1407),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨13408,1,225072⟩::prior2181) (dest:=prior1483) (by decide +kernel) p1483),(by simp)⟩)⟩)
def prior2182 : List Block := [⟨2069,1,1599⟩,⟨81920,2,110592⟩,⟨172738,1,113091⟩]
theorem p2182 : CoverBook.AtBlocks record.model prior2182 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut2.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t2 (by exact fun _ h => h))
def prior2183 : List Block := [⟨2069,1,1599⟩,⟨81920,2,110592⟩,⟨173002,1,112911⟩]
private def next2183 : List Block := [⟨5152,1,3888⟩]
theorem p2183 : CoverBook.AtBlocks record.model prior2183 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2183) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2183) (dest:=prior1409) (by decide +kernel) p1409),(by simp)⟩)
def prior2184 : List Block := [⟨2069,1,1599⟩,⟨82178,2,110787⟩,⟨164488,1,186828⟩]
theorem p2184 : CoverBook.AtBlocks record.model prior2184 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut2.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t1 (by exact fun _ h => h))
def prior2185 : List Block := [⟨2069,1,1599⟩,⟨82178,2,110787⟩,⟨172744,1,113100⟩]
theorem p2185 : CoverBook.AtBlocks record.model prior2185 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut2.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t2 (by exact fun _ h => h))
def prior2186 : List Block := [⟨2069,1,1599⟩,⟨82562,1,113091⟩,⟨172096,2,110592⟩]
theorem p2186 : CoverBook.AtBlocks record.model prior2186 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut2.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t1 (by exact fun _ h => h))
def prior2187 : List Block := [⟨2069,1,1599⟩,⟨82562,1,113091⟩,⟨172360,2,110796⟩]
theorem p2187 : CoverBook.AtBlocks record.model prior2187 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut2.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t1 (by exact fun _ h => h))
def prior2188 : List Block := [⟨2069,1,1599⟩,⟨82826,1,112911⟩,⟨172096,2,110592⟩]
private def next2188 : List Block := [⟨5152,1,3888⟩]
theorem p2188 : CoverBook.AtBlocks record.model prior2188 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2188) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2188) (dest:=prior1414) (by decide +kernel) p1414),(by simp)⟩)
def prior2189 : List Block := [⟨2069,1,1599⟩,⟨87042,1,114435⟩,⟨172360,2,110796⟩]
private def next2189 : List Block := [⟨672,1,2544⟩]
theorem p2189 : CoverBook.AtBlocks record.model prior2189 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2189) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2189) (dest:=prior846) (by decide +kernel) p846),(by simp)⟩)
def prior2190 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩]
theorem p2190 : CoverBook.AtBlocks record.model prior2190 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior2191 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨8256,2,221184⟩]
theorem p2191 : CoverBook.AtBlocks record.model prior2191 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2191
