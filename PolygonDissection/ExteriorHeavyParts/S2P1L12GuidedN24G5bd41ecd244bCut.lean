import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L12Data
import PolygonDissection.ExteriorHeavyParts.S2P1L12GuidedN0G33d8962ae075CutEmpty
import PolygonDissection.ExteriorHeavyParts.S2P1L12QGT36To60
import PolygonDissection.ExteriorHeavyParts.S2P1L12QGT7To35
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L12G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L12.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior24 : List Block := [⟨288,2,240⟩,⟨24597,1,196671⟩,⟨101002,1,225231⟩]
theorem p24 : CoverBook.AtBlocks record.model prior24 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t24.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t24 (by exact fun _ h => h))
def prior25 : List Block := [⟨288,2,240⟩,⟨24597,1,196671⟩,⟨101058,1,221123⟩]
private def next25 : List Block := [⟨5128,1,24332⟩]
theorem p25 : CoverBook.AtBlocks record.model prior25 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next25) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L12G1x2x4x8.act8 (prior:=⟨5128,1,24332⟩::prior25) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)
def prior26 : List Block := [⟨288,2,240⟩,⟨26647,1,210492⟩,⟨33416,1,121292⟩]
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t26.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t26 (by exact fun _ h => h))
def prior27 : List Block := [⟨288,2,240⟩,⟨26647,1,210492⟩,⟨37896,1,122636⟩]
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t27.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t27 (by exact fun _ h => h))
def prior28 : List Block := [⟨288,2,240⟩,⟨26709,1,222783⟩,⟨33410,1,113091⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t28.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t28 (by exact fun _ h => h))
def prior29 : List Block := [⟨288,2,240⟩,⟨41610,1,190927⟩,⟨83989,1,165439⟩]
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t29.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t29 (by exact fun _ h => h))
def prior30 : List Block := [⟨288,2,240⟩,⟨41666,1,186819⟩,⟨83989,1,165439⟩]
theorem p30 : CoverBook.AtBlocks record.model prior30 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t30.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t30 (by exact fun _ h => h))
def prior31 : List Block := [⟨320,2,24768⟩,⟨672,1,2544⟩,⟨24597,1,196671⟩]
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t31.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t31 (by exact fun _ h => h))
def prior32 : List Block := [⟨320,2,24768⟩,⟨672,1,2544⟩,⟨51221,1,99903⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t32.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t32 (by exact fun _ h => h))
def prior33 : List Block := [⟨320,2,24768⟩,⟨3618,1,13491⟩,⟨24597,1,196671⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t33.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t33 (by exact fun _ h => h))
def prior34 : List Block := [⟨320,2,24768⟩,⟨5152,1,3888⟩,⟨24597,1,196671⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t34 (by exact fun _ h => h))
def prior35 : List Block := [⟨320,2,24768⟩,⟨5152,1,3888⟩,⟨51221,1,99903⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT7To35.t35.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT7To35.t35 (by exact fun _ h => h))
def prior36 : List Block := [⟨320,2,24768⟩,⟨9378,1,211827⟩,⟨51221,1,99903⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT36To60.t36.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT36To60.t36 (by exact fun _ h => h))
def prior37 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨101538,1,212339⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT36To60.t37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT36To60.t37 (by exact fun _ h => h))
def prior38 : List Block := [⟨320,2,24768⟩,⟨26677,1,198159⟩,⟨33922,1,113475⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT36To60.t38.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT36To60.t38 (by exact fun _ h => h))
def prior39 : List Block := [⟨642,1,14787⟩,⟨24597,1,196671⟩,⟨100680,2,210636⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT36To60.t39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT36To60.t39 (by exact fun _ h => h))
def prior40 : List Block := [⟨642,1,14787⟩,⟨32768,2,98304⟩,⟨92509,1,112371⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT36To60.t40.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT36To60.t40 (by exact fun _ h => h))
def prior41 : List Block := [⟨642,1,14787⟩,⟨41288,2,176332⟩,⟨83989,1,165439⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT36To60.t41.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT36To60.t41 (by exact fun _ h => h))
def prior42 : List Block := [⟨642,1,14787⟩,⟨43080,2,177676⟩,⟨82197,1,164095⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT36To60.t42.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT36To60.t42 (by exact fun _ h => h))
def prior43 : List Block := [⟨672,1,2544⟩,⟨8194,2,208899⟩,⟨51485,1,120563⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT36To60.t43.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT36To60.t43 (by exact fun _ h => h))
def prior44 : List Block := [⟨672,1,2544⟩,⟨16661,1,255⟩,⟨37952,1,126720⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT36To60.t44.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT36To60.t44 (by exact fun _ h => h))
def prior45 : List Block := [⟨672,1,2544⟩,⟨24597,1,196671⟩,⟨100618,2,222927⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT36To60.t45.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT36To60.t45 (by exact fun _ h => h))
def prior46 : List Block := [⟨672,1,2544⟩,⟨24855,1,209148⟩,⟨34824,2,120332⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT36To60.t46.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT36To60.t46 (by exact fun _ h => h))
def prior47 : List Block := [⟨672,1,2544⟩,⟨24917,1,221439⟩,⟨34818,2,112131⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L12.QGT36To60.t47.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L12.QGT36To60.t47 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L12.Guided
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L12.Guided.p47
