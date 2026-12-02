import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.APivotCut3
import PolygonDissection.ExteriorHeavyParts.APivotCut5
import PolygonDissection.ExteriorHeavyParts.APivotCut7
import PolygonDissection.ExteriorHeavyParts.AU1090To1101
import PolygonDissection.ExteriorHeavyParts.GAAction1
import PolygonDissection.ExteriorHeavyParts.GAAction32
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2080,2,1584⟩,⟨5184,1,28416⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p2 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior3 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2080,2,1584⟩,⟨5184,1,28416⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p3 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior3 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior4 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2080,2,1584⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨463936,1,212736⟩]
theorem p4 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior4 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior5 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2080,2,1584⟩,⟨57365,1,208959⟩,⟨136256,1,126720⟩,⟨327680,2,184320⟩]
theorem p5 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior5 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior57 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2080,2,1584⟩,⟨5184,1,28416⟩,⟨24597,1,196671⟩]
theorem p57 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior57 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior58 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2080,2,1584⟩,⟨5184,1,28416⟩,⟨253973,1,188479⟩]
theorem p58 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior58 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior59 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2080,2,1584⟩,⟨5184,1,28416⟩,⟨516117,1,24639⟩]
private def terminal59 : RejectedPartition record.model := ⟨HeavyA.U1090To1101.c1090,HeavyA.U1090To1101.rejects _ (by decide +kernel)⟩
theorem p59 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior59 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal59.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal59 (by exact fun _ h => h))
def prior61 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2080,2,1584⟩,⟨24597,1,196671⟩,⟨431168,1,220928⟩]
theorem p61 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior61 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior63 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2080,2,1584⟩,⟨24597,1,196671⟩,⟨496704,1,200448⟩]
theorem p63 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior63 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior64 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2080,2,1584⟩,⟨57365,1,208959⟩,⟨136256,1,126720⟩]
theorem p64 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior64 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior66 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2080,2,1584⟩,⟨57365,1,208959⟩,⟨463936,1,212736⟩]
theorem p66 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior66 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior68 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2080,2,1584⟩,⟨136256,1,126720⟩,⟨385045,1,122943⟩]
theorem p68 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior68 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior71 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2112,2,26112⟩,⟨5152,1,3888⟩,⟨516117,1,24639⟩]
private def terminal71 : RejectedPartition record.model := ⟨HeavyA.U1090To1101.c1091,HeavyA.U1090To1101.rejects _ (by decide +kernel)⟩
theorem p71 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior71 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal71.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal71 (by exact fun _ h => h))
def prior72 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨496672,1,225072⟩]
theorem p72 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior72 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior73 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2112,2,26112⟩,⟨136224,1,102192⟩,⟨385045,1,122943⟩]
theorem p73 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior73 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior115 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨5184,1,28416⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p115 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior115 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior116 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨5184,1,28416⟩,⟨24597,1,196671⟩,⟨493600,2,222768⟩]
theorem p116 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior116 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior118 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨5184,1,28416⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p118 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior118 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior120 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨5184,1,28416⟩,⟨133152,2,99888⟩,⟨385045,1,122943⟩]
theorem p120 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior120 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior122 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨7264,1,26928⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p122 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior122 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior123 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨7264,1,26928⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p123 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior123 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GAAction1.act GAAction32.act) GAAction32.act) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior151 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨463936,1,212736⟩]
theorem p151 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior151 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior152 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨466016,1,211248⟩]
theorem p152 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior152 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior153 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨24597,1,196671⟩,⟨34848,2,13872⟩,⟨463936,1,212736⟩]
theorem p153 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior153 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction32.act GAAction32.act) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p153
