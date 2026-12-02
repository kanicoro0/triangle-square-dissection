import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN1097Gd55ede9753e2Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1230G300575cc1db5
import PolygonDissection.ExteriorHeavyParts.BPivotN1254Geb491f4d464dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1315Gb20170071d68Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1526Ge3d4957b602dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1560G3177caeef6c2Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1584Gea7d3e34ca44
import PolygonDissection.ExteriorHeavyParts.BPivotN1608G35b62f0de28eCut
import PolygonDissection.ExteriorHeavyParts.BPivotN865G81e83b40c4e6Cut
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2264 : List Block := [⟨2327,1,1788⟩,⟨65536,2,98304⟩,⟨189640,1,101196⟩]
private def next2264 : List Block := [⟨4640,1,3504⟩]
theorem p2264 : CoverBook.AtBlocks record.model prior2264 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2264) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2264) (dest:=prior1249) (by decide +kernel) p1249),(by simp)⟩)
def prior2265 : List Block := [⟨2327,1,1788⟩,⟨66184,1,100812⟩,⟨155712,2,118784⟩]
private def next2265 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p2265 : CoverBook.AtBlocks record.model prior2265 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2265) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2265) (dest:=prior1555) (by decide +kernel) p1555),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction8.act) GBAction16.act) (prior:=⟨37920,1,24368⟩::prior2265) (dest:=prior1603) (by decide +kernel) p1603),(by simp)⟩)⟩)
def prior2266 : List Block := [⟨2327,1,1788⟩,⟨66184,1,100812⟩,⟨188448,2,122928⟩]
private def next2266 : List Block := [⟨5184,1,28416⟩]
theorem p2266 : CoverBook.AtBlocks record.model prior2266 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2266) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior2266) (dest:=prior1565) (by decide +kernel) p1565),(by simp)⟩)
def prior2267 : List Block := [⟨2327,1,1788⟩,⟨66184,1,100812⟩,⟨188480,2,98304⟩]
private def next2267 : List Block := [⟨5152,1,3888⟩]
theorem p2267 : CoverBook.AtBlocks record.model prior2267 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2267) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2267) (dest:=prior1556) (by decide +kernel) p1556),(by simp)⟩)
def prior2268 : List Block := [⟨2327,1,1788⟩,⟨66240,1,125376⟩,⟨147456,2,176128⟩]
private def next2268 : List Block := [⟨5128,1,3852⟩,⟨40968,2,217100⟩,⟨46120,1,220988⟩]
theorem p2268 : CoverBook.AtBlocks record.model prior2268 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2268) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior2268) (dest:=prior1557) (by decide +kernel) p1557),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨40968,2,217100⟩::prior2268) (dest:=prior1604) (by decide +kernel) p1604),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨46120,1,220988⟩::prior2268) (dest:=prior1611) (by decide +kernel) p1611),(by simp)⟩)⟩)⟩)
def prior2269 : List Block := [⟨2327,1,1788⟩,⟨66696,1,101196⟩,⟨155712,2,118784⟩]
private def next2269 : List Block := [⟨4640,1,3504⟩,⟨37408,1,23984⟩]
theorem p2269 : CoverBook.AtBlocks record.model prior2269 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2269) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2269) (dest:=prior1250) (by decide +kernel) p1250),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction4.act) GBAction8.act) GBAction16.act) (prior:=⟨37408,1,23984⟩::prior2269) (dest:=prior1597) (by decide +kernel) p1597),(by simp)⟩)⟩)
def prior2270 : List Block := [⟨2327,1,1788⟩,⟨66696,1,101196⟩,⟨188448,2,122928⟩]
private def next2270 : List Block := [⟨4672,1,28032⟩]
theorem p2270 : CoverBook.AtBlocks record.model prior2270 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2270) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨4672,1,28032⟩::prior2270) (dest:=prior1320) (by decide +kernel) p1320),(by simp)⟩)
def prior2271 : List Block := [⟨2327,1,1788⟩,⟨66696,1,101196⟩,⟨188480,2,98304⟩]
private def next2271 : List Block := [⟨4640,1,3504⟩]
theorem p2271 : CoverBook.AtBlocks record.model prior2271 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2271) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2271) (dest:=prior1251) (by decide +kernel) p1251),(by simp)⟩)
def prior2272 : List Block := [⟨2327,1,1788⟩,⟨66752,1,125760⟩,⟨147456,2,176128⟩]
private def next2272 : List Block := [⟨4616,1,3468⟩,⟨40968,2,217100⟩,⟨45608,1,220604⟩]
theorem p2272 : CoverBook.AtBlocks record.model prior2272 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2272) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction4.act GBAction16.act) GBAction8.act) (prior:=⟨4616,1,3468⟩::prior2272) (dest:=prior1252) (by decide +kernel) p1252),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨40968,2,217100⟩::prior2272) (dest:=prior1606) (by decide +kernel) p1606),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction4.act) (prior:=⟨45608,1,220604⟩::prior2272) (dest:=prior1610) (by decide +kernel) p1610),(by simp)⟩)⟩)⟩)
def prior2273 : List Block := [⟨2327,1,1788⟩,⟨70664,1,102156⟩,⟨155712,2,118784⟩]
private def next2273 : List Block := [⟨672,1,2544⟩,⟨33440,1,23024⟩]
theorem p2273 : CoverBook.AtBlocks record.model prior2273 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2273) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2273) (dest:=prior880) (by decide +kernel) p880),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction8.act) GBAction16.act) (prior:=⟨33440,1,23024⟩::prior2273) (dest:=prior1595) (by decide +kernel) p1595),(by simp)⟩)⟩)
def prior2274 : List Block := [⟨2327,1,1788⟩,⟨70664,1,102156⟩,⟨188448,2,122928⟩]
private def next2274 : List Block := [⟨704,1,27072⟩]
theorem p2274 : CoverBook.AtBlocks record.model prior2274 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2274) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior2274) (dest:=prior1111) (by decide +kernel) p1111),(by simp)⟩)
def prior2275 : List Block := [⟨2327,1,1788⟩,⟨70664,1,102156⟩,⟨188480,2,98304⟩]
private def next2275 : List Block := [⟨672,1,2544⟩]
theorem p2275 : CoverBook.AtBlocks record.model prior2275 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2275) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2275) (dest:=prior881) (by decide +kernel) p881),(by simp)⟩)
def prior2276 : List Block := [⟨2327,1,1788⟩,⟨75304,1,164540⟩,⟨147456,2,176128⟩]
private def next2276 : List Block := [⟨37056,1,13376⟩]
theorem p2276 : CoverBook.AtBlocks record.model prior2276 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2276) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction4.act) (prior:=⟨37056,1,13376⟩::prior2276) (dest:=prior1601) (by decide +kernel) p1601),(by simp)⟩)
def prior2277 : List Block := [⟨2327,1,1788⟩,⟨81920,2,110592⟩,⟨164488,1,186828⟩]
private def next2277 : List Block := [⟨5152,1,3888⟩,⟨13408,1,225072⟩]
theorem p2277 : CoverBook.AtBlocks record.model prior2277 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2277) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2277) (dest:=prior1559) (by decide +kernel) p1559),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨13408,1,225072⟩::prior2277) (dest:=prior1585) (by decide +kernel) p1585),(by simp)⟩)⟩)
def prior2278 : List Block := [⟨2327,1,1788⟩,⟨81920,2,110592⟩,⟨165000,1,187212⟩]
private def next2278 : List Block := [⟨4640,1,3504⟩,⟨12896,1,224688⟩]
theorem p2278 : CoverBook.AtBlocks record.model prior2278 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2278) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2278) (dest:=prior1254) (by decide +kernel) p1254),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction4.act GBAction8.act) GBAction16.act) (prior:=⟨12896,1,224688⟩::prior2278) (dest:=prior1583) (by decide +kernel) p1583),(by simp)⟩)⟩)
def prior2279 : List Block := [⟨2327,1,1788⟩,⟨81920,2,110592⟩,⟨172744,1,113100⟩]
private def next2279 : List Block := [⟨5152,1,3888⟩]
theorem p2279 : CoverBook.AtBlocks record.model prior2279 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2279) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2279) (dest:=prior1560) (by decide +kernel) p1560),(by simp)⟩)
def prior2280 : List Block := [⟨2327,1,1788⟩,⟨81920,2,110592⟩,⟨173256,1,113484⟩]
private def next2280 : List Block := [⟨4640,1,3504⟩]
theorem p2280 : CoverBook.AtBlocks record.model prior2280 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2280) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2280) (dest:=prior1255) (by decide +kernel) p1255),(by simp)⟩)
def prior2281 : List Block := [⟨2327,1,1788⟩,⟨82568,1,113100⟩,⟨172096,2,110592⟩]
private def next2281 : List Block := [⟨5152,1,3888⟩]
theorem p2281 : CoverBook.AtBlocks record.model prior2281 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2281) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2281) (dest:=prior1561) (by decide +kernel) p1561),(by simp)⟩)
def prior2282 : List Block := [⟨2327,1,1788⟩,⟨83080,1,113484⟩,⟨172096,2,110592⟩]
private def next2282 : List Block := [⟨4640,1,3504⟩]
theorem p2282 : CoverBook.AtBlocks record.model prior2282 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2282) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2282) (dest:=prior1256) (by decide +kernel) p1256),(by simp)⟩)
def prior2283 : List Block := [⟨2327,1,1788⟩,⟨87048,1,114444⟩,⟨172096,2,110592⟩]
private def next2283 : List Block := [⟨672,1,2544⟩]
theorem p2283 : CoverBook.AtBlocks record.model prior2283 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2283) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2283) (dest:=prior885) (by decide +kernel) p885),(by simp)⟩)
def prior2284 : List Block := [⟨2389,1,26367⟩,⟨5122,1,3843⟩,⟨8200,2,196620⟩]
private def next2284 : List Block := [⟨672,1,2544⟩,⟨246432,1,223728⟩]
theorem p2284 : CoverBook.AtBlocks record.model prior2284 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2284) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2284) (dest:=prior886) (by decide +kernel) p886),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨246432,1,223728⟩::prior2284) (dest:=prior1614) (by decide +kernel) p1614),(by simp)⟩)⟩)
def prior2286 : List Block := [⟨2389,1,26367⟩,⟨5122,1,3843⟩,⟨253960,2,24588⟩]
private def next2286 : List Block := [⟨672,1,2544⟩]
theorem p2286 : CoverBook.AtBlocks record.model prior2286 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2286) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2286) (dest:=prior890) (by decide +kernel) p890),(by simp)⟩)
def prior2287 : List Block := [⟨2389,1,26367⟩,⟨8194,2,196611⟩,⟨50696,1,25228⟩]
private def next2287 : List Block := [⟨200864,1,197744⟩]
theorem p2287 : CoverBook.AtBlocks record.model prior2287 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2287) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨200864,1,197744⟩::prior2287) (dest:=prior1618) (by decide +kernel) p1618),(by simp)⟩)
def prior2288 : List Block := [⟨2389,1,26367⟩,⟨8194,2,196611⟩,⟨198152,1,197260⟩]
private def next2288 : List Block := [⟨53408,1,25712⟩]
theorem p2288 : CoverBook.AtBlocks record.model prior2288 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2288) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction4.act GBAction8.act) GBAction16.act) (prior:=⟨53408,1,25712⟩::prior2288) (dest:=prior1618) (by decide +kernel) p1618),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2288
