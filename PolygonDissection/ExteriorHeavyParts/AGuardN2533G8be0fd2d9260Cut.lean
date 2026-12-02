import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN1205G290b481632d3Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN1633G44c254d29a9dCut
import PolygonDissection.ExteriorHeavyParts.AGuardN1744G4531354ca7cdCut
import PolygonDissection.ExteriorHeavyParts.AGuardN601G490cb42deb52Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN736G091cbdbc7d11Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN925G351e262ff06aCut
import PolygonDissection.ExteriorHeavyParts.APivotCut3
import PolygonDissection.ExteriorHeavyParts.APivotCut5
import PolygonDissection.ExteriorHeavyParts.APivotCut7
import PolygonDissection.ExteriorHeavyParts.GAAction1
import PolygonDissection.ExteriorHeavyParts.GAAction16
import PolygonDissection.ExteriorHeavyParts.GAAction32
import PolygonDissection.ExteriorHeavyParts.GAAction8
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2533 : List Block := [⟨704,1,27072⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next2533 : List Block := [⟨258,2,195⟩,⟨2050,2,1539⟩,⟨2314,2,1743⟩,⟨2338,2,1779⟩,⟨5122,1,3843⟩,⟨5386,1,4047⟩,⟨5410,1,4083⟩,⟨7178,1,2319⟩,⟨7202,1,2355⟩,⟨7466,1,2559⟩]
theorem p2533 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2533 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next2533) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,195⟩::prior2533) (dest:=prior622) (by decide +kernel) (p622 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨2050,2,1539⟩::prior2533) (dest:=prior778) (by decide +kernel) (p778 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2314,2,1743⟩::prior2533) (dest:=prior1653) (by decide +kernel) (p1653 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction32.act (prior:=⟨2338,2,1779⟩::prior2533) (dest:=prior1653) (by decide +kernel) (p1653 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨5122,1,3843⟩::prior2533) (dest:=prior1162) (by decide +kernel) (p1162 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5386,1,4047⟩::prior2533) (dest:=prior1661) (by decide +kernel) (p1661 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction32.act (prior:=⟨5410,1,4083⟩::prior2533) (dest:=prior1661) (by decide +kernel) (p1661 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7178,1,2319⟩::prior2533) (dest:=prior1674) (by decide +kernel) (p1674 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction32.act (prior:=⟨7202,1,2355⟩::prior2533) (dest:=prior1674) (by decide +kernel) (p1674 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7466,1,2559⟩::prior2533) (dest:=prior1681) (by decide +kernel) (p1681 target)),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior2534 : List Block := [⟨704,1,27072⟩,⟨24597,1,196671⟩,⟨491778,2,221379⟩]
private def next2534 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p2534 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2534 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2534) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior2534) (dest:=prior779) (by decide +kernel) (p779 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨5128,1,3852⟩::prior2534) (dest:=prior1163) (by decide +kernel) (p1163 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction16.act (prior:=⟨7208,1,2364⟩::prior2534) (dest:=prior1675) (by decide +kernel) (p1675 target)),(by simp)⟩)⟩)⟩)
def prior2536 : List Block := [⟨704,1,27072⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next2536 : List Block := [⟨258,2,195⟩,⟨2050,2,1539⟩,⟨2314,2,1743⟩,⟨2338,2,1779⟩,⟨5122,1,3843⟩,⟨5386,1,4047⟩,⟨5410,1,4083⟩,⟨7178,1,2319⟩,⟨7202,1,2355⟩,⟨7466,1,2559⟩]
theorem p2536 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2536 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next2536) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,195⟩::prior2536) (dest:=prior627) (by decide +kernel) (p627 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨2050,2,1539⟩::prior2536) (dest:=prior783) (by decide +kernel) (p783 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2314,2,1743⟩::prior2536) (dest:=prior1655) (by decide +kernel) (p1655 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction32.act (prior:=⟨2338,2,1779⟩::prior2536) (dest:=prior1655) (by decide +kernel) (p1655 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨5122,1,3843⟩::prior2536) (dest:=prior1169) (by decide +kernel) (p1169 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5386,1,4047⟩::prior2536) (dest:=prior1664) (by decide +kernel) (p1664 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction32.act (prior:=⟨5410,1,4083⟩::prior2536) (dest:=prior1664) (by decide +kernel) (p1664 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7178,1,2319⟩::prior2536) (dest:=prior1677) (by decide +kernel) (p1677 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction32.act (prior:=⟨7202,1,2355⟩::prior2536) (dest:=prior1677) (by decide +kernel) (p1677 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7466,1,2559⟩::prior2536) (dest:=prior1682) (by decide +kernel) (p1682 target)),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior2538 : List Block := [⟨704,1,27072⟩,⟨131330,2,98499⟩,⟨385045,1,122943⟩]
private def next2538 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p2538 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2538 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2538) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior2538) (dest:=prior786) (by decide +kernel) (p786 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨5128,1,3852⟩::prior2538) (dest:=prior1173) (by decide +kernel) (p1173 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction16.act (prior:=⟨7208,1,2364⟩::prior2538) (dest:=prior1679) (by decide +kernel) (p1679 target)),(by simp)⟩)⟩)⟩)
def prior2540 : List Block := [⟨906,1,2319⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
private def next2540 : List Block := [⟨2080,2,1584⟩,⟨5152,1,3888⟩,⟨466016,1,211248⟩]
theorem p2540 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2540 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2540) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨2080,2,1584⟩::prior2540) (dest:=prior790) (by decide +kernel) (p790 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior2540) (dest:=prior1239) (by decide +kernel) (p1239 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨466016,1,211248⟩::prior2540) (dest:=prior1745) (by decide +kernel) (p1745 target)),(by simp)⟩)⟩)⟩)
def prior2541 : List Block := [⟨906,1,2319⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next2541 : List Block := [⟨2080,2,1584⟩,⟨5152,1,3888⟩,⟨7264,1,26928⟩]
theorem p2541 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2541 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2541) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨2080,2,1584⟩::prior2541) (dest:=prior792) (by decide +kernel) (p792 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior2541) (dest:=prior1241) (by decide +kernel) (p1241 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7264,1,26928⟩::prior2541) (dest:=prior1715) (by decide +kernel) (p1715 target)),(by simp)⟩)⟩)⟩)
def prior2542 : List Block := [⟨906,1,2319⟩,⟨57365,1,208959⟩,⟨196608,2,118784⟩]
private def next2542 : List Block := [⟨2080,2,1584⟩,⟨5152,1,3888⟩,⟨269408,1,190768⟩]
theorem p2542 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2542 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2542) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨2080,2,1584⟩::prior2542) (dest:=prior795) (by decide +kernel) (p795 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior2542) (dest:=prior1252) (by decide +kernel) (p1252 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨269408,1,190768⟩::prior2542) (dest:=prior1760) (by decide +kernel) (p1760 target)),(by simp)⟩)⟩)⟩)
def prior2543 : List Block := [⟨906,1,2319⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next2543 : List Block := [⟨2080,2,1584⟩,⟨5152,1,3888⟩,⟨7264,1,26928⟩]
theorem p2543 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2543 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2543) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨2080,2,1584⟩::prior2543) (dest:=prior797) (by decide +kernel) (p797 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior2543) (dest:=prior1255) (by decide +kernel) (p1255 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7264,1,26928⟩::prior2543) (dest:=prior1716) (by decide +kernel) (p1716 target)),(by simp)⟩)⟩)⟩)
def prior2544 : List Block := [⟨962,1,26883⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next2544 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p2544 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2544 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2544) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior2544) (dest:=prior799) (by decide +kernel) (p799 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨5128,1,3852⟩::prior2544) (dest:=prior1269) (by decide +kernel) (p1269 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨7208,1,2364⟩::prior2544) (dest:=prior1715) (by decide +kernel) (p1715 target)),(by simp)⟩)⟩)⟩)
def prior2545 : List Block := [⟨962,1,26883⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next2545 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p2545 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2545 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2545) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior2545) (dest:=prior801) (by decide +kernel) (p801 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨5128,1,3852⟩::prior2545) (dest:=prior1272) (by decide +kernel) (p1272 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨7208,1,2364⟩::prior2545) (dest:=prior1716) (by decide +kernel) (p1716 target)),(by simp)⟩)⟩)⟩)
def prior2546 : List Block := [⟨1154,1,2883⟩,⟨2344,2,1788⟩,⟨24597,1,196671⟩]
theorem p2546 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2546 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior2547 : List Block := [⟨1154,1,2883⟩,⟨2344,2,1788⟩,⟨57365,1,208959⟩]
theorem p2547 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2547 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t2 (by exact fun _ h => h))
def prior2548 : List Block := [⟨1154,1,2883⟩,⟨2344,2,1788⟩,⟨253973,1,188479⟩]
theorem p2548 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2548 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t2 (by exact fun _ h => h))
def prior2549 : List Block := [⟨1154,1,2883⟩,⟨2344,2,1788⟩,⟨516117,1,24639⟩]
private def next2549 : List Block := [⟨4672,1,28032⟩]
theorem p2549 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2549 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2549) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4672,1,28032⟩::prior2549) (dest:=prior1768) (by decide +kernel) (p1768 target)),(by simp)⟩)
def prior2550 : List Block := [⟨1154,1,2883⟩,⟨2376,2,26316⟩,⟨24597,1,196671⟩]
theorem p2550 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2550 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior2551 : List Block := [⟨1154,1,2883⟩,⟨2376,2,26316⟩,⟨253973,1,188479⟩]
theorem p2551 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2551 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t2 (by exact fun _ h => h))
def prior2552 : List Block := [⟨1154,1,2883⟩,⟨2376,2,26316⟩,⟨516117,1,24639⟩]
private def next2552 : List Block := [⟨4640,1,3504⟩]
theorem p2552 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2552 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2552) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior2552) (dest:=prior1780) (by decide +kernel) (p1780 target)),(by simp)⟩)
def prior2577 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
theorem p2577 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2577 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior2578 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨35112,2,14076⟩]
theorem p2578 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2578 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior2579 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨428360,2,218828⟩]
theorem p2579 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2579 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior2580 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p2580 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2580 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior2581 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨493864,2,222972⟩]
theorem p2581 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2581 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior2582 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨493896,2,198348⟩]
theorem p2582 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2582 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior2597 : List Block := [⟨1154,1,2883⟩,⟨57365,1,208959⟩,⟨133448,2,124620⟩]
theorem p2597 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2597 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t2 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p2597
