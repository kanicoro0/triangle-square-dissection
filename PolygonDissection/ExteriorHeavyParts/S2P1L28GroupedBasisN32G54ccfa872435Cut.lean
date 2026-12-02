import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT0To31
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT192To220
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT32To63
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT64To95
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT96To127
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨258,2,110787⟩,⟨648,1,2508⟩,⟨59445,1,218639⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT32To63.t37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT32To63.t37 (by exact fun _ h => h))
def prior33 : List Block := [⟨258,2,110787⟩,⟨648,1,2508⟩,⟨116757,1,185919⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT32To63.t39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT32To63.t39 (by exact fun _ h => h))
def prior34 : List Block := [⟨258,2,110787⟩,⟨1216,1,27456⟩,⟨116757,1,185919⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t0 (by exact fun _ h => h))
def prior35 : List Block := [⟨258,2,110787⟩,⟨5128,1,3852⟩,⟨57365,1,217151⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t95.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t95 (by exact fun _ h => h))
def prior36 : List Block := [⟨258,2,110787⟩,⟨5128,1,3852⟩,⟨59445,1,218639⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t98.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t98 (by exact fun _ h => h))
def prior37 : List Block := [⟨258,2,110787⟩,⟨7208,1,2364⟩,⟨57365,1,217151⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t1 (by exact fun _ h => h))
def prior38 : List Block := [⟨258,2,110787⟩,⟨8904,1,223692⟩,⟨116757,1,185919⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t2 (by exact fun _ h => h))
def prior39 : List Block := [⟨258,2,110787⟩,⟨9384,1,199548⟩,⟨116757,1,185919⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t3 (by exact fun _ h => h))
def prior40 : List Block := [⟨258,2,110787⟩,⟨26709,1,222783⟩,⟨33928,1,23372⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t4.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t4 (by exact fun _ h => h))
def prior41 : List Block := [⟨258,2,110787⟩,⟨26709,1,222783⟩,⟨66696,1,166732⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t5.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t5 (by exact fun _ h => h))
def prior42 : List Block := [⟨258,2,110787⟩,⟨26709,1,222783⟩,⟨98952,1,186828⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t6.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t6 (by exact fun _ h => h))
def prior43 : List Block := [⟨258,2,110787⟩,⟨57365,1,217151⟩,⟨70720,1,192256⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t7.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t7 (by exact fun _ h => h))
def prior44 : List Block := [⟨258,2,110787⟩,⟨57365,1,217151⟩,⟨72776,1,190732⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t8.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t8 (by exact fun _ h => h))
def prior45 : List Block := [⟨258,2,110787⟩,⟨59421,1,218675⟩,⟨66720,1,166768⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t9.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t9 (by exact fun _ h => h))
def prior46 : List Block := [⟨264,2,98508⟩,⟨704,1,27072⟩,⟨18453,1,1599⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t10.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t10 (by exact fun _ h => h))
def prior47 : List Block := [⟨264,2,98508⟩,⟨9378,1,211827⟩,⟨51221,1,22079⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t11.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t11 (by exact fun _ h => h))
def prior48 : List Block := [⟨264,2,98508⟩,⟨51221,1,22079⟩,⟨66690,1,179011⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t205.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t205 (by exact fun _ h => h))
def prior49 : List Block := [⟨264,2,98508⟩,⟨51221,1,22079⟩,⟨74434,1,121283⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t206.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t206 (by exact fun _ h => h))
def prior50 : List Block := [⟨264,2,98508⟩,⟨51221,1,22079⟩,⟨78914,1,122627⟩]
private def next50 : List Block := [⟨672,1,2544⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next50) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior50) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
def prior51 : List Block := [⟨320,2,123072⟩,⟨648,1,2508⟩,⟨26647,1,210492⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t31.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t31 (by exact fun _ h => h))
def prior52 : List Block := [⟨320,2,123072⟩,⟨648,1,2508⟩,⟨57365,1,217151⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT32To63.t36.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT32To63.t36 (by exact fun _ h => h))
def prior53 : List Block := [⟨320,2,123072⟩,⟨648,1,2508⟩,⟨116757,1,185919⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT32To63.t39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT32To63.t39 (by exact fun _ h => h))
def prior54 : List Block := [⟨320,2,123072⟩,⟨1154,1,15171⟩,⟨59421,1,218675⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT32To63.t60.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT32To63.t60 (by exact fun _ h => h))
def prior55 : List Block := [⟨320,2,123072⟩,⟨1154,1,15171⟩,⟨116757,1,185919⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT32To63.t61.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT32To63.t61 (by exact fun _ h => h))
def prior56 : List Block := [⟨320,2,123072⟩,⟨2728,1,4092⟩,⟨57365,1,217151⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t12.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t12 (by exact fun _ h => h))
def prior57 : List Block := [⟨320,2,123072⟩,⟨8842,1,211407⟩,⟨116757,1,185919⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t13.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t13 (by exact fun _ h => h))
def prior58 : List Block := [⟨320,2,123072⟩,⟨9384,1,199548⟩,⟨116757,1,185919⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t14.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t14 (by exact fun _ h => h))
def prior59 : List Block := [⟨320,2,123072⟩,⟨26647,1,210492⟩,⟨33928,1,23372⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t15.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t15 (by exact fun _ h => h))
def prior60 : List Block := [⟨320,2,123072⟩,⟨26647,1,210492⟩,⟨66696,1,166732⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t16.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t16 (by exact fun _ h => h))
def prior61 : List Block := [⟨320,2,123072⟩,⟨26647,1,210492⟩,⟨98952,1,186828⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t17.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t17 (by exact fun _ h => h))
def prior62 : List Block := [⟨320,2,123072⟩,⟨57365,1,217151⟩,⟨66178,1,178627⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t208.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t208 (by exact fun _ h => h))
def prior63 : List Block := [⟨320,2,123072⟩,⟨57365,1,217151⟩,⟨68234,1,180175⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t18.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t18 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis.p63
