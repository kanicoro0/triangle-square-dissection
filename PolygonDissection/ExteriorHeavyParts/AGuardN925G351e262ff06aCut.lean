import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AC553To560
import PolygonDissection.ExteriorHeavyParts.AC593To600
import PolygonDissection.ExteriorHeavyParts.AC746To753
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN2G3ae3dada90caCut
import PolygonDissection.ExteriorHeavyParts.APivotCut3
import PolygonDissection.ExteriorHeavyParts.APivotCut5
import PolygonDissection.ExteriorHeavyParts.APivotCut7
import PolygonDissection.ExteriorHeavyParts.AU1007To1022
import PolygonDissection.ExteriorHeavyParts.AU1090To1101
import PolygonDissection.ExteriorHeavyParts.GAAction1
import PolygonDissection.ExteriorHeavyParts.GAAction16
import PolygonDissection.ExteriorHeavyParts.GAAction4
import PolygonDissection.ExteriorHeavyParts.GAAction8
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior925 : List Block := [⟨258,2,195⟩,⟨57365,1,208959⟩,⟨138312,1,125196⟩,⟨328352,1,186864⟩]
private def terminal925 : RejectedPartition record.model := ⟨HeavyA.C746To753.c749,HeavyA.C746To753.rejects _ (by decide +kernel)⟩
theorem p925 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior925 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal925.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal925 (by exact fun _ h => h))
def prior936 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨516117,1,24639⟩]
private def next936 : List Block := [⟨2080,2,1584⟩]
theorem p936 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior936 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next936) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨2080,2,1584⟩::prior936) (dest:=prior71) (by decide +kernel) (p71 target)),(by simp)⟩)
def prior940 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨7208,1,2364⟩,⟨516117,1,24639⟩]
private def terminal940 : RejectedPartition record.model := ⟨HeavyA.U1090To1101.c1099,HeavyA.U1090To1101.rejects _ (by decide +kernel)⟩
theorem p940 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior940 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal940.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal940 (by exact fun _ h => h))
def prior962 : List Block := [⟨320,2,24768⟩,⟨2698,1,4047⟩,⟨5152,1,3888⟩,⟨253973,1,188479⟩]
theorem p962 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior962 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior963 : List Block := [⟨320,2,24768⟩,⟨2698,1,4047⟩,⟨5152,1,3888⟩,⟨516117,1,24639⟩]
private def terminal963 : RejectedPartition record.model := ⟨HeavyA.U1090To1101.c1098,HeavyA.U1090To1101.rejects _ (by decide +kernel)⟩
theorem p963 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior963 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (dest:=terminal963.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal963 (by exact fun _ h => h))
def prior965 : List Block := [⟨320,2,24768⟩,⟨2698,1,4047⟩,⟨136224,1,102192⟩,⟨385045,1,122943⟩]
private def terminal965 : RejectedPartition record.model := ⟨HeavyA.U1007To1022.c1020,HeavyA.U1007To1022.rejects _ (by decide +kernel)⟩
theorem p965 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior965 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal965.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal965 (by exact fun _ h => h))
def prior972 : List Block := [⟨320,2,24768⟩,⟨5122,1,3843⟩,⟨24597,1,196671⟩,⟨492168,1,223692⟩]
theorem p972 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior972 :=
  FamilyAction.fromSubset GAAction8.act (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior973 : List Block := [⟨320,2,24768⟩,⟨5122,1,3843⟩,⟨24597,1,196671⟩,⟨494248,1,225276⟩]
theorem p973 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior973 :=
  FamilyAction.fromSubset GAAction8.act (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior975 : List Block := [⟨320,2,24768⟩,⟨5122,1,3843⟩,⟨131720,1,100812⟩,⟨385045,1,122943⟩]
theorem p975 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior975 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction1.act GAAction8.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior977 : List Block := [⟨320,2,24768⟩,⟨5122,1,3843⟩,⟨133800,1,102396⟩,⟨385045,1,122943⟩]
theorem p977 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior977 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction1.act GAAction8.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior979 : List Block := [⟨320,2,24768⟩,⟨7178,1,2319⟩,⟨24597,1,196671⟩,⟨492192,1,223728⟩]
private def terminal979 : RejectedPartition record.model := ⟨HeavyA.C553To560.c558,HeavyA.C553To560.rejects _ (by decide +kernel)⟩
theorem p979 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior979 :=
  FamilyAction.fromSubset GAAction8.act (dest:=terminal979.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal979 (by exact fun _ h => h))
def prior980 : List Block := [⟨320,2,24768⟩,⟨7178,1,2319⟩,⟨131744,1,100848⟩,⟨385045,1,122943⟩]
private def terminal980 : RejectedPartition record.model := ⟨HeavyA.U1007To1022.c1007,HeavyA.U1007To1022.rejects _ (by decide +kernel)⟩
theorem p980 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior980 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction1.act GAAction8.act) (dest:=terminal980.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal980 (by exact fun _ h => h))
def prior987 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨33922,1,15171⟩,⟨465448,1,220092⟩]
private def terminal987 : RejectedPartition record.model := ⟨HeavyA.C593To600.c596,HeavyA.C593To600.rejects _ (by decide +kernel)⟩
theorem p987 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior987 :=
  FamilyAction.fromSubset GAAction8.act (dest:=terminal987.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal987 (by exact fun _ h => h))
def prior988 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨36362,1,13455⟩,⟨463008,1,218224⟩]
private def terminal988 : RejectedPartition record.model := ⟨HeavyA.C593To600.c598,HeavyA.C593To600.rejects _ (by decide +kernel)⟩
theorem p988 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior988 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction4.act GAAction8.act) (dest:=terminal988.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal988 (by exact fun _ h => h))
def prior993 : List Block := [⟨642,1,2499⟩,⟨2344,2,1788⟩,⟨5184,1,28416⟩,⟨516117,1,24639⟩]
private def terminal993 : RejectedPartition record.model := ⟨HeavyA.U1090To1101.c1096,HeavyA.U1090To1101.rejects _ (by decide +kernel)⟩
theorem p993 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior993 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal993.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal993 (by exact fun _ h => h))
def prior1005 : List Block := [⟨642,1,2499⟩,⟨2376,2,26316⟩,⟨5152,1,3888⟩,⟨516117,1,24639⟩]
private def terminal1005 : RejectedPartition record.model := ⟨HeavyA.U1090To1101.c1097,HeavyA.U1090To1101.rejects _ (by decide +kernel)⟩
theorem p1005 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1005 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1005.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1005 (by exact fun _ h => h))
def prior1007 : List Block := [⟨642,1,2499⟩,⟨2376,2,26316⟩,⟨24597,1,196671⟩,⟨496672,1,225072⟩]
theorem p1007 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1007 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1009 : List Block := [⟨642,1,2499⟩,⟨2376,2,26316⟩,⟨136224,1,102192⟩,⟨385045,1,122943⟩]
theorem p1009 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1009 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior1162 : List Block := [⟨642,1,2499⟩,⟨5184,1,28416⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p1162 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1162 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1163 : List Block := [⟨642,1,2499⟩,⟨5184,1,28416⟩,⟨24597,1,196671⟩,⟨493576,2,222732⟩]
theorem p1163 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1163 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1169 : List Block := [⟨642,1,2499⟩,⟨5184,1,28416⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p1169 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1169 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior1173 : List Block := [⟨642,1,2499⟩,⟨5184,1,28416⟩,⟨133128,2,99852⟩,⟨385045,1,122943⟩]
theorem p1173 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1173 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior1203 : List Block := [⟨642,1,2499⟩,⟨5416,1,4092⟩,⟨57365,1,208959⟩,⟨133184,2,124416⟩]
theorem p1203 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1203 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior1204 : List Block := [⟨642,1,2499⟩,⟨5416,1,4092⟩,⟨57365,1,208959⟩,⟨196608,2,118784⟩]
theorem p1204 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1204 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p1204
