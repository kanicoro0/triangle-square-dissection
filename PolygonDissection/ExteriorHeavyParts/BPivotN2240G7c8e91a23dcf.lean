import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN1230G300575cc1db5
import PolygonDissection.ExteriorHeavyParts.BPivotN1315Gb20170071d68Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1526Ge3d4957b602dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1560G3177caeef6c2Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1584Gea7d3e34ca44
import PolygonDissection.ExteriorHeavyParts.BPivotN1608G35b62f0de28eCut
import PolygonDissection.ExteriorHeavyParts.BPivotN865G81e83b40c4e6Cut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2240 : List Block := [⟨2327,1,1788⟩,⟨17032,1,14796⟩,⟨237632,2,12288⟩]
private def next2240 : List Block := [⟨5152,1,3888⟩]
theorem p2240 : CoverBook.AtBlocks record.model prior2240 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2240) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2240) (dest:=prior1550) (by decide +kernel) p1550),(by simp)⟩)
def prior2241 : List Block := [⟨2327,1,1788⟩,⟨17544,1,15180⟩,⟨65536,2,98304⟩]
private def next2241 : List Block := [⟨4640,1,3504⟩,⟨176736,1,114096⟩]
theorem p2241 : CoverBook.AtBlocks record.model prior2241 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2241) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2241) (dest:=prior1241) (by decide +kernel) p1241),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨176736,1,114096⟩::prior2241) (dest:=prior1596) (by decide +kernel) p1596),(by simp)⟩)⟩)
def prior2242 : List Block := [⟨2327,1,1788⟩,⟨17544,1,15180⟩,⟨106560,2,176128⟩]
private def next2242 : List Block := [⟨4640,1,3504⟩,⟨135712,1,167344⟩]
theorem p2242 : CoverBook.AtBlocks record.model prior2242 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2242) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2242) (dest:=prior1242) (by decide +kernel) p1242),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨135712,1,167344⟩::prior2242) (dest:=prior1597) (by decide +kernel) p1597),(by simp)⟩)⟩)
def prior2243 : List Block := [⟨2327,1,1788⟩,⟨17544,1,15180⟩,⟨237632,2,12288⟩]
private def next2243 : List Block := [⟨4640,1,3504⟩]
theorem p2243 : CoverBook.AtBlocks record.model prior2243 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2243) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2243) (dest:=prior1243) (by decide +kernel) p1243),(by simp)⟩)
def prior2244 : List Block := [⟨2327,1,1788⟩,⟨17984,1,21120⟩,⟨65536,2,98304⟩]
private def next2244 : List Block := [⟨143528,1,99452⟩,⟨176296,1,119932⟩]
theorem p2244 : CoverBook.AtBlocks record.model prior2244 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2244) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨143528,1,99452⟩::prior2244) (dest:=prior1599) (by decide +kernel) p1599),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨176296,1,119932⟩::prior2244) (dest:=prior1600) (by decide +kernel) p1600),(by simp)⟩)⟩)
def prior2245 : List Block := [⟨2327,1,1788⟩,⟨17984,1,21120⟩,⟨98304,2,118784⟩]
private def next2245 : List Block := [⟨143528,1,99452⟩]
theorem p2245 : CoverBook.AtBlocks record.model prior2245 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2245) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨143528,1,99452⟩::prior2245) (dest:=prior1601) (by decide +kernel) p1601),(by simp)⟩)
def prior2246 : List Block := [⟨2327,1,1788⟩,⟨21512,1,16140⟩,⟨106560,2,176128⟩]
private def next2246 : List Block := [⟨672,1,2544⟩,⟨131744,1,166384⟩]
theorem p2246 : CoverBook.AtBlocks record.model prior2246 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2246) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2246) (dest:=prior872) (by decide +kernel) p872),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131744,1,166384⟩::prior2246) (dest:=prior1603) (by decide +kernel) p1603),(by simp)⟩)⟩)
def prior2247 : List Block := [⟨2327,1,1788⟩,⟨21512,1,16140⟩,⟨237632,2,12288⟩]
private def next2247 : List Block := [⟨672,1,2544⟩]
theorem p2247 : CoverBook.AtBlocks record.model prior2247 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2247) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2247) (dest:=prior873) (by decide +kernel) p873),(by simp)⟩)
def prior2248 : List Block := [⟨2327,1,1788⟩,⟨24584,2,208908⟩,⟨98976,1,121328⟩]
private def next2248 : List Block := [⟨136256,1,192256⟩]
theorem p2248 : CoverBook.AtBlocks record.model prior2248 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2248) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136256,1,192256⟩::prior2248) (dest:=prior1608) (by decide +kernel) p1608),(by simp)⟩)
def prior2249 : List Block := [⟨2327,1,1788⟩,⟨24584,2,208908⟩,⟨99488,1,121712⟩]
private def next2249 : List Block := [⟨135744,1,191872⟩]
theorem p2249 : CoverBook.AtBlocks record.model prior2249 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2249) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction4.act) (prior:=⟨135744,1,191872⟩::prior2249) (dest:=prior1607) (by decide +kernel) p1607),(by simp)⟩)
def prior2250 : List Block := [⟨2327,1,1788⟩,⟨24584,2,208908⟩,⟨103456,1,122672⟩]
private def next2250 : List Block := [⟨131776,1,190912⟩]
theorem p2250 : CoverBook.AtBlocks record.model prior2250 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2250) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131776,1,190912⟩::prior2250) (dest:=prior1605) (by decide +kernel) p1605),(by simp)⟩)
def prior2251 : List Block := [⟨2327,1,1788⟩,⟨24584,2,208908⟩,⟨198176,1,197296⟩]
private def next2251 : List Block := [⟨37056,1,13376⟩]
theorem p2251 : CoverBook.AtBlocks record.model prior2251 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2251) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction4.act) (prior:=⟨37056,1,13376⟩::prior2251) (dest:=prior1598) (by decide +kernel) p1598),(by simp)⟩)
def prior2252 : List Block := [⟨2327,1,1788⟩,⟨25256,1,211452⟩,⟨98304,2,118784⟩]
private def next2252 : List Block := [⟨136256,1,192256⟩]
theorem p2252 : CoverBook.AtBlocks record.model prior2252 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2252) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136256,1,192256⟩::prior2252) (dest:=prior1609) (by decide +kernel) p1609),(by simp)⟩)
def prior2253 : List Block := [⟨2327,1,1788⟩,⟨25768,1,211836⟩,⟨98304,2,118784⟩]
private def next2253 : List Block := [⟨135744,1,191872⟩]
theorem p2253 : CoverBook.AtBlocks record.model prior2253 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2253) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨135744,1,191872⟩::prior2253) (dest:=prior1610) (by decide +kernel) p1610),(by simp)⟩)
def prior2254 : List Block := [⟨2327,1,1788⟩,⟨50696,1,25228⟩,⟨65536,2,98304⟩]
private def next2254 : List Block := [⟨143584,1,124016⟩]
theorem p2254 : CoverBook.AtBlocks record.model prior2254 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2254) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨143584,1,124016⟩::prior2254) (dest:=prior1612) (by decide +kernel) p1612),(by simp)⟩)
def prior2255 : List Block := [⟨2327,1,1788⟩,⟨50752,1,640⟩,⟨65536,2,98304⟩]
private def next2255 : List Block := [⟨143528,1,99452⟩]
theorem p2255 : CoverBook.AtBlocks record.model prior2255 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2255) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨143528,1,99452⟩::prior2255) (dest:=prior1613) (by decide +kernel) p1613),(by simp)⟩)
def prior2256 : List Block := [⟨2327,1,1788⟩,⟨65536,2,98304⟩,⟨140840,1,99004⟩]
private def next2256 : List Block := [⟨20672,1,21568⟩,⟨37056,1,13376⟩,⟨53440,1,1088⟩]
theorem p2256 : CoverBook.AtBlocks record.model prior2256 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2256) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨20672,1,21568⟩::prior2256) (dest:=prior1599) (by decide +kernel) p1599),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction4.act) (prior:=⟨37056,1,13376⟩::prior2256) (dest:=prior1599) (by decide +kernel) p1599),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨53440,1,1088⟩::prior2256) (dest:=prior1613) (by decide +kernel) p1613),(by simp)⟩)⟩)⟩)
def prior2257 : List Block := [⟨2327,1,1788⟩,⟨65536,2,98304⟩,⟨140872,1,123532⟩]
private def next2257 : List Block := [⟨53408,1,25712⟩]
theorem p2257 : CoverBook.AtBlocks record.model prior2257 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2257) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction4.act GBAction8.act) GBAction16.act) (prior:=⟨53408,1,25712⟩::prior2257) (dest:=prior1612) (by decide +kernel) p1612),(by simp)⟩)
def prior2258 : List Block := [⟨2327,1,1788⟩,⟨65536,2,98304⟩,⟨156360,1,121292⟩]
private def next2258 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p2258 : CoverBook.AtBlocks record.model prior2258 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2258) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2258) (dest:=prior1553) (by decide +kernel) p1553),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction8.act) GBAction16.act) (prior:=⟨37920,1,24368⟩::prior2258) (dest:=prior1602) (by decide +kernel) p1602),(by simp)⟩)⟩)
def prior2259 : List Block := [⟨2327,1,1788⟩,⟨65536,2,98304⟩,⟨156872,1,121676⟩]
private def next2259 : List Block := [⟨4640,1,3504⟩,⟨37408,1,23984⟩]
theorem p2259 : CoverBook.AtBlocks record.model prior2259 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2259) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2259) (dest:=prior1247) (by decide +kernel) p1247),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction4.act) GBAction8.act) GBAction16.act) (prior:=⟨37408,1,23984⟩::prior2259) (dest:=prior1596) (by decide +kernel) p1596),(by simp)⟩)⟩)
def prior2260 : List Block := [⟨2327,1,1788⟩,⟨65536,2,98304⟩,⟨157224,1,111292⟩]
private def next2260 : List Block := [⟨37056,1,13376⟩]
theorem p2260 : CoverBook.AtBlocks record.model prior2260 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2260) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction4.act) (prior:=⟨37056,1,13376⟩::prior2260) (dest:=prior1600) (by decide +kernel) p1600),(by simp)⟩)
def prior2261 : List Block := [⟨2327,1,1788⟩,⟨65536,2,98304⟩,⟨189096,1,125436⟩]
private def next2261 : List Block := [⟨5184,1,28416⟩]
theorem p2261 : CoverBook.AtBlocks record.model prior2261 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2261) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior2261) (dest:=prior1564) (by decide +kernel) p1564),(by simp)⟩)
def prior2262 : List Block := [⟨2327,1,1788⟩,⟨65536,2,98304⟩,⟨189128,1,100812⟩]
private def next2262 : List Block := [⟨5152,1,3888⟩]
theorem p2262 : CoverBook.AtBlocks record.model prior2262 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2262) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2262) (dest:=prior1554) (by decide +kernel) p1554),(by simp)⟩)
def prior2263 : List Block := [⟨2327,1,1788⟩,⟨65536,2,98304⟩,⟨189608,1,125820⟩]
private def next2263 : List Block := [⟨4672,1,28032⟩]
theorem p2263 : CoverBook.AtBlocks record.model prior2263 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2263) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨4672,1,28032⟩::prior2263) (dest:=prior1319) (by decide +kernel) p1319),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2263
