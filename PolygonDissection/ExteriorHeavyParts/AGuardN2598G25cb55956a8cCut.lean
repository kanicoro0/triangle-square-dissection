import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN1633G44c254d29a9dCut
import PolygonDissection.ExteriorHeavyParts.AGuardN1744G4531354ca7cdCut
import PolygonDissection.ExteriorHeavyParts.AGuardN1912G23e09421ea30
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
def prior2598 : List Block := [⟨1154,1,2883⟩,⟨57365,1,208959⟩,⟨196608,2,118784⟩]
theorem p2598 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2598 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t2 (by exact fun _ h => h))
def prior2599 : List Block := [⟨1154,1,2883⟩,⟨57365,1,208959⟩,⟨198952,2,120572⟩]
theorem p2599 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2599 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t2 (by exact fun _ h => h))
def prior2600 : List Block := [⟨1154,1,2883⟩,⟨57365,1,208959⟩,⟨461128,2,210636⟩]
theorem p2600 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2600 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t2 (by exact fun _ h => h))
def prior2603 : List Block := [⟨1154,1,2883⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p2603 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2603 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t2 (by exact fun _ h => h))
def prior2606 : List Block := [⟨1154,1,2883⟩,⟨133416,2,100092⟩,⟨385045,1,122943⟩]
theorem p2606 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2606 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t2 (by exact fun _ h => h))
def prior2607 : List Block := [⟨1154,1,2883⟩,⟨133448,2,124620⟩,⟨385045,1,122943⟩]
theorem p2607 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2607 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t2 (by exact fun _ h => h))
def prior2619 : List Block := [⟨1216,1,27456⟩,⟨24597,1,196671⟩,⟨33026,2,12483⟩]
private def next2619 : List Block := [⟨465448,1,220092⟩]
theorem p2619 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2619 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2619) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨465448,1,220092⟩::prior2619) (dest:=prior1924) (by decide +kernel) (p1924 target)),(by simp)⟩)
def prior2620 : List Block := [⟨1216,1,27456⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next2620 : List Block := [⟨2314,2,1743⟩,⟨2338,2,1779⟩,⟨4610,1,3459⟩,⟨6954,1,2943⟩]
theorem p2620 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2620 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next2620) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2314,2,1743⟩::prior2620) (dest:=prior1910) (by decide +kernel) (p1910 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction32.act (prior:=⟨2338,2,1779⟩::prior2620) (dest:=prior1910) (by decide +kernel) (p1910 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨4610,1,3459⟩::prior2620) (dest:=prior1838) (by decide +kernel) (p1838 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨6954,1,2943⟩::prior2620) (dest:=prior1914) (by decide +kernel) (p1914 target)),(by simp)⟩)⟩)⟩)⟩)
def prior2622 : List Block := [⟨1216,1,27456⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next2622 : List Block := [⟨2314,2,1743⟩,⟨2338,2,1779⟩,⟨4610,1,3459⟩,⟨6954,1,2943⟩]
theorem p2622 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2622 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next2622) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2314,2,1743⟩::prior2622) (dest:=prior1912) (by decide +kernel) (p1912 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction32.act (prior:=⟨2338,2,1779⟩::prior2622) (dest:=prior1912) (by decide +kernel) (p1912 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨4610,1,3459⟩::prior2622) (dest:=prior1841) (by decide +kernel) (p1841 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨6954,1,2943⟩::prior2622) (dest:=prior1915) (by decide +kernel) (p1915 target)),(by simp)⟩)⟩)⟩)⟩)
def prior2623 : List Block := [⟨1802,1,591⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
private def next2623 : List Block := [⟨465120,1,209520⟩]
theorem p2623 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2623 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2623) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨465120,1,209520⟩::prior2623) (dest:=prior1930) (by decide +kernel) (p1930 target)),(by simp)⟩)
def prior2624 : List Block := [⟨1802,1,591⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next2624 : List Block := [⟨6368,1,25200⟩]
theorem p2624 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2624 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2624) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨6368,1,25200⟩::prior2624) (dest:=prior1928) (by decide +kernel) (p1928 target)),(by simp)⟩)
def prior2625 : List Block := [⟨1802,1,591⟩,⟨57365,1,208959⟩,⟨196608,2,118784⟩]
private def next2625 : List Block := [⟨268512,1,189040⟩]
theorem p2625 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2625 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2625) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨268512,1,189040⟩::prior2625) (dest:=prior1931) (by decide +kernel) (p1931 target)),(by simp)⟩)
def prior2626 : List Block := [⟨1802,1,591⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next2626 : List Block := [⟨6368,1,25200⟩]
theorem p2626 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2626 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2626) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨6368,1,25200⟩::prior2626) (dest:=prior1929) (by decide +kernel) (p1929 target)),(by simp)⟩)
def prior2628 : List Block := [⟨1858,1,25155⟩,⟨24597,1,196671⟩,⟨34824,2,13836⟩]
private def next2628 : List Block := [⟨463008,1,218224⟩]
theorem p2628 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2628 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2628) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨463008,1,218224⟩::prior2628) (dest:=prior1933) (by decide +kernel) (p1933 target)),(by simp)⟩)
def prior2629 : List Block := [⟨1858,1,25155⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next2629 : List Block := [⟨6312,1,636⟩]
theorem p2629 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2629 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2629) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨6312,1,636⟩::prior2629) (dest:=prior1928) (by decide +kernel) (p1928 target)),(by simp)⟩)
def prior2631 : List Block := [⟨1858,1,25155⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next2631 : List Block := [⟨6312,1,636⟩]
theorem p2631 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2631 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2631) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨6312,1,636⟩::prior2631) (dest:=prior1929) (by decide +kernel) (p1929 target)),(by simp)⟩)
def prior2632 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨33440,1,14832⟩]
private def next2632 : List Block := [⟨463936,1,212736⟩]
theorem p2632 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2632 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2632) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨463936,1,212736⟩::prior2632) (dest:=prior1939) (by decide +kernel) (p1939 target)),(by simp)⟩)
def prior2633 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨33952,1,15216⟩]
private def next2633 : List Block := [⟨463424,1,212352⟩]
theorem p2633 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2633 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2633) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨463424,1,212352⟩::prior2633) (dest:=prior1940) (by decide +kernel) (p1940 target)),(by simp)⟩)
def prior2634 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨99872,1,25264⟩]
private def next2634 : List Block := [⟨397504,1,222272⟩]
theorem p2634 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2634 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2634) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨397504,1,222272⟩::prior2634) (dest:=prior1943) (by decide +kernel) (p1943 target)),(by simp)⟩)
def prior2635 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨394784,1,197296⟩]
private def next2635 : List Block := [⟨37056,1,21568⟩,⟨69824,1,13376⟩,⟨102592,1,1088⟩]
theorem p2635 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2635 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2635) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨37056,1,21568⟩::prior2635) (dest:=prior1941) (by decide +kernel) (p1941 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction2.act GAAction4.act) (prior:=⟨69824,1,13376⟩::prior2635) (dest:=prior1941) (by decide +kernel) (p1941 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨102592,1,1088⟩::prior2635) (dest:=prior1944) (by decide +kernel) (p1944 target)),(by simp)⟩)⟩)⟩)
def prior2636 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨427552,1,209584⟩]
private def next2636 : List Block := [⟨69824,1,13376⟩]
theorem p2636 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2636 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2636) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction2.act GAAction4.act) (prior:=⟨69824,1,13376⟩::prior2636) (dest:=prior1942) (by decide +kernel) (p1942 target)),(by simp)⟩)
def prior2637 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨492192,1,223728⟩]
private def next2637 : List Block := [⟨5184,1,28416⟩]
theorem p2637 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2637 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2637) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨5184,1,28416⟩::prior2637) (dest:=prior1654) (by decide +kernel) (p1654 target)),(by simp)⟩)
def prior2638 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨492704,1,224112⟩]
private def next2638 : List Block := [⟨4672,1,28032⟩]
theorem p2638 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2638 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2638) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨4672,1,28032⟩::prior2638) (dest:=prior1911) (by decide +kernel) (p1911 target)),(by simp)⟩)
def prior2639 : List Block := [⟨2314,2,1743⟩,⟨57365,1,208959⟩,⟨197280,1,121328⟩]
private def next2639 : List Block := [⟨267328,1,192256⟩]
theorem p2639 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2639 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2639) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction1.act GAAction8.act) (prior:=⟨267328,1,192256⟩::prior2639) (dest:=prior1947) (by decide +kernel) (p1947 target)),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p2639
