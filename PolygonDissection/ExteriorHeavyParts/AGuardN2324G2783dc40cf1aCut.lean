import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN925G351e262ff06aCut
import PolygonDissection.ExteriorHeavyParts.APivotCut3
import PolygonDissection.ExteriorHeavyParts.APivotCut5
import PolygonDissection.ExteriorHeavyParts.APivotCut7
import PolygonDissection.ExteriorHeavyParts.GAAction1
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2324 : List Block := [⟨642,1,2499⟩,⟨2376,2,26316⟩,⟨253973,1,188479⟩]
theorem p2324 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2324 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior2325 : List Block := [⟨642,1,2499⟩,⟨2376,2,26316⟩,⟨516117,1,24639⟩]
private def next2325 : List Block := [⟨5152,1,3888⟩]
theorem p2325 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2325 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2325) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior2325) (dest:=prior1005) (by decide +kernel) (p1005 target)),(by simp)⟩)
def prior2400 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
theorem p2400 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2400 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior2401 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨33032,2,12492⟩]
theorem p2401 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2401 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior2402 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨35112,2,14076⟩]
theorem p2402 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2402 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior2403 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨426304,2,217280⟩]
theorem p2403 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2403 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior2404 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨428360,2,218828⟩]
theorem p2404 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2404 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior2405 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
theorem p2405 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2405 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior2406 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨491784,2,221388⟩]
theorem p2406 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2406 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior2407 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨491840,2,196800⟩]
theorem p2407 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2407 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior2408 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨493864,2,222972⟩]
theorem p2408 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2408 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior2409 : List Block := [⟨642,1,2499⟩,⟨24597,1,196671⟩,⟨493896,2,198348⟩]
theorem p2409 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2409 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut3.t1 (by exact fun _ h => h))
def prior2462 : List Block := [⟨642,1,2499⟩,⟨57365,1,208959⟩,⟨131392,2,123072⟩]
theorem p2462 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2462 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior2463 : List Block := [⟨642,1,2499⟩,⟨57365,1,208959⟩,⟨133448,2,124620⟩]
theorem p2463 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2463 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior2464 : List Block := [⟨642,1,2499⟩,⟨57365,1,208959⟩,⟨196608,2,118784⟩]
theorem p2464 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2464 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior2465 : List Block := [⟨642,1,2499⟩,⟨57365,1,208959⟩,⟨196872,2,118988⟩]
theorem p2465 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2465 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior2466 : List Block := [⟨642,1,2499⟩,⟨57365,1,208959⟩,⟨198952,2,120572⟩]
theorem p2466 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2466 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior2467 : List Block := [⟨642,1,2499⟩,⟨57365,1,208959⟩,⟨459072,2,209088⟩]
theorem p2467 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2467 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior2468 : List Block := [⟨642,1,2499⟩,⟨57365,1,208959⟩,⟨461128,2,210636⟩]
theorem p2468 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2468 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyA.Cut5.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut5.t1 (by exact fun _ h => h))
def prior2479 : List Block := [⟨642,1,2499⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
theorem p2479 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2479 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior2485 : List Block := [⟨642,1,2499⟩,⟨131336,2,98508⟩,⟨385045,1,122943⟩]
theorem p2485 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2485 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior2489 : List Block := [⟨642,1,2499⟩,⟨131392,2,123072⟩,⟨385045,1,122943⟩]
theorem p2489 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2489 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior2495 : List Block := [⟨642,1,2499⟩,⟨133416,2,100092⟩,⟨385045,1,122943⟩]
theorem p2495 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2495 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
def prior2496 : List Block := [⟨642,1,2499⟩,⟨133448,2,124620⟩,⟨385045,1,122943⟩]
theorem p2496 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior2496 :=
  FamilyAction.fromSubset GAAction1.act (dest:=HeavyA.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyA.Cut7.t1 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p2496
