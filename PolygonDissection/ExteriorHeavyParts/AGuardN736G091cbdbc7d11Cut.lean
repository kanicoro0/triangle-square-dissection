import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AC513To520
import PolygonDissection.ExteriorHeavyParts.AC521To528
import PolygonDissection.ExteriorHeavyParts.AC746To753
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN154G8ee29372386cCut
import PolygonDissection.ExteriorHeavyParts.AGuardN201Gd5cef2284a77Cut
import PolygonDissection.ExteriorHeavyParts.AGuardN2G3ae3dada90caCut
import PolygonDissection.ExteriorHeavyParts.APivotCut5
import PolygonDissection.ExteriorHeavyParts.APivotCut7
import PolygonDissection.ExteriorHeavyParts.AU975To990
import PolygonDissection.ExteriorHeavyParts.GAAction1
import PolygonDissection.ExteriorHeavyParts.GAAction16
import PolygonDissection.ExteriorHeavyParts.GAAction2
import PolygonDissection.ExteriorHeavyParts.GAAction32
import PolygonDissection.ExteriorHeavyParts.GAAction8
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior736 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨57365,1,208959⟩,⟨197280,1,121328⟩]
theorem p736 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior736 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior738 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨57365,1,208959⟩,⟨459456,1,211392⟩]
theorem p738 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior738 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior740 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨57365,1,208959⟩,⟨461536,1,212976⟩]
theorem p740 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior740 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior749 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨131744,1,100848⟩,⟨385045,1,122943⟩]
theorem p749 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior749 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction8.act) GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior752 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨131776,1,125376⟩,⟨385045,1,122943⟩]
theorem p752 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior752 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction8.act) GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior756 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨133856,1,126960⟩,⟨385045,1,122943⟩]
theorem p756 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior756 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction8.act) GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior778 : List Block := [⟨258,2,195⟩,⟨5184,1,28416⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next778 : List Block := [⟨648,1,2508⟩,⟨2056,2,1548⟩,⟨2728,1,4092⟩]
theorem p778 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior778 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next778) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior778) (dest:=prior115) (by decide +kernel) (p115 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior778) (dest:=prior169) (by decide +kernel) (p169 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2728,1,4092⟩::prior778) (dest:=prior196) (by decide +kernel) (p196 target)),(by simp)⟩)⟩)⟩)
def prior779 : List Block := [⟨258,2,195⟩,⟨5184,1,28416⟩,⟨24597,1,196671⟩,⟨493576,2,222732⟩]
private def next779 : List Block := [⟨672,1,2544⟩]
theorem p779 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior779 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next779) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨672,1,2544⟩::prior779) (dest:=prior116) (by decide +kernel) (p116 target)),(by simp)⟩)
def prior780 : List Block := [⟨258,2,195⟩,⟨5184,1,28416⟩,⟨24597,1,196671⟩,⟨494248,1,225276⟩]
private def terminal780 : RejectedPartition record.model := ⟨HeavyA.C521To528.c523,HeavyA.C521To528.rejects _ (by decide +kernel)⟩
theorem p780 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior780 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal780.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal780 (by exact fun _ h => h))
def prior783 : List Block := [⟨258,2,195⟩,⟨5184,1,28416⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next783 : List Block := [⟨648,1,2508⟩,⟨2056,2,1548⟩,⟨2728,1,4092⟩]
theorem p783 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior783 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next783) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior783) (dest:=prior118) (by decide +kernel) (p118 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨2056,2,1548⟩::prior783) (dest:=prior171) (by decide +kernel) (p171 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2728,1,4092⟩::prior783) (dest:=prior197) (by decide +kernel) (p197 target)),(by simp)⟩)⟩)⟩)
def prior786 : List Block := [⟨258,2,195⟩,⟨5184,1,28416⟩,⟨133128,2,99852⟩,⟨385045,1,122943⟩]
private def next786 : List Block := [⟨672,1,2544⟩]
theorem p786 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior786 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next786) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨672,1,2544⟩::prior786) (dest:=prior120) (by decide +kernel) (p120 target)),(by simp)⟩)
def prior787 : List Block := [⟨258,2,195⟩,⟨5184,1,28416⟩,⟨133800,1,102396⟩,⟨385045,1,122943⟩]
private def terminal787 : RejectedPartition record.model := ⟨HeavyA.U975To990.c987,HeavyA.U975To990.rejects _ (by decide +kernel)⟩
theorem p787 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior787 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal787.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal787 (by exact fun _ h => h))
def prior790 : List Block := [⟨258,2,195⟩,⟨7208,1,2364⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
private def next790 : List Block := [⟨459456,1,211392⟩]
theorem p790 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior790 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next790) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨459456,1,211392⟩::prior790) (dest:=prior255) (by decide +kernel) (p255 target)),(by simp)⟩)
def prior791 : List Block := [⟨258,2,195⟩,⟨7208,1,2364⟩,⟨24597,1,196671⟩,⟨426688,1,219584⟩]
private def next791 : List Block := [⟨65536,2,20480⟩]
theorem p791 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior791 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 16)) (next:=next791) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction2.act (prior:=⟨65536,2,20480⟩::prior791) (dest:=prior255) (by decide +kernel) (p255 target)),(by simp)⟩)
def prior792 : List Block := [⟨258,2,195⟩,⟨7208,1,2364⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next792 : List Block := [⟨704,1,27072⟩]
theorem p792 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior792 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next792) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior792) (dest:=prior184) (by decide +kernel) (p184 target)),(by simp)⟩)
def prior793 : List Block := [⟨258,2,195⟩,⟨7208,1,2364⟩,⟨24597,1,196671⟩,⟨492224,1,199104⟩]
private def terminal793 : RejectedPartition record.model := ⟨HeavyA.C513To520.c517,HeavyA.C513To520.rejects _ (by decide +kernel)⟩
theorem p793 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior793 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal793.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal793 (by exact fun _ h => h))
def prior794 : List Block := [⟨258,2,195⟩,⟨7208,1,2364⟩,⟨57365,1,208959⟩,⟨131776,1,125376⟩]
private def next794 : List Block := [⟨327680,2,184320⟩]
theorem p794 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior794 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 16)) (next:=next794) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨327680,2,184320⟩::prior794) (dest:=prior256) (by decide +kernel) (p256 target)),(by simp)⟩)
def prior795 : List Block := [⟨258,2,195⟩,⟨7208,1,2364⟩,⟨57365,1,208959⟩,⟨196608,2,118784⟩]
private def next795 : List Block := [⟨262848,1,190912⟩]
theorem p795 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior795 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next795) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨262848,1,190912⟩::prior795) (dest:=prior256) (by decide +kernel) (p256 target)),(by simp)⟩)
def prior796 : List Block := [⟨258,2,195⟩,⟨7208,1,2364⟩,⟨57365,1,208959⟩,⟨459456,1,211392⟩]
private def terminal796 : RejectedPartition record.model := ⟨HeavyA.C746To753.c747,HeavyA.C746To753.rejects _ (by decide +kernel)⟩
theorem p796 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior796 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal796.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal796 (by exact fun _ h => h))
def prior797 : List Block := [⟨258,2,195⟩,⟨7208,1,2364⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next797 : List Block := [⟨704,1,27072⟩]
theorem p797 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior797 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next797) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior797) (dest:=prior185) (by decide +kernel) (p185 target)),(by simp)⟩)
def prior798 : List Block := [⟨258,2,195⟩,⟨7208,1,2364⟩,⟨131776,1,125376⟩,⟨385045,1,122943⟩]
private def terminal798 : RejectedPartition record.model := ⟨HeavyA.U975To990.c985,HeavyA.U975To990.rejects _ (by decide +kernel)⟩
theorem p798 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior798 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal798.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal798 (by exact fun _ h => h))
def prior799 : List Block := [⟨258,2,195⟩,⟨7240,1,26892⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next799 : List Block := [⟨672,1,2544⟩]
theorem p799 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior799 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next799) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨672,1,2544⟩::prior799) (dest:=prior122) (by decide +kernel) (p122 target)),(by simp)⟩)
def prior800 : List Block := [⟨258,2,195⟩,⟨7240,1,26892⟩,⟨24597,1,196671⟩,⟨492192,1,223728⟩]
private def terminal800 : RejectedPartition record.model := ⟨HeavyA.C513To520.c518,HeavyA.C513To520.rejects _ (by decide +kernel)⟩
theorem p800 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior800 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal800.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal800 (by exact fun _ h => h))
def prior801 : List Block := [⟨258,2,195⟩,⟨7240,1,26892⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next801 : List Block := [⟨672,1,2544⟩]
theorem p801 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior801 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next801) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨672,1,2544⟩::prior801) (dest:=prior123) (by decide +kernel) (p123 target)),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p801
