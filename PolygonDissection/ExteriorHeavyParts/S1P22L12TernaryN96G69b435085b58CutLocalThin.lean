import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P22L12Data
import PolygonDissection.ExteriorHeavyParts.S1P22L12TernaryN0G02631793446bCutLocal
import PolygonDissection.ExteriorHeavyParts.S1P22L12TernaryN32G54ccfa872435CutLocal
import PolygonDissection.ExteriorHeavyParts.S1P22L12TernaryN64G7f618829351dCutLocalThin
import PolygonDissection.ExteriorHeavyParts.S1P22L12YZEGT117To124
import PolygonDissection.ExteriorHeavyParts.S1P22L12YZEGT64To116
import PolygonDissection.ExteriorHeavyParts.SelfS1P22L12G1x2x4x8
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.Ternary
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior96 : List Block := [⟨8194,2,49155⟩,⟨117037,1,52731⟩]
private def next96 : List Block := [⟨656,1,5016⟩,⟨1168,1,5784⟩,⟨4624,1,6936⟩,⟨5136,1,7704⟩]
theorem p96 : CoverBook.AtBlocks record.model prior96 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next96) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨656,1,5016⟩::prior96) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1168,1,5784⟩::prior96) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act2 (prior:=⟨4624,1,6936⟩::prior96) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act4 (prior:=⟨5136,1,7704⟩::prior96) (dest:=prior19) (by decide +kernel) p19),(by simp)⟩)⟩)⟩)⟩)
def prior97 : List Block := [⟨8208,2,49176⟩,⟨16681,1,509⟩]
private def next97 : List Block := [⟨1154,1,5763⟩,⟨3650,1,2403⟩,⟨4610,1,6915⟩,⟨6338,1,1251⟩,⟨99842,1,50435⟩,⟨100998,1,57221⟩,⟨101570,1,56035⟩,⟨102530,1,51331⟩,⟨105026,1,55139⟩,⟨105478,1,53765⟩]
theorem p97 : CoverBook.AtBlocks record.model prior97 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next97) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1154,1,5763⟩::prior97) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P22L12G1x2x4x8.act2 SelfS1P22L12G1x2x4x8.act4) SelfS1P22L12G1x2x4x8.act8) (prior:=⟨3650,1,2403⟩::prior97) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act2 (prior:=⟨4610,1,6915⟩::prior97) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act4 SelfS1P22L12G1x2x4x8.act8) (prior:=⟨6338,1,1251⟩::prior97) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨99842,1,50435⟩::prior97) (dest:=prior57) (by decide +kernel) p57),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨100998,1,57221⟩::prior97) (dest:=prior58) (by decide +kernel) p58),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨101570,1,56035⟩::prior97) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act2 (prior:=⟨102530,1,51331⟩::prior97) (dest:=prior57) (by decide +kernel) p57),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act2 (prior:=⟨105026,1,55139⟩::prior97) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨105478,1,53765⟩::prior97) (dest:=prior60) (by decide +kernel) p60),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior98 : List Block := [⟨8208,2,49176⟩,⟨18793,1,3485⟩]
theorem p98 : CoverBook.AtBlocks record.model prior98 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t98 (fun _ h => h)
def prior99 : List Block := [⟨8208,2,49176⟩,⟨117035,1,52734⟩]
private def next99 : List Block := [⟨644,1,4998⟩,⟨1156,1,5766⟩,⟨4612,1,6918⟩,⟨5124,1,7686⟩]
theorem p99 : CoverBook.AtBlocks record.model prior99 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next99) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨644,1,4998⟩::prior99) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨1156,1,5766⟩::prior99) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act2 SelfS1P22L12G1x2x4x8.act8) (prior:=⟨4612,1,6918⟩::prior99) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act4 SelfS1P22L12G1x2x4x8.act8) (prior:=⟨5124,1,7686⟩::prior99) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)⟩)⟩)⟩)
def prior100 : List Block := [⟨8208,2,49176⟩,⟨117037,1,52731⟩]
private def next100 : List Block := [⟨642,1,4995⟩,⟨1154,1,5763⟩,⟨4610,1,6915⟩,⟨5122,1,7683⟩]
theorem p100 : CoverBook.AtBlocks record.model prior100 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next100) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨642,1,4995⟩::prior100) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1154,1,5763⟩::prior100) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act2 (prior:=⟨4610,1,6915⟩::prior100) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act4 (prior:=⟨5122,1,7683⟩::prior100) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)⟩)⟩)⟩)
def prior101 : List Block := [⟨8466,2,49563⟩,⟨51241,1,27773⟩]
private def next101 : List Block := [⟨704,1,5088⟩,⟨5184,1,7776⟩,⟨66752,1,46816⟩,⟨70208,1,47968⟩]
theorem p101 : CoverBook.AtBlocks record.model prior101 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next101) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨704,1,5088⟩::prior101) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act4 SelfS1P22L12G1x2x4x8.act8) (prior:=⟨5184,1,7776⟩::prior101) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66752,1,46816⟩::prior101) (dest:=prior61) (by decide +kernel) p61),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act1 SelfS1P22L12G1x2x4x8.act2) (prior:=⟨70208,1,47968⟩::prior101) (dest:=prior61) (by decide +kernel) p61),(by simp)⟩)⟩)⟩)⟩)
def prior102 : List Block := [⟨8468,2,49566⟩,⟨51241,1,27773⟩]
private def next102 : List Block := [⟨704,1,5088⟩,⟨5184,1,7776⟩,⟨66752,1,46816⟩,⟨70208,1,47968⟩]
theorem p102 : CoverBook.AtBlocks record.model prior102 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next102) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨704,1,5088⟩::prior102) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act4 SelfS1P22L12G1x2x4x8.act8) (prior:=⟨5184,1,7776⟩::prior102) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66752,1,46816⟩::prior102) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act1 SelfS1P22L12G1x2x4x8.act2) (prior:=⟨70208,1,47968⟩::prior102) (dest:=prior62) (by decide +kernel) p62),(by simp)⟩)⟩)⟩)⟩)
def prior103 : List Block := [⟨8528,2,49656⟩,⟨18473,1,3197⟩]
private def next103 : List Block := [⟨33922,1,30339⟩,⟨37378,1,31491⟩,⟨66690,1,46723⟩,⟨70146,1,47875⟩]
theorem p103 : CoverBook.AtBlocks record.model prior103 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next103) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33922,1,30339⟩::prior103) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act2 (prior:=⟨37378,1,31491⟩::prior103) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66690,1,46723⟩::prior103) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act1 SelfS1P22L12G1x2x4x8.act2) (prior:=⟨70146,1,47875⟩::prior103) (dest:=prior63) (by decide +kernel) p63),(by simp)⟩)⟩)⟩)⟩)
def prior104 : List Block := [⟨16681,1,509⟩,⟨32768,2,24576⟩]
theorem p104 : CoverBook.AtBlocks record.model prior104 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t104 (fun _ h => h)
def prior105 : List Block := [⟨16681,1,509⟩,⟨34832,2,27672⟩]
private def next105 : List Block := [⟨9410,1,55011⟩,⟨12866,1,56163⟩,⟨66690,1,46723⟩,⟨70146,1,47875⟩,⟨74374,1,29573⟩,⟨78854,1,32261⟩]
theorem p105 : CoverBook.AtBlocks record.model prior105 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next105) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨9410,1,55011⟩::prior105) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act2 SelfS1P22L12G1x2x4x8.act8) (prior:=⟨12866,1,56163⟩::prior105) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66690,1,46723⟩::prior105) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act1 SelfS1P22L12G1x2x4x8.act2) (prior:=⟨70146,1,47875⟩::prior105) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨74374,1,29573⟩::prior105) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨78854,1,32261⟩::prior105) (dest:=prior70) (by decide +kernel) p70),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior106 : List Block := [⟨16681,1,509⟩,⟨43014,2,44037⟩]
theorem p106 : CoverBook.AtBlocks record.model prior106 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t106 (fun _ h => h)
def prior107 : List Block := [⟨16681,1,509⟩,⟨108550,2,3077⟩]
theorem p107 : CoverBook.AtBlocks record.model prior107 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t107 (fun _ h => h)
def prior108 : List Block := [⟨18745,1,3557⟩,⟨32768,2,24576⟩]
theorem p108 : CoverBook.AtBlocks record.model prior108 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t108 (fun _ h => h)
def prior109 : List Block := [⟨24617,1,49277⟩,⟨33026,2,24963⟩]
private def next109 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩,⟨2768,1,8184⟩,⟨66180,1,45958⟩,⟨68244,1,49054⟩,⟨68292,1,49126⟩]
theorem p109 : CoverBook.AtBlocks record.model prior109 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next109) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨656,1,5016⟩::prior109) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨704,1,5088⟩::prior109) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2768,1,8184⟩::prior109) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨66180,1,45958⟩::prior109) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨68244,1,49054⟩::prior109) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨68292,1,49126⟩::prior109) (dest:=prior73) (by decide +kernel) p73),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior110 : List Block := [⟨24617,1,49277⟩,⟨35090,2,28059⟩]
private def next110 : List Block := [⟨704,1,5088⟩,⟨1216,1,5856⟩,⟨4672,1,7008⟩,⟨5184,1,7776⟩]
theorem p110 : CoverBook.AtBlocks record.model prior110 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next110) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨704,1,5088⟩::prior110) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨1216,1,5856⟩::prior110) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act2 SelfS1P22L12G1x2x4x8.act8) (prior:=⟨4672,1,7008⟩::prior110) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act4 SelfS1P22L12G1x2x4x8.act8) (prior:=⟨5184,1,7776⟩::prior110) (dest:=prior28) (by decide +kernel) p28),(by simp)⟩)⟩)⟩)⟩)
def prior111 : List Block := [⟨24617,1,49277⟩,⟨35092,2,28062⟩]
private def next111 : List Block := [⟨704,1,5088⟩,⟨1216,1,5856⟩,⟨4672,1,7008⟩,⟨5184,1,7776⟩]
theorem p111 : CoverBook.AtBlocks record.model prior111 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next111) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨704,1,5088⟩::prior111) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨1216,1,5856⟩::prior111) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act2 SelfS1P22L12G1x2x4x8.act8) (prior:=⟨4672,1,7008⟩::prior111) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act4 SelfS1P22L12G1x2x4x8.act8) (prior:=⟨5184,1,7776⟩::prior111) (dest:=prior27) (by decide +kernel) p27),(by simp)⟩)⟩)⟩)⟩)
def prior112 : List Block := [⟨24617,1,49277⟩,⟨100614,2,52613⟩]
private def next112 : List Block := [⟨656,1,5016⟩,⟨1168,1,5784⟩,⟨4624,1,6936⟩,⟨5136,1,7704⟩]
theorem p112 : CoverBook.AtBlocks record.model prior112 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next112) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨656,1,5016⟩::prior112) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨1168,1,5784⟩::prior112) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act2 (prior:=⟨4624,1,6936⟩::prior112) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act4 (prior:=⟨5136,1,7704⟩::prior112) (dest:=prior29) (by decide +kernel) p29),(by simp)⟩)⟩)⟩)⟩)
def prior113 : List Block := [⟨24889,1,49637⟩,⟨34818,2,27651⟩]
private def next113 : List Block := [⟨704,1,5088⟩,⟨5184,1,7776⟩,⟨66752,1,46816⟩,⟨70208,1,47968⟩]
theorem p113 : CoverBook.AtBlocks record.model prior113 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next113) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨704,1,5088⟩::prior113) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act4 SelfS1P22L12G1x2x4x8.act8) (prior:=⟨5184,1,7776⟩::prior113) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66752,1,46816⟩::prior113) (dest:=prior74) (by decide +kernel) p74),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act1 SelfS1P22L12G1x2x4x8.act2) (prior:=⟨70208,1,47968⟩::prior113) (dest:=prior74) (by decide +kernel) p74),(by simp)⟩)⟩)⟩)⟩)
def prior114 : List Block := [⟨24889,1,49637⟩,⟨34820,2,27654⟩]
private def next114 : List Block := [⟨704,1,5088⟩,⟨5184,1,7776⟩,⟨66752,1,46816⟩,⟨70208,1,47968⟩]
theorem p114 : CoverBook.AtBlocks record.model prior114 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next114) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨704,1,5088⟩::prior114) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act4 SelfS1P22L12G1x2x4x8.act8) (prior:=⟨5184,1,7776⟩::prior114) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66752,1,46816⟩::prior114) (dest:=prior75) (by decide +kernel) p75),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act1 SelfS1P22L12G1x2x4x8.act2) (prior:=⟨70208,1,47968⟩::prior114) (dest:=prior75) (by decide +kernel) p75),(by simp)⟩)⟩)⟩)⟩)
def prior115 : List Block := [⟨32768,2,24576⟩,⟨92463,1,28152⟩]
theorem p115 : CoverBook.AtBlocks record.model prior115 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t115 (fun _ h => h)
def prior116 : List Block := [⟨32768,2,24576⟩,⟨92475,1,28134⟩]
theorem p116 : CoverBook.AtBlocks record.model prior116 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t116 (fun _ h => h)
def prior117 : List Block := [⟨32768,2,24576⟩,⟨92477,1,28131⟩]
theorem p117 : CoverBook.AtBlocks record.model prior117 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT117To124.t117 (fun _ h => h)
def prior118 : List Block := [⟨33026,2,24963⟩,⟨84009,1,44157⟩]
private def next118 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩,⟨1156,1,5766⟩,⟨8852,1,54174⟩,⟨8900,1,54246⟩,⟨9424,1,55032⟩]
theorem p118 : CoverBook.AtBlocks record.model prior118 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next118) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨656,1,5016⟩::prior118) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨704,1,5088⟩::prior118) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨1156,1,5766⟩::prior118) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8852,1,54174⟩::prior118) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨8900,1,54246⟩::prior118) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨9424,1,55032⟩::prior118) (dest:=prior67) (by decide +kernel) p67),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior119 : List Block := [⟨33410,1,29571⟩,⟨92205,1,27771⟩]
theorem p119 : CoverBook.AtBlocks record.model prior119 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT117To124.t119 (fun _ h => h)
def prior120 : List Block := [⟨33424,1,29592⟩,⟨92203,1,27774⟩]
theorem p120 : CoverBook.AtBlocks record.model prior120 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT117To124.t120 (fun _ h => h)
def prior121 : List Block := [⟨33424,1,29592⟩,⟨92205,1,27771⟩]
theorem p121 : CoverBook.AtBlocks record.model prior121 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT117To124.t121 (fun _ h => h)
def prior122 : List Block := [⟨33682,1,29211⟩,⟨92205,1,27771⟩]
theorem p122 : CoverBook.AtBlocks record.model prior122 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT117To124.t122 (fun _ h => h)
def prior123 : List Block := [⟨33684,1,29214⟩,⟨92203,1,27774⟩]
theorem p123 : CoverBook.AtBlocks record.model prior123 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT117To124.t123 (fun _ h => h)
def prior124 : List Block := [⟨33744,1,29304⟩,⟨92203,1,27774⟩]
theorem p124 : CoverBook.AtBlocks record.model prior124 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT117To124.t124 (fun _ h => h)
def prior125 : List Block := [⟨41222,2,41349⟩,⟨84009,1,44157⟩]
private def next125 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩]
theorem p125 : CoverBook.AtBlocks record.model prior125 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next125) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨656,1,5016⟩::prior125) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨704,1,5088⟩::prior125) (dest:=prior36) (by decide +kernel) p36),(by simp)⟩)⟩)
def prior126 : List Block := [⟨16681,1,509⟩]
private def next126 : List Block := [⟨2064,2,3096⟩,⟨2112,2,3168⟩,⟨8208,2,49176⟩,⟨8256,2,49248⟩,⟨10320,2,52344⟩,⟨32768,2,24576⟩,⟨34832,2,27672⟩,⟨34880,2,27744⟩,⟨43014,2,44037⟩,⟨65536,2,40960⟩,⟨67600,2,44056⟩,⟨67648,2,44128⟩,⟨75782,2,27653⟩,⟨108550,2,3077⟩]
theorem p126 : CoverBook.AtBlocks record.model prior126 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next126) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act4 (prior:=⟨2064,2,3096⟩::prior126) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act4 SelfS1P22L12G1x2x4x8.act8) (prior:=⟨2112,2,3168⟩::prior126) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8208,2,49176⟩::prior126) (dest:=prior97) (by decide +kernel) p97),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨8256,2,49248⟩::prior126) (dest:=prior97) (by decide +kernel) p97),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act4 (prior:=⟨10320,2,52344⟩::prior126) (dest:=prior103) (by decide +kernel) p103),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨32768,2,24576⟩::prior126) (dest:=prior104) (by decide +kernel) p104),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨34832,2,27672⟩::prior126) (dest:=prior105) (by decide +kernel) p105),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨34880,2,27744⟩::prior126) (dest:=prior105) (by decide +kernel) p105),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨43014,2,44037⟩::prior126) (dest:=prior106) (by decide +kernel) p106),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨65536,2,40960⟩::prior126) (dest:=prior104) (by decide +kernel) p104),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨67600,2,44056⟩::prior126) (dest:=prior105) (by decide +kernel) p105),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act1 SelfS1P22L12G1x2x4x8.act8) (prior:=⟨67648,2,44128⟩::prior126) (dest:=prior105) (by decide +kernel) p105),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨75782,2,27653⟩::prior126) (dest:=prior106) (by decide +kernel) p106),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨108550,2,3077⟩::prior126) (dest:=prior107) (by decide +kernel) p107),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior127 : List Block := [⟨18745,1,3557⟩]
private def next127 : List Block := [⟨8256,2,49248⟩,⟨32768,2,24576⟩,⟨65536,2,40960⟩]
theorem p127 : CoverBook.AtBlocks record.model prior127 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next127) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨8256,2,49248⟩::prior127) (dest:=prior98) (by decide +kernel) p98),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨32768,2,24576⟩::prior127) (dest:=prior108) (by decide +kernel) p108),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨65536,2,40960⟩::prior127) (dest:=prior108) (by decide +kernel) p108),(by simp)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.Ternary
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.Ternary.p127
