import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AC521To528
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN154G8ee29372386cCut
import PolygonDissection.ExteriorHeavyParts.AGuardN2G3ae3dada90caCut
import PolygonDissection.ExteriorHeavyParts.APivotCut3
import PolygonDissection.ExteriorHeavyParts.APivotCut7
import PolygonDissection.ExteriorHeavyParts.AU1090To1101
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
def prior601 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩]
theorem p601 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior601 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior604 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨253973,1,188479⟩]
theorem p604 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior604 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior607 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨516117,1,24639⟩]
private def next607 : List Block := [⟨2080,2,1584⟩]
theorem p607 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior607 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next607) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨2080,2,1584⟩::prior607) (dest:=prior59) (by decide +kernel) (p59 target)),(by simp)⟩)
def prior609 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨7208,1,2364⟩,⟨24597,1,196671⟩]
private def next609 : List Block := [⟨491520,2,221184⟩]
theorem p609 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior609 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next609) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨491520,2,221184⟩::prior609) (dest:=prior184) (by decide +kernel) (p184 target)),(by simp)⟩)
def prior610 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨7208,1,2364⟩,⟨253973,1,188479⟩]
private def next610 : List Block := [⟨262144,2,163840⟩]
theorem p610 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior610 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 18)) (next:=next610) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction1.act (prior:=⟨262144,2,163840⟩::prior610) (dest:=prior185) (by decide +kernel) (p185 target)),(by simp)⟩)
def prior611 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨7208,1,2364⟩,⟨516117,1,24639⟩]
private def terminal611 : RejectedPartition record.model := ⟨HeavyA.U1090To1101.c1095,HeavyA.U1090To1101.rejects _ (by decide +kernel)⟩
theorem p611 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior611 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal611.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal611 (by exact fun _ h => h))
def prior622 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next622 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p622 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior622 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next622) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2056,2,1548⟩::prior622) (dest:=prior169) (by decide +kernel) (p169 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior622) (dest:=prior177) (by decide +kernel) (p177 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior622) (dest:=prior184) (by decide +kernel) (p184 target)),(by simp)⟩)⟩)⟩)
def prior623 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨24597,1,196671⟩,⟨493576,2,222732⟩]
private def next623 : List Block := [⟨5152,1,3888⟩]
theorem p623 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior623 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next623) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior623) (dest:=prior178) (by decide +kernel) (p178 target)),(by simp)⟩)
def prior624 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨24597,1,196671⟩,⟨496648,1,225036⟩]
private def next624 : List Block := [⟨2080,2,1584⟩]
theorem p624 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior624 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next624) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨2080,2,1584⟩::prior624) (dest:=prior170) (by decide +kernel) (p170 target)),(by simp)⟩)
def prior625 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨24597,1,196671⟩,⟨498728,1,223548⟩]
private def terminal625 : RejectedPartition record.model := ⟨HeavyA.C521To528.c524,HeavyA.C521To528.rejects _ (by decide +kernel)⟩
theorem p625 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior625 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal625.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal625 (by exact fun _ h => h))
def prior627 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next627 : List Block := [⟨2056,2,1548⟩,⟨5128,1,3852⟩,⟨7208,1,2364⟩]
theorem p627 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior627 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next627) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2056,2,1548⟩::prior627) (dest:=prior171) (by decide +kernel) (p171 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior627) (dest:=prior180) (by decide +kernel) (p180 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior627) (dest:=prior185) (by decide +kernel) (p185 target)),(by simp)⟩)⟩)⟩)
def prior628 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨133128,2,99852⟩,⟨385045,1,122943⟩]
private def next628 : List Block := [⟨5152,1,3888⟩]
theorem p628 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior628 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next628) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨5152,1,3888⟩::prior628) (dest:=prior182) (by decide +kernel) (p182 target)),(by simp)⟩)
def prior629 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨136200,1,102156⟩,⟨385045,1,122943⟩]
private def next629 : List Block := [⟨2080,2,1584⟩]
theorem p629 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior629 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next629) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨2080,2,1584⟩::prior629) (dest:=prior172) (by decide +kernel) (p172 target)),(by simp)⟩)
def prior631 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨138280,1,100668⟩,⟨385045,1,122943⟩]
private def terminal631 : RejectedPartition record.model := ⟨HeavyA.U975To990.c988,HeavyA.U975To990.rejects _ (by decide +kernel)⟩
theorem p631 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior631 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal631.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal631 (by exact fun _ h => h))
def prior634 : List Block := [⟨258,2,195⟩,⟨2056,2,1548⟩,⟨24597,1,196671⟩,⟨33440,1,14832⟩]
private def next634 : List Block := [⟨463936,1,212736⟩]
theorem p634 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior634 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next634) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨463936,1,212736⟩::prior634) (dest:=prior191) (by decide +kernel) (p191 target)),(by simp)⟩)
def prior635 : List Block := [⟨258,2,195⟩,⟨2056,2,1548⟩,⟨24597,1,196671⟩,⟨426688,1,219584⟩]
private def next635 : List Block := [⟨5152,1,3888⟩,⟨70688,1,24368⟩]
theorem p635 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior635 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next635) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (prior:=⟨5152,1,3888⟩::prior635) (dest:=prior61) (by decide +kernel) (p61 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GAAction2.act GAAction8.act) GAAction32.act) GAAction16.act) (prior:=⟨70688,1,24368⟩::prior635) (dest:=prior191) (by decide +kernel) (p191 target)),(by simp)⟩)⟩)
def prior636 : List Block := [⟨258,2,195⟩,⟨2056,2,1548⟩,⟨24597,1,196671⟩,⟨492192,1,223728⟩]
private def next636 : List Block := [⟨5184,1,28416⟩]
theorem p636 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior636 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next636) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨5184,1,28416⟩::prior636) (dest:=prior170) (by decide +kernel) (p170 target)),(by simp)⟩)
def prior637 : List Block := [⟨258,2,195⟩,⟨2056,2,1548⟩,⟨24597,1,196671⟩,⟨492224,1,199104⟩]
private def next637 : List Block := [⟨5152,1,3888⟩]
theorem p637 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior637 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next637) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (prior:=⟨5152,1,3888⟩::prior637) (dest:=prior63) (by decide +kernel) (p63 target)),(by simp)⟩)
def prior638 : List Block := [⟨258,2,195⟩,⟨2056,2,1548⟩,⟨57365,1,208959⟩,⟨131776,1,125376⟩]
private def next638 : List Block := [⟨5152,1,3888⟩,⟨332832,1,188208⟩]
theorem p638 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior638 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next638) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (prior:=⟨5152,1,3888⟩::prior638) (dest:=prior64) (by decide +kernel) (p64 target)),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨332832,1,188208⟩::prior638) (dest:=prior193) (by decide +kernel) (p193 target)),(by simp)⟩)⟩)
def prior639 : List Block := [⟨258,2,195⟩,⟨2056,2,1548⟩,⟨57365,1,208959⟩,⟨197280,1,121328⟩]
private def next639 : List Block := [⟨267328,1,192256⟩]
theorem p639 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior639 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next639) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction8.act) GAAction32.act) GAAction16.act) (prior:=⟨267328,1,192256⟩::prior639) (dest:=prior193) (by decide +kernel) (p193 target)),(by simp)⟩)
def prior640 : List Block := [⟨258,2,195⟩,⟨2056,2,1548⟩,⟨57365,1,208959⟩,⟨459456,1,211392⟩]
private def next640 : List Block := [⟨5152,1,3888⟩]
theorem p640 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior640 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next640) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (prior:=⟨5152,1,3888⟩::prior640) (dest:=prior66) (by decide +kernel) (p66 target)),(by simp)⟩)
def prior641 : List Block := [⟨258,2,195⟩,⟨2056,2,1548⟩,⟨131744,1,100848⟩,⟨385045,1,122943⟩]
private def next641 : List Block := [⟨5184,1,28416⟩]
theorem p641 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior641 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next641) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction16.act) (prior:=⟨5184,1,28416⟩::prior641) (dest:=prior172) (by decide +kernel) (p172 target)),(by simp)⟩)
def prior642 : List Block := [⟨258,2,195⟩,⟨2056,2,1548⟩,⟨131776,1,125376⟩,⟨385045,1,122943⟩]
private def next642 : List Block := [⟨5152,1,3888⟩]
theorem p642 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior642 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next642) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction8.act GAAction32.act) GAAction32.act) (prior:=⟨5152,1,3888⟩::prior642) (dest:=prior68) (by decide +kernel) (p68 target)),(by simp)⟩)
def prior645 : List Block := [⟨258,2,195⟩,⟨2112,2,26112⟩,⟨5128,1,3852⟩,⟨516117,1,24639⟩]
private def next645 : List Block := [⟨672,1,2544⟩]
theorem p645 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior645 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next645) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction16.act GAAction32.act) (prior:=⟨672,1,2544⟩::prior645) (dest:=prior71) (by decide +kernel) (p71 target)),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p645
