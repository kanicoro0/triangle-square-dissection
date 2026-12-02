import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut5
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotN1097Gd55ede9753e2Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1254Geb491f4d464dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1608G35b62f0de28eCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1637G5c2d91d0b904Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN865G81e83b40c4e6Cut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2289 : List Block := [⟨2389,1,26367⟩,⟨8194,2,196611⟩,⟨246408,1,223692⟩]
private def next2289 : List Block := [⟨5152,1,3888⟩]
theorem p2289 : CoverBook.AtBlocks record.model prior2289 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2289) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2289) (dest:=prior1614) (by decide +kernel) p1614),(by simp)⟩)
def prior2290 : List Block := [⟨2389,1,26367⟩,⟨8194,2,196611⟩,⟨246920,1,224076⟩]
private def next2290 : List Block := [⟨4640,1,3504⟩]
theorem p2290 : CoverBook.AtBlocks record.model prior2290 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2290) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2290) (dest:=prior1263) (by decide +kernel) p1263),(by simp)⟩)
def prior2291 : List Block := [⟨2389,1,26367⟩,⟨8194,2,196611⟩,⟨250888,1,225036⟩]
private def next2291 : List Block := [⟨672,1,2544⟩]
theorem p2291 : CoverBook.AtBlocks record.model prior2291 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2291) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2291) (dest:=prior892) (by decide +kernel) p892),(by simp)⟩)
def prior2292 : List Block := [⟨2389,1,26367⟩,⟨8842,1,199119⟩,⟨245760,2,221184⟩]
private def next2292 : List Block := [⟨5152,1,3888⟩]
theorem p2292 : CoverBook.AtBlocks record.model prior2292 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2292) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2292) (dest:=prior1615) (by decide +kernel) p1615),(by simp)⟩)
def prior2293 : List Block := [⟨2389,1,26367⟩,⟨9354,1,199503⟩,⟨245760,2,221184⟩]
private def next2293 : List Block := [⟨4640,1,3504⟩]
theorem p2293 : CoverBook.AtBlocks record.model prior2293 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2293) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction8.act) (prior:=⟨4640,1,3504⟩::prior2293) (dest:=prior1264) (by decide +kernel) p1264),(by simp)⟩)
def prior2294 : List Block := [⟨2389,1,26367⟩,⟨50690,1,25219⟩,⟨65536,2,98304⟩]
private def next2294 : List Block := [⟨143528,1,99452⟩]
theorem p2294 : CoverBook.AtBlocks record.model prior2294 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2294) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨143528,1,99452⟩::prior2294) (dest:=prior1619) (by decide +kernel) p1619),(by simp)⟩)
def prior2295 : List Block := [⟨2389,1,26367⟩,⟨65536,2,98304⟩,⟨140810,1,98959⟩]
private def next2295 : List Block := [⟨53408,1,25712⟩]
theorem p2295 : CoverBook.AtBlocks record.model prior2295 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2295) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction8.act) (prior:=⟨53408,1,25712⟩::prior2295) (dest:=prior1619) (by decide +kernel) p1619),(by simp)⟩)
def prior2296 : List Block := [⟨2389,1,26367⟩,⟨65536,2,98304⟩,⟨189066,1,125391⟩]
private def next2296 : List Block := [⟨5152,1,3888⟩]
theorem p2296 : CoverBook.AtBlocks record.model prior2296 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2296) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2296) (dest:=prior1616) (by decide +kernel) p1616),(by simp)⟩)
def prior2297 : List Block := [⟨2389,1,26367⟩,⟨65536,2,98304⟩,⟨189578,1,125775⟩]
private def next2297 : List Block := [⟨4640,1,3504⟩]
theorem p2297 : CoverBook.AtBlocks record.model prior2297 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2297) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction8.act) (prior:=⟨4640,1,3504⟩::prior2297) (dest:=prior1266) (by decide +kernel) p1266),(by simp)⟩)
def prior2305 : List Block := [⟨5122,1,3843⟩,⟨8256,2,221184⟩,⟨84253,1,112371⟩]
private def next2305 : List Block := [⟨672,1,2544⟩,⟨164512,1,186864⟩]
theorem p2305 : CoverBook.AtBlocks record.model prior2305 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2305) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2305) (dest:=prior902) (by decide +kernel) p902),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction8.act) GBAction16.act) (prior:=⟨164512,1,186864⟩::prior2305) (dest:=prior1625) (by decide +kernel) p1625),(by simp)⟩)⟩)
def prior2307 : List Block := [⟨5122,1,3843⟩,⟨8488,2,196860⟩,⟨18453,1,13887⟩]
theorem p2307 : CoverBook.AtBlocks record.model prior2307 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t1 (by exact fun _ h => h))
def prior2309 : List Block := [⟨5122,1,3843⟩,⟨8520,2,221388⟩,⟨83989,1,112191⟩]
theorem p2309 : CoverBook.AtBlocks record.model prior2309 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t3 (by exact fun _ h => h))
def prior2310 : List Block := [⟨5122,1,3843⟩,⟨8520,2,221388⟩,⟨247829,1,222783⟩]
private def next2310 : List Block := [⟨672,1,2544⟩]
theorem p2310 : CoverBook.AtBlocks record.model prior2310 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2310) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2310) (dest:=prior906) (by decide +kernel) p906),(by simp)⟩)
def prior2311 : List Block := [⟨5122,1,3843⟩,⟨10269,1,198195⟩,⟨16672,2,12528⟩]
private def next2311 : List Block := [⟨230080,1,211392⟩]
theorem p2311 : CoverBook.AtBlocks record.model prior2311 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2311) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨230080,1,211392⟩::prior2311) (dest:=prior1637) (by decide +kernel) p1637),(by simp)⟩)
def prior2312 : List Block := [⟨5122,1,3843⟩,⟨10269,1,198195⟩,⟨213312,2,217280⟩]
private def next2312 : List Block := [⟨672,1,2544⟩,⟨33440,1,23024⟩]
theorem p2312 : CoverBook.AtBlocks record.model prior2312 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2312) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2312) (dest:=prior908) (by decide +kernel) p908),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨33440,1,23024⟩::prior2312) (dest:=prior1638) (by decide +kernel) p1638),(by simp)⟩)⟩)
def prior2313 : List Block := [⟨5122,1,3843⟩,⟨10269,1,198195⟩,⟨246048,2,221424⟩]
private def next2313 : List Block := [⟨704,1,27072⟩]
theorem p2313 : CoverBook.AtBlocks record.model prior2313 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2313) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior2313) (dest:=prior1116) (by decide +kernel) p1116),(by simp)⟩)
def prior2314 : List Block := [⟨5122,1,3843⟩,⟨10269,1,198195⟩,⟨246080,2,196800⟩]
private def next2314 : List Block := [⟨672,1,2544⟩]
theorem p2314 : CoverBook.AtBlocks record.model prior2314 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2314) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2314) (dest:=prior910) (by decide +kernel) p910),(by simp)⟩)
def prior2315 : List Block := [⟨5122,1,3843⟩,⟨10325,1,222783⟩,⟨82184,2,110796⟩]
private def next2315 : List Block := [⟨672,1,2544⟩,⟨164512,1,186864⟩]
theorem p2315 : CoverBook.AtBlocks record.model prior2315 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2315) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2315) (dest:=prior912) (by decide +kernel) p912),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨164512,1,186864⟩::prior2315) (dest:=prior1641) (by decide +kernel) p1641),(by simp)⟩)⟩)
def prior2316 : List Block := [⟨5122,1,3843⟩,⟨10325,1,222783⟩,⟨246024,2,221388⟩]
private def next2316 : List Block := [⟨672,1,2544⟩]
theorem p2316 : CoverBook.AtBlocks record.model prior2316 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2316) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2316) (dest:=prior914) (by decide +kernel) p914),(by simp)⟩)
def prior2317 : List Block := [⟨5122,1,3843⟩,⟨10557,1,198339⟩,⟨16384,2,12288⟩]
private def next2317 : List Block := [⟨230080,1,211392⟩]
theorem p2317 : CoverBook.AtBlocks record.model prior2317 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2317) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨230080,1,211392⟩::prior2317) (dest:=prior1642) (by decide +kernel) p1642),(by simp)⟩)
def prior2318 : List Block := [⟨5122,1,3843⟩,⟨10557,1,198339⟩,⟨245760,2,221184⟩]
private def next2318 : List Block := [⟨704,1,27072⟩]
theorem p2318 : CoverBook.AtBlocks record.model prior2318 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2318) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior2318) (dest:=prior1117) (by decide +kernel) p1117),(by simp)⟩)
def prior2319 : List Block := [⟨5122,1,3843⟩,⟨10589,1,222963⟩,⟨81920,2,110592⟩]
private def next2319 : List Block := [⟨672,1,2544⟩,⟨164512,1,186864⟩]
theorem p2319 : CoverBook.AtBlocks record.model prior2319 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2319) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2319) (dest:=prior915) (by decide +kernel) p915),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨164512,1,186864⟩::prior2319) (dest:=prior1643) (by decide +kernel) p1643),(by simp)⟩)⟩)
def prior2320 : List Block := [⟨5122,1,3843⟩,⟨10589,1,222963⟩,⟨245760,2,221184⟩]
private def next2320 : List Block := [⟨672,1,2544⟩]
theorem p2320 : CoverBook.AtBlocks record.model prior2320 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2320) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2320) (dest:=prior916) (by decide +kernel) p916),(by simp)⟩)
def prior2321 : List Block := [⟨5122,1,3843⟩,⟨16384,2,12288⟩,⟨67869,1,100083⟩]
private def next2321 : List Block := [⟨672,1,2544⟩,⟨172768,1,113136⟩]
theorem p2321 : CoverBook.AtBlocks record.model prior2321 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2321) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2321) (dest:=prior918) (by decide +kernel) p918),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨172768,1,113136⟩::prior2321) (dest:=prior1649) (by decide +kernel) p1649),(by simp)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2321
