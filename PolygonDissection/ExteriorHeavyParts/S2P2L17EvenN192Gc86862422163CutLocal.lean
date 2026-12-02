import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L17Data
import PolygonDissection.ExteriorHeavyParts.S2P2L17EGT190To205
import PolygonDissection.ExteriorHeavyParts.S2P2L17EvenN128G80ca0aac5d9bCutLocal
import PolygonDissection.ExteriorHeavyParts.S2P2L17EvenN160G2cf7cb1b74faCutLocal
import PolygonDissection.ExteriorHeavyParts.S2P2L17EvenN32G54ccfa872435CutLocal
import PolygonDissection.ExteriorHeavyParts.S2P2L17EvenN64G7f618829351dCutLocal
import PolygonDissection.ExteriorHeavyParts.S2P2L17EvenN96G69b435085b58CutLocal
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L17G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior192 : List Block := [⟨10583,1,186108⟩,⟨49152,2,184320⟩]
private def next192 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p192 : CoverBook.AtBlocks record.model prior192 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next192) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior192) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨672,1,2544⟩::prior192) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior192) (dest:=prior86) (by decide +kernel) p86),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨1184,1,2928⟩::prior192) (dest:=prior86) (by decide +kernel) p86),(by simp)⟩)⟩)⟩)⟩)
def prior193 : List Block := [⟨16384,2,20480⟩,⟨43351,1,22268⟩]
theorem p193 : CoverBook.AtBlocks record.model prior193 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT190To205.t193 (fun _ h => h)
def prior194 : List Block := [⟨18453,1,120383⟩,⟨33026,2,176323⟩]
private def next194 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1216,1,27456⟩,⟨8904,1,223692⟩,⟨8928,1,223728⟩,⟨9384,1,199548⟩]
theorem p194 : CoverBook.AtBlocks record.model prior194 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next194) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior194) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨672,1,2544⟩::prior194) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1216,1,27456⟩::prior194) (dest:=prior89) (by decide +kernel) p89),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8904,1,223692⟩::prior194) (dest:=prior138) (by decide +kernel) p138),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨8928,1,223728⟩::prior194) (dest:=prior138) (by decide +kernel) p138),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9384,1,199548⟩::prior194) (dest:=prior139) (by decide +kernel) p139),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior195 : List Block := [⟨18453,1,120383⟩,⟨33088,2,188608⟩]
private def next195 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1154,1,15171⟩,⟨8842,1,211407⟩,⟨8866,1,211443⟩,⟨9384,1,199548⟩]
theorem p195 : CoverBook.AtBlocks record.model prior195 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next195) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior195) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨672,1,2544⟩::prior195) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior195) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8842,1,211407⟩::prior195) (dest:=prior137) (by decide +kernel) p137),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨8866,1,211443⟩::prior195) (dest:=prior137) (by decide +kernel) p137),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9384,1,199548⟩::prior195) (dest:=prior140) (by decide +kernel) p140),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior196 : List Block := [⟨18453,1,120383⟩,⟨41282,2,118979⟩]
private def next196 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p196 : CoverBook.AtBlocks record.model prior196 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next196) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior196) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨672,1,2544⟩::prior196) (dest:=prior66) (by decide +kernel) p66),(by simp)⟩)⟩)
def prior197 : List Block := [⟨26647,1,190012⟩,⟨33416,1,166348⟩]
theorem p197 : CoverBook.AtBlocks record.model prior197 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT190To205.t197 (fun _ h => h)
def prior198 : List Block := [⟨26647,1,190012⟩,⟨33472,1,190912⟩]
theorem p198 : CoverBook.AtBlocks record.model prior198 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT190To205.t198 (fun _ h => h)
def prior199 : List Block := [⟨26647,1,190012⟩,⟨33704,1,166204⟩]
theorem p199 : CoverBook.AtBlocks record.model prior199 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT190To205.t199 (fun _ h => h)
def prior200 : List Block := [⟨26647,1,190012⟩,⟨33736,1,190732⟩]
theorem p200 : CoverBook.AtBlocks record.model prior200 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT190To205.t200 (fun _ h => h)
def prior201 : List Block := [⟨26709,1,177727⟩,⟨33410,1,178627⟩]
theorem p201 : CoverBook.AtBlocks record.model prior201 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT190To205.t201 (fun _ h => h)
def prior202 : List Block := [⟨26709,1,177727⟩,⟨33416,1,166348⟩]
theorem p202 : CoverBook.AtBlocks record.model prior202 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT190To205.t202 (fun _ h => h)
def prior203 : List Block := [⟨26709,1,177727⟩,⟨33674,1,178447⟩]
theorem p203 : CoverBook.AtBlocks record.model prior203 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT190To205.t203 (fun _ h => h)
def prior204 : List Block := [⟨26709,1,177727⟩,⟨33704,1,166204⟩]
theorem p204 : CoverBook.AtBlocks record.model prior204 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT190To205.t204 (fun _ h => h)
def prior205 : List Block := [⟨26911,1,190192⟩,⟨32768,2,163840⟩]
theorem p205 : CoverBook.AtBlocks record.model prior205 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT190To205.t205 (fun _ h => h)
def prior206 : List Block := [⟨26967,1,165628⟩,⟨32768,2,163840⟩]
private def next206 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p206 : CoverBook.AtBlocks record.model prior206 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next206) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior206) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨672,1,2544⟩::prior206) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior206) (dest:=prior87) (by decide +kernel) p87),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨1184,1,2928⟩::prior206) (dest:=prior87) (by decide +kernel) p87),(by simp)⟩)⟩)⟩)⟩)
def prior207 : List Block := [⟨26973,1,177907⟩,⟨32768,2,163840⟩]
private def next207 : List Block := [⟨642,1,14787⟩,⟨1154,1,15171⟩,⟨4610,1,15747⟩,⟨5122,1,16131⟩]
theorem p207 : CoverBook.AtBlocks record.model prior207 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next207) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior207) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior207) (dest:=prior77) (by decide +kernel) p77),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act1 (prior:=⟨4610,1,15747⟩::prior207) (dest:=prior77) (by decide +kernel) p77),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,16131⟩::prior207) (dest:=prior121) (by decide +kernel) p121),(by simp)⟩)⟩)⟩)⟩)
def prior208 : List Block := [⟨2069,1,99903⟩]
private def next208 : List Block := [⟨258,2,12483⟩,⟨264,2,204⟩,⟨288,2,240⟩,⟨320,2,24768⟩,⟨16384,2,20480⟩,⟨16648,2,20684⟩,⟨16672,2,20720⟩,⟨41282,2,118979⟩,⟨57346,2,122883⟩,⟨57408,2,110592⟩,⟨57610,2,123087⟩,⟨57634,2,123123⟩,⟨57666,2,98499⟩,⟨57672,2,110796⟩,⟨57696,2,110832⟩]
theorem p208 : CoverBook.AtBlocks record.model prior208 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next208) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,12483⟩::prior208) (dest:=prior141) (by decide +kernel) p141),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨264,2,204⟩::prior208) (dest:=prior142) (by decide +kernel) p142),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨288,2,240⟩::prior208) (dest:=prior142) (by decide +kernel) p142),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨320,2,24768⟩::prior208) (dest:=prior144) (by decide +kernel) p144),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16384,2,20480⟩::prior208) (dest:=prior161) (by decide +kernel) p161),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16648,2,20684⟩::prior208) (dest:=prior162) (by decide +kernel) p162),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨16672,2,20720⟩::prior208) (dest:=prior162) (by decide +kernel) p162),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41282,2,118979⟩::prior208) (dest:=prior163) (by decide +kernel) p163),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57346,2,122883⟩::prior208) (dest:=prior164) (by decide +kernel) p164),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57408,2,110592⟩::prior208) (dest:=prior165) (by decide +kernel) p165),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57610,2,123087⟩::prior208) (dest:=prior166) (by decide +kernel) p166),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨57634,2,123123⟩::prior208) (dest:=prior166) (by decide +kernel) p166),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57666,2,98499⟩::prior208) (dest:=prior167) (by decide +kernel) p167),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57672,2,110796⟩::prior208) (dest:=prior168) (by decide +kernel) p168),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨57696,2,110832⟩::prior208) (dest:=prior168) (by decide +kernel) p168),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior209 : List Block := [⟨2327,1,112380⟩]
private def next209 : List Block := [⟨8256,2,221184⟩,⟨24584,2,217100⟩,⟨24608,2,217136⟩,⟨49152,2,184320⟩,⟨57408,2,110592⟩]
theorem p209 : CoverBook.AtBlocks record.model prior209 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next209) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior209) (dest:=prior169) (by decide +kernel) p169),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨24584,2,217100⟩::prior209) (dest:=prior170) (by decide +kernel) p170),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨24608,2,217136⟩::prior209) (dest:=prior170) (by decide +kernel) p170),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨49152,2,184320⟩::prior209) (dest:=prior171) (by decide +kernel) p171),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57408,2,110592⟩::prior209) (dest:=prior172) (by decide +kernel) p172),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior210 : List Block := [⟨2333,1,100083⟩]
private def next210 : List Block := [⟨16384,2,20480⟩,⟨57346,2,122883⟩,⟨57408,2,110592⟩]
theorem p210 : CoverBook.AtBlocks record.model prior210 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next210) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16384,2,20480⟩::prior210) (dest:=prior173) (by decide +kernel) p173),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57346,2,122883⟩::prior210) (dest:=prior174) (by decide +kernel) p174),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57408,2,110592⟩::prior210) (dest:=prior175) (by decide +kernel) p175),(by simp)⟩)⟩)⟩)
def prior211 : List Block := [⟨2389,1,124671⟩]
private def next211 : List Block := [⟨8194,2,208899⟩,⟨24584,2,217100⟩,⟨24608,2,217136⟩,⟨49152,2,184320⟩,⟨57346,2,122883⟩]
theorem p211 : CoverBook.AtBlocks record.model prior211 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next211) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,208899⟩::prior211) (dest:=prior176) (by decide +kernel) p176),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨24584,2,217100⟩::prior211) (dest:=prior177) (by decide +kernel) p177),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨24608,2,217136⟩::prior211) (dest:=prior177) (by decide +kernel) p177),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨49152,2,184320⟩::prior211) (dest:=prior178) (by decide +kernel) p178),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57346,2,122883⟩::prior211) (dest:=prior179) (by decide +kernel) p179),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior212 : List Block := [⟨10583,1,186108⟩]
private def next212 : List Block := [⟨16384,2,20480⟩,⟨32768,2,163840⟩,⟨49152,2,184320⟩]
theorem p212 : CoverBook.AtBlocks record.model prior212 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next212) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16384,2,20480⟩::prior212) (dest:=prior190) (by decide +kernel) p190),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,163840⟩::prior212) (dest:=prior191) (by decide +kernel) p191),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨49152,2,184320⟩::prior212) (dest:=prior192) (by decide +kernel) p192),(by simp)⟩)⟩)⟩)
def prior213 : List Block := [⟨18453,1,120383⟩]
private def next213 : List Block := [⟨264,2,204⟩,⟨288,2,240⟩,⟨8194,2,208899⟩,⟨8256,2,221184⟩,⟨8458,2,209103⟩,⟨8482,2,209139⟩,⟨8520,2,221388⟩,⟨8544,2,221424⟩,⟨33026,2,176323⟩,⟨33088,2,188608⟩,⟨41282,2,118979⟩]
theorem p213 : CoverBook.AtBlocks record.model prior213 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next213) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨264,2,204⟩::prior213) (dest:=prior143) (by decide +kernel) p143),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨288,2,240⟩::prior213) (dest:=prior143) (by decide +kernel) p143),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,208899⟩::prior213) (dest:=prior180) (by decide +kernel) p180),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior213) (dest:=prior185) (by decide +kernel) p185),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8458,2,209103⟩::prior213) (dest:=prior188) (by decide +kernel) p188),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨8482,2,209139⟩::prior213) (dest:=prior188) (by decide +kernel) p188),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8520,2,221388⟩::prior213) (dest:=prior189) (by decide +kernel) p189),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨8544,2,221424⟩::prior213) (dest:=prior189) (by decide +kernel) p189),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33026,2,176323⟩::prior213) (dest:=prior194) (by decide +kernel) p194),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33088,2,188608⟩::prior213) (dest:=prior195) (by decide +kernel) p195),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41282,2,118979⟩::prior213) (dest:=prior196) (by decide +kernel) p196),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior214 : List Block := [⟨18717,1,120563⟩]
private def next214 : List Block := [⟨8194,2,208899⟩,⟨8256,2,221184⟩]
theorem p214 : CoverBook.AtBlocks record.model prior214 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next214) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,208899⟩::prior214) (dest:=prior181) (by decide +kernel) p181),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior214) (dest:=prior186) (by decide +kernel) p186),(by simp)⟩)⟩)
def prior215 : List Block := [⟨26647,1,190012⟩]
private def next215 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨704,1,27072⟩,⟨936,1,2364⟩,⟨968,1,26892⟩,⟨992,1,26928⟩,⟨33416,1,166348⟩,⟨33440,1,166384⟩,⟨33472,1,190912⟩,⟨33704,1,166204⟩,⟨33736,1,190732⟩,⟨33760,1,190768⟩]
theorem p215 : CoverBook.AtBlocks record.model prior215 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next215) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior215) (dest:=prior147) (by decide +kernel) p147),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨672,1,2544⟩::prior215) (dest:=prior147) (by decide +kernel) p147),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior215) (dest:=prior151) (by decide +kernel) p151),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨936,1,2364⟩::prior215) (dest:=prior155) (by decide +kernel) p155),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨968,1,26892⟩::prior215) (dest:=prior159) (by decide +kernel) p159),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨992,1,26928⟩::prior215) (dest:=prior159) (by decide +kernel) p159),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,166348⟩::prior215) (dest:=prior197) (by decide +kernel) p197),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨33440,1,166384⟩::prior215) (dest:=prior197) (by decide +kernel) p197),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33472,1,190912⟩::prior215) (dest:=prior198) (by decide +kernel) p198),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33704,1,166204⟩::prior215) (dest:=prior199) (by decide +kernel) p199),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33736,1,190732⟩::prior215) (dest:=prior200) (by decide +kernel) p200),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨33760,1,190768⟩::prior215) (dest:=prior200) (by decide +kernel) p200),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior216 : List Block := [⟨26709,1,177727⟩]
private def next216 : List Block := [⟨642,1,14787⟩,⟨648,1,2508⟩,⟨672,1,2544⟩,⟨906,1,14607⟩,⟨930,1,14643⟩,⟨936,1,2364⟩,⟨33410,1,178627⟩,⟨33416,1,166348⟩,⟨33440,1,166384⟩,⟨33674,1,178447⟩,⟨33698,1,178483⟩,⟨33704,1,166204⟩]
theorem p216 : CoverBook.AtBlocks record.model prior216 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next216) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior216) (dest:=prior145) (by decide +kernel) p145),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior216) (dest:=prior148) (by decide +kernel) p148),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨672,1,2544⟩::prior216) (dest:=prior148) (by decide +kernel) p148),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨906,1,14607⟩::prior216) (dest:=prior153) (by decide +kernel) p153),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨930,1,14643⟩::prior216) (dest:=prior153) (by decide +kernel) p153),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨936,1,2364⟩::prior216) (dest:=prior156) (by decide +kernel) p156),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33410,1,178627⟩::prior216) (dest:=prior201) (by decide +kernel) p201),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,166348⟩::prior216) (dest:=prior202) (by decide +kernel) p202),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨33440,1,166384⟩::prior216) (dest:=prior202) (by decide +kernel) p202),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33674,1,178447⟩::prior216) (dest:=prior203) (by decide +kernel) p203),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨33698,1,178483⟩::prior216) (dest:=prior203) (by decide +kernel) p203),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33704,1,166204⟩::prior216) (dest:=prior204) (by decide +kernel) p204),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior217 : List Block := [⟨26911,1,190192⟩]
private def next217 : List Block := [⟨32768,2,163840⟩]
theorem p217 : CoverBook.AtBlocks record.model prior217 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next217) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,163840⟩::prior217) (dest:=prior205) (by decide +kernel) p205),(by simp)⟩)
def prior218 : List Block := [⟨26967,1,165628⟩]
private def next218 : List Block := [⟨32768,2,163840⟩]
theorem p218 : CoverBook.AtBlocks record.model prior218 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next218) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,163840⟩::prior218) (dest:=prior206) (by decide +kernel) p206),(by simp)⟩)
def prior219 : List Block := [⟨26973,1,177907⟩]
private def next219 : List Block := [⟨32768,2,163840⟩]
theorem p219 : CoverBook.AtBlocks record.model prior219 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next219) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,163840⟩::prior219) (dest:=prior207) (by decide +kernel) p207),(by simp)⟩)
def prior220 : List Block := [⟨43351,1,22268⟩]
private def next220 : List Block := [⟨16384,2,20480⟩]
theorem p220 : CoverBook.AtBlocks record.model prior220 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next220) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16384,2,20480⟩::prior220) (dest:=prior193) (by decide +kernel) p193),(by simp)⟩)
def prior221 : List Block := [⟨51479,1,222972⟩]
private def next221 : List Block := [⟨8200,2,196620⟩,⟨8224,2,196656⟩,⟨8256,2,221184⟩]
theorem p221 : CoverBook.AtBlocks record.model prior221 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next221) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior221) (dest:=prior183) (by decide +kernel) p183),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨8224,2,196656⟩::prior221) (dest:=prior183) (by decide +kernel) p183),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior221) (dest:=prior187) (by decide +kernel) p187),(by simp)⟩)⟩)⟩)
def prior222 : List Block := [⟨51541,1,210687⟩]
private def next222 : List Block := [⟨8194,2,208899⟩,⟨8200,2,196620⟩,⟨8224,2,196656⟩]
theorem p222 : CoverBook.AtBlocks record.model prior222 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next222) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,208899⟩::prior222) (dest:=prior182) (by decide +kernel) p182),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior222) (dest:=prior184) (by decide +kernel) p184),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨8224,2,196656⟩::prior222) (dest:=prior184) (by decide +kernel) p184),(by simp)⟩)⟩)⟩)
def prior223 : List Block := [⟨59415,1,26172⟩]
private def next223 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨704,1,27072⟩,⟨936,1,2364⟩,⟨968,1,26892⟩,⟨992,1,26928⟩]
theorem p223 : CoverBook.AtBlocks record.model prior223 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next223) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior223) (dest:=prior149) (by decide +kernel) p149),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨672,1,2544⟩::prior223) (dest:=prior149) (by decide +kernel) p149),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior223) (dest:=prior152) (by decide +kernel) p152),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨936,1,2364⟩::prior223) (dest:=prior157) (by decide +kernel) p157),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨968,1,26892⟩::prior223) (dest:=prior160) (by decide +kernel) p160),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨992,1,26928⟩::prior223) (dest:=prior160) (by decide +kernel) p160),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.Even.p223
