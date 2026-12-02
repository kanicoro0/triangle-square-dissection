import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN128G80ca0aac5d9bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN192Gc86862422163Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN224G902b517c5e7eCut
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN256G3a02576d3920Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN288Gcfac0aa0a9b7CutEmpty
import PolygonDissection.ExteriorHeavyParts.S2P1L38ZEGT415To471
import PolygonDissection.ExteriorHeavyParts.S2P1L38ZEGT472To524
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L38G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior448 : List Block := [⟨8256,2,221184⟩,⟨18717,1,1779⟩]
private def next448 : List Block := [⟨672,1,2544⟩,⟨1184,1,2928⟩,⟨4640,1,3504⟩,⟨5152,1,3888⟩,⟨98976,1,121328⟩,⟨99488,1,121712⟩,⟨102944,1,122288⟩,⟨103456,1,122672⟩,⟨164512,1,186864⟩,⟨165024,1,187248⟩,⟨168480,1,187824⟩,⟨168992,1,188208⟩,⟨198176,1,197296⟩,⟨200864,1,197744⟩]
theorem p448 : CoverBook.AtBlocks record.model prior448 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next448) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior448) (dest:=prior134) (by decide +kernel) p134),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨1184,1,2928⟩::prior448) (dest:=prior217) (by decide +kernel) p217),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act2 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior448) (dest:=prior217) (by decide +kernel) p217),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act4 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior448) (dest:=prior134) (by decide +kernel) p134),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨98976,1,121328⟩::prior448) (dest:=prior280) (by decide +kernel) p280),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨99488,1,121712⟩::prior448) (dest:=prior281) (by decide +kernel) p281),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act2 (prior:=⟨102944,1,122288⟩::prior448) (dest:=prior281) (by decide +kernel) p281),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨103456,1,122672⟩::prior448) (dest:=prior280) (by decide +kernel) p280),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨164512,1,186864⟩::prior448) (dest:=prior280) (by decide +kernel) p280),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨165024,1,187248⟩::prior448) (dest:=prior281) (by decide +kernel) p281),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act1 SelfS2P1L38G1x2x4x8.act2) (prior:=⟨168480,1,187824⟩::prior448) (dest:=prior281) (by decide +kernel) p281),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act1 SelfS2P1L38G1x2x4x8.act4) (prior:=⟨168992,1,188208⟩::prior448) (dest:=prior280) (by decide +kernel) p280),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨198176,1,197296⟩::prior448) (dest:=prior282) (by decide +kernel) p282),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act2 (prior:=⟨200864,1,197744⟩::prior448) (dest:=prior282) (by decide +kernel) p282),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior449 : List Block := [⟨8256,2,221184⟩,⟨84247,1,112380⟩]
private def next449 : List Block := [⟨163840,2,184320⟩,⟨164488,1,186828⟩,⟨164512,1,186864⟩,⟨165000,1,187212⟩,⟨165024,1,187248⟩,⟨168456,1,187788⟩,⟨168480,1,187824⟩,⟨168968,1,188172⟩,⟨168992,1,188208⟩]
theorem p449 : CoverBook.AtBlocks record.model prior449 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next449) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨163840,2,184320⟩::prior449) (dest:=prior287) (by decide +kernel) p287),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨164488,1,186828⟩::prior449) (dest:=prior288) (by decide +kernel) p288),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨164512,1,186864⟩::prior449) (dest:=prior288) (by decide +kernel) p288),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨165000,1,187212⟩::prior449) (dest:=prior289) (by decide +kernel) p289),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨165024,1,187248⟩::prior449) (dest:=prior289) (by decide +kernel) p289),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act2 (prior:=⟨168456,1,187788⟩::prior449) (dest:=prior289) (by decide +kernel) p289),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act2 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨168480,1,187824⟩::prior449) (dest:=prior289) (by decide +kernel) p289),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨168968,1,188172⟩::prior449) (dest:=prior288) (by decide +kernel) p288),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act4 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨168992,1,188208⟩::prior449) (dest:=prior288) (by decide +kernel) p288),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior450 : List Block := [⟨8256,2,221184⟩,⟨114965,1,119039⟩]
private def next450 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨7208,1,2364⟩,⟨136194,1,179971⟩,⟨138250,1,178447⟩,⟨138274,1,178483⟩]
theorem p450 : CoverBook.AtBlocks record.model prior450 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next450) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨5128,1,3852⟩::prior450) (dest:=prior135) (by decide +kernel) p135),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act4 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior450) (dest:=prior135) (by decide +kernel) p135),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨7208,1,2364⟩::prior450) (dest:=prior194) (by decide +kernel) p194),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act1 SelfS2P1L38G1x2x4x8.act4) (prior:=⟨136194,1,179971⟩::prior450) (dest:=prior283) (by decide +kernel) p283),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act1 SelfS2P1L38G1x2x4x8.act4) (prior:=⟨138250,1,178447⟩::prior450) (dest:=prior285) (by decide +kernel) p285),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L38G1x2x4x8.act1 SelfS2P1L38G1x2x4x8.act4) SelfS2P1L38G1x2x4x8.act8) (prior:=⟨138274,1,178483⟩::prior450) (dest:=prior285) (by decide +kernel) p285),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior451 : List Block := [⟨8256,2,221184⟩,⟨117021,1,120563⟩]
private def next451 : List Block := [⟨131714,1,178627⟩,⟨132226,1,179011⟩,⟨135682,1,179587⟩,⟨136194,1,179971⟩]
theorem p451 : CoverBook.AtBlocks record.model prior451 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next451) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨131714,1,178627⟩::prior451) (dest:=prior284) (by decide +kernel) p284),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨132226,1,179011⟩::prior451) (dest:=prior286) (by decide +kernel) p286),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act1 SelfS2P1L38G1x2x4x8.act2) (prior:=⟨135682,1,179587⟩::prior451) (dest:=prior286) (by decide +kernel) p286),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act1 SelfS2P1L38G1x2x4x8.act4) (prior:=⟨136194,1,179971⟩::prior451) (dest:=prior284) (by decide +kernel) p284),(by simp)⟩)⟩)⟩)⟩)
def prior452 : List Block := [⟨8256,2,221184⟩,⟨248087,1,222972⟩]
private def next452 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p452 : CoverBook.AtBlocks record.model prior452 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next452) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior452) (dest:=prior136) (by decide +kernel) p136),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior452) (dest:=prior218) (by decide +kernel) p218),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act2 (prior:=⟨4616,1,3468⟩::prior452) (dest:=prior218) (by decide +kernel) p218),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act4 (prior:=⟨5128,1,3852⟩::prior452) (dest:=prior136) (by decide +kernel) p136),(by simp)⟩)⟩)⟩)⟩)
def prior453 : List Block := [⟨8458,2,209103⟩,⟨116757,1,120383⟩]
private def next453 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨132256,1,166768⟩,⟨135712,1,167344⟩]
theorem p453 : CoverBook.AtBlocks record.model prior453 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next453) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior453) (dest:=prior137) (by decide +kernel) p137),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act4 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior453) (dest:=prior139) (by decide +kernel) p139),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨132256,1,166768⟩::prior453) (dest:=prior291) (by decide +kernel) p291),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act1 SelfS2P1L38G1x2x4x8.act2) (prior:=⟨135712,1,167344⟩::prior453) (dest:=prior291) (by decide +kernel) p291),(by simp)⟩)⟩)⟩)⟩)
def prior454 : List Block := [⟨8488,2,196860⟩,⟨51221,1,22079⟩]
private def next454 : List Block := [⟨66690,1,113475⟩,⟨70146,1,114051⟩,⟨132226,1,179011⟩,⟨135682,1,179587⟩]
theorem p454 : CoverBook.AtBlocks record.model prior454 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next454) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66690,1,113475⟩::prior454) (dest:=prior293) (by decide +kernel) p293),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act2 (prior:=⟨70146,1,114051⟩::prior454) (dest:=prior293) (by decide +kernel) p293),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨132226,1,179011⟩::prior454) (dest:=prior293) (by decide +kernel) p293),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act1 SelfS2P1L38G1x2x4x8.act2) (prior:=⟨135682,1,179587⟩::prior454) (dest:=prior293) (by decide +kernel) p293),(by simp)⟩)⟩)⟩)⟩)
def prior455 : List Block := [⟨8520,2,221388⟩,⟨116757,1,120383⟩]
private def next455 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨132256,1,166768⟩,⟨135712,1,167344⟩]
theorem p455 : CoverBook.AtBlocks record.model prior455 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next455) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior455) (dest:=prior138) (by decide +kernel) p138),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act4 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior455) (dest:=prior140) (by decide +kernel) p140),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨132256,1,166768⟩::prior455) (dest:=prior294) (by decide +kernel) p294),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act1 SelfS2P1L38G1x2x4x8.act2) (prior:=⟨135712,1,167344⟩::prior455) (dest:=prior294) (by decide +kernel) p294),(by simp)⟩)⟩)⟩)⟩)
def prior456 : List Block := [⟨8842,1,211407⟩,⟨18453,1,1599⟩]
theorem p456 : CoverBook.AtBlocks record.model prior456 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT415To471.t456.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT415To471.t456 (by exact fun _ h => h))
def prior457 : List Block := [⟨8872,1,199164⟩,⟨18453,1,1599⟩]
theorem p457 : CoverBook.AtBlocks record.model prior457 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT415To471.t457.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT415To471.t457 (by exact fun _ h => h))
def prior458 : List Block := [⟨8904,1,223692⟩,⟨18453,1,1599⟩]
theorem p458 : CoverBook.AtBlocks record.model prior458 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT415To471.t458.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT415To471.t458 (by exact fun _ h => h))
def prior459 : List Block := [⟨9130,1,211263⟩,⟨18453,1,1599⟩]
theorem p459 : CoverBook.AtBlocks record.model prior459 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT415To471.t459.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT415To471.t459 (by exact fun _ h => h))
def prior460 : List Block := [⟨9192,1,223548⟩,⟨18453,1,1599⟩]
theorem p460 : CoverBook.AtBlocks record.model prior460 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT415To471.t460.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT415To471.t460 (by exact fun _ h => h))
def prior461 : List Block := [⟨16661,1,255⟩,⟨37896,1,24332⟩]
theorem p461 : CoverBook.AtBlocks record.model prior461 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT415To471.t461.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT415To471.t461 (by exact fun _ h => h))
def prior462 : List Block := [⟨16661,1,255⟩,⟨39976,1,22844⟩]
theorem p462 : CoverBook.AtBlocks record.model prior462 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT415To471.t462.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT415To471.t462 (by exact fun _ h => h))
def prior463 : List Block := [⟨16661,1,255⟩,⟨46120,1,220988⟩]
theorem p463 : CoverBook.AtBlocks record.model prior463 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT415To471.t463.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT415To471.t463 (by exact fun _ h => h))
def prior464 : List Block := [⟨16661,1,255⟩,⟨70658,1,114435⟩]
theorem p464 : CoverBook.AtBlocks record.model prior464 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT415To471.t464.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT415To471.t464 (by exact fun _ h => h))
def prior465 : List Block := [⟨16661,1,255⟩,⟨70664,1,102156⟩]
theorem p465 : CoverBook.AtBlocks record.model prior465 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT415To471.t465.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT415To471.t465 (by exact fun _ h => h))
def prior466 : List Block := [⟨16661,1,255⟩,⟨70720,1,126720⟩]
private def next466 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨2728,1,4092⟩,⟨8842,1,211407⟩,⟨8866,1,211443⟩,⟨10922,1,212991⟩,⟨41640,1,219644⟩,⟨131714,1,178627⟩,⟨133770,1,180175⟩,⟨133794,1,180211⟩,⟨164488,1,186828⟩,⟨164512,1,186864⟩,⟨166568,1,188412⟩,⟨172682,1,125391⟩,⟨172706,1,125427⟩,⟨174762,1,126975⟩]
theorem p466 : CoverBook.AtBlocks record.model prior466 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next466) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior466) (dest:=prior141) (by decide +kernel) p141),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior466) (dest:=prior141) (by decide +kernel) p141),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2728,1,4092⟩::prior466) (dest:=prior251) (by decide +kernel) p251),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8842,1,211407⟩::prior466) (dest:=prior295) (by decide +kernel) p295),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨8866,1,211443⟩::prior466) (dest:=prior295) (by decide +kernel) p295),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10922,1,212991⟩::prior466) (dest:=prior312) (by decide +kernel) p312),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41640,1,219644⟩::prior466) (dest:=prior313) (by decide +kernel) p313),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨131714,1,178627⟩::prior466) (dest:=prior314) (by decide +kernel) p314),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨133770,1,180175⟩::prior466) (dest:=prior315) (by decide +kernel) p315),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L38G1x2x4x8.act1 SelfS2P1L38G1x2x4x8.act8) (prior:=⟨133794,1,180211⟩::prior466) (dest:=prior315) (by decide +kernel) p315),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨164488,1,186828⟩::prior466) (dest:=prior316) (by decide +kernel) p316),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨164512,1,186864⟩::prior466) (dest:=prior316) (by decide +kernel) p316),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨166568,1,188412⟩::prior466) (dest:=prior317) (by decide +kernel) p317),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨172682,1,125391⟩::prior466) (dest:=prior318) (by decide +kernel) p318),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨172706,1,125427⟩::prior466) (dest:=prior318) (by decide +kernel) p318),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨174762,1,126975⟩::prior466) (dest:=prior319) (by decide +kernel) p319),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior467 : List Block := [⟨16661,1,255⟩,⟨72714,1,112911⟩]
theorem p467 : CoverBook.AtBlocks record.model prior467 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT415To471.t467.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT415To471.t467 (by exact fun _ h => h))
def prior468 : List Block := [⟨16661,1,255⟩,⟨72744,1,100668⟩]
theorem p468 : CoverBook.AtBlocks record.model prior468 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT415To471.t468.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT415To471.t468 (by exact fun _ h => h))
def prior469 : List Block := [⟨16661,1,255⟩,⟨72776,1,125196⟩]
theorem p469 : CoverBook.AtBlocks record.model prior469 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT415To471.t469.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT415To471.t469 (by exact fun _ h => h))
def prior470 : List Block := [⟨16661,1,255⟩,⟨78914,1,188163⟩]
theorem p470 : CoverBook.AtBlocks record.model prior470 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT415To471.t470.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT415To471.t470 (by exact fun _ h => h))
def prior471 : List Block := [⟨16661,1,255⟩,⟨80970,1,186639⟩]
theorem p471 : CoverBook.AtBlocks record.model prior471 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT415To471.t471.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT415To471.t471 (by exact fun _ h => h))
def prior472 : List Block := [⟨16661,1,255⟩,⟨103432,1,122636⟩]
theorem p472 : CoverBook.AtBlocks record.model prior472 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT472To524.t472.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT472To524.t472 (by exact fun _ h => h))
def prior473 : List Block := [⟨16661,1,255⟩,⟨105512,1,121148⟩]
theorem p473 : CoverBook.AtBlocks record.model prior473 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT472To524.t473.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT472To524.t473 (by exact fun _ h => h))
def prior474 : List Block := [⟨16661,1,255⟩,⟨111626,1,192271⟩]
theorem p474 : CoverBook.AtBlocks record.model prior474 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT472To524.t474.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT472To524.t474 (by exact fun _ h => h))
def prior475 : List Block := [⟨16661,1,255⟩,⟨111682,1,167683⟩]
theorem p475 : CoverBook.AtBlocks record.model prior475 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT472To524.t475.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT472To524.t475 (by exact fun _ h => h))
def prior476 : List Block := [⟨16661,1,255⟩,⟨111688,1,179980⟩]
theorem p476 : CoverBook.AtBlocks record.model prior476 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT472To524.t476.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT472To524.t476 (by exact fun _ h => h))
def prior477 : List Block := [⟨16661,1,255⟩,⟨113706,1,190783⟩]
theorem p477 : CoverBook.AtBlocks record.model prior477 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT472To524.t477.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT472To524.t477 (by exact fun _ h => h))
def prior478 : List Block := [⟨16661,1,255⟩,⟨113738,1,166159⟩]
theorem p478 : CoverBook.AtBlocks record.model prior478 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT472To524.t478.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT472To524.t478 (by exact fun _ h => h))
def prior479 : List Block := [⟨16661,1,255⟩,⟨113768,1,178492⟩]
theorem p479 : CoverBook.AtBlocks record.model prior479 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT472To524.t479.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT472To524.t479 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped.p479
