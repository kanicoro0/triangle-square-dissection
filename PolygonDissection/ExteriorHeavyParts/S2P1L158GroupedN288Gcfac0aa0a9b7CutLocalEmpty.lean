import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L158Data
import PolygonDissection.ExteriorHeavyParts.S2P1L158GroupedN128G80ca0aac5d9bCutLocal
import PolygonDissection.ExteriorHeavyParts.S2P1L158GroupedN32G54ccfa872435CutLocal
import PolygonDissection.ExteriorHeavyParts.S2P1L158GroupedN96G69b435085b58CutLocal
import PolygonDissection.ExteriorHeavyParts.S2P1L158ZEGT273To309
import PolygonDissection.ExteriorHeavyParts.S2P1L158ZEGT310To364
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L158G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior288 : List Block := [⟨33922,1,15171⟩,⟨82197,1,119039⟩,⟨133184,2,189952⟩]
theorem p288 : CoverBook.AtBlocks record.model prior288 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t288 (fun _ h => h)
def prior289 : List Block := [⟨33922,1,15171⟩,⟨83989,1,22079⟩,⟨131072,2,163840⟩]
theorem p289 : CoverBook.AtBlocks record.model prior289 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t289 (fun _ h => h)
def prior290 : List Block := [⟨38154,1,114639⟩,⟨90133,1,217151⟩,⟨133184,2,189952⟩]
theorem p290 : CoverBook.AtBlocks record.model prior290 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t290 (fun _ h => h)
def prior291 : List Block := [⟨40962,2,208899⟩,⟨82197,1,119039⟩,⟨136256,1,192256⟩]
theorem p291 : CoverBook.AtBlocks record.model prior291 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t291 (fun _ h => h)
def prior292 : List Block := [⟨40962,2,208899⟩,⟨82197,1,119039⟩,⟨138312,1,190732⟩]
theorem p292 : CoverBook.AtBlocks record.model prior292 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t292 (fun _ h => h)
def prior293 : List Block := [⟨40962,2,208899⟩,⟨84253,1,120563⟩,⟨131776,1,190912⟩]
theorem p293 : CoverBook.AtBlocks record.model prior293 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t293 (fun _ h => h)
def prior294 : List Block := [⟨40962,2,208899⟩,⟨84253,1,120563⟩,⟨132288,1,191296⟩]
theorem p294 : CoverBook.AtBlocks record.model prior294 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t294 (fun _ h => h)
def prior295 : List Block := [⟨40962,2,208899⟩,⟨84253,1,120563⟩,⟨136256,1,192256⟩]
theorem p295 : CoverBook.AtBlocks record.model prior295 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t295 (fun _ h => h)
def prior296 : List Block := [⟨41282,2,184515⟩,⟨83989,1,22079⟩,⟨131720,1,166348⟩]
theorem p296 : CoverBook.AtBlocks record.model prior296 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t296 (fun _ h => h)
def prior297 : List Block := [⟨41930,1,186639⟩,⟨83989,1,22079⟩,⟨131072,2,163840⟩]
theorem p297 : CoverBook.AtBlocks record.model prior297 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t297 (fun _ h => h)
def prior298 : List Block := [⟨42410,1,179135⟩,⟨83989,1,22079⟩,⟨131072,2,163840⟩]
theorem p298 : CoverBook.AtBlocks record.model prior298 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t298 (fun _ h => h)
def prior299 : List Block := [⟨43018,2,210447⟩,⟨82197,1,119039⟩,⟨132256,1,166768⟩]
theorem p299 : CoverBook.AtBlocks record.model prior299 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t299 (fun _ h => h)
def prior300 : List Block := [⟨46090,1,212751⟩,⟨82197,1,119039⟩,⟨133184,2,189952⟩]
theorem p300 : CoverBook.AtBlocks record.model prior300 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t300 (fun _ h => h)
def prior301 : List Block := [⟨258,2,98499⟩,⟨51221,1,13887⟩]
private def next301 : List Block := [⟨9416,1,224076⟩,⟨9440,1,224112⟩,⟨12872,1,224652⟩,⟨12896,1,224688⟩,⟨74920,1,220028⟩,⟨78376,1,220604⟩,⟨204864,2,110592⟩,⟨205512,1,113100⟩,⟨205536,1,113136⟩,⟨209992,1,114444⟩,⟨210016,1,114480⟩]
theorem p301 : CoverBook.AtBlocks record.model prior301 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 13)) (next:=next301) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9416,1,224076⟩::prior301) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨9440,1,224112⟩::prior301) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act2 (prior:=⟨12872,1,224652⟩::prior301) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L158G1x2x4x8.act2 SelfS2P1L158G1x2x4x8.act4) SelfS2P1L158G1x2x4x8.act8) (prior:=⟨12896,1,224688⟩::prior301) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act1 (prior:=⟨74920,1,220028⟩::prior301) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act1 SelfS2P1L158G1x2x4x8.act2) (prior:=⟨78376,1,220604⟩::prior301) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨204864,2,110592⟩::prior301) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨205512,1,113100⟩::prior301) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨205536,1,113136⟩::prior301) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨209992,1,114444⟩::prior301) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨210016,1,114480⟩::prior301) (dest:=prior43) (by decide +kernel) p43),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior302 : List Block := [⟨258,2,98499⟩,⟨253973,1,122943⟩]
private def next302 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨704,1,27072⟩,⟨2728,1,4092⟩,⟨2760,1,28620⟩,⟨2784,1,28656⟩]
theorem p302 : CoverBook.AtBlocks record.model prior302 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next302) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior302) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨672,1,2544⟩::prior302) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior302) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2728,1,4092⟩::prior302) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2760,1,28620⟩::prior302) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨2784,1,28656⟩::prior302) (dest:=prior38) (by decide +kernel) p38),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior303 : List Block := [⟨320,2,123072⟩,⟨57365,1,208959⟩]
private def next303 : List Block := [⟨5122,1,3843⟩,⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨7178,1,2319⟩,⟨7202,1,2355⟩,⟨7208,1,2364⟩,⟨201730,1,188163⟩,⟨201736,1,188172⟩,⟨201760,1,188208⟩,⟨203786,1,186639⟩,⟨203810,1,186675⟩,⟨203816,1,186684⟩]
theorem p303 : CoverBook.AtBlocks record.model prior303 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next303) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,3843⟩::prior303) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act8 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨5128,1,3852⟩::prior303) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act4 (prior:=⟨5152,1,3888⟩::prior303) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7178,1,2319⟩::prior303) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act8 (prior:=⟨7202,1,2355⟩::prior303) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act4 (prior:=⟨7208,1,2364⟩::prior303) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨201730,1,188163⟩::prior303) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act8 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨201736,1,188172⟩::prior303) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act4 (prior:=⟨201760,1,188208⟩::prior303) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨203786,1,186639⟩::prior303) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act8 (prior:=⟨203810,1,186675⟩::prior303) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act4 (prior:=⟨203816,1,186684⟩::prior303) (dest:=prior53) (by decide +kernel) p53),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior304 : List Block := [⟨320,2,123072⟩,⟨59415,1,210492⟩]
private def next304 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨66696,1,23372⟩,⟨66720,1,23408⟩,⟨132232,1,166732⟩,⟨132256,1,166768⟩,⟨197256,1,186828⟩,⟨197280,1,186864⟩]
theorem p304 : CoverBook.AtBlocks record.model prior304 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next304) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act8 SelfS2P1L158G1x2x4x8.act4) (prior:=⟨648,1,2508⟩::prior304) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior304) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L158G1x2x4x8.act1 SelfS2P1L158G1x2x4x8.act8) SelfS2P1L158G1x2x4x8.act4) (prior:=⟨66696,1,23372⟩::prior304) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act1 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨66720,1,23408⟩::prior304) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨132232,1,166732⟩::prior304) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨132256,1,166768⟩::prior304) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨197256,1,186828⟩::prior304) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨197280,1,186864⟩::prior304) (dest:=prior55) (by decide +kernel) p55),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior305 : List Block := [⟨320,2,123072⟩,⟨182293,1,177727⟩]
private def next305 : List Block := [⟨642,1,2499⟩,⟨648,1,2508⟩,⟨672,1,2544⟩,⟨9354,1,199503⟩,⟨9378,1,199539⟩,⟨9384,1,199548⟩,⟨66690,1,23363⟩,⟨66696,1,23372⟩,⟨66720,1,23408⟩,⟨74378,1,219599⟩,⟨74402,1,219635⟩,⟨74408,1,219644⟩]
theorem p305 : CoverBook.AtBlocks record.model prior305 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next305) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,2499⟩::prior305) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act8 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨648,1,2508⟩::prior305) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act4 (prior:=⟨672,1,2544⟩::prior305) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9354,1,199503⟩::prior305) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act8 (prior:=⟨9378,1,199539⟩::prior305) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act4 (prior:=⟨9384,1,199548⟩::prior305) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act1 (prior:=⟨66690,1,23363⟩::prior305) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L158G1x2x4x8.act1 SelfS2P1L158G1x2x4x8.act8) SelfS2P1L158G1x2x4x8.act8) (prior:=⟨66696,1,23372⟩::prior305) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act1 SelfS2P1L158G1x2x4x8.act4) (prior:=⟨66720,1,23408⟩::prior305) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act1 (prior:=⟨74378,1,219599⟩::prior305) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act1 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨74402,1,219635⟩::prior305) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act1 SelfS2P1L158G1x2x4x8.act4) (prior:=⟨74408,1,219644⟩::prior305) (dest:=prior51) (by decide +kernel) p51),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior306 : List Block := [⟨320,2,123072⟩,⟨253973,1,122943⟩]
theorem p306 : CoverBook.AtBlocks record.model prior306 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t306 (fun _ h => h)
def prior307 : List Block := [⟨642,1,2499⟩,⟨18453,1,1599⟩]
theorem p307 : CoverBook.AtBlocks record.model prior307 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t307 (fun _ h => h)
def prior308 : List Block := [⟨642,1,2499⟩,⟨190549,1,120383⟩]
theorem p308 : CoverBook.AtBlocks record.model prior308 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t308 (fun _ h => h)
def prior309 : List Block := [⟨642,1,2499⟩,⟨256029,1,124467⟩]
theorem p309 : CoverBook.AtBlocks record.model prior309 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT273To309.t309 (fun _ h => h)
def prior310 : List Block := [⟨642,1,2499⟩,⟨256085,1,99903⟩]
theorem p310 : CoverBook.AtBlocks record.model prior310 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT310To364.t310 (fun _ h => h)
def prior311 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩]
private def next311 : List Block := [⟨258,2,98499⟩,⟨264,2,98508⟩,⟨288,2,98544⟩,⟨8194,2,196611⟩,⟨8200,2,196620⟩,⟨8224,2,196656⟩,⟨106762,2,188623⟩,⟨106786,2,188659⟩,⟨106792,2,188668⟩,⟨131072,2,163840⟩,⟨229634,2,221379⟩,⟨229640,2,221388⟩,⟨229664,2,221424⟩,⟨237570,2,122883⟩,⟨237576,2,122892⟩,⟨237600,2,122928⟩,⟨237834,2,24783⟩,⟨237858,2,24819⟩,⟨237864,2,24828⟩]
theorem p311 : CoverBook.AtBlocks record.model prior311 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next311) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,98499⟩::prior311) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act8 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨264,2,98508⟩::prior311) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act4 (prior:=⟨288,2,98544⟩::prior311) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,196611⟩::prior311) (dest:=prior103) (by decide +kernel) p103),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act8 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨8200,2,196620⟩::prior311) (dest:=prior103) (by decide +kernel) p103),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act4 (prior:=⟨8224,2,196656⟩::prior311) (dest:=prior103) (by decide +kernel) p103),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨106762,2,188623⟩::prior311) (dest:=prior105) (by decide +kernel) p105),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act8 (prior:=⟨106786,2,188659⟩::prior311) (dest:=prior105) (by decide +kernel) p105),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act4 (prior:=⟨106792,2,188668⟩::prior311) (dest:=prior105) (by decide +kernel) p105),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨131072,2,163840⟩::prior311) (dest:=prior106) (by decide +kernel) p106),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨229634,2,221379⟩::prior311) (dest:=prior107) (by decide +kernel) p107),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act8 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨229640,2,221388⟩::prior311) (dest:=prior107) (by decide +kernel) p107),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act4 (prior:=⟨229664,2,221424⟩::prior311) (dest:=prior107) (by decide +kernel) p107),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨237570,2,122883⟩::prior311) (dest:=prior108) (by decide +kernel) p108),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act8 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨237576,2,122892⟩::prior311) (dest:=prior108) (by decide +kernel) p108),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act4 (prior:=⟨237600,2,122928⟩::prior311) (dest:=prior108) (by decide +kernel) p108),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨237834,2,24783⟩::prior311) (dest:=prior109) (by decide +kernel) p109),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act8 (prior:=⟨237858,2,24819⟩::prior311) (dest:=prior109) (by decide +kernel) p109),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act4 (prior:=⟨237864,2,24828⟩::prior311) (dest:=prior109) (by decide +kernel) p109),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior312 : List Block := [⟨704,1,27072⟩,⟨256023,1,124476⟩]
theorem p312 : CoverBook.AtBlocks record.model prior312 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT310To364.t312 (fun _ h => h)
def prior313 : List Block := [⟨906,1,100623⟩,⟨18453,1,1599⟩]
theorem p313 : CoverBook.AtBlocks record.model prior313 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT310To364.t313 (fun _ h => h)
def prior314 : List Block := [⟨906,1,100623⟩,⟨190549,1,120383⟩]
private def next314 : List Block := [⟨65536,2,20480⟩]
theorem p314 : CoverBook.AtBlocks record.model prior314 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next314) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act1 (prior:=⟨65536,2,20480⟩::prior314) (dest:=prior113) (by decide +kernel) p113),(by simp)⟩)
def prior315 : List Block := [⟨906,1,100623⟩,⟨256053,1,124431⟩]
private def next315 : List Block := []
theorem p315 : CoverBook.AtBlocks record.model prior315 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next315) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next315] at h)
def prior316 : List Block := [⟨906,1,100623⟩,⟨256085,1,99903⟩]
theorem p316 : CoverBook.AtBlocks record.model prior316 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT310To364.t316 (fun _ h => h)
def prior317 : List Block := [⟨962,1,125187⟩,⟨18453,1,1599⟩]
theorem p317 : CoverBook.AtBlocks record.model prior317 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT310To364.t317 (fun _ h => h)
def prior318 : List Block := [⟨962,1,125187⟩,⟨256029,1,124467⟩]
theorem p318 : CoverBook.AtBlocks record.model prior318 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT310To364.t318 (fun _ h => h)
def prior319 : List Block := [⟨2050,2,1539⟩,⟨16661,1,98559⟩]
private def next319 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨704,1,27072⟩,⟨33416,1,14796⟩,⟨33440,1,14832⟩,⟨66184,1,22988⟩,⟨66208,1,23024⟩,⟨172744,1,121292⟩,⟨172768,1,121328⟩,⟨205512,1,113100⟩,⟨205536,1,113136⟩,⟨238248,1,125436⟩,⟨238280,1,100812⟩,⟨238304,1,100848⟩]
theorem p319 : CoverBook.AtBlocks record.model prior319 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next319) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act8 SelfS2P1L158G1x2x4x8.act4) (prior:=⟨648,1,2508⟩::prior319) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior319) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior319) (dest:=prior100) (by decide +kernel) p100),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,14796⟩::prior319) (dest:=prior146) (by decide +kernel) p146),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨33440,1,14832⟩::prior319) (dest:=prior146) (by decide +kernel) p146),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act1 (prior:=⟨66184,1,22988⟩::prior319) (dest:=prior146) (by decide +kernel) p146),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L158G1x2x4x8.act1 SelfS2P1L158G1x2x4x8.act4) SelfS2P1L158G1x2x4x8.act8) (prior:=⟨66208,1,23024⟩::prior319) (dest:=prior146) (by decide +kernel) p146),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨172744,1,121292⟩::prior319) (dest:=prior147) (by decide +kernel) p147),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨172768,1,121328⟩::prior319) (dest:=prior147) (by decide +kernel) p147),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act1 (prior:=⟨205512,1,113100⟩::prior319) (dest:=prior147) (by decide +kernel) p147),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L158G1x2x4x8.act1 SelfS2P1L158G1x2x4x8.act4) SelfS2P1L158G1x2x4x8.act8) (prior:=⟨205536,1,113136⟩::prior319) (dest:=prior147) (by decide +kernel) p147),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨238248,1,125436⟩::prior319) (dest:=prior148) (by decide +kernel) p148),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨238280,1,100812⟩::prior319) (dest:=prior149) (by decide +kernel) p149),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨238304,1,100848⟩::prior319) (dest:=prior149) (by decide +kernel) p149),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.Grouped.p319
