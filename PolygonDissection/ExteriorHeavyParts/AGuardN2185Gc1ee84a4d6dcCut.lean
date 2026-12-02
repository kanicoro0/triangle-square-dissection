import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN201Gd5cef2284a77Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN601G490cb42deb52Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN646G1501bb07c053Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN736G091cbdbc7d11Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN802G19a106278898
import PolygonDissection.ExteriorHeavyParts.AGuardN925G351e262ff06aCut
import PolygonDissection.ExteriorHeavyParts.APivotCut3
import PolygonDissection.ExteriorHeavyParts.GAAction1
import PolygonDissection.ExteriorHeavyParts.GAAction16
import PolygonDissection.ExteriorHeavyParts.GAAction2
import PolygonDissection.ExteriorHeavyParts.GAAction32
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2185 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨516117,1,24639⟩]
private def next2185 : List Block := [⟨2080,2,1584⟩,⟨5152,1,3888⟩,⟨7264,1,26928⟩]
theorem p2185 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2185 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2185) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2080,2,1584⟩::prior2185) (dest:=prior520) (by decide +kernel) (p520 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior2185) (dest:=prior533) (by decide +kernel) (p533 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7264,1,26928⟩::prior2185) (dest:=prior540) (by decide +kernel) (p540 target)),(by simp)⟩)⟩)⟩)
def prior2189 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨24597,1,196671⟩]
private def next2189 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩,⟨493576,2,222732⟩,⟨496648,1,225036⟩,⟨498728,1,223548⟩]
theorem p2189 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2189 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2189) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2056,2,1548⟩::prior2189) (dest:=prior597) (by decide +kernel) (p597 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior2189) (dest:=prior601) (by decide +kernel) (p601 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior2189) (dest:=prior609) (by decide +kernel) (p609 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨493576,2,222732⟩::prior2189) (dest:=prior623) (by decide +kernel) (p623 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨496648,1,225036⟩::prior2189) (dest:=prior624) (by decide +kernel) (p624 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨498728,1,223548⟩::prior2189) (dest:=prior625) (by decide +kernel) (p625 target)),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior2191 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨253973,1,188479⟩]
private def next2191 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩,⟨264200,2,165388⟩,⟨267272,1,167692⟩,⟨269352,1,166204⟩]
theorem p2191 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2191 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2191) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2056,2,1548⟩::prior2191) (dest:=prior598) (by decide +kernel) (p598 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior2191) (dest:=prior604) (by decide +kernel) (p604 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior2191) (dest:=prior610) (by decide +kernel) (p610 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨264200,2,165388⟩::prior2191) (dest:=prior628) (by decide +kernel) (p628 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨267272,1,167692⟩::prior2191) (dest:=prior629) (by decide +kernel) (p629 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨269352,1,166204⟩::prior2191) (dest:=prior631) (by decide +kernel) (p631 target)),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior2193 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨516117,1,24639⟩]
private def next2193 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p2193 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2193 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2193) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2056,2,1548⟩::prior2193) (dest:=prior599) (by decide +kernel) (p599 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior2193) (dest:=prior607) (by decide +kernel) (p607 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior2193) (dest:=prior611) (by decide +kernel) (p611 target)),(by simp)⟩)⟩)⟩)
def prior2194 : List Block := [⟨258,2,195⟩,⟨2728,1,4092⟩,⟨24597,1,196671⟩]
theorem p2194 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2194 :=
  FamilyAction.fromSubset GAAction16.act (dest:=HeavyA.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t3 (by exact fun _ h => h))
def prior2195 : List Block := [⟨258,2,195⟩,⟨2728,1,4092⟩,⟨57365,1,208959⟩]
private def next2195 : List Block := [⟨136256,1,126720⟩,⟨267328,1,192256⟩,⟨463936,1,212736⟩]
theorem p2195 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2195 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2195) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨136256,1,126720⟩::prior2195) (dest:=prior655) (by decide +kernel) (p655 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨267328,1,192256⟩::prior2195) (dest:=prior655) (by decide +kernel) (p655 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨463936,1,212736⟩::prior2195) (dest:=prior657) (by decide +kernel) (p657 target)),(by simp)⟩)⟩)⟩)
def prior2196 : List Block := [⟨258,2,195⟩,⟨2728,1,4092⟩,⟨253973,1,188479⟩]
private def next2196 : List Block := [⟨5184,1,28416⟩,⟨267328,1,192256⟩]
theorem p2196 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2196 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2196) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior2196) (dest:=prior649) (by decide +kernel) (p649 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨267328,1,192256⟩::prior2196) (dest:=prior659) (by decide +kernel) (p659 target)),(by simp)⟩)⟩)
def prior2197 : List Block := [⟨258,2,195⟩,⟨2728,1,4092⟩,⟨516117,1,24639⟩]
private def next2197 : List Block := [⟨5184,1,28416⟩]
theorem p2197 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2197 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2197) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior2197) (dest:=prior650) (by decide +kernel) (p650 target)),(by simp)⟩)
def prior2198 : List Block := [⟨258,2,195⟩,⟨2760,1,28620⟩,⟨24597,1,196671⟩]
private def next2198 : List Block := [⟨5152,1,3888⟩,⟨496672,1,225072⟩]
theorem p2198 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2198 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2198) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior2198) (dest:=prior660) (by decide +kernel) (p660 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨496672,1,225072⟩::prior2198) (dest:=prior664) (by decide +kernel) (p664 target)),(by simp)⟩)⟩)
def prior2199 : List Block := [⟨258,2,195⟩,⟨2760,1,28620⟩,⟨253973,1,188479⟩]
private def next2199 : List Block := [⟨5152,1,3888⟩,⟨267296,1,167728⟩]
theorem p2199 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2199 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2199) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior2199) (dest:=prior661) (by decide +kernel) (p661 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨267296,1,167728⟩::prior2199) (dest:=prior666) (by decide +kernel) (p666 target)),(by simp)⟩)⟩)
def prior2200 : List Block := [⟨258,2,195⟩,⟨2760,1,28620⟩,⟨516117,1,24639⟩]
private def next2200 : List Block := [⟨5152,1,3888⟩]
theorem p2200 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2200 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2200) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior2200) (dest:=prior662) (by decide +kernel) (p662 target)),(by simp)⟩)
def prior2230 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨33416,1,14796⟩]
private def next2230 : List Block := [⟨2080,2,1584⟩,⟨5152,1,3888⟩,⟨466016,1,211248⟩]
theorem p2230 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2230 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2230) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨2080,2,1584⟩::prior2230) (dest:=prior634) (by decide +kernel) (p634 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior2230) (dest:=prior699) (by decide +kernel) (p699 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨466016,1,211248⟩::prior2230) (dest:=prior885) (by decide +kernel) (p885 target)),(by simp)⟩)⟩)⟩)
def prior2231 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨35496,1,16380⟩]
private def next2231 : List Block := [⟨463936,1,212736⟩]
theorem p2231 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2231 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2231) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨463936,1,212736⟩::prior2231) (dest:=prior888) (by decide +kernel) (p888 target)),(by simp)⟩)
def prior2232 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨426688,1,219584⟩]
private def next2232 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩,⟨67592,2,22028⟩,⟨70664,1,24332⟩,⟨72744,1,22844⟩]
theorem p2232 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2232 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2232) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2056,2,1548⟩::prior2232) (dest:=prior635) (by decide +kernel) (p635 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior2232) (dest:=prior701) (by decide +kernel) (p701 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior2232) (dest:=prior791) (by decide +kernel) (p791 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction2.act (prior:=⟨67592,2,22028⟩::prior2232) (dest:=prior886) (by decide +kernel) (p886 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction2.act (prior:=⟨70664,1,24332⟩::prior2232) (dest:=prior889) (by decide +kernel) (p889 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction2.act (prior:=⟨72744,1,22844⟩::prior2232) (dest:=prior892) (by decide +kernel) (p892 target)),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior2233 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨428744,1,221132⟩]
private def next2233 : List Block := [⟨5152,1,3888⟩,⟨70688,1,24368⟩]
theorem p2233 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2233 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2233) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior2233) (dest:=prior703) (by decide +kernel) (p703 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction2.act GAAction16.act) GAAction32.act) (prior:=⟨70688,1,24368⟩::prior2233) (dest:=prior891) (by decide +kernel) (p891 target)),(by simp)⟩)⟩)
def prior2234 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨492168,1,223692⟩]
private def next2234 : List Block := [⟨2080,2,1584⟩,⟨5152,1,3888⟩,⟨7264,1,26928⟩]
theorem p2234 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2234 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2234) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨2080,2,1584⟩::prior2234) (dest:=prior636) (by decide +kernel) (p636 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior2234) (dest:=prior705) (by decide +kernel) (p705 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨7264,1,26928⟩::prior2234) (dest:=prior800) (by decide +kernel) (p800 target)),(by simp)⟩)⟩)⟩)
def prior2235 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨492224,1,199104⟩]
private def next2235 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p2235 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2235 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2235) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2056,2,1548⟩::prior2235) (dest:=prior637) (by decide +kernel) (p637 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior2235) (dest:=prior706) (by decide +kernel) (p706 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior2235) (dest:=prior793) (by decide +kernel) (p793 target)),(by simp)⟩)⟩)⟩)
def prior2236 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨494248,1,225276⟩]
private def next2236 : List Block := [⟨5184,1,28416⟩]
theorem p2236 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2236 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2236) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior2236) (dest:=prior780) (by decide +kernel) (p780 target)),(by simp)⟩)
def prior2237 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨494280,1,200652⟩]
private def next2237 : List Block := [⟨5152,1,3888⟩]
theorem p2237 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2237 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2237) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior2237) (dest:=prior709) (by decide +kernel) (p709 target)),(by simp)⟩)
def prior2256 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨131776,1,125376⟩]
private def next2256 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩,⟨329736,2,185868⟩,⟨332808,1,188172⟩,⟨334888,1,186684⟩]
theorem p2256 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2256 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2256) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2056,2,1548⟩::prior2256) (dest:=prior638) (by decide +kernel) (p638 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior2256) (dest:=prior732) (by decide +kernel) (p732 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior2256) (dest:=prior794) (by decide +kernel) (p794 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨329736,2,185868⟩::prior2256) (dest:=prior915) (by decide +kernel) (p915 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨332808,1,188172⟩::prior2256) (dest:=prior916) (by decide +kernel) (p916 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨334888,1,186684⟩::prior2256) (dest:=prior917) (by decide +kernel) (p917 target)),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior2257 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨133832,1,126924⟩]
private def next2257 : List Block := [⟨5152,1,3888⟩,⟨332832,1,188208⟩]
theorem p2257 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2257 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2257) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior2257) (dest:=prior734) (by decide +kernel) (p734 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨332832,1,188208⟩::prior2257) (dest:=prior920) (by decide +kernel) (p920 target)),(by simp)⟩)⟩)
def prior2258 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨197256,1,121292⟩]
private def next2258 : List Block := [⟨2080,2,1584⟩,⟨5152,1,3888⟩,⟨269408,1,190768⟩]
theorem p2258 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2258 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2258) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨2080,2,1584⟩::prior2258) (dest:=prior639) (by decide +kernel) (p639 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior2258) (dest:=prior736) (by decide +kernel) (p736 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction16.act) GAAction32.act) (prior:=⟨269408,1,190768⟩::prior2258) (dest:=prior925) (by decide +kernel) (p925 target)),(by simp)⟩)⟩)⟩)
def prior2259 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨199336,1,122876⟩]
private def next2259 : List Block := [⟨267328,1,192256⟩]
theorem p2259 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2259 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2259) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨267328,1,192256⟩::prior2259) (dest:=prior923) (by decide +kernel) (p923 target)),(by simp)⟩)
def prior2260 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨459456,1,211392⟩]
private def next2260 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p2260 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2260 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2260) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2056,2,1548⟩::prior2260) (dest:=prior640) (by decide +kernel) (p640 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior2260) (dest:=prior738) (by decide +kernel) (p738 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior2260) (dest:=prior796) (by decide +kernel) (p796 target)),(by simp)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p2260
