import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L22Data
import PolygonDissection.ExteriorHeavyParts.S2P0L22GroupedN0G02631793446bCutLocal
import PolygonDissection.ExteriorHeavyParts.S2P0L22ZEGT40To81
import PolygonDissection.ExteriorHeavyParts.S2P0L22ZEGT4To39
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L22G1x2x4x8
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨18773,1,210687⟩,⟨73730,2,122883⟩,⟨163840,2,184320⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t32 (fun _ h => h)
def prior33 : List Block := [⟨18773,1,210687⟩,⟨73730,2,122883⟩,⟨164488,1,186828⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t33 (fun _ h => h)
def prior34 : List Block := [⟨18773,1,210687⟩,⟨73730,2,122883⟩,⟨165000,1,187212⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t34 (fun _ h => h)
def prior35 : List Block := [⟨18773,1,210687⟩,⟨73730,2,122883⟩,⟨168968,1,188172⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t35 (fun _ h => h)
def prior36 : List Block := [⟨26709,1,222783⟩,⟨33922,1,23363⟩,⟨65800,2,110796⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t36 (fun _ h => h)
def prior37 : List Block := [⟨26709,1,222783⟩,⟨65794,2,110787⟩,⟨132232,1,166732⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t37 (fun _ h => h)
def prior38 : List Block := [⟨26709,1,222783⟩,⟨65794,2,110787⟩,⟨164488,1,186828⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t38 (fun _ h => h)
def prior39 : List Block := [⟨26709,1,222783⟩,⟨66442,1,112911⟩,⟨163840,2,184320⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT4To39.t39 (fun _ h => h)
def prior40 : List Block := [⟨642,1,2499⟩,⟨125013,1,177727⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT40To81.t40 (fun _ h => h)
def prior41 : List Block := [⟨642,1,2499⟩,⟨256085,1,13887⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT40To81.t41 (fun _ h => h)
def prior42 : List Block := [⟨906,1,14607⟩,⟨125013,1,177727⟩]
private def next42 : List Block := [⟨131072,2,163840⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next42) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act1 (prior:=⟨131072,2,163840⟩::prior42) (dest:=prior15) (by decide +kernel) p15),(by simp)⟩)
def prior43 : List Block := [⟨906,1,14607⟩,⟨256085,1,13887⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT40To81.t43 (fun _ h => h)
def prior44 : List Block := [⟨5122,1,3843⟩,⟨90453,1,184575⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT40To81.t44 (fun _ h => h)
def prior45 : List Block := [⟨5122,1,3843⟩,⟨123221,1,164095⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT40To81.t45 (fun _ h => h)
def prior46 : List Block := [⟨5122,1,3843⟩,⟨221525,1,20735⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT40To81.t46 (fun _ h => h)
def prior47 : List Block := [⟨5122,1,3843⟩,⟨254293,1,255⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT40To81.t47 (fun _ h => h)
def prior48 : List Block := [⟨7178,1,2319⟩,⟨90453,1,184575⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT40To81.t48 (fun _ h => h)
def prior49 : List Block := [⟨7178,1,2319⟩,⟨123221,1,164095⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT40To81.t49 (fun _ h => h)
def prior50 : List Block := [⟨7178,1,2319⟩,⟨221525,1,20735⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT40To81.t50 (fun _ h => h)
def prior51 : List Block := [⟨7178,1,2319⟩,⟨254293,1,255⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT40To81.t51 (fun _ h => h)
def prior52 : List Block := [⟨8194,2,24579⟩,⟨117077,1,190207⟩]
private def next52 : List Block := [⟨131072,2,163840⟩,⟨131720,1,166348⟩,⟨131744,1,166384⟩,⟨132232,1,166732⟩,⟨132256,1,166768⟩,⟨135688,1,167308⟩,⟨135712,1,167344⟩,⟨136200,1,167692⟩,⟨136224,1,167728⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next52) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act1 (prior:=⟨131072,2,163840⟩::prior52) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act1 (prior:=⟨131720,1,166348⟩::prior52) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L22G1x2x4x8.act1 SelfS2P0L22G1x2x4x8.act4) SelfS2P0L22G1x2x4x8.act8) (prior:=⟨131744,1,166384⟩::prior52) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act1 (prior:=⟨132232,1,166732⟩::prior52) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L22G1x2x4x8.act1 SelfS2P0L22G1x2x4x8.act4) SelfS2P0L22G1x2x4x8.act8) (prior:=⟨132256,1,166768⟩::prior52) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act1 SelfS2P0L22G1x2x4x8.act2) (prior:=⟨135688,1,167308⟩::prior52) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp SelfS2P0L22G1x2x4x8.act1 SelfS2P0L22G1x2x4x8.act2) SelfS2P0L22G1x2x4x8.act4) SelfS2P0L22G1x2x4x8.act8) (prior:=⟨135712,1,167344⟩::prior52) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act1 (prior:=⟨136200,1,167692⟩::prior52) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L22G1x2x4x8.act1 SelfS2P0L22G1x2x4x8.act4) SelfS2P0L22G1x2x4x8.act8) (prior:=⟨136224,1,167728⟩::prior52) (dest:=prior27) (by decide +kernel) p27),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior53 : List Block := [⟨8194,2,24579⟩,⟨248149,1,26367⟩]
private def next53 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next53) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act8 SelfS2P0L22G1x2x4x8.act4) (prior:=⟨648,1,2508⟩::prior53) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior53) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act8 SelfS2P0L22G1x2x4x8.act4) (prior:=⟨1160,1,2892⟩::prior53) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act8 (prior:=⟨1184,1,2928⟩::prior53) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)⟩)⟩)⟩)
def prior54 : List Block := [⟨16386,2,196611⟩,⟨207189,1,218879⟩]
private def next54 : List Block := [⟨32768,2,20480⟩,⟨33416,1,22988⟩,⟨33440,1,23024⟩,⟨33928,1,23372⟩,⟨33952,1,23408⟩,⟨37384,1,23948⟩,⟨37408,1,23984⟩,⟨37896,1,24332⟩,⟨37920,1,24368⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next54) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨32768,2,20480⟩::prior54) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33416,1,22988⟩::prior54) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act4 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨33440,1,23024⟩::prior54) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33928,1,23372⟩::prior54) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act4 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨33952,1,23408⟩::prior54) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act2 (prior:=⟨37384,1,23948⟩::prior54) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L22G1x2x4x8.act2 SelfS2P0L22G1x2x4x8.act4) SelfS2P0L22G1x2x4x8.act8) (prior:=⟨37408,1,23984⟩::prior54) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨37896,1,24332⟩::prior54) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act4 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨37920,1,24368⟩::prior54) (dest:=prior31) (by decide +kernel) p31),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior55 : List Block := [⟨16386,2,196611⟩,⟨239957,1,198399⟩]
private def next55 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next55) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act8 SelfS2P0L22G1x2x4x8.act4) (prior:=⟨648,1,2508⟩::prior55) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior55) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act8 SelfS2P0L22G1x2x4x8.act4) (prior:=⟨1160,1,2892⟩::prior55) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act8 (prior:=⟨1184,1,2928⟩::prior55) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)⟩)⟩)⟩)
def prior56 : List Block := [⟨18773,1,210687⟩,⟨73730,2,122883⟩]
private def next56 : List Block := [⟨163840,2,184320⟩,⟨164488,1,186828⟩,⟨164512,1,186864⟩,⟨165000,1,187212⟩,⟨165024,1,187248⟩,⟨168456,1,187788⟩,⟨168480,1,187824⟩,⟨168968,1,188172⟩,⟨168992,1,188208⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next56) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨163840,2,184320⟩::prior56) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨164488,1,186828⟩::prior56) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act4 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨164512,1,186864⟩::prior56) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨165000,1,187212⟩::prior56) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act4 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨165024,1,187248⟩::prior56) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act2 (prior:=⟨168456,1,187788⟩::prior56) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L22G1x2x4x8.act2 SelfS2P0L22G1x2x4x8.act4) SelfS2P0L22G1x2x4x8.act8) (prior:=⟨168480,1,187824⟩::prior56) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨168968,1,188172⟩::prior56) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act4 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨168992,1,188208⟩::prior56) (dest:=prior35) (by decide +kernel) p35),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior57 : List Block := [⟨18773,1,210687⟩,⟨98304,2,118784⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT40To81.t57 (fun _ h => h)
def prior58 : List Block := [⟨18773,1,210687⟩,⟨237570,2,208899⟩]
private def next58 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next58) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act8 SelfS2P0L22G1x2x4x8.act4) (prior:=⟨648,1,2508⟩::prior58) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior58) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act8 SelfS2P0L22G1x2x4x8.act4) (prior:=⟨1160,1,2892⟩::prior58) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act8 (prior:=⟨1184,1,2928⟩::prior58) (dest:=prior18) (by decide +kernel) p18),(by simp)⟩)⟩)⟩)⟩)
def prior59 : List Block := [⟨26709,1,222783⟩,⟨65794,2,110787⟩]
private def next59 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨33928,1,23372⟩,⟨33952,1,23408⟩,⟨132232,1,166732⟩,⟨132256,1,166768⟩,⟨164488,1,186828⟩,⟨164512,1,186864⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next59) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act8 SelfS2P0L22G1x2x4x8.act4) (prior:=⟨648,1,2508⟩::prior59) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior59) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act8 SelfS2P0L22G1x2x4x8.act4) (prior:=⟨33928,1,23372⟩::prior59) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act8 (prior:=⟨33952,1,23408⟩::prior59) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨132232,1,166732⟩::prior59) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act4 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨132256,1,166768⟩::prior59) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨164488,1,186828⟩::prior59) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act4 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨164512,1,186864⟩::prior59) (dest:=prior38) (by decide +kernel) p38),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior60 : List Block := [⟨26709,1,222783⟩,⟨98304,2,118784⟩]
private def next60 : List Block := [⟨642,1,2499⟩,⟨648,1,2508⟩,⟨672,1,2544⟩,⟨131978,1,178447⟩,⟨132002,1,178483⟩,⟨132008,1,178492⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next60) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨642,1,2499⟩::prior60) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act8 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨648,1,2508⟩::prior60) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act4 (prior:=⟨672,1,2544⟩::prior60) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act1 (prior:=⟨131978,1,178447⟩::prior60) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act1 SelfS2P0L22G1x2x4x8.act8) (prior:=⟨132002,1,178483⟩::prior60) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act1 SelfS2P0L22G1x2x4x8.act4) (prior:=⟨132008,1,178492⟩::prior60) (dest:=prior39) (by decide +kernel) p39),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior61 : List Block := [⟨26709,1,222783⟩,⟨229634,2,221379⟩]
private def next61 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next61) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L22G1x2x4x8.act8 SelfS2P0L22G1x2x4x8.act4) (prior:=⟨648,1,2508⟩::prior61) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L22G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior61) (dest:=prior9) (by decide +kernel) p9),(by simp)⟩)⟩)
def prior62 : List Block := [⟨32768,2,20480⟩,⟨92503,1,186108⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT40To81.t62 (fun _ h => h)
def prior63 : List Block := [⟨32768,2,20480⟩,⟨207189,1,218879⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L22.ZEGT40To81.t63 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L22.Grouped.p63
