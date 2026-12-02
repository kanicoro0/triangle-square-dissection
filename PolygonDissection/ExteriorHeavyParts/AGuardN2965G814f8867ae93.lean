import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN1205G290b481632d3Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN1633G44c254d29a9dCut
import PolygonDissection.ExteriorHeavyParts.AGuardN1744G4531354ca7cdCut
import PolygonDissection.ExteriorHeavyParts.AGuardN1912G23e09421ea30
import PolygonDissection.ExteriorHeavyParts.AGuardN1949G7d9f9ae3f752Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN802G19a106278898
import PolygonDissection.ExteriorHeavyParts.GAAction16
import PolygonDissection.ExteriorHeavyParts.GAAction2
import PolygonDissection.ExteriorHeavyParts.GAAction32
import PolygonDissection.ExteriorHeavyParts.GAAction4
import PolygonDissection.ExteriorHeavyParts.GAAction8
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2965 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨460610,1,209475⟩]
private def next2965 : List Block := [⟨6312,1,636⟩]
theorem p2965 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2965 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2965) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨6312,1,636⟩::prior2965) (dest:=prior1930) (by decide +kernel) (p1930 target)),(by simp)⟩)
def prior2966 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨461506,1,212931⟩]
private def next2966 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2966 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2966 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2966) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction16.act) (prior:=⟨264,2,204⟩::prior2966) (dest:=prior882) (by decide +kernel) (p882 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨5128,1,3852⟩::prior2966) (dest:=prior1541) (by decide +kernel) (p1541 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5416,1,4092⟩::prior2966) (dest:=prior1983) (by decide +kernel) (p1983 target)),(by simp)⟩)⟩)⟩)
def prior2967 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨461770,1,212751⟩]
private def next2967 : List Block := [⟨5152,1,3888⟩]
theorem p2967 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2967 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2967) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior2967) (dest:=prior1543) (by decide +kernel) (p1543 target)),(by simp)⟩)
def prior2968 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨462282,1,212367⟩]
private def next2968 : List Block := [⟨4640,1,3504⟩]
theorem p2968 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2968 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2968) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction4.act GAAction16.act) (prior:=⟨4640,1,3504⟩::prior2968) (dest:=prior1889) (by decide +kernel) (p1889 target)),(by simp)⟩)
def prior2969 : List Block := [⟨24597,1,196671⟩,⟨33026,2,12483⟩,⟨66696,1,23372⟩]
private def next2969 : List Block := [⟨399968,1,224176⟩]
theorem p2969 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2969 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2969) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨399968,1,224176⟩::prior2969) (dest:=prior2153) (by decide +kernel) (p2153 target)),(by simp)⟩)
def prior2970 : List Block := [⟨24597,1,196671⟩,⟨33026,2,12483⟩,⟨69160,1,21692⟩]
private def next2970 : List Block := [⟨397504,1,222272⟩]
theorem p2970 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2970 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2970) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨397504,1,222272⟩::prior2970) (dest:=prior2154) (by decide +kernel) (p2154 target)),(by simp)⟩)
def prior2971 : List Block := [⟨24597,1,196671⟩,⟨33026,2,12483⟩,⟨394816,1,221824⟩]
private def next2971 : List Block := [⟨71848,1,21116⟩]
theorem p2971 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2971 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2971) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨71848,1,21116⟩::prior2971) (dest:=prior2154) (by decide +kernel) (p2154 target)),(by simp)⟩)
def prior2972 : List Block := [⟨24597,1,196671⟩,⟨33026,2,12483⟩,⟨396488,1,224588⟩]
private def next2972 : List Block := [⟨70176,1,23984⟩]
theorem p2972 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2972 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2972) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction4.act GAAction16.act) GAAction32.act) (prior:=⟨70176,1,23984⟩::prior2972) (dest:=prior2153) (by decide +kernel) (p2153 target)),(by simp)⟩)
def prior2973 : List Block := [⟨24597,1,196671⟩,⟨33026,2,12483⟩,⟨459456,1,211392⟩]
private def next2973 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p2973 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2973 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2973) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior2973) (dest:=prior887) (by decide +kernel) (p887 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨5128,1,3852⟩::prior2973) (dest:=prior1546) (by decide +kernel) (p1546 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨7208,1,2364⟩::prior2973) (dest:=prior1746) (by decide +kernel) (p1746 target)),(by simp)⟩)⟩)⟩)
def prior2974 : List Block := [⟨24597,1,196671⟩,⟨33026,2,12483⟩,⟨460296,1,217740⟩]
private def next2974 : List Block := [⟨6368,1,25200⟩]
theorem p2974 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2974 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2974) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction32.act) (prior:=⟨6368,1,25200⟩::prior2974) (dest:=prior1933) (by decide +kernel) (p1933 target)),(by simp)⟩)
def prior2975 : List Block := [⟨24597,1,196671⟩,⟨33026,2,12483⟩,⟨461512,1,212940⟩]
private def next2975 : List Block := [⟨5152,1,3888⟩]
theorem p2975 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2975 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2975) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior2975) (dest:=prior1547) (by decide +kernel) (p1547 target)),(by simp)⟩)
def prior2976 : List Block := [⟨24597,1,196671⟩,⟨33026,2,12483⟩,⟨461992,1,220540⟩]
private def next2976 : List Block := [⟨4672,1,28032⟩]
theorem p2976 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2976 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2976) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨4672,1,28032⟩::prior2976) (dest:=prior1924) (by decide +kernel) (p1924 target)),(by simp)⟩)
def prior2977 : List Block := [⟨24597,1,196671⟩,⟨33410,1,14787⟩,⟨459072,2,209088⟩]
private def next2977 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p2977 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2977 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2977) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior2977) (dest:=prior890) (by decide +kernel) (p890 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨5128,1,3852⟩::prior2977) (dest:=prior1550) (by decide +kernel) (p1550 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨7208,1,2364⟩::prior2977) (dest:=prior1747) (by decide +kernel) (p1747 target)),(by simp)⟩)⟩)⟩)
def prior2978 : List Block := [⟨24597,1,196671⟩,⟨33410,1,14787⟩,⟨461128,2,210636⟩]
private def next2978 : List Block := [⟨5152,1,3888⟩]
theorem p2978 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2978 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2978) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior2978) (dest:=prior1551) (by decide +kernel) (p1551 target)),(by simp)⟩)
def prior2979 : List Block := [⟨24597,1,196671⟩,⟨33922,1,15171⟩,⟨461128,2,210636⟩]
private def next2979 : List Block := [⟨4640,1,3504⟩]
theorem p2979 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2979 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2979) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction4.act GAAction32.act) (prior:=⟨4640,1,3504⟩::prior2979) (dest:=prior1891) (by decide +kernel) (p1891 target)),(by simp)⟩)
def prior2980 : List Block := [⟨24597,1,196671⟩,⟨35082,2,14031⟩,⟨394784,1,197296⟩]
private def next2980 : List Block := [⟨69824,1,13376⟩]
theorem p2980 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2980 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2980) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction2.act GAAction4.act) (prior:=⟨69824,1,13376⟩::prior2980) (dest:=prior2155) (by decide +kernel) (p2155 target)),(by simp)⟩)
def prior2981 : List Block := [⟨24597,1,196671⟩,⟨35466,1,16335⟩,⟨459072,2,209088⟩]
private def next2981 : List Block := [⟨5152,1,3888⟩]
theorem p2981 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2981 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2981) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior2981) (dest:=prior1552) (by decide +kernel) (p1552 target)),(by simp)⟩)
def prior3064 : List Block := [⟨57365,1,208959⟩,⟨131392,2,123072⟩,⟨328322,1,186819⟩]
private def next3064 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p3064 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior3064 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next3064) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior3064) (dest:=prior918) (by decide +kernel) (p918 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨5128,1,3852⟩::prior3064) (dest:=prior1633) (by decide +kernel) (p1633 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨7208,1,2364⟩::prior3064) (dest:=prior1757) (by decide +kernel) (p1757 target)),(by simp)⟩)⟩)⟩)
def prior3065 : List Block := [⟨57365,1,208959⟩,⟨131392,2,123072⟩,⟨330378,1,188367⟩]
private def next3065 : List Block := [⟨5152,1,3888⟩]
theorem p3065 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior3065 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next3065) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior3065) (dest:=prior1634) (by decide +kernel) (p1634 target)),(by simp)⟩)
def prior3066 : List Block := [⟨57365,1,208959⟩,⟨131776,1,125376⟩,⟨327680,2,184320⟩]
private def next3066 : List Block := [⟨258,2,195⟩,⟨2050,2,1539⟩,⟨2314,2,1743⟩,⟨2338,2,1779⟩,⟨5122,1,3843⟩,⟨5386,1,4047⟩,⟨5410,1,4083⟩,⟨7178,1,2319⟩,⟨7202,1,2355⟩,⟨7466,1,2559⟩]
theorem p3066 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior3066 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next3066) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,195⟩::prior3066) (dest:=prior914) (by decide +kernel) (p914 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨2050,2,1539⟩::prior3066) (dest:=prior921) (by decide +kernel) (p921 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2314,2,1743⟩::prior3066) (dest:=prior1946) (by decide +kernel) (p1946 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction32.act (prior:=⟨2338,2,1779⟩::prior3066) (dest:=prior1946) (by decide +kernel) (p1946 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨5122,1,3843⟩::prior3066) (dest:=prior1637) (by decide +kernel) (p1637 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨5386,1,4047⟩::prior3066) (dest:=prior1996) (by decide +kernel) (p1996 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction32.act) (prior:=⟨5410,1,4083⟩::prior3066) (dest:=prior1996) (by decide +kernel) (p1996 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨7178,1,2319⟩::prior3066) (dest:=prior1758) (by decide +kernel) (p1758 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction32.act) (prior:=⟨7202,1,2355⟩::prior3066) (dest:=prior1758) (by decide +kernel) (p1758 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction8.act (prior:=⟨7466,1,2559⟩::prior3066) (dest:=prior2007) (by decide +kernel) (p2007 target)),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior3067 : List Block := [⟨57365,1,208959⟩,⟨131776,1,125376⟩,⟨327938,2,184515⟩]
private def next3067 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p3067 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior3067 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next3067) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior3067) (dest:=prior922) (by decide +kernel) (p922 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨5128,1,3852⟩::prior3067) (dest:=prior1638) (by decide +kernel) (p1638 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨7208,1,2364⟩::prior3067) (dest:=prior1759) (by decide +kernel) (p1759 target)),(by simp)⟩)⟩)⟩)
def prior3068 : List Block := [⟨57365,1,208959⟩,⟨132034,1,125187⟩,⟨327680,2,184320⟩]
private def next3068 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p3068 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior3068 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next3068) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior3068) (dest:=prior924) (by decide +kernel) (p924 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨5128,1,3852⟩::prior3068) (dest:=prior1642) (by decide +kernel) (p1642 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨7208,1,2364⟩::prior3068) (dest:=prior1760) (by decide +kernel) (p1760 target)),(by simp)⟩)⟩)⟩)
def prior3069 : List Block := [⟨57365,1,208959⟩,⟨132288,1,125760⟩,⟨327680,2,184320⟩]
private def next3069 : List Block := [⟨2314,2,1743⟩,⟨2338,2,1779⟩,⟨4610,1,3459⟩,⟨6954,1,2943⟩]
theorem p3069 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior3069 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next3069) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2314,2,1743⟩::prior3069) (dest:=prior1948) (by decide +kernel) (p1948 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction32.act (prior:=⟨2338,2,1779⟩::prior3069) (dest:=prior1948) (by decide +kernel) (p1948 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨4610,1,3459⟩::prior3069) (dest:=prior1906) (by decide +kernel) (p1906 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨6954,1,2943⟩::prior3069) (dest:=prior2009) (by decide +kernel) (p2009 target)),(by simp)⟩)⟩)⟩)⟩)
def prior3070 : List Block := [⟨57365,1,208959⟩,⟨132930,1,123459⟩,⟨327680,2,184320⟩]
private def next3070 : List Block := [⟨6312,1,636⟩]
theorem p3070 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior3070 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next3070) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨6312,1,636⟩::prior3070) (dest:=prior1931) (by decide +kernel) (p1931 target)),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p3070
