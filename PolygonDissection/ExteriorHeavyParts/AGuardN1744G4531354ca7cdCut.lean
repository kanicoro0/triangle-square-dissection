import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AC553To560
import PolygonDissection.ExteriorHeavyParts.AC577To584
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN201Gd5cef2284a77Cut
import PolygonDissection.ExteriorHeavyParts.APivotCut3
import PolygonDissection.ExteriorHeavyParts.APivotCut5
import PolygonDissection.ExteriorHeavyParts.APivotCut7
import PolygonDissection.ExteriorHeavyParts.AU1090To1101
import PolygonDissection.ExteriorHeavyParts.AU762To777
import PolygonDissection.ExteriorHeavyParts.GAAction1
import PolygonDissection.ExteriorHeavyParts.GAAction16
import PolygonDissection.ExteriorHeavyParts.GAAction2
import PolygonDissection.ExteriorHeavyParts.GAAction4
import PolygonDissection.ExteriorHeavyParts.GAAction8
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1744 : List Block := [⟨906,1,2319⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨463936,1,212736⟩]
private def next1744 : List Block := [⟨2080,2,1584⟩]
theorem p1744 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1744 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1744) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨2080,2,1584⟩::prior1744) (dest:=prior255) (by decide +kernel) (p255 target)),(by simp)⟩)
def prior1745 : List Block := [⟨906,1,2319⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨466016,1,211248⟩]
private def terminal1745 : RejectedPartition record.model := ⟨HeavyA.C553To560.c556,HeavyA.C553To560.rejects _ (by decide +kernel)⟩
theorem p1745 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1745 :=
  FamilyAction.fromSubset GAAction2.act (dest:=terminal1745.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1745 (by exact fun _ h => h))
def prior1746 : List Block := [⟨906,1,2319⟩,⟨24597,1,196671⟩,⟨34848,2,13872⟩,⟨463936,1,212736⟩]
private def terminal1746 : RejectedPartition record.model := ⟨HeavyA.C553To560.c554,HeavyA.C553To560.rejects _ (by decide +kernel)⟩
theorem p1746 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1746 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1746.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1746 (by exact fun _ h => h))
def prior1747 : List Block := [⟨906,1,2319⟩,⟨24597,1,196671⟩,⟨37920,1,16176⟩,⟨460864,2,210432⟩]
private def terminal1747 : RejectedPartition record.model := ⟨HeavyA.C553To560.c555,HeavyA.C553To560.rejects _ (by decide +kernel)⟩
theorem p1747 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1747 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1747.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1747 (by exact fun _ h => h))
def prior1757 : List Block := [⟨906,1,2319⟩,⟨57365,1,208959⟩,⟨133184,2,124416⟩,⟨332832,1,188208⟩]
private def terminal1757 : RejectedPartition record.model := ⟨HeavyA.U762To777.c770,HeavyA.U762To777.rejects _ (by decide +kernel)⟩
theorem p1757 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1757 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal1757.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1757 (by exact fun _ h => h))
def prior1758 : List Block := [⟨906,1,2319⟩,⟨57365,1,208959⟩,⟨136256,1,126720⟩,⟨327680,2,184320⟩]
private def next1758 : List Block := [⟨2080,2,1584⟩]
theorem p1758 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1758 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1758) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨2080,2,1584⟩::prior1758) (dest:=prior256) (by decide +kernel) (p256 target)),(by simp)⟩)
def prior1759 : List Block := [⟨906,1,2319⟩,⟨57365,1,208959⟩,⟨136256,1,126720⟩,⟨329760,2,185904⟩]
private def terminal1759 : RejectedPartition record.model := ⟨HeavyA.U762To777.c769,HeavyA.U762To777.rejects _ (by decide +kernel)⟩
theorem p1759 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1759 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal1759.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1759 (by exact fun _ h => h))
def prior1760 : List Block := [⟨906,1,2319⟩,⟨57365,1,208959⟩,⟨138336,1,125232⟩,⟨327680,2,184320⟩]
private def terminal1760 : RejectedPartition record.model := ⟨HeavyA.U762To777.c768,HeavyA.U762To777.rejects _ (by decide +kernel)⟩
theorem p1760 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1760 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1760.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1760 (by exact fun _ h => h))
def prior1768 : List Block := [⟨1154,1,2883⟩,⟨2344,2,1788⟩,⟨4672,1,28032⟩,⟨516117,1,24639⟩]
private def terminal1768 : RejectedPartition record.model := ⟨HeavyA.U1090To1101.c1100,HeavyA.U1090To1101.rejects _ (by decide +kernel)⟩
theorem p1768 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1768 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1768.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1768 (by exact fun _ h => h))
def prior1780 : List Block := [⟨1154,1,2883⟩,⟨2376,2,26316⟩,⟨4640,1,3504⟩,⟨516117,1,24639⟩]
private def terminal1780 : RejectedPartition record.model := ⟨HeavyA.U1090To1101.c1101,HeavyA.U1090To1101.rejects _ (by decide +kernel)⟩
theorem p1780 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1780 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1780.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1780 (by exact fun _ h => h))
def prior1782 : List Block := [⟨1154,1,2883⟩,⟨2376,2,26316⟩,⟨24597,1,196671⟩,⟨496160,1,224688⟩]
theorem p1782 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1782 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior1784 : List Block := [⟨1154,1,2883⟩,⟨2376,2,26316⟩,⟨135712,1,101808⟩,⟨385045,1,122943⟩]
theorem p1784 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1784 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t2 (by exact fun _ h => h))
def prior1838 : List Block := [⟨1154,1,2883⟩,⟨4672,1,28032⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p1838 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1838 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior1841 : List Block := [⟨1154,1,2883⟩,⟨4672,1,28032⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p1841 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1841 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t2 (by exact fun _ h => h))
def prior1845 : List Block := [⟨1154,1,2883⟩,⟨7016,1,27516⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p1845 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1845 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior1846 : List Block := [⟨1154,1,2883⟩,⟨7016,1,27516⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p1846 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1846 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t2 (by exact fun _ h => h))
def prior1888 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨463424,1,212352⟩]
theorem p1888 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1888 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior1889 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨465768,1,211836⟩]
theorem p1889 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1889 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior1891 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨37384,1,15756⟩,⟨461152,2,210672⟩]
theorem p1891 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1891 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t2 (by exact fun _ h => h))
def prior1905 : List Block := [⟨1154,1,2883⟩,⟨57365,1,208959⟩,⟨133448,2,124620⟩,⟨332320,1,187824⟩]
theorem p1905 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1905 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t2 (by exact fun _ h => h))
def prior1906 : List Block := [⟨1154,1,2883⟩,⟨57365,1,208959⟩,⟨135744,1,126336⟩,⟨327680,2,184320⟩]
theorem p1906 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1906 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t2 (by exact fun _ h => h))
def prior1908 : List Block := [⟨1154,1,2883⟩,⟨57365,1,208959⟩,⟨138088,1,125820⟩,⟨327680,2,184320⟩]
theorem p1908 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1908 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t2 (by exact fun _ h => h))
def prior1910 : List Block := [⟨1216,1,27456⟩,⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def next1910 : List Block := [⟨4640,1,3504⟩]
theorem p1910 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1910 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1910) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction4.act GAAction16.act) (prior:=⟨4640,1,3504⟩::prior1910) (dest:=prior474) (by decide +kernel) (p474 target)),(by simp)⟩)
def prior1911 : List Block := [⟨1216,1,27456⟩,⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨496160,1,224688⟩]
private def terminal1911 : RejectedPartition record.model := ⟨HeavyA.C577To584.c581,HeavyA.C577To584.rejects _ (by decide +kernel)⟩
theorem p1911 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1911 :=
  FamilyAction.fromSubset GAAction4.act (dest:=terminal1911.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1911 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p1911
