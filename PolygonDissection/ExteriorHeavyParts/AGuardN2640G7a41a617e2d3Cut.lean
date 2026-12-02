import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN1205G290b481632d3Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN1633G44c254d29a9dCut
import PolygonDissection.ExteriorHeavyParts.AGuardN1744G4531354ca7cdCut
import PolygonDissection.ExteriorHeavyParts.AGuardN1912G23e09421ea30
import PolygonDissection.ExteriorHeavyParts.AGuardN1949G7d9f9ae3f752Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN646G1501bb07c053Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN925G351e262ff06aCut
import PolygonDissection.ExteriorHeavyParts.APivotCut3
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
def prior2640 : List Block := [⟨2314,2,1743⟩,⟨57365,1,208959⟩,⟨197792,1,121712⟩]
private def next2640 : List Block := [⟨266816,1,191872⟩]
theorem p2640 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2640 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2640) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction1.act GAAction4.act) (prior:=⟨266816,1,191872⟩::prior2640) (dest:=prior1949) (by decide +kernel) (p1949 target)),(by simp)⟩)
def prior2641 : List Block := [⟨2314,2,1743⟩,⟨57365,1,208959⟩,⟨394784,1,197296⟩]
private def next2641 : List Block := [⟨69824,1,13376⟩]
theorem p2641 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2641 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2641) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction2.act GAAction4.act) (prior:=⟨69824,1,13376⟩::prior2641) (dest:=prior1945) (by decide +kernel) (p1945 target)),(by simp)⟩)
def prior2642 : List Block := [⟨2314,2,1743⟩,⟨131744,1,100848⟩,⟨385045,1,122943⟩]
private def next2642 : List Block := [⟨5184,1,28416⟩]
theorem p2642 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2642 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2642) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨5184,1,28416⟩::prior2642) (dest:=prior1656) (by decide +kernel) (p1656 target)),(by simp)⟩)
def prior2643 : List Block := [⟨2314,2,1743⟩,⟨132256,1,101232⟩,⟨385045,1,122943⟩]
private def next2643 : List Block := [⟨4672,1,28032⟩]
theorem p2643 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2643 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2643) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨4672,1,28032⟩::prior2643) (dest:=prior1913) (by decide +kernel) (p1913 target)),(by simp)⟩)
def prior2644 : List Block := [⟨2370,2,26307⟩,⟨24597,1,196671⟩,⟨99848,1,25228⟩]
private def next2644 : List Block := [⟨397472,1,197744⟩]
theorem p2644 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2644 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2644) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨397472,1,197744⟩::prior2644) (dest:=prior1950) (by decide +kernel) (p1950 target)),(by simp)⟩)
def prior2645 : List Block := [⟨2370,2,26307⟩,⟨24597,1,196671⟩,⟨394760,1,197260⟩]
private def next2645 : List Block := [⟨102560,1,25712⟩]
theorem p2645 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2645 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2645) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction4.act GAAction16.act) GAAction32.act) (prior:=⟨102560,1,25712⟩::prior2645) (dest:=prior1950) (by decide +kernel) (p1950 target)),(by simp)⟩)
def prior2646 : List Block := [⟨2370,2,26307⟩,⟨24597,1,196671⟩,⟨492168,1,223692⟩]
private def next2646 : List Block := [⟨5152,1,3888⟩]
theorem p2646 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2646 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2646) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior2646) (dest:=prior1007) (by decide +kernel) (p1007 target)),(by simp)⟩)
def prior2647 : List Block := [⟨2370,2,26307⟩,⟨24597,1,196671⟩,⟨492680,1,224076⟩]
private def next2647 : List Block := [⟨4640,1,3504⟩]
theorem p2647 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2647 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2647) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction4.act GAAction32.act) (prior:=⟨4640,1,3504⟩::prior2647) (dest:=prior1782) (by decide +kernel) (p1782 target)),(by simp)⟩)
def prior2648 : List Block := [⟨2370,2,26307⟩,⟨131720,1,100812⟩,⟨385045,1,122943⟩]
private def next2648 : List Block := [⟨5152,1,3888⟩]
theorem p2648 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2648 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2648) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior2648) (dest:=prior1009) (by decide +kernel) (p1009 target)),(by simp)⟩)
def prior2649 : List Block := [⟨2370,2,26307⟩,⟨132232,1,101196⟩,⟨385045,1,122943⟩]
private def next2649 : List Block := [⟨4640,1,3504⟩]
theorem p2649 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2649 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2649) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction4.act GAAction32.act) (prior:=⟨4640,1,3504⟩::prior2649) (dest:=prior1784) (by decide +kernel) (p1784 target)),(by simp)⟩)
def prior2667 : List Block := [⟨2698,1,4047⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
theorem p2667 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2667 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t3 (by exact fun _ h => h))
def prior2668 : List Block := [⟨2698,1,4047⟩,⟨24597,1,196671⟩,⟨33056,2,12528⟩]
theorem p2668 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2668 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t3 (by exact fun _ h => h))
def prior2669 : List Block := [⟨2698,1,4047⟩,⟨24597,1,196671⟩,⟨426304,2,217280⟩]
theorem p2669 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2669 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t3 (by exact fun _ h => h))
def prior2670 : List Block := [⟨2698,1,4047⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p2670 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2670 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t3 (by exact fun _ h => h))
def prior2671 : List Block := [⟨2698,1,4047⟩,⟨24597,1,196671⟩,⟨491808,2,221424⟩]
theorem p2671 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2671 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t3 (by exact fun _ h => h))
def prior2672 : List Block := [⟨2698,1,4047⟩,⟨24597,1,196671⟩,⟨491840,2,196800⟩]
theorem p2672 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2672 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t3 (by exact fun _ h => h))
def prior2684 : List Block := [⟨2698,1,4047⟩,⟨57365,1,208959⟩,⟨131392,2,123072⟩]
private def next2684 : List Block := [⟨5152,1,3888⟩,⟨332832,1,188208⟩]
theorem p2684 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2684 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2684) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior2684) (dest:=prior1203) (by decide +kernel) (p1203 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨332832,1,188208⟩::prior2684) (dest:=prior1995) (by decide +kernel) (p1995 target)),(by simp)⟩)⟩)
def prior2685 : List Block := [⟨2698,1,4047⟩,⟨57365,1,208959⟩,⟨196608,2,118784⟩]
private def next2685 : List Block := [⟨288,2,240⟩,⟨5152,1,3888⟩,⟨267616,1,192496⟩]
theorem p2685 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2685 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2685) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction16.act (prior:=⟨288,2,240⟩::prior2685) (dest:=prior656) (by decide +kernel) (p656 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior2685) (dest:=prior1204) (by decide +kernel) (p1204 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨267616,1,192496⟩::prior2685) (dest:=prior1998) (by decide +kernel) (p1998 target)),(by simp)⟩)⟩)⟩)
def prior2686 : List Block := [⟨2698,1,4047⟩,⟨57365,1,208959⟩,⟨196896,2,119024⟩]
private def next2686 : List Block := [⟨267328,1,192256⟩]
theorem p2686 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2686 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2686) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨267328,1,192256⟩::prior2686) (dest:=prior1997) (by decide +kernel) (p1997 target)),(by simp)⟩)
def prior2687 : List Block := [⟨2698,1,4047⟩,⟨57365,1,208959⟩,⟨459072,2,209088⟩]
private def next2687 : List Block := [⟨5152,1,3888⟩]
theorem p2687 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2687 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2687) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior2687) (dest:=prior1205) (by decide +kernel) (p1205 target)),(by simp)⟩)
def prior2690 : List Block := [⟨2698,1,4047⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next2690 : List Block := [⟨288,2,240⟩,⟨5152,1,3888⟩,⟨5472,1,28656⟩]
theorem p2690 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2690 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2690) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction16.act (prior:=⟨288,2,240⟩::prior2690) (dest:=prior658) (by decide +kernel) (p658 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior2690) (dest:=prior1207) (by decide +kernel) (p1207 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5472,1,28656⟩::prior2690) (dest:=prior1952) (by decide +kernel) (p1952 target)),(by simp)⟩)⟩)⟩)
def prior2693 : List Block := [⟨2698,1,4047⟩,⟨131360,2,98544⟩,⟨385045,1,122943⟩]
private def next2693 : List Block := [⟨5184,1,28416⟩]
theorem p2693 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2693 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2693) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨5184,1,28416⟩::prior2693) (dest:=prior1666) (by decide +kernel) (p1666 target)),(by simp)⟩)
def prior2694 : List Block := [⟨2698,1,4047⟩,⟨131392,2,123072⟩,⟨385045,1,122943⟩]
private def next2694 : List Block := [⟨5152,1,3888⟩]
theorem p2694 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2694 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2694) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior2694) (dest:=prior1209) (by decide +kernel) (p1209 target)),(by simp)⟩)
def prior2707 : List Block := [⟨2754,1,28611⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next2707 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2707 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2707 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2707) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction16.act) (prior:=⟨264,2,204⟩::prior2707) (dest:=prior663) (by decide +kernel) (p663 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨5128,1,3852⟩::prior2707) (dest:=prior1221) (by decide +kernel) (p1221 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5416,1,4092⟩::prior2707) (dest:=prior1951) (by decide +kernel) (p1951 target)),(by simp)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p2707
