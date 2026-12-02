import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AC505To512
import PolygonDissection.ExteriorHeavyParts.AC738To745
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN154G8ee29372386cCut
import PolygonDissection.ExteriorHeavyParts.AGuardN201Gd5cef2284a77Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN2G3ae3dada90caCut
import PolygonDissection.ExteriorHeavyParts.APivotCut3
import PolygonDissection.ExteriorHeavyParts.APivotCut5
import PolygonDissection.ExteriorHeavyParts.APivotCut7
import PolygonDissection.ExteriorHeavyParts.AU1090To1101
import PolygonDissection.ExteriorHeavyParts.AU975To990
import PolygonDissection.ExteriorHeavyParts.GAAction1
import PolygonDissection.ExteriorHeavyParts.GAAction16
import PolygonDissection.ExteriorHeavyParts.GAAction32
import PolygonDissection.ExteriorHeavyParts.GAAction8
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior646 : List Block := [⟨258,2,195⟩,⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨496648,1,225036⟩]
private def next646 : List Block := [⟨672,1,2544⟩]
theorem p646 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior646 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next646) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨672,1,2544⟩::prior646) (dest:=prior72) (by decide +kernel) (p72 target)),(by simp)⟩)
def prior647 : List Block := [⟨258,2,195⟩,⟨2112,2,26112⟩,⟨136200,1,102156⟩,⟨385045,1,122943⟩]
private def next647 : List Block := [⟨672,1,2544⟩]
theorem p647 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior647 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next647) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨672,1,2544⟩::prior647) (dest:=prior73) (by decide +kernel) (p73 target)),(by simp)⟩)
def prior649 : List Block := [⟨258,2,195⟩,⟨2728,1,4092⟩,⟨5184,1,28416⟩,⟨253973,1,188479⟩]
private def next649 : List Block := [⟨262144,2,163840⟩]
theorem p649 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior649 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 18)) (next:=next649) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨262144,2,163840⟩::prior649) (dest:=prior197) (by decide +kernel) (p197 target)),(by simp)⟩)
def prior650 : List Block := [⟨258,2,195⟩,⟨2728,1,4092⟩,⟨5184,1,28416⟩,⟨516117,1,24639⟩]
private def terminal650 : RejectedPartition record.model := ⟨HeavyA.U1090To1101.c1093,HeavyA.U1090To1101.rejects _ (by decide +kernel)⟩
theorem p650 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior650 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal650.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal650 (by exact fun _ h => h))
def prior655 : List Block := [⟨258,2,195⟩,⟨2728,1,4092⟩,⟨57365,1,208959⟩,⟨136256,1,126720⟩]
private def next655 : List Block := [⟨327680,2,184320⟩]
theorem p655 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior655 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 16)) (next:=next655) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨327680,2,184320⟩::prior655) (dest:=prior199) (by decide +kernel) (p199 target)),(by simp)⟩)
def prior656 : List Block := [⟨258,2,195⟩,⟨2728,1,4092⟩,⟨57365,1,208959⟩,⟨196608,2,118784⟩]
private def next656 : List Block := [⟨267328,1,192256⟩]
theorem p656 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior656 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next656) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨267328,1,192256⟩::prior656) (dest:=prior199) (by decide +kernel) (p199 target)),(by simp)⟩)
def prior657 : List Block := [⟨258,2,195⟩,⟨2728,1,4092⟩,⟨57365,1,208959⟩,⟨463936,1,212736⟩]
private def terminal657 : RejectedPartition record.model := ⟨HeavyA.C738To745.c741,HeavyA.C738To745.rejects _ (by decide +kernel)⟩
theorem p657 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior657 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal657.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal657 (by exact fun _ h => h))
def prior658 : List Block := [⟨258,2,195⟩,⟨2728,1,4092⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next658 : List Block := [⟨5184,1,28416⟩]
theorem p658 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior658 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next658) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior658) (dest:=prior197) (by decide +kernel) (p197 target)),(by simp)⟩)
def prior659 : List Block := [⟨258,2,195⟩,⟨2728,1,4092⟩,⟨136256,1,126720⟩,⟨385045,1,122943⟩]
private def terminal659 : RejectedPartition record.model := ⟨HeavyA.U975To990.c978,HeavyA.U975To990.rejects _ (by decide +kernel)⟩
theorem p659 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior659 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal659.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal659 (by exact fun _ h => h))
def prior660 : List Block := [⟨258,2,195⟩,⟨2760,1,28620⟩,⟨5152,1,3888⟩,⟨24597,1,196671⟩]
theorem p660 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior660 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior661 : List Block := [⟨258,2,195⟩,⟨2760,1,28620⟩,⟨5152,1,3888⟩,⟨253973,1,188479⟩]
theorem p661 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior661 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior662 : List Block := [⟨258,2,195⟩,⟨2760,1,28620⟩,⟨5152,1,3888⟩,⟨516117,1,24639⟩]
private def terminal662 : RejectedPartition record.model := ⟨HeavyA.U1090To1101.c1094,HeavyA.U1090To1101.rejects _ (by decide +kernel)⟩
theorem p662 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior662 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal662.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal662 (by exact fun _ h => h))
def prior663 : List Block := [⟨258,2,195⟩,⟨2760,1,28620⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next663 : List Block := [⟨5152,1,3888⟩]
theorem p663 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior663 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next663) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior663) (dest:=prior200) (by decide +kernel) (p200 target)),(by simp)⟩)
def prior664 : List Block := [⟨258,2,195⟩,⟨2760,1,28620⟩,⟨24597,1,196671⟩,⟨496672,1,225072⟩]
private def terminal664 : RejectedPartition record.model := ⟨HeavyA.C505To512.c508,HeavyA.C505To512.rejects _ (by decide +kernel)⟩
theorem p664 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior664 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal664.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal664 (by exact fun _ h => h))
def prior665 : List Block := [⟨258,2,195⟩,⟨2760,1,28620⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next665 : List Block := [⟨5152,1,3888⟩]
theorem p665 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior665 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next665) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior665) (dest:=prior201) (by decide +kernel) (p201 target)),(by simp)⟩)
def prior666 : List Block := [⟨258,2,195⟩,⟨2760,1,28620⟩,⟨136224,1,102192⟩,⟨385045,1,122943⟩]
private def terminal666 : RejectedPartition record.model := ⟨HeavyA.U975To990.c980,HeavyA.U975To990.rejects _ (by decide +kernel)⟩
theorem p666 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior666 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal666.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal666 (by exact fun _ h => h))
def prior699 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩,⟨33440,1,14832⟩]
theorem p699 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior699 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior701 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩,⟨426688,1,219584⟩]
theorem p701 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior701 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior703 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩,⟨428768,1,221168⟩]
theorem p703 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior703 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior705 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩,⟨492192,1,223728⟩]
theorem p705 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior705 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior706 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩,⟨492224,1,199104⟩]
theorem p706 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior706 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior709 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩,⟨494304,1,200688⟩]
theorem p709 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior709 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior732 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨57365,1,208959⟩,⟨131776,1,125376⟩]
theorem p732 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior732 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior734 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨57365,1,208959⟩,⟨133856,1,126960⟩]
theorem p734 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior734 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p734
