import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut5
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN1097Gd55ede9753e2Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1637G5c2d91d0b904Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1661G3da5daaceb3eCut
import PolygonDissection.ExteriorHeavyParts.BPivotN865G81e83b40c4e6Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN941G40f7fa927845Cut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2322 : List Block := [⟨5122,1,3843⟩,⟨16384,2,12288⟩,⟨108893,1,177907⟩]
private def next2322 : List Block := [⟨672,1,2544⟩,⟨131744,1,166384⟩]
theorem p2322 : CoverBook.AtBlocks record.model prior2322 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2322) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2322) (dest:=prior920) (by decide +kernel) p920),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction8.act) GBAction16.act) (prior:=⟨131744,1,166384⟩::prior2322) (dest:=prior1645) (by decide +kernel) p1645),(by simp)⟩)⟩)
def prior2324 : List Block := [⟨5122,1,3843⟩,⟨16648,2,12492⟩,⟨67605,1,99903⟩]
theorem p2324 : CoverBook.AtBlocks record.model prior2324 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior2325 : List Block := [⟨5122,1,3843⟩,⟨16648,2,12492⟩,⟨108629,1,177727⟩]
theorem p2325 : CoverBook.AtBlocks record.model prior2325 :=
  FamilyAction.fromSubset GBAction2.act (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior2327 : List Block := [⟨5122,1,3843⟩,⟨18453,1,13887⟩,⟨65800,2,98508⟩]
theorem p2327 : CoverBook.AtBlocks record.model prior2327 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior2328 : List Block := [⟨5122,1,3843⟩,⟨18453,1,13887⟩,⟨106824,2,176332⟩]
theorem p2328 : CoverBook.AtBlocks record.model prior2328 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior2329 : List Block := [⟨5122,1,3843⟩,⟨18453,1,13887⟩,⟨237896,2,12492⟩]
theorem p2329 : CoverBook.AtBlocks record.model prior2329 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior2330 : List Block := [⟨5122,1,3843⟩,⟨18717,1,14067⟩,⟨65536,2,98304⟩]
private def next2330 : List Block := [⟨672,1,2544⟩,⟨172768,1,113136⟩]
theorem p2330 : CoverBook.AtBlocks record.model prior2330 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2330) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2330) (dest:=prior934) (by decide +kernel) p934),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨172768,1,113136⟩::prior2330) (dest:=prior1666) (by decide +kernel) p1666),(by simp)⟩)⟩)
def prior2331 : List Block := [⟨5122,1,3843⟩,⟨18717,1,14067⟩,⟨106560,2,176128⟩]
private def next2331 : List Block := [⟨672,1,2544⟩,⟨131744,1,166384⟩]
theorem p2331 : CoverBook.AtBlocks record.model prior2331 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2331) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2331) (dest:=prior935) (by decide +kernel) p935),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131744,1,166384⟩::prior2331) (dest:=prior1667) (by decide +kernel) p1667),(by simp)⟩)⟩)
def prior2332 : List Block := [⟨5122,1,3843⟩,⟨18717,1,14067⟩,⟨237632,2,12288⟩]
private def next2332 : List Block := [⟨672,1,2544⟩]
theorem p2332 : CoverBook.AtBlocks record.model prior2332 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2332) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2332) (dest:=prior936) (by decide +kernel) p936),(by simp)⟩)
def prior2333 : List Block := [⟨5122,1,3843⟩,⟨24584,2,208908⟩,⟨67925,1,124671⟩]
private def next2333 : List Block := [⟨672,1,2544⟩,⟨164512,1,186864⟩]
theorem p2333 : CoverBook.AtBlocks record.model prior2333 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2333) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2333) (dest:=prior937) (by decide +kernel) p937),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨164512,1,186864⟩::prior2333) (dest:=prior1671) (by decide +kernel) p1671),(by simp)⟩)⟩)
def prior2334 : List Block := [⟨5122,1,3843⟩,⟨24584,2,208908⟩,⟨100661,1,120527⟩]
private def next2334 : List Block := [⟨131776,1,190912⟩]
theorem p2334 : CoverBook.AtBlocks record.model prior2334 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2334) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131776,1,190912⟩::prior2334) (dest:=prior1669) (by decide +kernel) p1669),(by simp)⟩)
def prior2336 : List Block := [⟨5122,1,3843⟩,⟨24872,2,209148⟩,⟨100373,1,120383⟩]
theorem p2336 : CoverBook.AtBlocks record.model prior2336 :=
  FamilyAction.fromSubset GBAction2.act (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior2337 : List Block := [⟨5122,1,3843⟩,⟨26653,1,210483⟩,⟨65856,2,123072⟩]
private def next2337 : List Block := [⟨672,1,2544⟩,⟨164512,1,186864⟩]
theorem p2337 : CoverBook.AtBlocks record.model prior2337 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2337) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2337) (dest:=prior940) (by decide +kernel) p940),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨164512,1,186864⟩::prior2337) (dest:=prior1675) (by decide +kernel) p1675),(by simp)⟩)⟩)
def prior2338 : List Block := [⟨5122,1,3843⟩,⟨26653,1,210483⟩,⟨98592,2,119024⟩]
private def next2338 : List Block := [⟨131776,1,190912⟩]
theorem p2338 : CoverBook.AtBlocks record.model prior2338 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2338) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131776,1,190912⟩::prior2338) (dest:=prior1677) (by decide +kernel) p1677),(by simp)⟩)
def prior2339 : List Block := [⟨5122,1,3843⟩,⟨26653,1,210483⟩,⟨229696,2,209088⟩]
private def next2339 : List Block := [⟨672,1,2544⟩]
theorem p2339 : CoverBook.AtBlocks record.model prior2339 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2339) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2339) (dest:=prior942) (by decide +kernel) p942),(by simp)⟩)
def prior2340 : List Block := [⟨5122,1,3843⟩,⟨26941,1,210627⟩,⟨98304,2,118784⟩]
private def next2340 : List Block := [⟨131776,1,190912⟩]
theorem p2340 : CoverBook.AtBlocks record.model prior2340 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2340) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131776,1,190912⟩::prior2340) (dest:=prior1679) (by decide +kernel) p1679),(by simp)⟩)
def prior2341 : List Block := [⟨5122,1,3843⟩,⟨65536,2,98304⟩,⟨158045,1,120563⟩]
private def next2341 : List Block := [⟨672,1,2544⟩,⟨33440,1,23024⟩]
theorem p2341 : CoverBook.AtBlocks record.model prior2341 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2341) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2341) (dest:=prior944) (by decide +kernel) p944),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction8.act) GBAction16.act) (prior:=⟨33440,1,23024⟩::prior2341) (dest:=prior1653) (by decide +kernel) p1653),(by simp)⟩)⟩)
def prior2342 : List Block := [⟨5122,1,3843⟩,⟨65536,2,98304⟩,⟨190781,1,124611⟩]
private def next2342 : List Block := [⟨704,1,27072⟩]
theorem p2342 : CoverBook.AtBlocks record.model prior2342 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2342) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior2342) (dest:=prior1119) (by decide +kernel) p1119),(by simp)⟩)
def prior2343 : List Block := [⟨5122,1,3843⟩,⟨65536,2,98304⟩,⟨190813,1,100083⟩]
private def next2343 : List Block := [⟨672,1,2544⟩]
theorem p2343 : CoverBook.AtBlocks record.model prior2343 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2343) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2343) (dest:=prior947) (by decide +kernel) p947),(by simp)⟩)
def prior2344 : List Block := [⟨5122,1,3843⟩,⟨65800,2,98508⟩,⟨157781,1,120383⟩]
theorem p2344 : CoverBook.AtBlocks record.model prior2344 :=
  FamilyAction.fromSubset GBAction1.act (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior2345 : List Block := [⟨5122,1,3843⟩,⟨65800,2,98508⟩,⟨190517,1,124431⟩]
private def next2345 : List Block := [⟨704,1,27072⟩]
theorem p2345 : CoverBook.AtBlocks record.model prior2345 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2345) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior2345) (dest:=prior1120) (by decide +kernel) p1120),(by simp)⟩)
def prior2346 : List Block := [⟨5122,1,3843⟩,⟨65800,2,98508⟩,⟨190549,1,99903⟩]
private def next2346 : List Block := [⟨672,1,2544⟩]
theorem p2346 : CoverBook.AtBlocks record.model prior2346 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2346) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2346) (dest:=prior949) (by decide +kernel) p949),(by simp)⟩)
def prior2347 : List Block := [⟨5122,1,3843⟩,⟨65856,2,123072⟩,⟨190493,1,124467⟩]
private def next2347 : List Block := [⟨672,1,2544⟩]
theorem p2347 : CoverBook.AtBlocks record.model prior2347 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2347) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2347) (dest:=prior951) (by decide +kernel) p951),(by simp)⟩)
def prior2348 : List Block := [⟨5122,1,3843⟩,⟨67605,1,99903⟩,⟨155976,2,118988⟩]
theorem p2348 : CoverBook.AtBlocks record.model prior2348 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2348
