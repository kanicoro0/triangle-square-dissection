import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN1097Gd55ede9753e2Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1286Gce90766a47f6
import PolygonDissection.ExteriorHeavyParts.BPivotN1315Gb20170071d68Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1608G35b62f0de28eCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1637G5c2d91d0b904Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1661G3da5daaceb3eCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1686Ge9d416c03005
import PolygonDissection.ExteriorHeavyParts.BPivotN621G8f7193aedc4fCut
import PolygonDissection.ExteriorHeavyParts.BPivotN941G40f7fa927845Cut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2349 : List Block := [⟨5122,1,3843⟩,⟨67605,1,99903⟩,⟨188712,2,123132⟩]
theorem p2349 : CoverBook.AtBlocks record.model prior2349 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior2350 : List Block := [⟨5122,1,3843⟩,⟨67605,1,99903⟩,⟨188744,2,98508⟩]
theorem p2350 : CoverBook.AtBlocks record.model prior2350 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior2351 : List Block := [⟨5122,1,3843⟩,⟨67869,1,100083⟩,⟨155712,2,118784⟩]
private def next2351 : List Block := [⟨672,1,2544⟩,⟨33440,1,23024⟩]
theorem p2351 : CoverBook.AtBlocks record.model prior2351 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2351) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2351) (dest:=prior957) (by decide +kernel) p957),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction8.act) GBAction16.act) (prior:=⟨33440,1,23024⟩::prior2351) (dest:=prior1657) (by decide +kernel) p1657),(by simp)⟩)⟩)
def prior2352 : List Block := [⟨5122,1,3843⟩,⟨67869,1,100083⟩,⟨188448,2,122928⟩]
private def next2352 : List Block := [⟨704,1,27072⟩]
theorem p2352 : CoverBook.AtBlocks record.model prior2352 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2352) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior2352) (dest:=prior1123) (by decide +kernel) p1123),(by simp)⟩)
def prior2353 : List Block := [⟨5122,1,3843⟩,⟨67869,1,100083⟩,⟨188480,2,98304⟩]
private def next2353 : List Block := [⟨672,1,2544⟩]
theorem p2353 : CoverBook.AtBlocks record.model prior2353 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2353) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2353) (dest:=prior958) (by decide +kernel) p958),(by simp)⟩)
def prior2354 : List Block := [⟨5122,1,3843⟩,⟨67925,1,124671⟩,⟨188424,2,122892⟩]
private def next2354 : List Block := [⟨672,1,2544⟩]
theorem p2354 : CoverBook.AtBlocks record.model prior2354 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2354) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2354) (dest:=prior960) (by decide +kernel) p960),(by simp)⟩)
def prior2355 : List Block := [⟨5122,1,3843⟩,⟨81920,2,110592⟩,⟨166173,1,186099⟩]
private def next2355 : List Block := [⟨672,1,2544⟩,⟨8928,1,223728⟩]
theorem p2355 : CoverBook.AtBlocks record.model prior2355 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2355) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2355) (dest:=prior962) (by decide +kernel) p962),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨8928,1,223728⟩::prior2355) (dest:=prior1632) (by decide +kernel) p1632),(by simp)⟩)⟩)
def prior2356 : List Block := [⟨5122,1,3843⟩,⟨81920,2,110592⟩,⟨174429,1,112371⟩]
private def next2356 : List Block := [⟨672,1,2544⟩]
theorem p2356 : CoverBook.AtBlocks record.model prior2356 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2356) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2356) (dest:=prior964) (by decide +kernel) p964),(by simp)⟩)
def prior2357 : List Block := [⟨5122,1,3843⟩,⟨82184,2,110796⟩,⟨165909,1,185919⟩]
theorem p2357 : CoverBook.AtBlocks record.model prior2357 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior2358 : List Block := [⟨5122,1,3843⟩,⟨82184,2,110796⟩,⟨174165,1,112191⟩]
theorem p2358 : CoverBook.AtBlocks record.model prior2358 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior2359 : List Block := [⟨5122,1,3843⟩,⟨83989,1,112191⟩,⟨172360,2,110796⟩]
theorem p2359 : CoverBook.AtBlocks record.model prior2359 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior2360 : List Block := [⟨5122,1,3843⟩,⟨84253,1,112371⟩,⟨172096,2,110592⟩]
private def next2360 : List Block := [⟨672,1,2544⟩]
theorem p2360 : CoverBook.AtBlocks record.model prior2360 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2360) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2360) (dest:=prior969) (by decide +kernel) p969),(by simp)⟩)
def prior2362 : List Block := [⟨8194,2,196611⟩,⟨17544,1,15180⟩,⟨34837,1,22079⟩]
private def next2362 : List Block := [⟨201568,1,224624⟩]
theorem p2362 : CoverBook.AtBlocks record.model prior2362 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2362) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨201568,1,224624⟩::prior2362) (dest:=prior1693) (by decide +kernel) p1693),(by simp)⟩)
def prior2364 : List Block := [⟨8194,2,196611⟩,⟨18216,1,12924⟩,⟨34837,1,22079⟩]
private def next2364 : List Block := [⟨200896,1,222272⟩]
theorem p2364 : CoverBook.AtBlocks record.model prior2364 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2364) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨200896,1,222272⟩::prior2364) (dest:=prior1695) (by decide +kernel) p1695),(by simp)⟩)
def prior2365 : List Block := [⟨8194,2,196611⟩,⟨18453,1,13887⟩,⟨198088,1,224140⟩]
private def next2365 : List Block := [⟨37408,1,23984⟩]
theorem p2365 : CoverBook.AtBlocks record.model prior2365 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2365) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction4.act) GBAction8.act) GBAction16.act) (prior:=⟨37408,1,23984⟩::prior2365) (dest:=prior1693) (by decide +kernel) p1693),(by simp)⟩)
def prior2366 : List Block := [⟨8194,2,196611⟩,⟨18453,1,13887⟩,⟨198208,1,221824⟩]
private def next2366 : List Block := [⟨37288,1,21692⟩]
theorem p2366 : CoverBook.AtBlocks record.model prior2366 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2366) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction4.act) (prior:=⟨37288,1,21692⟩::prior2366) (dest:=prior1695) (by decide +kernel) p1695),(by simp)⟩)
def prior2367 : List Block := [⟨8194,2,196611⟩,⟨18453,1,13887⟩,⟨230080,1,211392⟩]
private def next2367 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2367 : CoverBook.AtBlocks record.model prior2367 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2367) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2367) (dest:=prior627) (by decide +kernel) p627),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2367) (dest:=prior1621) (by decide +kernel) p1621),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2367) (dest:=prior1680) (by decide +kernel) p1680),(by simp)⟩)⟩)⟩)
def prior2368 : List Block := [⟨8194,2,196611⟩,⟨18453,1,13887⟩,⟨230344,1,211212⟩]
private def next2368 : List Block := [⟨5152,1,3888⟩]
theorem p2368 : CoverBook.AtBlocks record.model prior2368 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2368) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2368) (dest:=prior1622) (by decide +kernel) p1622),(by simp)⟩)
def prior2369 : List Block := [⟨8194,2,196611⟩,⟨18453,1,13887⟩,⟨230824,1,220092⟩]
private def next2369 : List Block := [⟨4672,1,28032⟩]
theorem p2369 : CoverBook.AtBlocks record.model prior2369 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2369) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨4672,1,28032⟩::prior2369) (dest:=prior1321) (by decide +kernel) p1321),(by simp)⟩)
def prior2370 : List Block := [⟨8194,2,196611⟩,⟨18453,1,13887⟩,⟨230920,1,217740⟩]
private def next2370 : List Block := [⟨4576,1,25776⟩]
theorem p2370 : CoverBook.AtBlocks record.model prior2370 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2370) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4576,1,25776⟩::prior2370) (dest:=prior1326) (by decide +kernel) p1326),(by simp)⟩)
def prior2373 : List Block := [⟨8256,2,221184⟩,⟨82562,1,113091⟩,⟨165909,1,185919⟩]
private def next2373 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2373 : CoverBook.AtBlocks record.model prior2373 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2373) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2373) (dest:=prior628) (by decide +kernel) p628),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2373) (dest:=prior1624) (by decide +kernel) p1624),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2373) (dest:=prior1681) (by decide +kernel) p1681),(by simp)⟩)⟩)⟩)
def prior2374 : List Block := [⟨8256,2,221184⟩,⟨82562,1,113091⟩,⟨166173,1,186099⟩]
private def next2374 : List Block := [⟨5152,1,3888⟩]
theorem p2374 : CoverBook.AtBlocks record.model prior2374 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2374) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2374) (dest:=prior1625) (by decide +kernel) p1625),(by simp)⟩)
def prior2375 : List Block := [⟨8256,2,221184⟩,⟨82826,1,112911⟩,⟨165909,1,185919⟩]
private def next2375 : List Block := [⟨5152,1,3888⟩]
theorem p2375 : CoverBook.AtBlocks record.model prior2375 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2375) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2375) (dest:=prior1626) (by decide +kernel) p1626),(by simp)⟩)
def prior2376 : List Block := [⟨8256,2,221184⟩,⟨83074,1,113475⟩,⟨166173,1,186099⟩]
private def next2376 : List Block := [⟨4640,1,3504⟩]
theorem p2376 : CoverBook.AtBlocks record.model prior2376 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2376) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction4.act) GBAction8.act) (prior:=⟨4640,1,3504⟩::prior2376) (dest:=prior1299) (by decide +kernel) p1299),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2376
