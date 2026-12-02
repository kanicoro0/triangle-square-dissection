import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AC497To504
import PolygonDissection.ExteriorHeavyParts.AC513To520
import PolygonDissection.ExteriorHeavyParts.AC738To745
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN2G3ae3dada90caCut
import PolygonDissection.ExteriorHeavyParts.APivotCut3
import PolygonDissection.ExteriorHeavyParts.APivotCut5
import PolygonDissection.ExteriorHeavyParts.APivotCut7
import PolygonDissection.ExteriorHeavyParts.AU975To990
import PolygonDissection.ExteriorHeavyParts.GAAction1
import PolygonDissection.ExteriorHeavyParts.GAAction16
import PolygonDissection.ExteriorHeavyParts.GAAction32
import PolygonDissection.ExteriorHeavyParts.GAAction8
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior154 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨24597,1,196671⟩,⟨37920,1,16176⟩,⟨460864,2,210432⟩]
theorem p154 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior154 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior164 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨57365,1,208959⟩,⟨133184,2,124416⟩,⟨332832,1,188208⟩]
theorem p164 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior164 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior165 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨57365,1,208959⟩,⟨136256,1,126720⟩,⟨327680,2,184320⟩]
theorem p165 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior165 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior166 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨57365,1,208959⟩,⟨136256,1,126720⟩,⟨329760,2,185904⟩]
theorem p166 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior166 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior167 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨57365,1,208959⟩,⟨138336,1,125232⟩,⟨327680,2,184320⟩]
theorem p167 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior167 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior169 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2056,2,1548⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next169 : List Block := [⟨5152,1,3888⟩]
theorem p169 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior169 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next169) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (prior:=⟨5152,1,3888⟩::prior169) (dest:=prior2) (by decide +kernel) (p2 target)),(by simp)⟩)
def prior170 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2056,2,1548⟩,⟨24597,1,196671⟩,⟨496672,1,225072⟩]
private def terminal170 : RejectedPartition record.model := ⟨HeavyA.C497To504.c503,HeavyA.C497To504.rejects _ (by decide +kernel)⟩
theorem p170 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior170 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (dest:=terminal170.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal170 (by exact fun _ h => h))
def prior171 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2056,2,1548⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next171 : List Block := [⟨5152,1,3888⟩]
theorem p171 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior171 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next171) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (prior:=⟨5152,1,3888⟩::prior171) (dest:=prior3) (by decide +kernel) (p3 target)),(by simp)⟩)
def prior172 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2056,2,1548⟩,⟨136224,1,102192⟩,⟨385045,1,122943⟩]
private def terminal172 : RejectedPartition record.model := ⟨HeavyA.U975To990.c976,HeavyA.U975To990.rejects _ (by decide +kernel)⟩
theorem p172 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior172 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction8.act) GAAction32.act) GAAction16.act) (dest:=terminal172.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal172 (by exact fun _ h => h))
def prior177 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p177 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior177 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior178 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩,⟨493600,2,222768⟩]
theorem p178 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior178 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior180 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p180 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior180 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction8.act) GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior182 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨133152,2,99888⟩,⟨385045,1,122943⟩]
theorem p182 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior182 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction8.act) GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior184 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨7208,1,2364⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def terminal184 : RejectedPartition record.model := ⟨HeavyA.C513To520.c515,HeavyA.C513To520.rejects _ (by decide +kernel)⟩
theorem p184 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior184 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal184.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal184 (by exact fun _ h => h))
def prior185 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨7208,1,2364⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def terminal185 : RejectedPartition record.model := ⟨HeavyA.U975To990.c984,HeavyA.U975To990.rejects _ (by decide +kernel)⟩
theorem p185 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior185 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal185.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal185 (by exact fun _ h => h))
def prior190 : List Block := [⟨258,2,195⟩,⟨2056,2,1548⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨459456,1,211392⟩]
private def next190 : List Block := [⟨5152,1,3888⟩]
theorem p190 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior190 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next190) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (prior:=⟨5152,1,3888⟩::prior190) (dest:=prior4) (by decide +kernel) (p4 target)),(by simp)⟩)
def prior191 : List Block := [⟨258,2,195⟩,⟨2056,2,1548⟩,⟨24597,1,196671⟩,⟨33440,1,14832⟩,⟨463936,1,212736⟩]
private def terminal191 : RejectedPartition record.model := ⟨HeavyA.C497To504.c502,HeavyA.C497To504.rejects _ (by decide +kernel)⟩
theorem p191 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior191 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal191.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal191 (by exact fun _ h => h))
def prior192 : List Block := [⟨258,2,195⟩,⟨2056,2,1548⟩,⟨57365,1,208959⟩,⟨131776,1,125376⟩,⟨327680,2,184320⟩]
private def next192 : List Block := [⟨5152,1,3888⟩]
theorem p192 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior192 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next192) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (prior:=⟨5152,1,3888⟩::prior192) (dest:=prior5) (by decide +kernel) (p5 target)),(by simp)⟩)
def prior193 : List Block := [⟨258,2,195⟩,⟨2056,2,1548⟩,⟨57365,1,208959⟩,⟨131776,1,125376⟩,⟨332832,1,188208⟩]
private def terminal193 : RejectedPartition record.model := ⟨HeavyA.C738To745.c739,HeavyA.C738To745.rejects _ (by decide +kernel)⟩
theorem p193 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior193 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction8.act) GAAction32.act) GAAction16.act) (dest:=terminal193.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal193 (by exact fun _ h => h))
def prior196 : List Block := [⟨258,2,195⟩,⟨2728,1,4092⟩,⟨5184,1,28416⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p196 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior196 :=
  FamilyAction.fromSubset GAAction16.act (dest:=HeavyA.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t3 (by exact fun _ h => h))
def prior197 : List Block := [⟨258,2,195⟩,⟨2728,1,4092⟩,⟨5184,1,28416⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def terminal197 : RejectedPartition record.model := ⟨HeavyA.U975To990.c977,HeavyA.U975To990.rejects _ (by decide +kernel)⟩
theorem p197 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior197 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal197.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal197 (by exact fun _ h => h))
def prior198 : List Block := [⟨258,2,195⟩,⟨2728,1,4092⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨463936,1,212736⟩]
theorem p198 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior198 :=
  FamilyAction.fromSubset GAAction16.act (dest:=HeavyA.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t3 (by exact fun _ h => h))
def prior199 : List Block := [⟨258,2,195⟩,⟨2728,1,4092⟩,⟨57365,1,208959⟩,⟨136256,1,126720⟩,⟨327680,2,184320⟩]
private def terminal199 : RejectedPartition record.model := ⟨HeavyA.C738To745.c740,HeavyA.C738To745.rejects _ (by decide +kernel)⟩
theorem p199 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior199 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal199 (by exact fun _ h => h))
def prior200 : List Block := [⟨258,2,195⟩,⟨2760,1,28620⟩,⟨5152,1,3888⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p200 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior200 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p200
