import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN128G80ca0aac5d9bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN192Gc86862422163Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN224G902b517c5e7eCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN256G3a02576d3920CutEmpty
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN64G7f618829351dCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN96G69b435085b58Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT128To159
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT96To127
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L28G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior352 : List Block := [⟨7240,1,26892⟩,⟨57623,1,188668⟩]
theorem p352 : CoverBook.AtBlocks record.model prior352 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t119.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t119 (by exact fun _ h => h))
def prior353 : List Block := [⟨7240,1,26892⟩,⟨123159,1,24828⟩]
theorem p353 : CoverBook.AtBlocks record.model prior353 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t120.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t120 (by exact fun _ h => h))
def prior354 : List Block := [⟨8194,2,208899⟩,⟨18773,1,124671⟩]
private def next354 : List Block := [⟨98304,2,184320⟩,⟨98952,1,186828⟩,⟨98976,1,186864⟩,⟨99464,1,187212⟩,⟨99488,1,187248⟩,⟨102920,1,187788⟩,⟨102944,1,187824⟩,⟨103432,1,188172⟩,⟨103456,1,188208⟩]
theorem p354 : CoverBook.AtBlocks record.model prior354 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next354) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨98304,2,184320⟩::prior354) (dest:=prior234) (by decide +kernel) p234),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨98952,1,186828⟩::prior354) (dest:=prior235) (by decide +kernel) p235),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨98976,1,186864⟩::prior354) (dest:=prior235) (by decide +kernel) p235),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨99464,1,187212⟩::prior354) (dest:=prior236) (by decide +kernel) p236),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨99488,1,187248⟩::prior354) (dest:=prior236) (by decide +kernel) p236),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨102920,1,187788⟩::prior354) (dest:=prior236) (by decide +kernel) p236),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L28G1x2.act1 SelfS2P1L28G1x2.act2) (prior:=⟨102944,1,187824⟩::prior354) (dest:=prior236) (by decide +kernel) p236),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨103432,1,188172⟩::prior354) (dest:=prior237) (by decide +kernel) p237),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨103456,1,188208⟩::prior354) (dest:=prior237) (by decide +kernel) p237),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior355 : List Block := [⟨8194,2,208899⟩,⟨49429,1,119039⟩]
private def next355 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨7208,1,2364⟩,⟨70720,1,192256⟩,⟨72776,1,190732⟩,⟨72800,1,190768⟩]
theorem p355 : CoverBook.AtBlocks record.model prior355 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next355) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior355) (dest:=prior207) (by decide +kernel) p207),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior355) (dest:=prior207) (by decide +kernel) p207),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior355) (dest:=prior228) (by decide +kernel) p228),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70720,1,192256⟩::prior355) (dest:=prior238) (by decide +kernel) p238),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨72776,1,190732⟩::prior355) (dest:=prior239) (by decide +kernel) p239),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨72800,1,190768⟩::prior355) (dest:=prior239) (by decide +kernel) p239),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior356 : List Block := [⟨8194,2,208899⟩,⟨51485,1,120563⟩]
private def next356 : List Block := [⟨66240,1,190912⟩,⟨66752,1,191296⟩,⟨70208,1,191872⟩,⟨70720,1,192256⟩]
theorem p356 : CoverBook.AtBlocks record.model prior356 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next356) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66240,1,190912⟩::prior356) (dest:=prior240) (by decide +kernel) p240),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66752,1,191296⟩::prior356) (dest:=prior241) (by decide +kernel) p241),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70208,1,191872⟩::prior356) (dest:=prior241) (by decide +kernel) p241),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70720,1,192256⟩::prior356) (dest:=prior242) (by decide +kernel) p242),(by simp)⟩)⟩)⟩)⟩)
def prior357 : List Block := [⟨8194,2,208899⟩,⟨116757,1,185919⟩]
private def next357 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨968,1,125196⟩,⟨992,1,125232⟩]
theorem p357 : CoverBook.AtBlocks record.model prior357 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next357) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior357) (dest:=prior75) (by decide +kernel) p75),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior357) (dest:=prior75) (by decide +kernel) p75),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨968,1,125196⟩::prior357) (dest:=prior119) (by decide +kernel) p119),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨992,1,125232⟩::prior357) (dest:=prior119) (by decide +kernel) p119),(by simp)⟩)⟩)⟩)⟩)
def prior358 : List Block := [⟨8194,2,208899⟩,⟨117077,1,210687⟩]
private def next358 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p358 : CoverBook.AtBlocks record.model prior358 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next358) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior358) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior358) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior358) (dest:=prior130) (by decide +kernel) p130),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨1184,1,2928⟩::prior358) (dest:=prior130) (by decide +kernel) p130),(by simp)⟩)⟩)⟩)⟩)
def prior359 : List Block := [⟨8200,2,196620⟩,⟨51221,1,22079⟩]
private def next359 : List Block := [⟨1154,1,15171⟩,⟨4610,1,15747⟩,⟨66498,1,219395⟩,⟨66978,1,211891⟩,⟨70434,1,212339⟩,⟨70978,1,221123⟩]
theorem p359 : CoverBook.AtBlocks record.model prior359 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next359) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior359) (dest:=prior122) (by decide +kernel) p122),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨4610,1,15747⟩::prior359) (dest:=prior122) (by decide +kernel) p122),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66498,1,219395⟩::prior359) (dest:=prior243) (by decide +kernel) p243),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66978,1,211891⟩::prior359) (dest:=prior244) (by decide +kernel) p244),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70434,1,212339⟩::prior359) (dest:=prior244) (by decide +kernel) p244),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70978,1,221123⟩::prior359) (dest:=prior245) (by decide +kernel) p245),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior360 : List Block := [⟨8200,2,196620⟩,⟨117015,1,222972⟩]
private def next360 : List Block := [⟨672,1,2544⟩,⟨1184,1,2928⟩,⟨4640,1,3504⟩,⟨5152,1,3888⟩]
theorem p360 : CoverBook.AtBlocks record.model prior360 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next360) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior360) (dest:=prior77) (by decide +kernel) p77),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨1184,1,2928⟩::prior360) (dest:=prior131) (by decide +kernel) p131),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L28G1x2.act1 SelfS2P1L28G1x2.act2) (prior:=⟨4640,1,3504⟩::prior360) (dest:=prior131) (by decide +kernel) p131),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior360) (dest:=prior208) (by decide +kernel) p208),(by simp)⟩)⟩)⟩)⟩)
def prior361 : List Block := [⟨8200,2,196620⟩,⟨117077,1,210687⟩]
private def next361 : List Block := [⟨642,1,14787⟩,⟨1154,1,15171⟩,⟨4610,1,15747⟩,⟨5122,1,16131⟩]
theorem p361 : CoverBook.AtBlocks record.model prior361 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next361) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior361) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior361) (dest:=prior123) (by decide +kernel) p123),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨4610,1,15747⟩::prior361) (dest:=prior123) (by decide +kernel) p123),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,16131⟩::prior361) (dest:=prior202) (by decide +kernel) p202),(by simp)⟩)⟩)⟩)⟩)
def prior362 : List Block := [⟨8256,2,221184⟩,⟨18711,1,112380⟩]
private def next362 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩,⟨98952,1,186828⟩,⟨98976,1,186864⟩,⟨99464,1,187212⟩,⟨99488,1,187248⟩]
theorem p362 : CoverBook.AtBlocks record.model prior362 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next362) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior362) (dest:=prior78) (by decide +kernel) p78),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior362) (dest:=prior78) (by decide +kernel) p78),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior362) (dest:=prior132) (by decide +kernel) p132),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨1184,1,2928⟩::prior362) (dest:=prior132) (by decide +kernel) p132),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨98952,1,186828⟩::prior362) (dest:=prior246) (by decide +kernel) p246),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨98976,1,186864⟩::prior362) (dest:=prior246) (by decide +kernel) p246),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨99464,1,187212⟩::prior362) (dest:=prior247) (by decide +kernel) p247),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨99488,1,187248⟩::prior362) (dest:=prior247) (by decide +kernel) p247),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior363 : List Block := [⟨8256,2,221184⟩,⟨49429,1,119039⟩]
private def next363 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨7208,1,2364⟩,⟨70658,1,179971⟩,⟨72714,1,178447⟩,⟨72738,1,178483⟩]
theorem p363 : CoverBook.AtBlocks record.model prior363 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next363) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior363) (dest:=prior209) (by decide +kernel) p209),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior363) (dest:=prior209) (by decide +kernel) p209),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior363) (dest:=prior229) (by decide +kernel) p229),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70658,1,179971⟩::prior363) (dest:=prior248) (by decide +kernel) p248),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨72714,1,178447⟩::prior363) (dest:=prior249) (by decide +kernel) p249),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨72738,1,178483⟩::prior363) (dest:=prior249) (by decide +kernel) p249),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior364 : List Block := [⟨8256,2,221184⟩,⟨51485,1,120563⟩]
private def next364 : List Block := [⟨66178,1,178627⟩,⟨66690,1,179011⟩,⟨70146,1,179587⟩,⟨70658,1,179971⟩]
theorem p364 : CoverBook.AtBlocks record.model prior364 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next364) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66178,1,178627⟩::prior364) (dest:=prior250) (by decide +kernel) p250),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66690,1,179011⟩::prior364) (dest:=prior251) (by decide +kernel) p251),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70146,1,179587⟩::prior364) (dest:=prior251) (by decide +kernel) p251),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70658,1,179971⟩::prior364) (dest:=prior252) (by decide +kernel) p252),(by simp)⟩)⟩)⟩)⟩)
def prior365 : List Block := [⟨8256,2,221184⟩,⟨116757,1,185919⟩]
private def next365 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨906,1,112911⟩,⟨930,1,112947⟩]
theorem p365 : CoverBook.AtBlocks record.model prior365 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next365) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior365) (dest:=prior79) (by decide +kernel) p79),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior365) (dest:=prior79) (by decide +kernel) p79),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨906,1,112911⟩::prior365) (dest:=prior117) (by decide +kernel) p117),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨930,1,112947⟩::prior365) (dest:=prior117) (by decide +kernel) p117),(by simp)⟩)⟩)⟩)⟩)
def prior366 : List Block := [⟨8256,2,221184⟩,⟨117015,1,222972⟩]
private def next366 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p366 : CoverBook.AtBlocks record.model prior366 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next366) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior366) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior366) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior366) (dest:=prior133) (by decide +kernel) p133),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨1184,1,2928⟩::prior366) (dest:=prior133) (by decide +kernel) p133),(by simp)⟩)⟩)⟩)⟩)
def prior367 : List Block := [⟨8514,2,184515⟩,⟨51221,1,22079⟩]
private def next367 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨66184,1,166348⟩,⟨66208,1,166384⟩]
theorem p367 : CoverBook.AtBlocks record.model prior367 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next367) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior367) (dest:=prior81) (by decide +kernel) p81),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior367) (dest:=prior81) (by decide +kernel) p81),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66184,1,166348⟩::prior367) (dest:=prior254) (by decide +kernel) p254),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨66208,1,166384⟩::prior367) (dest:=prior254) (by decide +kernel) p254),(by simp)⟩)⟩)⟩)⟩)
def prior368 : List Block := [⟨8514,2,184515⟩,⟨83989,1,165439⟩]
private def next368 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨33416,1,22988⟩,⟨33440,1,23024⟩]
theorem p368 : CoverBook.AtBlocks record.model prior368 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next368) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior368) (dest:=prior82) (by decide +kernel) p82),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior368) (dest:=prior82) (by decide +kernel) p82),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,22988⟩::prior368) (dest:=prior253) (by decide +kernel) p253),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨33440,1,23024⟩::prior368) (dest:=prior253) (by decide +kernel) p253),(by simp)⟩)⟩)⟩)⟩)
def prior369 : List Block := [⟨8514,2,184515⟩,⟨116757,1,185919⟩]
private def next369 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p369 : CoverBook.AtBlocks record.model prior369 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next369) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior369) (dest:=prior83) (by decide +kernel) p83),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior369) (dest:=prior83) (by decide +kernel) p83),(by simp)⟩)⟩)
def prior370 : List Block := [⟨8842,1,211407⟩,⟨18453,1,1599⟩]
theorem p370 : CoverBook.AtBlocks record.model prior370 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT128To159.t134.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t134 (by exact fun _ h => h))
def prior371 : List Block := [⟨8872,1,199164⟩,⟨18453,1,1599⟩]
theorem p371 : CoverBook.AtBlocks record.model prior371 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT128To159.t135.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t135 (by exact fun _ h => h))
def prior372 : List Block := [⟨8904,1,223692⟩,⟨18453,1,1599⟩]
theorem p372 : CoverBook.AtBlocks record.model prior372 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT128To159.t136.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t136 (by exact fun _ h => h))
def prior373 : List Block := [⟨9162,1,186639⟩,⟨18453,1,1599⟩]
theorem p373 : CoverBook.AtBlocks record.model prior373 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT128To159.t138.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t138 (by exact fun _ h => h))
def prior374 : List Block := [⟨10250,2,210447⟩,⟨49429,1,119039⟩]
private def next374 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨66720,1,166768⟩,⟨70176,1,167344⟩]
theorem p374 : CoverBook.AtBlocks record.model prior374 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next374) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior374) (dest:=prior84) (by decide +kernel) p84),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior374) (dest:=prior210) (by decide +kernel) p210),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66720,1,166768⟩::prior374) (dest:=prior267) (by decide +kernel) p267),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70176,1,167344⟩::prior374) (dest:=prior267) (by decide +kernel) p267),(by simp)⟩)⟩)⟩)⟩)
def prior375 : List Block := [⟨10312,2,222732⟩,⟨49429,1,119039⟩]
private def next375 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨66720,1,166768⟩,⟨70176,1,167344⟩]
theorem p375 : CoverBook.AtBlocks record.model prior375 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next375) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior375) (dest:=prior85) (by decide +kernel) p85),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior375) (dest:=prior211) (by decide +kernel) p211),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66720,1,166768⟩::prior375) (dest:=prior268) (by decide +kernel) p268),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70176,1,167344⟩::prior375) (dest:=prior268) (by decide +kernel) p268),(by simp)⟩)⟩)⟩)⟩)
def prior376 : List Block := [⟨16661,1,98559⟩,⟨32768,2,20480⟩]
private def next376 : List Block := [⟨9794,1,217731⟩,⟨11466,1,220495⟩,⟨11490,1,220531⟩,⟨12482,1,218179⟩,⟨14922,1,220047⟩,⟨14946,1,220083⟩,⟨68802,1,187715⟩,⟨72258,1,187267⟩,⟨74434,1,121283⟩,⟨75842,2,120323⟩,⟨76490,1,122831⟩,⟨76514,1,122867⟩,⟨78914,1,122627⟩,⟨80970,1,121103⟩,⟨80994,1,121139⟩]
theorem p376 : CoverBook.AtBlocks record.model prior376 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next376) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9794,1,217731⟩::prior376) (dest:=prior265) (by decide +kernel) p265),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨11466,1,220495⟩::prior376) (dest:=prior269) (by decide +kernel) p269),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨11490,1,220531⟩::prior376) (dest:=prior269) (by decide +kernel) p269),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨12482,1,218179⟩::prior376) (dest:=prior265) (by decide +kernel) p265),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨14922,1,220047⟩::prior376) (dest:=prior269) (by decide +kernel) p269),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L28G1x2.act1 SelfS2P1L28G1x2.act2) (prior:=⟨14946,1,220083⟩::prior376) (dest:=prior269) (by decide +kernel) p269),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨68802,1,187715⟩::prior376) (dest:=prior273) (by decide +kernel) p273),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨72258,1,187267⟩::prior376) (dest:=prior273) (by decide +kernel) p273),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨74434,1,121283⟩::prior376) (dest:=prior274) (by decide +kernel) p274),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨75842,2,120323⟩::prior376) (dest:=prior275) (by decide +kernel) p275),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨76490,1,122831⟩::prior376) (dest:=prior276) (by decide +kernel) p276),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨76514,1,122867⟩::prior376) (dest:=prior276) (by decide +kernel) p276),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨78914,1,122627⟩::prior376) (dest:=prior277) (by decide +kernel) p277),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨80970,1,121103⟩::prior376) (dest:=prior278) (by decide +kernel) p278),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨80994,1,121139⟩::prior376) (dest:=prior278) (by decide +kernel) p278),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior377 : List Block := [⟨16661,1,98559⟩,⟨34824,2,22028⟩]
private def next377 : List Block := [⟨9378,1,211827⟩,⟨12834,1,212403⟩,⟨66690,1,179011⟩,⟨70146,1,179587⟩,⟨74434,1,121283⟩,⟨78914,1,122627⟩]
theorem p377 : CoverBook.AtBlocks record.model prior377 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next377) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨9378,1,211827⟩::prior377) (dest:=prior258) (by decide +kernel) p258),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L28G1x2.act1 SelfS2P1L28G1x2.act2) (prior:=⟨12834,1,212403⟩::prior377) (dest:=prior258) (by decide +kernel) p258),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66690,1,179011⟩::prior377) (dest:=prior280) (by decide +kernel) p280),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70146,1,179587⟩::prior377) (dest:=prior280) (by decide +kernel) p280),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨74434,1,121283⟩::prior377) (dest:=prior281) (by decide +kernel) p281),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨78914,1,122627⟩::prior377) (dest:=prior282) (by decide +kernel) p282),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior378 : List Block := [⟨16661,1,98559⟩,⟨75842,2,120323⟩]
private def next378 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨33416,1,22988⟩,⟨33440,1,23024⟩]
theorem p378 : CoverBook.AtBlocks record.model prior378 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next378) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior378) (dest:=prior86) (by decide +kernel) p86),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior378) (dest:=prior86) (by decide +kernel) p86),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,22988⟩::prior378) (dest:=prior279) (by decide +kernel) p279),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨33440,1,23024⟩::prior378) (dest:=prior279) (by decide +kernel) p279),(by simp)⟩)⟩)⟩)⟩)
def prior379 : List Block := [⟨16661,1,98559⟩,⟨106498,2,122883⟩]
private def next379 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨5184,1,28416⟩,⟨7208,1,2364⟩,⟨7240,1,26892⟩,⟨7264,1,26928⟩]
theorem p379 : CoverBook.AtBlocks record.model prior379 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next379) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior379) (dest:=prior212) (by decide +kernel) p212),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior379) (dest:=prior212) (by decide +kernel) p212),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior379) (dest:=prior223) (by decide +kernel) p223),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior379) (dest:=prior230) (by decide +kernel) p230),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7240,1,26892⟩::prior379) (dest:=prior232) (by decide +kernel) p232),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨7264,1,26928⟩::prior379) (dest:=prior232) (by decide +kernel) p232),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior380 : List Block := [⟨16661,1,98559⟩,⟨106560,2,110592⟩]
theorem p380 : CoverBook.AtBlocks record.model prior380 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT128To159.t154.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t154 (by exact fun _ h => h))
def prior381 : List Block := [⟨16661,1,98559⟩,⟨108554,2,124431⟩]
theorem p381 : CoverBook.AtBlocks record.model prior381 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT128To159.t156.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t156 (by exact fun _ h => h))
def prior382 : List Block := [⟨16661,1,98559⟩,⟨108610,2,99843⟩]
private def next382 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p382 : CoverBook.AtBlocks record.model prior382 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next382) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior382) (dest:=prior87) (by decide +kernel) p87),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior382) (dest:=prior87) (by decide +kernel) p87),(by simp)⟩)⟩)
def prior383 : List Block := [⟨16661,1,98559⟩,⟨108616,2,112140⟩]
private def next383 : List Block := [⟨642,1,14787⟩,⟨5122,1,16131⟩]
theorem p383 : CoverBook.AtBlocks record.model prior383 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next383) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior383) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,16131⟩::prior383) (dest:=prior203) (by decide +kernel) p203),(by simp)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis.p383
