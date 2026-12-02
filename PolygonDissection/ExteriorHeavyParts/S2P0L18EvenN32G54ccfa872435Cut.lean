import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L18Data
import PolygonDissection.ExteriorHeavyParts.S2P0L18EGT52To58
import PolygonDissection.ExteriorHeavyParts.S2P0L18EGT5To51
import PolygonDissection.ExteriorHeavyParts.S2P0L18EvenN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L18G1x2x4
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨642,1,2499⟩,⟨125013,1,13887⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t32.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t32 (by exact fun _ h => h))
def prior33 : List Block := [⟨906,1,14607⟩,⟨59477,1,177727⟩]
private def next33 : List Block := [⟨65536,2,163840⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next33) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨65536,2,163840⟩::prior33) (dest:=prior14) (by decide +kernel) p14),(by simp)⟩)
def prior34 : List Block := [⟨906,1,14607⟩,⟨125013,1,13887⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t34 (by exact fun _ h => h))
def prior35 : List Block := [⟨5122,1,3843⟩,⟨57685,1,164095⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t35.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t35 (by exact fun _ h => h))
def prior36 : List Block := [⟨5122,1,3843⟩,⟨90453,1,119039⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t36.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t36 (by exact fun _ h => h))
def prior37 : List Block := [⟨5122,1,3843⟩,⟨123221,1,255⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t37 (by exact fun _ h => h))
def prior38 : List Block := [⟨7178,1,2319⟩,⟨57685,1,164095⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t38.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t38 (by exact fun _ h => h))
def prior39 : List Block := [⟨7178,1,2319⟩,⟨90453,1,119039⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t39 (by exact fun _ h => h))
def prior40 : List Block := [⟨7178,1,2319⟩,⟨123221,1,255⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t40.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t40 (by exact fun _ h => h))
def prior41 : List Block := [⟨8194,2,24579⟩,⟨51541,1,190207⟩]
private def next41 : List Block := [⟨65536,2,163840⟩,⟨66184,1,166348⟩,⟨66208,1,166384⟩,⟨66696,1,166732⟩,⟨66720,1,166768⟩,⟨70152,1,167308⟩,⟨70176,1,167344⟩,⟨70664,1,167692⟩,⟨70688,1,167728⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 16)) (next:=next41) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨65536,2,163840⟩::prior41) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66184,1,166348⟩::prior41) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act2 SelfS2P0L18G1x2x4.act4) (prior:=⟨66208,1,166384⟩::prior41) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66696,1,166732⟩::prior41) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act2 SelfS2P0L18G1x2x4.act4) (prior:=⟨66720,1,166768⟩::prior41) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act1 (prior:=⟨70152,1,167308⟩::prior41) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L18G1x2x4.act1 SelfS2P0L18G1x2x4.act2) SelfS2P0L18G1x2x4.act4) (prior:=⟨70176,1,167344⟩::prior41) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70664,1,167692⟩::prior41) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act2 SelfS2P0L18G1x2x4.act4) (prior:=⟨70688,1,167728⟩::prior41) (dest:=prior24) (by decide +kernel) p24),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior42 : List Block := [⟨8194,2,24579⟩,⟨117077,1,26367⟩]
private def next42 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next42) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior42) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior42) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior42) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior42) (dest:=prior15) (by decide +kernel) p15),(by simp)⟩)⟩)⟩)⟩)
def prior43 : List Block := [⟨16386,2,196611⟩,⟨108885,1,198399⟩]
private def next43 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next43) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior43) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior43) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior43) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior43) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)⟩)⟩)⟩)
def prior44 : List Block := [⟨18773,1,210687⟩,⟨32768,2,118784⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t44.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t44 (by exact fun _ h => h))
def prior45 : List Block := [⟨18773,1,210687⟩,⟨73730,2,188419⟩]
private def next45 : List Block := [⟨32768,2,118784⟩,⟨33416,1,121292⟩,⟨33440,1,121328⟩,⟨33928,1,121676⟩,⟨33952,1,121712⟩,⟨37384,1,122252⟩,⟨37408,1,122288⟩,⟨37896,1,122636⟩,⟨37920,1,122672⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next45) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,118784⟩::prior45) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨33416,1,121292⟩::prior45) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨33440,1,121328⟩::prior45) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨33928,1,121676⟩::prior45) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨33952,1,121712⟩::prior45) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L18G1x2x4.act1 SelfS2P0L18G1x2x4.act4) SelfS2P0L18G1x2x4.act2) (prior:=⟨37384,1,122252⟩::prior45) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act1 SelfS2P0L18G1x2x4.act4) (prior:=⟨37408,1,122288⟩::prior45) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨37896,1,122636⟩::prior45) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨37920,1,122672⟩::prior45) (dest:=prior28) (by decide +kernel) p28),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior46 : List Block := [⟨18773,1,210687⟩,⟨106498,2,208899⟩]
private def next46 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next46) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior46) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior46) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior46) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior46) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)⟩)⟩)⟩)
def prior47 : List Block := [⟨26709,1,222783⟩,⟨32768,2,118784⟩]
private def next47 : List Block := [⟨642,1,2499⟩,⟨648,1,2508⟩,⟨672,1,2544⟩,⟨66442,1,178447⟩,⟨66466,1,178483⟩,⟨66472,1,178492⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next47) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,2499⟩::prior47) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act4) (prior:=⟨648,1,2508⟩::prior47) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act2 (prior:=⟨672,1,2544⟩::prior47) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66442,1,178447⟩::prior47) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨66466,1,178483⟩::prior47) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act2 (prior:=⟨66472,1,178492⟩::prior47) (dest:=prior29) (by decide +kernel) p29),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior48 : List Block := [⟨26709,1,222783⟩,⟨65794,2,176323⟩]
private def next48 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨33416,1,121292⟩,⟨33440,1,121328⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next48) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior48) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior48) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨33416,1,121292⟩::prior48) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨33440,1,121328⟩::prior48) (dest:=prior30) (by decide +kernel) p30),(by simp)⟩)⟩)⟩)⟩)
def prior49 : List Block := [⟨26709,1,222783⟩,⟨98562,2,221379⟩]
private def next49 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next49) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior49) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior49) (dest:=prior10) (by decide +kernel) p10),(by simp)⟩)⟩)
def prior50 : List Block := [⟨32768,2,118784⟩,⟨92503,1,120572⟩]
private def next50 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next50) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior50) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior50) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior50) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior50) (dest:=prior18) (by decide +kernel) p18),(by simp)⟩)⟩)⟩)⟩)
def prior51 : List Block := [⟨37890,1,122627⟩,⟨90453,1,119039⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT5To51.t51.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT5To51.t51 (by exact fun _ h => h))
def prior52 : List Block := [⟨39946,1,121103⟩,⟨90453,1,119039⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT52To58.t52.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT52To58.t52 (by exact fun _ h => h))
def prior53 : List Block := [⟨51541,1,190207⟩,⟨65536,2,163840⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT52To58.t53.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT52To58.t53 (by exact fun _ h => h))
def prior54 : List Block := [⟨51541,1,190207⟩,⟨73730,2,188419⟩]
private def next54 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next54) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior54) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior54) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior54) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior54) (dest:=prior19) (by decide +kernel) p19),(by simp)⟩)⟩)⟩)⟩)
def prior55 : List Block := [⟨57685,1,164095⟩,⟨70658,1,167683⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT52To58.t55.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT52To58.t55 (by exact fun _ h => h))
def prior56 : List Block := [⟨57685,1,164095⟩,⟨72714,1,166159⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT52To58.t56.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT52To58.t56 (by exact fun _ h => h))
def prior57 : List Block := [⟨59477,1,177727⟩,⟨66178,1,166339⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT52To58.t57.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT52To58.t57 (by exact fun _ h => h))
def prior58 : List Block := [⟨59477,1,177727⟩,⟨66442,1,178447⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L18.EGT52To58.t58.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L18.EGT52To58.t58 (by exact fun _ h => h))
def prior59 : List Block := [⟨59735,1,165628⟩,⟨65536,2,163840⟩]
private def next59 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next59) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior59) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior59) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior59) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior59) (dest:=prior20) (by decide +kernel) p20),(by simp)⟩)⟩)⟩)⟩)
def prior60 : List Block := [⟨18773,1,210687⟩]
private def next60 : List Block := [⟨32768,2,118784⟩,⟨73730,2,188419⟩,⟨73736,2,188428⟩,⟨73760,2,188464⟩,⟨106498,2,208899⟩,⟨106504,2,208908⟩,⟨106528,2,208944⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next60) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,118784⟩::prior60) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨73730,2,188419⟩::prior60) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act4) (prior:=⟨73736,2,188428⟩::prior60) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act2 (prior:=⟨73760,2,188464⟩::prior60) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨106498,2,208899⟩::prior60) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act4) (prior:=⟨106504,2,208908⟩::prior60) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act2 (prior:=⟨106528,2,208944⟩::prior60) (dest:=prior46) (by decide +kernel) p46),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior61 : List Block := [⟨26709,1,222783⟩]
private def next61 : List Block := [⟨32768,2,118784⟩,⟨65794,2,176323⟩,⟨65800,2,176332⟩,⟨65824,2,176368⟩,⟨98562,2,221379⟩,⟨98568,2,221388⟩,⟨98592,2,221424⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next61) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,118784⟩::prior61) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨65794,2,176323⟩::prior61) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act4) (prior:=⟨65800,2,176332⟩::prior61) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act2 (prior:=⟨65824,2,176368⟩::prior61) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨98562,2,221379⟩::prior61) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act4) (prior:=⟨98568,2,221388⟩::prior61) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act2 (prior:=⟨98592,2,221424⟩::prior61) (dest:=prior49) (by decide +kernel) p49),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior62 : List Block := [⟨51541,1,190207⟩]
private def next62 : List Block := [⟨8194,2,24579⟩,⟨8200,2,24588⟩,⟨8224,2,24624⟩,⟨65536,2,163840⟩,⟨73730,2,188419⟩,⟨73736,2,188428⟩,⟨73760,2,188464⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next62) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,24579⟩::prior62) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act4) (prior:=⟨8200,2,24588⟩::prior62) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act2 (prior:=⟨8224,2,24624⟩::prior62) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨65536,2,163840⟩::prior62) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨73730,2,188419⟩::prior62) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act4) (prior:=⟨73736,2,188428⟩::prior62) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act2 (prior:=⟨73760,2,188464⟩::prior62) (dest:=prior54) (by decide +kernel) p54),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior63 : List Block := [⟨57685,1,164095⟩]
private def next63 : List Block := [⟨5122,1,3843⟩,⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨7178,1,2319⟩,⟨7202,1,2355⟩,⟨7208,1,2364⟩,⟨70658,1,167683⟩,⟨70664,1,167692⟩,⟨70688,1,167728⟩,⟨72714,1,166159⟩,⟨72738,1,166195⟩,⟨72744,1,166204⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next63) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,3843⟩::prior63) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act4) (prior:=⟨5128,1,3852⟩::prior63) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act2 (prior:=⟨5152,1,3888⟩::prior63) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7178,1,2319⟩::prior63) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨7202,1,2355⟩::prior63) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act2 (prior:=⟨7208,1,2364⟩::prior63) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70658,1,167683⟩::prior63) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L18G1x2x4.act4 SelfS2P0L18G1x2x4.act4) (prior:=⟨70664,1,167692⟩::prior63) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act2 (prior:=⟨70688,1,167728⟩::prior63) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨72714,1,166159⟩::prior63) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act4 (prior:=⟨72738,1,166195⟩::prior63) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L18G1x2x4.act2 (prior:=⟨72744,1,166204⟩::prior63) (dest:=prior56) (by decide +kernel) p56),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L18.Even.p63
