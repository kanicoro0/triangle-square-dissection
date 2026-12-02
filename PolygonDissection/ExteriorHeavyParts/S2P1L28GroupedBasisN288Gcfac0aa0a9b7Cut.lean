import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN32G54ccfa872435Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN64G7f618829351dCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN96G69b435085b58Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT0To31
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT160To191
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT192To220
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT32To63
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L28G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior288 : List Block := [⟨18717,1,100083⟩,⟨32768,2,20480⟩,⟨78914,1,122627⟩]
theorem p288 : CoverBook.AtBlocks record.model prior288 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior289 : List Block := [⟨18773,1,124671⟩,⟨40968,2,217100⟩,⟨66178,1,178627⟩]
theorem p289 : CoverBook.AtBlocks record.model prior289 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t183.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t183 (by exact fun _ h => h))
def prior290 : List Block := [⟨18773,1,124671⟩,⟨40968,2,217100⟩,⟨66690,1,179011⟩]
private def next290 : List Block := [⟨4640,1,3504⟩]
theorem p290 : CoverBook.AtBlocks record.model prior290 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next290) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L28G1x2.act1 SelfS2P1L28G1x2.act2) (prior:=⟨4640,1,3504⟩::prior290) (dest:=prior21) (by decide +kernel) p21),(by simp)⟩)
def prior291 : List Block := [⟨18773,1,124671⟩,⟨40968,2,217100⟩,⟨70658,1,179971⟩]
theorem p291 : CoverBook.AtBlocks record.model prior291 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t184.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t184 (by exact fun _ h => h))
def prior292 : List Block := [⟨24597,1,196671⟩,⟨32768,2,20480⟩,⟨66498,1,219395⟩]
theorem p292 : CoverBook.AtBlocks record.model prior292 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior293 : List Block := [⟨24597,1,196671⟩,⟨32768,2,20480⟩,⟨66984,1,199612⟩]
theorem p293 : CoverBook.AtBlocks record.model prior293 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior294 : List Block := [⟨24597,1,196671⟩,⟨32768,2,20480⟩,⟨67394,1,217667⟩]
theorem p294 : CoverBook.AtBlocks record.model prior294 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior295 : List Block := [⟨24597,1,196671⟩,⟨32768,2,20480⟩,⟨68554,1,220943⟩]
theorem p295 : CoverBook.AtBlocks record.model prior295 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior296 : List Block := [⟨24597,1,196671⟩,⟨32768,2,20480⟩,⟨69066,1,220559⟩]
theorem p296 : CoverBook.AtBlocks record.model prior296 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior297 : List Block := [⟨24597,1,196671⟩,⟨33416,1,22988⟩,⟨67906,2,218819⟩]
theorem p297 : CoverBook.AtBlocks record.model prior297 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t186.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t186 (by exact fun _ h => h))
def prior298 : List Block := [⟨24597,1,196671⟩,⟨33928,1,23372⟩,⟨67906,2,218819⟩]
theorem p298 : CoverBook.AtBlocks record.model prior298 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t187.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t187 (by exact fun _ h => h))
def prior299 : List Block := [⟨24597,1,196671⟩,⟨34824,2,22028⟩,⟨66498,1,219395⟩]
theorem p299 : CoverBook.AtBlocks record.model prior299 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t188.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t188 (by exact fun _ h => h))
def prior300 : List Block := [⟨24597,1,196671⟩,⟨34824,2,22028⟩,⟨66978,1,211891⟩]
theorem p300 : CoverBook.AtBlocks record.model prior300 :=
  FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (dest:=HeavyS2P1L28.HZEGT160To191.t191.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t191 (by exact fun _ h => h))
def prior301 : List Block := [⟨24597,1,196671⟩,⟨34824,2,22028⟩,⟨70978,1,221123⟩]
theorem p301 : CoverBook.AtBlocks record.model prior301 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t189.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t189 (by exact fun _ h => h))
def prior302 : List Block := [⟨26647,1,210492⟩,⟨33032,2,118988⟩,⟨66720,1,166768⟩]
theorem p302 : CoverBook.AtBlocks record.model prior302 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t193.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t193 (by exact fun _ h => h))
def prior303 : List Block := [⟨26653,1,198195⟩,⟨32768,2,20480⟩,⟨66720,1,166768⟩]
theorem p303 : CoverBook.AtBlocks record.model prior303 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior304 : List Block := [⟨26709,1,222783⟩,⟨33032,2,118988⟩,⟨66720,1,166768⟩]
theorem p304 : CoverBook.AtBlocks record.model prior304 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t198.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t198 (by exact fun _ h => h))
def prior305 : List Block := [⟨258,2,110787⟩,⟨26709,1,222783⟩]
private def next305 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨33928,1,23372⟩,⟨33952,1,23408⟩,⟨66696,1,166732⟩,⟨66720,1,166768⟩,⟨98952,1,186828⟩,⟨98976,1,186864⟩]
theorem p305 : CoverBook.AtBlocks record.model prior305 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next305) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior305) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior305) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33928,1,23372⟩::prior305) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨33952,1,23408⟩::prior305) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66696,1,166732⟩::prior305) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨66720,1,166768⟩::prior305) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨98952,1,186828⟩::prior305) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨98976,1,186864⟩::prior305) (dest:=prior42) (by decide +kernel) p42),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior306 : List Block := [⟨258,2,110787⟩,⟨57365,1,217151⟩]
private def next306 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨7208,1,2364⟩,⟨70720,1,192256⟩,⟨72776,1,190732⟩,⟨72800,1,190768⟩]
theorem p306 : CoverBook.AtBlocks record.model prior306 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next306) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior306) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior306) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior306) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70720,1,192256⟩::prior306) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨72776,1,190732⟩::prior306) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨72800,1,190768⟩::prior306) (dest:=prior44) (by decide +kernel) p44),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior307 : List Block := [⟨258,2,110787⟩,⟨59421,1,218675⟩]
private def next307 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨66720,1,166768⟩,⟨70176,1,167344⟩]
theorem p307 : CoverBook.AtBlocks record.model prior307 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next307) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior307) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior307) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66720,1,166768⟩::prior307) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70176,1,167344⟩::prior307) (dest:=prior45) (by decide +kernel) p45),(by simp)⟩)⟩)⟩)⟩)
def prior308 : List Block := [⟨258,2,110787⟩,⟨116757,1,185919⟩]
private def next308 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1216,1,27456⟩,⟨8904,1,223692⟩,⟨8928,1,223728⟩,⟨9384,1,199548⟩]
theorem p308 : CoverBook.AtBlocks record.model prior308 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next308) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior308) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior308) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1216,1,27456⟩::prior308) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8904,1,223692⟩::prior308) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨8928,1,223728⟩::prior308) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9384,1,199548⟩::prior308) (dest:=prior39) (by decide +kernel) p39),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior309 : List Block := [⟨264,2,98508⟩,⟨51221,1,22079⟩]
private def next309 : List Block := [⟨9378,1,211827⟩,⟨12834,1,212403⟩,⟨66690,1,179011⟩,⟨70146,1,179587⟩,⟨74434,1,121283⟩,⟨78914,1,122627⟩]
theorem p309 : CoverBook.AtBlocks record.model prior309 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next309) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9378,1,211827⟩::prior309) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨12834,1,212403⟩::prior309) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66690,1,179011⟩::prior309) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70146,1,179587⟩::prior309) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨74434,1,121283⟩::prior309) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨78914,1,122627⟩::prior309) (dest:=prior50) (by decide +kernel) p50),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior310 : List Block := [⟨320,2,123072⟩,⟨26647,1,210492⟩]
private def next310 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨33928,1,23372⟩,⟨33952,1,23408⟩,⟨66696,1,166732⟩,⟨66720,1,166768⟩,⟨98952,1,186828⟩,⟨98976,1,186864⟩]
theorem p310 : CoverBook.AtBlocks record.model prior310 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next310) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior310) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior310) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33928,1,23372⟩::prior310) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨33952,1,23408⟩::prior310) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66696,1,166732⟩::prior310) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨66720,1,166768⟩::prior310) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨98952,1,186828⟩::prior310) (dest:=prior61) (by decide +kernel) p61),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨98976,1,186864⟩::prior310) (dest:=prior61) (by decide +kernel) p61),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior311 : List Block := [⟨320,2,123072⟩,⟨57365,1,217151⟩]
private def next311 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨2728,1,4092⟩,⟨66178,1,178627⟩,⟨68234,1,180175⟩,⟨68258,1,180211⟩]
theorem p311 : CoverBook.AtBlocks record.model prior311 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next311) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior311) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior311) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2728,1,4092⟩::prior311) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66178,1,178627⟩::prior311) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨68234,1,180175⟩::prior311) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨68258,1,180211⟩::prior311) (dest:=prior63) (by decide +kernel) p63),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior312 : List Block := [⟨320,2,123072⟩,⟨59421,1,218675⟩]
private def next312 : List Block := [⟨1154,1,15171⟩,⟨4610,1,15747⟩,⟨66178,1,178627⟩,⟨70658,1,179971⟩]
theorem p312 : CoverBook.AtBlocks record.model prior312 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next312) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior312) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨4610,1,15747⟩::prior312) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66178,1,178627⟩::prior312) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70658,1,179971⟩::prior312) (dest:=prior65) (by decide +kernel) p65),(by simp)⟩)⟩)⟩)⟩)
def prior313 : List Block := [⟨320,2,123072⟩,⟨116757,1,185919⟩]
private def next313 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1154,1,15171⟩,⟨8842,1,211407⟩,⟨8866,1,211443⟩,⟨9384,1,199548⟩]
theorem p313 : CoverBook.AtBlocks record.model prior313 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next313) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior313) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior313) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior313) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8842,1,211407⟩::prior313) (dest:=prior57) (by decide +kernel) p57),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨8866,1,211443⟩::prior313) (dest:=prior57) (by decide +kernel) p57),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9384,1,199548⟩::prior313) (dest:=prior58) (by decide +kernel) p58),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior314 : List Block := [⟨642,1,14787⟩,⟨18453,1,1599⟩]
theorem p314 : CoverBook.AtBlocks record.model prior314 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t21.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t21 (by exact fun _ h => h))
def prior315 : List Block := [⟨642,1,14787⟩,⟨125013,1,112191⟩]
theorem p315 : CoverBook.AtBlocks record.model prior315 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t25.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t25 (by exact fun _ h => h))
def prior316 : List Block := [⟨648,1,2508⟩,⟨18453,1,1599⟩]
theorem p316 : CoverBook.AtBlocks record.model prior316 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT0To31.t27.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT0To31.t27 (by exact fun _ h => h))
def prior317 : List Block := [⟨648,1,2508⟩,⟨124951,1,124476⟩]
theorem p317 : CoverBook.AtBlocks record.model prior317 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT32To63.t42.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT32To63.t42 (by exact fun _ h => h))
def prior318 : List Block := [⟨648,1,2508⟩,⟨125013,1,112191⟩]
theorem p318 : CoverBook.AtBlocks record.model prior318 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT32To63.t43.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT32To63.t43 (by exact fun _ h => h))
def prior319 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩]
private def next319 : List Block := [⟨264,2,98508⟩,⟨288,2,98544⟩,⟨8200,2,196620⟩,⟨8224,2,196656⟩,⟨41226,2,188623⟩,⟨41250,2,188659⟩,⟨65536,2,163840⟩,⟨98562,2,221379⟩,⟨106498,2,122883⟩,⟨106762,2,24783⟩,⟨106786,2,24819⟩]
theorem p319 : CoverBook.AtBlocks record.model prior319 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next319) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨264,2,98508⟩::prior319) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨288,2,98544⟩::prior319) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior319) (dest:=prior110) (by decide +kernel) p110),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨8224,2,196656⟩::prior319) (dest:=prior110) (by decide +kernel) p110),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41226,2,188623⟩::prior319) (dest:=prior111) (by decide +kernel) p111),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨41250,2,188659⟩::prior319) (dest:=prior111) (by decide +kernel) p111),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨65536,2,163840⟩::prior319) (dest:=prior112) (by decide +kernel) p112),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨98562,2,221379⟩::prior319) (dest:=prior113) (by decide +kernel) p113),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨106498,2,122883⟩::prior319) (dest:=prior114) (by decide +kernel) p114),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨106762,2,24783⟩::prior319) (dest:=prior115) (by decide +kernel) p115),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨106786,2,24819⟩::prior319) (dest:=prior115) (by decide +kernel) p115),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis.p319
