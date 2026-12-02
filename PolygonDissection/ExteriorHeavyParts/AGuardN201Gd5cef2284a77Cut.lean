import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AC513To520
import PolygonDissection.ExteriorHeavyParts.AC577To584
import PolygonDissection.ExteriorHeavyParts.AC746To753
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN154G8ee29372386cCut
import PolygonDissection.ExteriorHeavyParts.AGuardN2G3ae3dada90caCut
import PolygonDissection.ExteriorHeavyParts.APivotCut3
import PolygonDissection.ExteriorHeavyParts.APivotCut5
import PolygonDissection.ExteriorHeavyParts.APivotCut7
import PolygonDissection.ExteriorHeavyParts.AU1090To1101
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
def prior201 : List Block := [⟨258,2,195⟩,⟨2760,1,28620⟩,⟨5152,1,3888⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p201 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior201 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction8.act) GAAction16.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior231 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨459456,1,211392⟩]
theorem p231 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior231 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior232 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨461536,1,212976⟩]
theorem p232 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior232 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior234 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩,⟨34848,2,13872⟩,⟨459456,1,211392⟩]
theorem p234 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior234 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior244 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨57365,1,208959⟩,⟨131776,1,125376⟩,⟨327680,2,184320⟩]
theorem p244 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior244 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior245 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨57365,1,208959⟩,⟨131776,1,125376⟩,⟨329760,2,185904⟩]
theorem p245 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior245 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior247 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨57365,1,208959⟩,⟨133856,1,126960⟩,⟨327680,2,184320⟩]
theorem p247 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior247 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior255 : List Block := [⟨258,2,195⟩,⟨7208,1,2364⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨459456,1,211392⟩]
private def terminal255 : RejectedPartition record.model := ⟨HeavyA.C513To520.c516,HeavyA.C513To520.rejects _ (by decide +kernel)⟩
theorem p255 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior255 :=
  FamilyAction.fromSubset GAAction2.act (dest:=terminal255.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal255 (by exact fun _ h => h))
def prior256 : List Block := [⟨258,2,195⟩,⟨7208,1,2364⟩,⟨57365,1,208959⟩,⟨131776,1,125376⟩,⟨327680,2,184320⟩]
private def terminal256 : RejectedPartition record.model := ⟨HeavyA.C746To753.c746,HeavyA.C746To753.rejects _ (by decide +kernel)⟩
theorem p256 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior256 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal256.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal256 (by exact fun _ h => h))
def prior297 : List Block := [⟨642,1,2499⟩,⟨2344,2,1788⟩,⟨5184,1,28416⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p297 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior297 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior298 : List Block := [⟨642,1,2499⟩,⟨2344,2,1788⟩,⟨5184,1,28416⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p298 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior298 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior299 : List Block := [⟨642,1,2499⟩,⟨2344,2,1788⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨463936,1,212736⟩]
theorem p299 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior299 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior300 : List Block := [⟨642,1,2499⟩,⟨2344,2,1788⟩,⟨57365,1,208959⟩,⟨136256,1,126720⟩,⟨327680,2,184320⟩]
theorem p300 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior300 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior474 : List Block := [⟨1154,1,2883⟩,⟨2344,2,1788⟩,⟨4672,1,28032⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p474 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior474 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior475 : List Block := [⟨1154,1,2883⟩,⟨2344,2,1788⟩,⟨4672,1,28032⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p475 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior475 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t2 (by exact fun _ h => h))
def prior476 : List Block := [⟨1154,1,2883⟩,⟨2344,2,1788⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨463424,1,212352⟩]
theorem p476 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior476 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior477 : List Block := [⟨1154,1,2883⟩,⟨2344,2,1788⟩,⟨57365,1,208959⟩,⟨135744,1,126336⟩,⟨327680,2,184320⟩]
theorem p477 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior477 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t2 (by exact fun _ h => h))
def prior507 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨67136,1,12928⟩,⟨397472,1,197744⟩]
private def terminal507 : RejectedPartition record.model := ⟨HeavyA.C577To584.c577,HeavyA.C577To584.rejects _ (by decide +kernel)⟩
theorem p507 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior507 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction2.act GAAction4.act) (dest:=terminal507.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal507 (by exact fun _ h => h))
def prior520 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2080,2,1584⟩,⟨516117,1,24639⟩]
private def next520 : List Block := [⟨5184,1,28416⟩]
theorem p520 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior520 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next520) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior520) (dest:=prior59) (by decide +kernel) (p59 target)),(by simp)⟩)
def prior533 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨5152,1,3888⟩,⟨516117,1,24639⟩]
private def next533 : List Block := [⟨2112,2,26112⟩]
theorem p533 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior533 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next533) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2112,2,26112⟩::prior533) (dest:=prior71) (by decide +kernel) (p71 target)),(by simp)⟩)
def prior540 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨7264,1,26928⟩,⟨516117,1,24639⟩]
private def terminal540 : RejectedPartition record.model := ⟨HeavyA.U1090To1101.c1092,HeavyA.U1090To1101.rejects _ (by decide +kernel)⟩
theorem p540 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior540 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal540.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal540 (by exact fun _ h => h))
def prior597 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2056,2,1548⟩,⟨24597,1,196671⟩]
private def next597 : List Block := [⟨5152,1,3888⟩,⟨496672,1,225072⟩]
theorem p597 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior597 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next597) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (prior:=⟨5152,1,3888⟩::prior597) (dest:=prior57) (by decide +kernel) (p57 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨496672,1,225072⟩::prior597) (dest:=prior170) (by decide +kernel) (p170 target)),(by simp)⟩)⟩)
def prior598 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2056,2,1548⟩,⟨253973,1,188479⟩]
private def next598 : List Block := [⟨5152,1,3888⟩,⟨267296,1,167728⟩]
theorem p598 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior598 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next598) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (prior:=⟨5152,1,3888⟩::prior598) (dest:=prior58) (by decide +kernel) (p58 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨267296,1,167728⟩::prior598) (dest:=prior172) (by decide +kernel) (p172 target)),(by simp)⟩)⟩)
def prior599 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2056,2,1548⟩,⟨516117,1,24639⟩]
private def next599 : List Block := [⟨5152,1,3888⟩]
theorem p599 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior599 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next599) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (prior:=⟨5152,1,3888⟩::prior599) (dest:=prior59) (by decide +kernel) (p59 target)),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p599
