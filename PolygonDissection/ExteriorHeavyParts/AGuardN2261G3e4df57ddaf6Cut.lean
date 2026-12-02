import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN601G490cb42deb52Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN646G1501bb07c053Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN736G091cbdbc7d11Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN802G19a106278898
import PolygonDissection.ExteriorHeavyParts.AGuardN925G351e262ff06aCut
import PolygonDissection.ExteriorHeavyParts.APivotCut3
import PolygonDissection.ExteriorHeavyParts.APivotCut5
import PolygonDissection.ExteriorHeavyParts.APivotCut7
import PolygonDissection.ExteriorHeavyParts.GAAction1
import PolygonDissection.ExteriorHeavyParts.GAAction16
import PolygonDissection.ExteriorHeavyParts.GAAction2
import PolygonDissection.ExteriorHeavyParts.GAAction32
import PolygonDissection.ExteriorHeavyParts.GAAction4
import PolygonDissection.ExteriorHeavyParts.GAAction8
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2261 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨461512,1,212940⟩]
private def next2261 : List Block := [⟨5152,1,3888⟩]
theorem p2261 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2261 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2261) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior2261) (dest:=prior740) (by decide +kernel) (p740 target)),(by simp)⟩)
def prior2265 : List Block := [⟨258,2,195⟩,⟨131720,1,100812⟩,⟨385045,1,122943⟩]
private def next2265 : List Block := [⟨2080,2,1584⟩,⟨5152,1,3888⟩,⟨7264,1,26928⟩]
theorem p2265 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2265 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2265) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨2080,2,1584⟩::prior2265) (dest:=prior641) (by decide +kernel) (p641 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior2265) (dest:=prior749) (by decide +kernel) (p749 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨7264,1,26928⟩::prior2265) (dest:=prior802) (by decide +kernel) (p802 target)),(by simp)⟩)⟩)⟩)
def prior2269 : List Block := [⟨258,2,195⟩,⟨131776,1,125376⟩,⟨385045,1,122943⟩]
private def next2269 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p2269 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2269 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2269) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2056,2,1548⟩::prior2269) (dest:=prior642) (by decide +kernel) (p642 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior2269) (dest:=prior752) (by decide +kernel) (p752 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior2269) (dest:=prior798) (by decide +kernel) (p798 target)),(by simp)⟩)⟩)⟩)
def prior2270 : List Block := [⟨258,2,195⟩,⟨133800,1,102396⟩,⟨385045,1,122943⟩]
private def next2270 : List Block := [⟨5184,1,28416⟩]
theorem p2270 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2270 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2270) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior2270) (dest:=prior787) (by decide +kernel) (p787 target)),(by simp)⟩)
def prior2271 : List Block := [⟨258,2,195⟩,⟨133832,1,126924⟩,⟨385045,1,122943⟩]
private def next2271 : List Block := [⟨5152,1,3888⟩]
theorem p2271 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2271 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2271) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior2271) (dest:=prior756) (by decide +kernel) (p756 target)),(by simp)⟩)
def prior2283 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨24597,1,196671⟩]
theorem p2283 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2283 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior2286 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨253973,1,188479⟩]
theorem p2286 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2286 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior2289 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨516117,1,24639⟩]
private def next2289 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p2289 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2289 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2289) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior2289) (dest:=prior645) (by decide +kernel) (p645 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior2289) (dest:=prior936) (by decide +kernel) (p936 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior2289) (dest:=prior940) (by decide +kernel) (p940 target)),(by simp)⟩)⟩)⟩)
def prior2291 : List Block := [⟨320,2,24768⟩,⟨2698,1,4047⟩,⟨24597,1,196671⟩]
theorem p2291 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2291 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t3 (by exact fun _ h => h))
def prior2292 : List Block := [⟨320,2,24768⟩,⟨2698,1,4047⟩,⟨253973,1,188479⟩]
private def next2292 : List Block := [⟨5152,1,3888⟩,⟨267296,1,167728⟩]
theorem p2292 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2292 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2292) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior2292) (dest:=prior962) (by decide +kernel) (p962 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨267296,1,167728⟩::prior2292) (dest:=prior965) (by decide +kernel) (p965 target)),(by simp)⟩)⟩)
def prior2293 : List Block := [⟨320,2,24768⟩,⟨2698,1,4047⟩,⟨516117,1,24639⟩]
private def next2293 : List Block := [⟨5152,1,3888⟩]
theorem p2293 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2293 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2293) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior2293) (dest:=prior963) (by decide +kernel) (p963 target)),(by simp)⟩)
def prior2303 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨33922,1,15171⟩]
private def next2303 : List Block := [⟨465448,1,220092⟩]
theorem p2303 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2303 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2303) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨465448,1,220092⟩::prior2303) (dest:=prior987) (by decide +kernel) (p987 target)),(by simp)⟩)
def prior2304 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨36362,1,13455⟩]
private def next2304 : List Block := [⟨463008,1,218224⟩]
theorem p2304 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2304 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2304) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨463008,1,218224⟩::prior2304) (dest:=prior988) (by decide +kernel) (p988 target)),(by simp)⟩)
def prior2305 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨427522,1,209539⟩]
private def next2305 : List Block := [⟨71848,1,21116⟩]
theorem p2305 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2305 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2305) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction2.act GAAction4.act) GAAction16.act) (prior:=⟨71848,1,21116⟩::prior2305) (dest:=prior988) (by decide +kernel) (p988 target)),(by simp)⟩)
def prior2306 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨429194,1,212303⟩]
private def next2306 : List Block := [⟨70176,1,23984⟩]
theorem p2306 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2306 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2306) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction2.act GAAction4.act) GAAction16.act) (prior:=⟨70176,1,23984⟩::prior2306) (dest:=prior987) (by decide +kernel) (p987 target)),(by simp)⟩)
def prior2307 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨492162,1,223683⟩]
private def next2307 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p2307 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2307 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2307) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior2307) (dest:=prior646) (by decide +kernel) (p646 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction16.act) (prior:=⟨5128,1,3852⟩::prior2307) (dest:=prior972) (by decide +kernel) (p972 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction16.act (prior:=⟨7208,1,2364⟩::prior2307) (dest:=prior979) (by decide +kernel) (p979 target)),(by simp)⟩)⟩)⟩)
def prior2308 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨494218,1,225231⟩]
private def next2308 : List Block := [⟨5152,1,3888⟩]
theorem p2308 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2308 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2308) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction16.act (prior:=⟨5152,1,3888⟩::prior2308) (dest:=prior973) (by decide +kernel) (p973 target)),(by simp)⟩)
def prior2313 : List Block := [⟨320,2,24768⟩,⟨131714,1,100803⟩,⟨385045,1,122943⟩]
private def next2313 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p2313 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2313 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2313) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior2313) (dest:=prior647) (by decide +kernel) (p647 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction16.act) (prior:=⟨5128,1,3852⟩::prior2313) (dest:=prior975) (by decide +kernel) (p975 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction16.act (prior:=⟨7208,1,2364⟩::prior2313) (dest:=prior980) (by decide +kernel) (p980 target)),(by simp)⟩)⟩)⟩)
def prior2315 : List Block := [⟨320,2,24768⟩,⟨133770,1,102351⟩,⟨385045,1,122943⟩]
private def next2315 : List Block := [⟨5152,1,3888⟩]
theorem p2315 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2315 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2315) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction16.act (prior:=⟨5152,1,3888⟩::prior2315) (dest:=prior977) (by decide +kernel) (p977 target)),(by simp)⟩)
def prior2319 : List Block := [⟨642,1,2499⟩,⟨2344,2,1788⟩,⟨24597,1,196671⟩]
theorem p2319 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2319 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior2320 : List Block := [⟨642,1,2499⟩,⟨2344,2,1788⟩,⟨57365,1,208959⟩]
theorem p2320 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2320 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior2321 : List Block := [⟨642,1,2499⟩,⟨2344,2,1788⟩,⟨253973,1,188479⟩]
theorem p2321 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2321 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior2322 : List Block := [⟨642,1,2499⟩,⟨2344,2,1788⟩,⟨516117,1,24639⟩]
private def next2322 : List Block := [⟨5184,1,28416⟩]
theorem p2322 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2322 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2322) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior2322) (dest:=prior993) (by decide +kernel) (p993 target)),(by simp)⟩)
def prior2323 : List Block := [⟨642,1,2499⟩,⟨2376,2,26316⟩,⟨24597,1,196671⟩]
theorem p2323 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2323 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p2323
