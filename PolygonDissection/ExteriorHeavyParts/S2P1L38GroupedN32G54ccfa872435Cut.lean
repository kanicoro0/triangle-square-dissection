import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L38ZEGL92To5119
import PolygonDissection.ExteriorHeavyParts.S2P1L38ZEGT1To56
import PolygonDissection.ExteriorHeavyParts.S2P1L38ZEGT57To97
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L38G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨1160,1,2892⟩,⟨8256,2,221184⟩,⟨84247,1,112380⟩,⟨163840,2,184320⟩]
private def next32 : List Block := [⟨4640,1,3504⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next32) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior32) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior33 : List Block := [⟨1160,1,2892⟩,⟨18741,1,1743⟩,⟨70146,1,114051⟩,⟨163840,2,184320⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t33.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t33 (by exact fun _ h => h))
def prior34 : List Block := [⟨1160,1,2892⟩,⟨18741,1,1743⟩,⟨70146,1,114051⟩,⟨172096,2,110592⟩]
private def terminal34 : RejectedPartition record.model := ⟨HeavyS2P1L38.ZEGL92To5119.c2218,HeavyS2P1L38.ZEGL92To5119.rejects _ (by decide +kernel)⟩
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act2 SelfS2P1L38G1x2x4x8.act8) (dest:=terminal34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal34 (by exact fun _ h => h))
def prior35 : List Block := [⟨1160,1,2892⟩,⟨18741,1,1743⟩,⟨78402,1,187779⟩,⟨163840,2,184320⟩]
private def terminal35 : RejectedPartition record.model := ⟨HeavyS2P1L38.ZEGL92To5119.c2237,HeavyS2P1L38.ZEGL92To5119.rejects _ (by decide +kernel)⟩
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act2 SelfS2P1L38G1x2x4x8.act8) (dest:=terminal35.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal35 (by exact fun _ h => h))
def prior36 : List Block := [⟨1160,1,2892⟩,⟨40992,2,217136⟩,⟨70208,1,126336⟩,⟨149783,1,177916⟩]
private def terminal36 : RejectedPartition record.model := ⟨HeavyS2P1L38.ZEGL92To5119.c4108,HeavyS2P1L38.ZEGL92To5119.rejects _ (by decide +kernel)⟩
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (dest:=terminal36.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal36 (by exact fun _ h => h))
def prior37 : List Block := [⟨2698,1,16335⟩,⟨8224,2,196656⟩,⟨16661,1,255⟩,⟨234560,1,212736⟩]
private def terminal37 : RejectedPartition record.model := ⟨HeavyS2P1L38.ZEGL92To5119.c92,HeavyS2P1L38.ZEGL92To5119.rejects _ (by decide +kernel)⟩
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal37 (by exact fun _ h => h))
def prior38 : List Block := [⟨8200,2,196620⟩,⟨18773,1,26367⟩,⟨34306,1,25219⟩,⟨200864,1,197744⟩]
private def terminal38 : RejectedPartition record.model := ⟨HeavyS2P1L38.ZEGL92To5119.c2552,HeavyS2P1L38.ZEGL92To5119.rejects _ (by decide +kernel)⟩
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal38.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal38 (by exact fun _ h => h))
def prior39 : List Block := [⟨258,2,12483⟩,⟨1216,1,27456⟩,⟨24597,1,196671⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t39 (by exact fun _ h => h))
def prior40 : List Block := [⟨258,2,12483⟩,⟨3656,1,25740⟩,⟨24597,1,196671⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t40.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t40 (by exact fun _ h => h))
def prior41 : List Block := [⟨258,2,12483⟩,⟨9416,1,224076⟩,⟨83989,1,99903⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t41.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t41 (by exact fun _ h => h))
def prior42 : List Block := [⟨258,2,12483⟩,⟨18453,1,1599⟩,⟨230080,1,211392⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t42.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t42 (by exact fun _ h => h))
def prior43 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨198208,1,221824⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t43.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t43 (by exact fun _ h => h))
def prior44 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨199880,1,224588⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t44.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t44 (by exact fun _ h => h))
def prior45 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨230080,1,211392⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t45.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t45 (by exact fun _ h => h))
def prior46 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨231488,2,210432⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t46.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t46 (by exact fun _ h => h))
def prior47 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨232136,1,212940⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t47.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t47 (by exact fun _ h => h))
def prior48 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨234560,1,212736⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t48.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t48 (by exact fun _ h => h))
def prior49 : List Block := [⟨258,2,12483⟩,⟨24597,1,196671⟩,⟨236616,1,211212⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t49.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t49 (by exact fun _ h => h))
def prior50 : List Block := [⟨258,2,12483⟩,⟨66752,1,125760⟩,⟨149525,1,165439⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t50.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t50 (by exact fun _ h => h))
def prior51 : List Block := [⟨258,2,12483⟩,⟨83989,1,99903⟩,⟨172096,2,110592⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t51.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t51 (by exact fun _ h => h))
def prior52 : List Block := [⟨258,2,12483⟩,⟨83989,1,99903⟩,⟨172744,1,113100⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t52.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t52 (by exact fun _ h => h))
def prior53 : List Block := [⟨258,2,12483⟩,⟨83989,1,99903⟩,⟨177224,1,114444⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t53.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t53 (by exact fun _ h => h))
def prior54 : List Block := [⟨264,2,204⟩,⟨642,1,14787⟩,⟨24597,1,196671⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t54.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t54 (by exact fun _ h => h))
def prior55 : List Block := [⟨264,2,204⟩,⟨642,1,14787⟩,⟨83989,1,99903⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t55.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t55 (by exact fun _ h => h))
def prior56 : List Block := [⟨264,2,204⟩,⟨672,1,2544⟩,⟨24597,1,196671⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT1To56.t56.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT1To56.t56 (by exact fun _ h => h))
def prior57 : List Block := [⟨264,2,204⟩,⟨672,1,2544⟩,⟨26647,1,210492⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t57.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t57 (by exact fun _ h => h))
def prior58 : List Block := [⟨264,2,204⟩,⟨672,1,2544⟩,⟨26709,1,222783⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t58.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t58 (by exact fun _ h => h))
def prior59 : List Block := [⟨264,2,204⟩,⟨672,1,2544⟩,⟨57365,1,217151⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t59.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t59 (by exact fun _ h => h))
def prior60 : List Block := [⟨264,2,204⟩,⟨672,1,2544⟩,⟨83989,1,99903⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t60.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t60 (by exact fun _ h => h))
def prior61 : List Block := [⟨264,2,204⟩,⟨672,1,2544⟩,⟨116757,1,120383⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t61.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t61 (by exact fun _ h => h))
def prior62 : List Block := [⟨264,2,204⟩,⟨704,1,27072⟩,⟨18453,1,1599⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t62.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t62 (by exact fun _ h => h))
def prior63 : List Block := [⟨264,2,204⟩,⟨704,1,27072⟩,⟨24597,1,196671⟩]
private def next63 : List Block := [⟨231426,2,222723⟩,⟨234498,1,225027⟩,⟨236578,1,223539⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next63) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨231426,2,222723⟩::prior63) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234498,1,225027⟩::prior63) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨236578,1,223539⟩::prior63) (dest:=prior4) (by decide +kernel) p4),(by simp)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped.p63
