import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN1230G300575cc1db5
import PolygonDissection.ExteriorHeavyParts.BPivotN1315Gb20170071d68Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1526Ge3d4957b602dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1560G3177caeef6c2Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1584Gea7d3e34ca44
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2216 : List Block := [⟨2327,1,1788⟩,⟨8872,1,199164⟩,⟨16384,2,12288⟩]
private def next2216 : List Block := [⟨234560,1,212736⟩]
theorem p2216 : CoverBook.AtBlocks record.model prior2216 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2216) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234560,1,212736⟩::prior2216) (dest:=prior1580) (by decide +kernel) p1580),(by simp)⟩)
def prior2217 : List Block := [⟨2327,1,1788⟩,⟨8872,1,199164⟩,⟨245760,2,221184⟩]
private def next2217 : List Block := [⟨5184,1,28416⟩]
theorem p2217 : CoverBook.AtBlocks record.model prior2217 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2217) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior2217) (dest:=prior1563) (by decide +kernel) p1563),(by simp)⟩)
def prior2218 : List Block := [⟨2327,1,1788⟩,⟨8904,1,223692⟩,⟨81920,2,110592⟩]
private def next2218 : List Block := [⟨5152,1,3888⟩,⟨168992,1,188208⟩]
theorem p2218 : CoverBook.AtBlocks record.model prior2218 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2218) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2218) (dest:=prior1542) (by decide +kernel) p1542),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168992,1,188208⟩::prior2218) (dest:=prior1581) (by decide +kernel) p1581),(by simp)⟩)⟩)
def prior2219 : List Block := [⟨2327,1,1788⟩,⟨8904,1,223692⟩,⟨245760,2,221184⟩]
private def next2219 : List Block := [⟨5152,1,3888⟩]
theorem p2219 : CoverBook.AtBlocks record.model prior2219 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2219) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2219) (dest:=prior1543) (by decide +kernel) p1543),(by simp)⟩)
def prior2220 : List Block := [⟨2327,1,1788⟩,⟨9384,1,199548⟩,⟨16384,2,12288⟩]
private def next2220 : List Block := [⟨234048,1,212352⟩]
theorem p2220 : CoverBook.AtBlocks record.model prior2220 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2220) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234048,1,212352⟩::prior2220) (dest:=prior1582) (by decide +kernel) p1582),(by simp)⟩)
def prior2221 : List Block := [⟨2327,1,1788⟩,⟨9384,1,199548⟩,⟨245760,2,221184⟩]
private def next2221 : List Block := [⟨4672,1,28032⟩]
theorem p2221 : CoverBook.AtBlocks record.model prior2221 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2221) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨4672,1,28032⟩::prior2221) (dest:=prior1317) (by decide +kernel) p1317),(by simp)⟩)
def prior2222 : List Block := [⟨2327,1,1788⟩,⟨9416,1,224076⟩,⟨81920,2,110592⟩]
private def next2222 : List Block := [⟨4640,1,3504⟩,⟨168480,1,187824⟩]
theorem p2222 : CoverBook.AtBlocks record.model prior2222 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2222) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2222) (dest:=prior1235) (by decide +kernel) p1235),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168480,1,187824⟩::prior2222) (dest:=prior1583) (by decide +kernel) p1583),(by simp)⟩)⟩)
def prior2223 : List Block := [⟨2327,1,1788⟩,⟨9416,1,224076⟩,⟨245760,2,221184⟩]
private def next2223 : List Block := [⟨4640,1,3504⟩]
theorem p2223 : CoverBook.AtBlocks record.model prior2223 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2223) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2223) (dest:=prior1236) (by decide +kernel) p1236),(by simp)⟩)
def prior2224 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨34368,1,12928⟩]
private def next2224 : List Block := [⟨8200,2,196620⟩,⟨77992,1,164988⟩,⟨143528,1,99452⟩,⟨200840,1,197708⟩,⟨209064,1,1148⟩]
theorem p2224 : CoverBook.AtBlocks record.model prior2224 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2224) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior2224) (dest:=prior1566) (by decide +kernel) p1566),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨77992,1,164988⟩::prior2224) (dest:=prior1586) (by decide +kernel) p1586),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨143528,1,99452⟩::prior2224) (dest:=prior1586) (by decide +kernel) p1586),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨200840,1,197708⟩::prior2224) (dest:=prior1587) (by decide +kernel) p1587),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨209064,1,1148⟩::prior2224) (dest:=prior1588) (by decide +kernel) p1588),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior2225 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨42568,1,209548⟩]
private def next2225 : List Block := [⟨200864,1,197744⟩]
theorem p2225 : CoverBook.AtBlocks record.model prior2225 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2225) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨200864,1,197744⟩::prior2225) (dest:=prior1589) (by decide +kernel) p1589),(by simp)⟩)
def prior2226 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨66184,1,100812⟩]
private def next2226 : List Block := [⟨5152,1,3888⟩,⟨177248,1,114480⟩]
theorem p2226 : CoverBook.AtBlocks record.model prior2226 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2226) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2226) (dest:=prior1544) (by decide +kernel) p1544),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨177248,1,114480⟩::prior2226) (dest:=prior1590) (by decide +kernel) p1590),(by simp)⟩)⟩)
def prior2227 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨66696,1,101196⟩]
private def next2227 : List Block := [⟨4640,1,3504⟩,⟨176736,1,114096⟩]
theorem p2227 : CoverBook.AtBlocks record.model prior2227 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2227) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2227) (dest:=prior1237) (by decide +kernel) p1237),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨176736,1,114096⟩::prior2227) (dest:=prior1591) (by decide +kernel) p1591),(by simp)⟩)⟩)
def prior2228 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨75304,1,164540⟩]
private def next2228 : List Block := [⟨37056,1,13376⟩,⟨168128,1,177216⟩]
theorem p2228 : CoverBook.AtBlocks record.model prior2228 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2228) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨37056,1,13376⟩::prior2228) (dest:=prior1586) (by decide +kernel) p1586),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168128,1,177216⟩::prior2228) (dest:=prior1593) (by decide +kernel) p1593),(by simp)⟩)⟩)
def prior2229 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨99904,1,111232⟩]
private def next2229 : List Block := [⟨143528,1,99452⟩]
theorem p2229 : CoverBook.AtBlocks record.model prior2229 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2229) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction4.act) (prior:=⟨143528,1,99452⟩::prior2229) (dest:=prior1593) (by decide +kernel) p1593),(by simp)⟩)
def prior2230 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨107208,1,178636⟩]
private def next2230 : List Block := [⟨5152,1,3888⟩,⟨136224,1,167728⟩]
theorem p2230 : CoverBook.AtBlocks record.model prior2230 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2230) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2230) (dest:=prior1545) (by decide +kernel) p1545),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction8.act) GBAction16.act) (prior:=⟨136224,1,167728⟩::prior2230) (dest:=prior1592) (by decide +kernel) p1592),(by simp)⟩)⟩)
def prior2231 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨107720,1,179020⟩]
private def next2231 : List Block := [⟨4640,1,3504⟩,⟨135712,1,167344⟩]
theorem p2231 : CoverBook.AtBlocks record.model prior2231 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2231) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2231) (dest:=prior1238) (by decide +kernel) p1238),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction4.act) GBAction8.act) GBAction16.act) (prior:=⟨135712,1,167344⟩::prior2231) (dest:=prior1591) (by decide +kernel) p1591),(by simp)⟩)⟩)
def prior2232 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨198152,1,197260⟩]
private def next2232 : List Block := [⟨8224,2,196656⟩,⟨45280,1,210032⟩]
theorem p2232 : CoverBook.AtBlocks record.model prior2232 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2232) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨8224,2,196656⟩::prior2232) (dest:=prior1567) (by decide +kernel) p1567),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction4.act GBAction8.act) GBAction16.act) (prior:=⟨45280,1,210032⟩::prior2232) (dest:=prior1589) (by decide +kernel) p1589),(by simp)⟩)⟩)
def prior2233 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨206376,1,700⟩]
private def next2233 : List Block := [⟨37056,1,13376⟩]
theorem p2233 : CoverBook.AtBlocks record.model prior2233 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2233) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨37056,1,13376⟩::prior2233) (dest:=prior1588) (by decide +kernel) p1588),(by simp)⟩)
def prior2234 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def next2234 : List Block := [⟨5128,1,3852⟩,⟨8200,2,196620⟩,⟨13352,1,200508⟩]
theorem p2234 : CoverBook.AtBlocks record.model prior2234 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2234) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior2234) (dest:=prior1546) (by decide +kernel) p1546),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior2234) (dest:=prior1568) (by decide +kernel) p1568),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13352,1,200508⟩::prior2234) (dest:=prior1584) (by decide +kernel) p1584),(by simp)⟩)⟩)⟩)
def prior2235 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨230592,1,211776⟩]
private def next2235 : List Block := [⟨4616,1,3468⟩,⟨8200,2,196620⟩,⟨12840,1,200124⟩]
theorem p2235 : CoverBook.AtBlocks record.model prior2235 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2235) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction4.act GBAction16.act) GBAction8.act) (prior:=⟨4616,1,3468⟩::prior2235) (dest:=prior1239) (by decide +kernel) p1239),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior2235) (dest:=prior1569) (by decide +kernel) p1569),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨12840,1,200124⟩::prior2235) (dest:=prior1582) (by decide +kernel) p1582),(by simp)⟩)⟩)⟩)
def prior2236 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨238280,1,14796⟩]
private def next2236 : List Block := [⟨5152,1,3888⟩]
theorem p2236 : CoverBook.AtBlocks record.model prior2236 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2236) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2236) (dest:=prior1547) (by decide +kernel) p1547),(by simp)⟩)
def prior2237 : List Block := [⟨2327,1,1788⟩,⟨16384,2,12288⟩,⟨238792,1,15180⟩]
private def next2237 : List Block := [⟨4640,1,3504⟩]
theorem p2237 : CoverBook.AtBlocks record.model prior2237 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2237) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2237) (dest:=prior1240) (by decide +kernel) p1240),(by simp)⟩)
def prior2238 : List Block := [⟨2327,1,1788⟩,⟨17032,1,14796⟩,⟨65536,2,98304⟩]
private def next2238 : List Block := [⟨5152,1,3888⟩,⟨177248,1,114480⟩]
theorem p2238 : CoverBook.AtBlocks record.model prior2238 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2238) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2238) (dest:=prior1548) (by decide +kernel) p1548),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨177248,1,114480⟩::prior2238) (dest:=prior1594) (by decide +kernel) p1594),(by simp)⟩)⟩)
def prior2239 : List Block := [⟨2327,1,1788⟩,⟨17032,1,14796⟩,⟨106560,2,176128⟩]
private def next2239 : List Block := [⟨5152,1,3888⟩,⟨136224,1,167728⟩]
theorem p2239 : CoverBook.AtBlocks record.model prior2239 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2239) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2239) (dest:=prior1549) (by decide +kernel) p1549),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136224,1,167728⟩::prior2239) (dest:=prior1595) (by decide +kernel) p1595),(by simp)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2239
