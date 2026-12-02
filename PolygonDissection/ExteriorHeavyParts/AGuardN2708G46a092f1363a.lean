import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN1205G290b481632d3Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN1633G44c254d29a9dCut
import PolygonDissection.ExteriorHeavyParts.AGuardN1744G4531354ca7cdCut
import PolygonDissection.ExteriorHeavyParts.AGuardN1912G23e09421ea30
import PolygonDissection.ExteriorHeavyParts.AGuardN1949G7d9f9ae3f752Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN646G1501bb07c053Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN802G19a106278898
import PolygonDissection.ExteriorHeavyParts.GAAction1
import PolygonDissection.ExteriorHeavyParts.GAAction16
import PolygonDissection.ExteriorHeavyParts.GAAction32
import PolygonDissection.ExteriorHeavyParts.GAAction4
import PolygonDissection.ExteriorHeavyParts.GAAction8
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2708 : List Block := [⟨2754,1,28611⟩,⟨24597,1,196671⟩,⟨491784,2,221388⟩]
private def next2708 : List Block := [⟨5152,1,3888⟩]
theorem p2708 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2708 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2708) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior2708) (dest:=prior1222) (by decide +kernel) (p1222 target)),(by simp)⟩)
def prior2710 : List Block := [⟨2754,1,28611⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next2710 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2710 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2710 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2710) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction16.act) (prior:=⟨264,2,204⟩::prior2710) (dest:=prior665) (by decide +kernel) (p665 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨5128,1,3852⟩::prior2710) (dest:=prior1224) (by decide +kernel) (p1224 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5416,1,4092⟩::prior2710) (dest:=prior1952) (by decide +kernel) (p1952 target)),(by simp)⟩)⟩)⟩)
def prior2712 : List Block := [⟨2754,1,28611⟩,⟨131336,2,98508⟩,⟨385045,1,122943⟩]
private def next2712 : List Block := [⟨5152,1,3888⟩]
theorem p2712 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2712 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2712) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior2712) (dest:=prior1226) (by decide +kernel) (p1226 target)),(by simp)⟩)
def prior2714 : List Block := [⟨2986,1,3903⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
private def next2714 : List Block := [⟨463936,1,212736⟩]
theorem p2714 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2714 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2714) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨463936,1,212736⟩::prior2714) (dest:=prior2006) (by decide +kernel) (p2006 target)),(by simp)⟩)
def prior2715 : List Block := [⟨2986,1,3903⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next2715 : List Block := [⟨5184,1,28416⟩]
theorem p2715 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2715 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2715) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨5184,1,28416⟩::prior2715) (dest:=prior1681) (by decide +kernel) (p1681 target)),(by simp)⟩)
def prior2716 : List Block := [⟨2986,1,3903⟩,⟨57365,1,208959⟩,⟨196608,2,118784⟩]
private def next2716 : List Block := [⟨267328,1,192256⟩]
theorem p2716 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2716 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2716) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨267328,1,192256⟩::prior2716) (dest:=prior2007) (by decide +kernel) (p2007 target)),(by simp)⟩)
def prior2717 : List Block := [⟨2986,1,3903⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next2717 : List Block := [⟨5184,1,28416⟩]
theorem p2717 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2717 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2717) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨5184,1,28416⟩::prior2717) (dest:=prior1682) (by decide +kernel) (p1682 target)),(by simp)⟩)
def prior2718 : List Block := [⟨3018,1,28431⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next2718 : List Block := [⟨5152,1,3888⟩]
theorem p2718 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2718 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2718) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior2718) (dest:=prior1276) (by decide +kernel) (p1276 target)),(by simp)⟩)
def prior2719 : List Block := [⟨3018,1,28431⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next2719 : List Block := [⟨5152,1,3888⟩]
theorem p2719 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2719 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2719) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior2719) (dest:=prior1277) (by decide +kernel) (p1277 target)),(by simp)⟩)
def prior2720 : List Block := [⟨3498,1,3519⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
private def next2720 : List Block := [⟨463424,1,212352⟩]
theorem p2720 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2720 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2720) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨463424,1,212352⟩::prior2720) (dest:=prior2008) (by decide +kernel) (p2008 target)),(by simp)⟩)
def prior2721 : List Block := [⟨3498,1,3519⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next2721 : List Block := [⟨4672,1,28032⟩]
theorem p2721 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2721 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2721) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨4672,1,28032⟩::prior2721) (dest:=prior1914) (by decide +kernel) (p1914 target)),(by simp)⟩)
def prior2722 : List Block := [⟨3498,1,3519⟩,⟨57365,1,208959⟩,⟨196608,2,118784⟩]
private def next2722 : List Block := [⟨266816,1,191872⟩]
theorem p2722 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2722 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2722) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨266816,1,191872⟩::prior2722) (dest:=prior2009) (by decide +kernel) (p2009 target)),(by simp)⟩)
def prior2723 : List Block := [⟨3498,1,3519⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next2723 : List Block := [⟨4672,1,28032⟩]
theorem p2723 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2723 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2723) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨4672,1,28032⟩::prior2723) (dest:=prior1915) (by decide +kernel) (p1915 target)),(by simp)⟩)
def prior2724 : List Block := [⟨3530,1,28047⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next2724 : List Block := [⟨4640,1,3504⟩]
theorem p2724 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2724 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2724) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction4.act GAAction16.act) (prior:=⟨4640,1,3504⟩::prior2724) (dest:=prior1845) (by decide +kernel) (p1845 target)),(by simp)⟩)
def prior2725 : List Block := [⟨3530,1,28047⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next2725 : List Block := [⟨4640,1,3504⟩]
theorem p2725 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2725 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2725) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction4.act GAAction16.act) (prior:=⟨4640,1,3504⟩::prior2725) (dest:=prior1846) (by decide +kernel) (p1846 target)),(by simp)⟩)
def prior2956 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨67010,1,15235⟩]
private def next2956 : List Block := [⟨399912,1,199612⟩]
theorem p2956 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2956 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2956) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨399912,1,199612⟩::prior2956) (dest:=prior2149) (by decide +kernel) (p2149 target)),(by simp)⟩)
def prior2957 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨67136,1,12928⟩]
private def next2957 : List Block := [⟨2314,2,1743⟩,⟨2338,2,1779⟩,⟨397442,1,197699⟩,⟨399786,1,197311⟩]
theorem p2957 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2957 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next2957) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2314,2,1743⟩::prior2957) (dest:=prior1935) (by decide +kernel) (p1935 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction32.act (prior:=⟨2338,2,1779⟩::prior2957) (dest:=prior1935) (by decide +kernel) (p1935 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨397442,1,197699⟩::prior2957) (dest:=prior2150) (by decide +kernel) (p2150 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨399786,1,197311⟩::prior2957) (dest:=prior2151) (by decide +kernel) (p2151 target)),(by simp)⟩)⟩)⟩)⟩)
def prior2958 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨69450,1,13391⟩]
private def next2958 : List Block := [⟨397472,1,197744⟩]
theorem p2958 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2958 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2958) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨397472,1,197744⟩::prior2958) (dest:=prior2152) (by decide +kernel) (p2152 target)),(by simp)⟩)
def prior2959 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨394634,1,199567⟩]
private def next2959 : List Block := [⟨72288,1,15280⟩]
theorem p2959 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2959 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2959) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction4.act GAAction8.act) GAAction16.act) (prior:=⟨72288,1,15280⟩::prior2959) (dest:=prior2149) (by decide +kernel) (p2149 target)),(by simp)⟩)
def prior2960 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨394754,1,197251⟩]
private def next2960 : List Block := [⟨2344,2,1788⟩,⟨72168,1,12988⟩]
theorem p2960 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2960 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2960) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction16.act (prior:=⟨2344,2,1788⟩::prior2960) (dest:=prior1936) (by decide +kernel) (p1936 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction4.act GAAction16.act) (prior:=⟨72168,1,12988⟩::prior2960) (dest:=prior2152) (by decide +kernel) (p2152 target)),(by simp)⟩)⟩)
def prior2961 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨397098,1,197759⟩]
private def next2961 : List Block := [⟨69824,1,13376⟩]
theorem p2961 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2961 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2961) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨69824,1,13376⟩::prior2961) (dest:=prior2151) (by decide +kernel) (p2151 target)),(by simp)⟩)
def prior2962 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨459456,1,211392⟩]
private def next2962 : List Block := [⟨258,2,195⟩,⟨2050,2,1539⟩,⟨2314,2,1743⟩,⟨2338,2,1779⟩,⟨5122,1,3843⟩,⟨5386,1,4047⟩,⟨5410,1,4083⟩,⟨7178,1,2319⟩,⟨7202,1,2355⟩,⟨7466,1,2559⟩]
theorem p2962 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2962 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next2962) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,195⟩::prior2962) (dest:=prior881) (by decide +kernel) (p881 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨2050,2,1539⟩::prior2962) (dest:=prior883) (by decide +kernel) (p883 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2314,2,1743⟩::prior2962) (dest:=prior1937) (by decide +kernel) (p1937 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction32.act (prior:=⟨2338,2,1779⟩::prior2962) (dest:=prior1937) (by decide +kernel) (p1937 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨5122,1,3843⟩::prior2962) (dest:=prior1540) (by decide +kernel) (p1540 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨5386,1,4047⟩::prior2962) (dest:=prior1982) (by decide +kernel) (p1982 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction32.act) (prior:=⟨5410,1,4083⟩::prior2962) (dest:=prior1982) (by decide +kernel) (p1982 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨7178,1,2319⟩::prior2962) (dest:=prior1744) (by decide +kernel) (p1744 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction32.act) (prior:=⟨7202,1,2355⟩::prior2962) (dest:=prior1744) (by decide +kernel) (p1744 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨7466,1,2559⟩::prior2962) (dest:=prior2006) (by decide +kernel) (p2006 target)),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior2963 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨459714,1,211203⟩]
private def next2963 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p2963 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2963 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2963) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior2963) (dest:=prior884) (by decide +kernel) (p884 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨5128,1,3852⟩::prior2963) (dest:=prior1542) (by decide +kernel) (p1542 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨7208,1,2364⟩::prior2963) (dest:=prior1745) (by decide +kernel) (p1745 target)),(by simp)⟩)⟩)⟩)
def prior2964 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨459968,1,211776⟩]
private def next2964 : List Block := [⟨2314,2,1743⟩,⟨2338,2,1779⟩,⟨4610,1,3459⟩,⟨6954,1,2943⟩]
theorem p2964 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2964 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next2964) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2314,2,1743⟩::prior2964) (dest:=prior1938) (by decide +kernel) (p1938 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction32.act (prior:=⟨2338,2,1779⟩::prior2964) (dest:=prior1938) (by decide +kernel) (p1938 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨4610,1,3459⟩::prior2964) (dest:=prior1888) (by decide +kernel) (p1888 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨6954,1,2943⟩::prior2964) (dest:=prior2008) (by decide +kernel) (p2008 target)),(by simp)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p2964
