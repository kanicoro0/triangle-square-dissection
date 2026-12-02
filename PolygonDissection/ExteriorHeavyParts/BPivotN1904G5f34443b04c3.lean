import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN1302G505375e5d224
import PolygonDissection.ExteriorHeavyParts.BPivotN926Gd1867cd5a2a9
import PolygonDissection.ExteriorHeavyParts.BPivotN93G811afb638cf8
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1904 : List Block := [⟨642,1,2499⟩,⟨16648,2,12492⟩,⟨239701,1,13887⟩]
private def next1904 : List Block := [⟨5152,1,3888⟩]
theorem p1904 : CoverBook.AtBlocks record.model prior1904 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1904) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1904) (dest:=prior926) (by decide +kernel) p926),(by simp)⟩)
def prior1918 : List Block := [⟨642,1,2499⟩,⟨24584,2,208908⟩,⟨231765,1,210687⟩]
private def next1918 : List Block := [⟨5152,1,3888⟩]
theorem p1918 : CoverBook.AtBlocks record.model prior1918 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1918) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1918) (dest:=prior939) (by decide +kernel) p939),(by simp)⟩)
def prior1965 : List Block := [⟨704,1,27072⟩,⟨8194,2,196611⟩,⟨247829,1,222783⟩]
private def next1965 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p1965 : CoverBook.AtBlocks record.model prior1965 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1965) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior1965) (dest:=prior515) (by decide +kernel) p515),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior1965) (dest:=prior1112) (by decide +kernel) p1112),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior1965) (dest:=prior1124) (by decide +kernel) p1124),(by simp)⟩)⟩)⟩)
def prior1983 : List Block := [⟨906,1,2319⟩,⟨8224,2,196656⟩,⟨247829,1,222783⟩]
private def next1983 : List Block := [⟨5184,1,28416⟩]
theorem p1983 : CoverBook.AtBlocks record.model prior1983 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1983) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior1983) (dest:=prior1183) (by decide +kernel) p1183),(by simp)⟩)
def prior1985 : List Block := [⟨906,1,2319⟩,⟨8256,2,221184⟩,⟨247829,1,222783⟩]
private def next1985 : List Block := [⟨5152,1,3888⟩]
theorem p1985 : CoverBook.AtBlocks record.model prior1985 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1985) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior1985) (dest:=prior1167) (by decide +kernel) p1167),(by simp)⟩)
def prior1992 : List Block := [⟨906,1,2319⟩,⟨16384,2,12288⟩,⟨239701,1,13887⟩]
private def next1992 : List Block := [⟨5152,1,3888⟩]
theorem p1992 : CoverBook.AtBlocks record.model prior1992 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1992) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior1992) (dest:=prior1172) (by decide +kernel) p1172),(by simp)⟩)
def prior2012 : List Block := [⟨962,1,26883⟩,⟨8200,2,196620⟩,⟨247829,1,222783⟩]
private def next2012 : List Block := [⟨5152,1,3888⟩]
theorem p2012 : CoverBook.AtBlocks record.model prior2012 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2012) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2012) (dest:=prior1211) (by decide +kernel) p1211),(by simp)⟩)
def prior2035 : List Block := [⟨1154,1,2883⟩,⟨8200,2,196620⟩,⟨215381,1,218879⟩]
private def next2035 : List Block := [⟨4640,1,3504⟩,⟨37408,1,23984⟩]
theorem p2035 : CoverBook.AtBlocks record.model prior2035 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2035) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2035) (dest:=prior1268) (by decide +kernel) p1268),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨37408,1,23984⟩::prior2035) (dest:=prior1298) (by decide +kernel) p1298),(by simp)⟩)⟩)
def prior2036 : List Block := [⟨1154,1,2883⟩,⟨8200,2,196620⟩,⟨248117,1,222927⟩]
private def next2036 : List Block := [⟨4672,1,28032⟩]
theorem p2036 : CoverBook.AtBlocks record.model prior2036 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2036) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4672,1,28032⟩::prior2036) (dest:=prior1292) (by decide +kernel) p1292),(by simp)⟩)
def prior2037 : List Block := [⟨1154,1,2883⟩,⟨8200,2,196620⟩,⟨248149,1,198399⟩]
private def next2037 : List Block := [⟨4640,1,3504⟩]
theorem p2037 : CoverBook.AtBlocks record.model prior2037 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2037) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2037) (dest:=prior1269) (by decide +kernel) p1269),(by simp)⟩)
def prior2039 : List Block := [⟨1154,1,2883⟩,⟨8256,2,221184⟩,⟨248093,1,222963⟩]
private def next2039 : List Block := [⟨4640,1,3504⟩]
theorem p2039 : CoverBook.AtBlocks record.model prior2039 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2039) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2039) (dest:=prior1271) (by decide +kernel) p1271),(by simp)⟩)
def prior2046 : List Block := [⟨1154,1,2883⟩,⟨16384,2,12288⟩,⟨231765,1,210687⟩]
private def next2046 : List Block := [⟨4616,1,3468⟩,⟨8200,2,196620⟩,⟨12840,1,200124⟩]
theorem p2046 : CoverBook.AtBlocks record.model prior2046 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2046) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4616,1,3468⟩::prior2046) (dest:=prior1276) (by decide +kernel) p1276),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior2046) (dest:=prior1296) (by decide +kernel) p1296),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨12840,1,200124⟩::prior2046) (dest:=prior1302) (by decide +kernel) p1302),(by simp)⟩)⟩)⟩)
def prior2047 : List Block := [⟨1154,1,2883⟩,⟨16384,2,12288⟩,⟨239965,1,14067⟩]
private def next2047 : List Block := [⟨4640,1,3504⟩]
theorem p2047 : CoverBook.AtBlocks record.model prior2047 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2047) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2047) (dest:=prior1277) (by decide +kernel) p1277),(by simp)⟩)
def prior2053 : List Block := [⟨1154,1,2883⟩,⟨24584,2,208908⟩,⟨231765,1,210687⟩]
private def next2053 : List Block := [⟨4640,1,3504⟩]
theorem p2053 : CoverBook.AtBlocks record.model prior2053 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2053) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2053) (dest:=prior1282) (by decide +kernel) p1282),(by simp)⟩)
def prior2302 : List Block := [⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨215381,1,218879⟩]
private def next2302 : List Block := [⟨672,1,2544⟩,⟨33440,1,23024⟩]
theorem p2302 : CoverBook.AtBlocks record.model prior2302 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2302) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2302) (dest:=prior898) (by decide +kernel) p898),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨33440,1,23024⟩::prior2302) (dest:=prior1620) (by decide +kernel) p1620),(by simp)⟩)⟩)
def prior2303 : List Block := [⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨248117,1,222927⟩]
private def next2303 : List Block := [⟨704,1,27072⟩]
theorem p2303 : CoverBook.AtBlocks record.model prior2303 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2303) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior2303) (dest:=prior1113) (by decide +kernel) p1113),(by simp)⟩)
def prior2304 : List Block := [⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨248149,1,198399⟩]
private def next2304 : List Block := [⟨672,1,2544⟩]
theorem p2304 : CoverBook.AtBlocks record.model prior2304 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2304) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2304) (dest:=prior900) (by decide +kernel) p900),(by simp)⟩)
def prior2306 : List Block := [⟨5122,1,3843⟩,⟨8256,2,221184⟩,⟨248093,1,222963⟩]
private def next2306 : List Block := [⟨672,1,2544⟩]
theorem p2306 : CoverBook.AtBlocks record.model prior2306 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2306) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2306) (dest:=prior904) (by decide +kernel) p904),(by simp)⟩)
def prior2308 : List Block := [⟨5122,1,3843⟩,⟨8488,2,196860⟩,⟨247829,1,222783⟩]
private def next2308 : List Block := [⟨704,1,27072⟩]
theorem p2308 : CoverBook.AtBlocks record.model prior2308 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2308) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior2308) (dest:=prior1114) (by decide +kernel) p1114),(by simp)⟩)
def prior2323 : List Block := [⟨5122,1,3843⟩,⟨16384,2,12288⟩,⟨239965,1,14067⟩]
private def next2323 : List Block := [⟨672,1,2544⟩]
theorem p2323 : CoverBook.AtBlocks record.model prior2323 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2323) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2323) (dest:=prior923) (by decide +kernel) p923),(by simp)⟩)
def prior2326 : List Block := [⟨5122,1,3843⟩,⟨16648,2,12492⟩,⟨239701,1,13887⟩]
private def next2326 : List Block := [⟨672,1,2544⟩]
theorem p2326 : CoverBook.AtBlocks record.model prior2326 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2326) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2326) (dest:=prior926) (by decide +kernel) p926),(by simp)⟩)
def prior2335 : List Block := [⟨5122,1,3843⟩,⟨24584,2,208908⟩,⟨231765,1,210687⟩]
private def next2335 : List Block := [⟨672,1,2544⟩]
theorem p2335 : CoverBook.AtBlocks record.model prior2335 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2335) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2335) (dest:=prior939) (by decide +kernel) p939),(by simp)⟩)
def prior2361 : List Block := [⟨8194,2,196611⟩,⟨17032,1,14796⟩,⟨231765,1,210687⟩]
private def next2361 : List Block := [⟨5152,1,3888⟩]
theorem p2361 : CoverBook.AtBlocks record.model prior2361 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2361) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2361) (dest:=prior1620) (by decide +kernel) p1620),(by simp)⟩)
def prior2363 : List Block := [⟨8194,2,196611⟩,⟨17544,1,15180⟩,⟨231765,1,210687⟩]
private def next2363 : List Block := [⟨4640,1,3504⟩]
theorem p2363 : CoverBook.AtBlocks record.model prior2363 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2363) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2363) (dest:=prior1298) (by decide +kernel) p1298),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2363
