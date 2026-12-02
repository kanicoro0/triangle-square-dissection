import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.APivotCut3
import PolygonDissection.ExteriorHeavyParts.APivotCut5
import PolygonDissection.ExteriorHeavyParts.APivotCut7
import PolygonDissection.ExteriorHeavyParts.GAAction1
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1205 : List Block := [⟨642,1,2499⟩,⟨5416,1,4092⟩,⟨57365,1,208959⟩,⟨460864,2,210432⟩]
theorem p1205 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1205 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior1207 : List Block := [⟨642,1,2499⟩,⟨5416,1,4092⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p1207 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1207 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior1209 : List Block := [⟨642,1,2499⟩,⟨5416,1,4092⟩,⟨133184,2,124416⟩,⟨385045,1,122943⟩]
theorem p1209 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1209 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior1221 : List Block := [⟨642,1,2499⟩,⟨5448,1,28620⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p1221 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1221 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1222 : List Block := [⟨642,1,2499⟩,⟨5448,1,28620⟩,⟨24597,1,196671⟩,⟨493600,2,222768⟩]
theorem p1222 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1222 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1224 : List Block := [⟨642,1,2499⟩,⟨5448,1,28620⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p1224 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1224 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior1226 : List Block := [⟨642,1,2499⟩,⟨5448,1,28620⟩,⟨133152,2,99888⟩,⟨385045,1,122943⟩]
theorem p1226 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1226 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior1239 : List Block := [⟨642,1,2499⟩,⟨7208,1,2364⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
theorem p1239 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1239 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1241 : List Block := [⟨642,1,2499⟩,⟨7208,1,2364⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p1241 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1241 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1252 : List Block := [⟨642,1,2499⟩,⟨7208,1,2364⟩,⟨57365,1,208959⟩,⟨196608,2,118784⟩]
theorem p1252 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1252 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior1255 : List Block := [⟨642,1,2499⟩,⟨7208,1,2364⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p1255 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1255 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior1269 : List Block := [⟨642,1,2499⟩,⟨7240,1,26892⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p1269 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1269 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1272 : List Block := [⟨642,1,2499⟩,⟨7240,1,26892⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p1272 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1272 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior1276 : List Block := [⟨642,1,2499⟩,⟨7528,1,27132⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p1276 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1276 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1277 : List Block := [⟨642,1,2499⟩,⟨7528,1,27132⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p1277 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1277 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior1540 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨463936,1,212736⟩]
theorem p1540 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1540 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1541 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨464200,1,212940⟩]
theorem p1541 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1541 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1542 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨465992,1,211212⟩]
theorem p1542 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1542 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1543 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨466280,1,211452⟩]
theorem p1543 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1543 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1546 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨34824,2,13836⟩,⟨463936,1,212736⟩]
theorem p1546 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1546 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1547 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨34824,2,13836⟩,⟨464224,1,212976⟩]
theorem p1547 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1547 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1550 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨37896,1,16140⟩,⟨460864,2,210432⟩]
theorem p1550 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1550 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1551 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨37896,1,16140⟩,⟨461152,2,210672⟩]
theorem p1551 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1551 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior1552 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨38184,1,16380⟩,⟨460864,2,210432⟩]
theorem p1552 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1552 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p1552
