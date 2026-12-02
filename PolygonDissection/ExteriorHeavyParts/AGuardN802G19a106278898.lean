import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AC513To520
import PolygonDissection.ExteriorHeavyParts.AC521To528
import PolygonDissection.ExteriorHeavyParts.AC746To753
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN154G8ee29372386cCut
import PolygonDissection.ExteriorHeavyParts.AGuardN201Gd5cef2284a77Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN2G3ae3dada90caCut
import PolygonDissection.ExteriorHeavyParts.AU975To990
import PolygonDissection.ExteriorHeavyParts.GAAction1
import PolygonDissection.ExteriorHeavyParts.GAAction16
import PolygonDissection.ExteriorHeavyParts.GAAction32
import PolygonDissection.ExteriorHeavyParts.GAAction8
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior802 : List Block := [⟨258,2,195⟩,⟨7240,1,26892⟩,⟨131744,1,100848⟩,⟨385045,1,122943⟩]
private def terminal802 : RejectedPartition record.model := ⟨HeavyA.U975To990.c986,HeavyA.U975To990.rejects _ (by decide +kernel)⟩
theorem p802 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior802 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal802.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal802 (by exact fun _ h => h))
def prior881 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨459456,1,211392⟩]
private def next881 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p881 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior881 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next881) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2056,2,1548⟩::prior881) (dest:=prior190) (by decide +kernel) (p190 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior881) (dest:=prior231) (by decide +kernel) (p231 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior881) (dest:=prior255) (by decide +kernel) (p255 target)),(by simp)⟩)⟩)⟩)
def prior882 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨461512,1,212940⟩]
private def next882 : List Block := [⟨5152,1,3888⟩]
theorem p882 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior882 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next882) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior882) (dest:=prior232) (by decide +kernel) (p232 target)),(by simp)⟩)
def prior883 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨463936,1,212736⟩]
private def next883 : List Block := [⟨648,1,2508⟩,⟨2056,2,1548⟩,⟨2728,1,4092⟩]
theorem p883 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior883 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next883) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior883) (dest:=prior151) (by decide +kernel) (p151 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior883) (dest:=prior190) (by decide +kernel) (p190 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2728,1,4092⟩::prior883) (dest:=prior198) (by decide +kernel) (p198 target)),(by simp)⟩)⟩)⟩)
def prior884 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨465992,1,211212⟩]
private def next884 : List Block := [⟨672,1,2544⟩]
theorem p884 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior884 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next884) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨672,1,2544⟩::prior884) (dest:=prior152) (by decide +kernel) (p152 target)),(by simp)⟩)
def prior885 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨33416,1,14796⟩,⟨466016,1,211248⟩]
private def terminal885 : RejectedPartition record.model := ⟨HeavyA.C513To520.c519,HeavyA.C513To520.rejects _ (by decide +kernel)⟩
theorem p885 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior885 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal885.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal885 (by exact fun _ h => h))
def prior886 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨34824,2,13836⟩,⟨459456,1,211392⟩]
private def next886 : List Block := [⟨5152,1,3888⟩]
theorem p886 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior886 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next886) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior886) (dest:=prior234) (by decide +kernel) (p234 target)),(by simp)⟩)
def prior887 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨34824,2,13836⟩,⟨463936,1,212736⟩]
private def next887 : List Block := [⟨672,1,2544⟩]
theorem p887 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior887 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next887) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨672,1,2544⟩::prior887) (dest:=prior153) (by decide +kernel) (p153 target)),(by simp)⟩)
def prior888 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨35496,1,16380⟩,⟨463936,1,212736⟩]
private def terminal888 : RejectedPartition record.model := ⟨HeavyA.C513To520.c520,HeavyA.C513To520.rejects _ (by decide +kernel)⟩
theorem p888 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior888 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal888.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal888 (by exact fun _ h => h))
def prior889 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨37896,1,16140⟩,⟨459456,1,211392⟩]
private def next889 : List Block := [⟨2080,2,1584⟩]
theorem p889 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior889 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next889) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction32.act) (prior:=⟨2080,2,1584⟩::prior889) (dest:=prior191) (by decide +kernel) (p191 target)),(by simp)⟩)
def prior890 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨37896,1,16140⟩,⟨460864,2,210432⟩]
private def next890 : List Block := [⟨672,1,2544⟩]
theorem p890 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior890 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next890) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨672,1,2544⟩::prior890) (dest:=prior154) (by decide +kernel) (p154 target)),(by simp)⟩)
def prior891 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨37896,1,16140⟩,⟨461536,1,212976⟩]
private def terminal891 : RejectedPartition record.model := ⟨HeavyA.C521To528.c521,HeavyA.C521To528.rejects _ (by decide +kernel)⟩
theorem p891 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior891 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal891.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal891 (by exact fun _ h => h))
def prior892 : List Block := [⟨258,2,195⟩,⟨24597,1,196671⟩,⟨39976,1,14652⟩,⟨459456,1,211392⟩]
private def terminal892 : RejectedPartition record.model := ⟨HeavyA.C521To528.c522,HeavyA.C521To528.rejects _ (by decide +kernel)⟩
theorem p892 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior892 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal892.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal892 (by exact fun _ h => h))
def prior914 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨131776,1,125376⟩,⟨327680,2,184320⟩]
private def next914 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p914 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior914 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next914) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2056,2,1548⟩::prior914) (dest:=prior192) (by decide +kernel) (p192 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior914) (dest:=prior244) (by decide +kernel) (p244 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior914) (dest:=prior256) (by decide +kernel) (p256 target)),(by simp)⟩)⟩)⟩)
def prior915 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨131776,1,125376⟩,⟨329736,2,185868⟩]
private def next915 : List Block := [⟨5152,1,3888⟩]
theorem p915 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior915 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next915) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior915) (dest:=prior245) (by decide +kernel) (p245 target)),(by simp)⟩)
def prior916 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨131776,1,125376⟩,⟨332808,1,188172⟩]
private def next916 : List Block := [⟨2080,2,1584⟩]
theorem p916 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior916 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next916) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨2080,2,1584⟩::prior916) (dest:=prior193) (by decide +kernel) (p193 target)),(by simp)⟩)
def prior917 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨131776,1,125376⟩,⟨334888,1,186684⟩]
private def terminal917 : RejectedPartition record.model := ⟨HeavyA.C746To753.c751,HeavyA.C746To753.rejects _ (by decide +kernel)⟩
theorem p917 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior917 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal917.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal917 (by exact fun _ h => h))
def prior918 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨133184,2,124416⟩,⟨332808,1,188172⟩]
private def next918 : List Block := [⟨672,1,2544⟩]
theorem p918 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior918 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next918) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨672,1,2544⟩::prior918) (dest:=prior164) (by decide +kernel) (p164 target)),(by simp)⟩)
def prior919 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨133832,1,126924⟩,⟨327680,2,184320⟩]
private def next919 : List Block := [⟨5152,1,3888⟩]
theorem p919 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior919 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next919) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior919) (dest:=prior247) (by decide +kernel) (p247 target)),(by simp)⟩)
def prior920 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨133832,1,126924⟩,⟨332832,1,188208⟩]
private def terminal920 : RejectedPartition record.model := ⟨HeavyA.C746To753.c748,HeavyA.C746To753.rejects _ (by decide +kernel)⟩
theorem p920 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior920 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal920.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal920 (by exact fun _ h => h))
def prior921 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨136256,1,126720⟩,⟨327680,2,184320⟩]
private def next921 : List Block := [⟨648,1,2508⟩,⟨2056,2,1548⟩,⟨2728,1,4092⟩]
theorem p921 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior921 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next921) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior921) (dest:=prior165) (by decide +kernel) (p165 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior921) (dest:=prior192) (by decide +kernel) (p192 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2728,1,4092⟩::prior921) (dest:=prior199) (by decide +kernel) (p199 target)),(by simp)⟩)⟩)⟩)
def prior922 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨136256,1,126720⟩,⟨329736,2,185868⟩]
private def next922 : List Block := [⟨672,1,2544⟩]
theorem p922 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior922 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next922) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨672,1,2544⟩::prior922) (dest:=prior166) (by decide +kernel) (p166 target)),(by simp)⟩)
def prior923 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨136256,1,126720⟩,⟨330408,1,188412⟩]
private def terminal923 : RejectedPartition record.model := ⟨HeavyA.C746To753.c750,HeavyA.C746To753.rejects _ (by decide +kernel)⟩
theorem p923 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior923 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal923.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal923 (by exact fun _ h => h))
def prior924 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨138312,1,125196⟩,⟨327680,2,184320⟩]
private def next924 : List Block := [⟨672,1,2544⟩]
theorem p924 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior924 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next924) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨672,1,2544⟩::prior924) (dest:=prior167) (by decide +kernel) (p167 target)),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p924
