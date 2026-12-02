import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AC577To584
import PolygonDissection.ExteriorHeavyParts.AC585To592
import PolygonDissection.ExteriorHeavyParts.AC593To600
import PolygonDissection.ExteriorHeavyParts.AC601To737
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN154G8ee29372386cCut
import PolygonDissection.ExteriorHeavyParts.AGuardN201Gd5cef2284a77Cut
import PolygonDissection.ExteriorHeavyParts.APivotCut3
import PolygonDissection.ExteriorHeavyParts.APivotCut5
import PolygonDissection.ExteriorHeavyParts.APivotCut7
import PolygonDissection.ExteriorHeavyParts.AU1007To1022
import PolygonDissection.ExteriorHeavyParts.AU778To974
import PolygonDissection.ExteriorHeavyParts.GAAction1
import PolygonDissection.ExteriorHeavyParts.GAAction16
import PolygonDissection.ExteriorHeavyParts.GAAction2
import PolygonDissection.ExteriorHeavyParts.GAAction32
import PolygonDissection.ExteriorHeavyParts.GAAction4
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1949 : List Block := [⟨2314,2,1743⟩,⟨57365,1,208959⟩,⟨132288,1,125760⟩,⟨332320,1,187824⟩]
private def terminal1949 : RejectedPartition record.model := ⟨HeavyA.U778To974.c780,HeavyA.U778To974.rejects _ (by decide +kernel)⟩
theorem p1949 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1949 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction1.act GAAction4.act) (dest:=terminal1949.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1949 (by exact fun _ h => h))
def prior1950 : List Block := [⟨2370,2,26307⟩,⟨24597,1,196671⟩,⟨99848,1,25228⟩,⟨397472,1,197744⟩]
private def terminal1950 : RejectedPartition record.model := ⟨HeavyA.C577To584.c582,HeavyA.C577To584.rejects _ (by decide +kernel)⟩
theorem p1950 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1950 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1950.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1950 (by exact fun _ h => h))
def prior1951 : List Block := [⟨2698,1,4047⟩,⟨5472,1,28656⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p1951 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1951 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t3 (by exact fun _ h => h))
def prior1952 : List Block := [⟨2698,1,4047⟩,⟨5472,1,28656⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def terminal1952 : RejectedPartition record.model := ⟨HeavyA.U1007To1022.c1018,HeavyA.U1007To1022.rejects _ (by decide +kernel)⟩
theorem p1952 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1952 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal1952.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1952 (by exact fun _ h => h))
def prior1982 : List Block := [⟨2698,1,4047⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨463936,1,212736⟩]
theorem p1982 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1982 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t3 (by exact fun _ h => h))
def prior1983 : List Block := [⟨2698,1,4047⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨464224,1,212976⟩]
theorem p1983 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1983 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t3 (by exact fun _ h => h))
def prior1995 : List Block := [⟨2698,1,4047⟩,⟨57365,1,208959⟩,⟨131392,2,123072⟩,⟨332832,1,188208⟩]
private def terminal1995 : RejectedPartition record.model := ⟨HeavyA.U778To974.c784,HeavyA.U778To974.rejects _ (by decide +kernel)⟩
theorem p1995 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1995 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal1995.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1995 (by exact fun _ h => h))
def prior1996 : List Block := [⟨2698,1,4047⟩,⟨57365,1,208959⟩,⟨136256,1,126720⟩,⟨327680,2,184320⟩]
private def next1996 : List Block := [⟨288,2,240⟩]
theorem p1996 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1996 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1996) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction16.act (prior:=⟨288,2,240⟩::prior1996) (dest:=prior199) (by decide +kernel) (p199 target)),(by simp)⟩)
def prior1997 : List Block := [⟨2698,1,4047⟩,⟨57365,1,208959⟩,⟨136256,1,126720⟩,⟨327968,2,184560⟩]
private def terminal1997 : RejectedPartition record.model := ⟨HeavyA.U778To974.c783,HeavyA.U778To974.rejects _ (by decide +kernel)⟩
theorem p1997 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1997 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal1997.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1997 (by exact fun _ h => h))
def prior1998 : List Block := [⟨2698,1,4047⟩,⟨57365,1,208959⟩,⟨136544,1,126960⟩,⟨327680,2,184320⟩]
private def terminal1998 : RejectedPartition record.model := ⟨HeavyA.U778To974.c782,HeavyA.U778To974.rejects _ (by decide +kernel)⟩
theorem p1998 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1998 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1998.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1998 (by exact fun _ h => h))
def prior2006 : List Block := [⟨2986,1,3903⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨463936,1,212736⟩]
private def terminal2006 : RejectedPartition record.model := ⟨HeavyA.C585To592.c590,HeavyA.C585To592.rejects _ (by decide +kernel)⟩
theorem p2006 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2006 :=
  FamilyAction.fromSubset GAAction2.act (dest:=terminal2006.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2006 (by exact fun _ h => h))
def prior2007 : List Block := [⟨2986,1,3903⟩,⟨57365,1,208959⟩,⟨136256,1,126720⟩,⟨327680,2,184320⟩]
private def terminal2007 : RejectedPartition record.model := ⟨HeavyA.U778To974.c785,HeavyA.U778To974.rejects _ (by decide +kernel)⟩
theorem p2007 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2007 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal2007.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2007 (by exact fun _ h => h))
def prior2008 : List Block := [⟨3498,1,3519⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨463424,1,212352⟩]
private def terminal2008 : RejectedPartition record.model := ⟨HeavyA.C585To592.c592,HeavyA.C585To592.rejects _ (by decide +kernel)⟩
theorem p2008 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2008 :=
  FamilyAction.fromSubset GAAction2.act (dest:=terminal2008.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2008 (by exact fun _ h => h))
def prior2009 : List Block := [⟨3498,1,3519⟩,⟨57365,1,208959⟩,⟨135744,1,126336⟩,⟨327680,2,184320⟩]
private def terminal2009 : RejectedPartition record.model := ⟨HeavyA.U778To974.c786,HeavyA.U778To974.rejects _ (by decide +kernel)⟩
theorem p2009 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2009 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal2009.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2009 (by exact fun _ h => h))
def prior2149 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨67010,1,15235⟩,⟨399912,1,199612⟩]
private def terminal2149 : RejectedPartition record.model := ⟨HeavyA.C593To600.c597,HeavyA.C593To600.rejects _ (by decide +kernel)⟩
theorem p2149 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2149 :=
  FamilyAction.fromSubset GAAction2.act (dest:=terminal2149.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2149 (by exact fun _ h => h))
def prior2150 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨67136,1,12928⟩,⟨397442,1,197699⟩]
private def next2150 : List Block := [⟨2344,2,1788⟩]
theorem p2150 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2150 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2150) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction16.act (prior:=⟨2344,2,1788⟩::prior2150) (dest:=prior507) (by decide +kernel) (p507 target)),(by simp)⟩)
def prior2151 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨67136,1,12928⟩,⟨399786,1,197311⟩]
private def terminal2151 : RejectedPartition record.model := ⟨HeavyA.C601To737.c601,HeavyA.C601To737.rejects _ (by decide +kernel)⟩
theorem p2151 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2151 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction2.act GAAction4.act) (dest:=terminal2151.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2151 (by exact fun _ h => h))
def prior2152 : List Block := [⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨69450,1,13391⟩,⟨397472,1,197744⟩]
private def terminal2152 : RejectedPartition record.model := ⟨HeavyA.C593To600.c600,HeavyA.C593To600.rejects _ (by decide +kernel)⟩
theorem p2152 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2152 :=
  FamilyAction.fromSubset GAAction2.act (dest:=terminal2152.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2152 (by exact fun _ h => h))
def prior2153 : List Block := [⟨24597,1,196671⟩,⟨33026,2,12483⟩,⟨66696,1,23372⟩,⟨399968,1,224176⟩]
private def terminal2153 : RejectedPartition record.model := ⟨HeavyA.C593To600.c593,HeavyA.C593To600.rejects _ (by decide +kernel)⟩
theorem p2153 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2153 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal2153.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2153 (by exact fun _ h => h))
def prior2154 : List Block := [⟨24597,1,196671⟩,⟨33026,2,12483⟩,⟨69160,1,21692⟩,⟨397504,1,222272⟩]
private def terminal2154 : RejectedPartition record.model := ⟨HeavyA.C593To600.c594,HeavyA.C593To600.rejects _ (by decide +kernel)⟩
theorem p2154 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2154 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal2154.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2154 (by exact fun _ h => h))
def prior2155 : List Block := [⟨24597,1,196671⟩,⟨34368,1,21120⟩,⟨67850,2,22223⟩,⟨397472,1,197744⟩]
private def terminal2155 : RejectedPartition record.model := ⟨HeavyA.C593To600.c599,HeavyA.C593To600.rejects _ (by decide +kernel)⟩
theorem p2155 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2155 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction2.act GAAction4.act) (dest:=terminal2155.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2155 (by exact fun _ h => h))
def prior2171 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨24597,1,196671⟩]
theorem p2171 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2171 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior2175 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨57365,1,208959⟩]
theorem p2175 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2175 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior2180 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨253973,1,188479⟩]
theorem p2180 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2180 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p2180
