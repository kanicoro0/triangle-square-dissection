import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN128G80ca0aac5d9bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN192Gc86862422163Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN224G902b517c5e7eCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN256G3a02576d3920CutEmpty
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN288Gcfac0aa0a9b7Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN64G7f618829351dCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN96G69b435085b58Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT192To220
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L28G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior416 : List Block := [⟨24597,1,196671⟩,⟨34824,2,22028⟩]
private def next416 : List Block := [⟨1154,1,15171⟩,⟨4610,1,15747⟩,⟨66498,1,219395⟩,⟨66978,1,211891⟩,⟨70434,1,212339⟩,⟨70978,1,221123⟩]
theorem p416 : CoverBook.AtBlocks record.model prior416 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next416) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior416) (dest:=prior124) (by decide +kernel) p124),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨4610,1,15747⟩::prior416) (dest:=prior124) (by decide +kernel) p124),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66498,1,219395⟩::prior416) (dest:=prior299) (by decide +kernel) p299),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66978,1,211891⟩::prior416) (dest:=prior300) (by decide +kernel) p300),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70434,1,212339⟩::prior416) (dest:=prior300) (by decide +kernel) p300),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70978,1,221123⟩::prior416) (dest:=prior301) (by decide +kernel) p301),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior417 : List Block := [⟨24597,1,196671⟩,⟨67906,2,218819⟩]
private def next417 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩,⟨33416,1,22988⟩,⟨33440,1,23024⟩,⟨33928,1,23372⟩,⟨33952,1,23408⟩]
theorem p417 : CoverBook.AtBlocks record.model prior417 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next417) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior417) (dest:=prior93) (by decide +kernel) p93),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior417) (dest:=prior93) (by decide +kernel) p93),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior417) (dest:=prior139) (by decide +kernel) p139),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨1184,1,2928⟩::prior417) (dest:=prior139) (by decide +kernel) p139),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,22988⟩::prior417) (dest:=prior297) (by decide +kernel) p297),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨33440,1,23024⟩::prior417) (dest:=prior297) (by decide +kernel) p297),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33928,1,23372⟩::prior417) (dest:=prior298) (by decide +kernel) p298),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨33952,1,23408⟩::prior417) (dest:=prior298) (by decide +kernel) p298),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior418 : List Block := [⟨24597,1,196671⟩,⟨98562,2,221379⟩]
private def next418 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨5184,1,28416⟩,⟨7208,1,2364⟩,⟨7240,1,26892⟩,⟨7264,1,26928⟩]
theorem p418 : CoverBook.AtBlocks record.model prior418 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next418) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior418) (dest:=prior215) (by decide +kernel) p215),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior418) (dest:=prior215) (by decide +kernel) p215),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior418) (dest:=prior225) (by decide +kernel) p225),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7208,1,2364⟩::prior418) (dest:=prior231) (by decide +kernel) p231),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7240,1,26892⟩::prior418) (dest:=prior233) (by decide +kernel) p233),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨7264,1,26928⟩::prior418) (dest:=prior233) (by decide +kernel) p233),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior419 : List Block := [⟨24597,1,196671⟩,⟨98624,2,209088⟩]
theorem p419 : CoverBook.AtBlocks record.model prior419 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t192.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t192 (by exact fun _ h => h))
def prior420 : List Block := [⟨24597,1,196671⟩,⟨100618,2,222927⟩]
private def next420 : List Block := [⟨672,1,2544⟩,⟨1184,1,2928⟩,⟨4640,1,3504⟩,⟨5152,1,3888⟩]
theorem p420 : CoverBook.AtBlocks record.model prior420 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next420) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior420) (dest:=prior94) (by decide +kernel) p94),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨1184,1,2928⟩::prior420) (dest:=prior140) (by decide +kernel) p140),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L28G1x2.act1 SelfS2P1L28G1x2.act2) (prior:=⟨4640,1,3504⟩::prior420) (dest:=prior140) (by decide +kernel) p140),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior420) (dest:=prior216) (by decide +kernel) p216),(by simp)⟩)⟩)⟩)⟩)
def prior421 : List Block := [⟨24597,1,196671⟩,⟨100674,2,198339⟩]
private def next421 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p421 : CoverBook.AtBlocks record.model prior421 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next421) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior421) (dest:=prior95) (by decide +kernel) p95),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior421) (dest:=prior95) (by decide +kernel) p95),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior421) (dest:=prior141) (by decide +kernel) p141),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨1184,1,2928⟩::prior421) (dest:=prior141) (by decide +kernel) p141),(by simp)⟩)⟩)⟩)⟩)
def prior422 : List Block := [⟨24597,1,196671⟩,⟨100680,2,210636⟩]
private def next422 : List Block := [⟨642,1,14787⟩,⟨1154,1,15171⟩,⟨4610,1,15747⟩,⟨5122,1,16131⟩]
theorem p422 : CoverBook.AtBlocks record.model prior422 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next422) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior422) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior422) (dest:=prior125) (by decide +kernel) p125),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨4610,1,15747⟩::prior422) (dest:=prior125) (by decide +kernel) p125),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,16131⟩::prior422) (dest:=prior204) (by decide +kernel) p204),(by simp)⟩)⟩)⟩)⟩)
def prior423 : List Block := [⟨26647,1,210492⟩,⟨33032,2,118988⟩]
private def next423 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨66720,1,166768⟩,⟨70176,1,167344⟩]
theorem p423 : CoverBook.AtBlocks record.model prior423 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next423) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior423) (dest:=prior96) (by decide +kernel) p96),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior423) (dest:=prior217) (by decide +kernel) p217),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66720,1,166768⟩::prior423) (dest:=prior302) (by decide +kernel) p302),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70176,1,167344⟩::prior423) (dest:=prior302) (by decide +kernel) p302),(by simp)⟩)⟩)⟩)⟩)
def prior424 : List Block := [⟨26647,1,210492⟩,⟨98304,2,184320⟩]
theorem p424 : CoverBook.AtBlocks record.model prior424 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t194.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t194 (by exact fun _ h => h))
def prior425 : List Block := [⟨26647,1,210492⟩,⟨98624,2,209088⟩]
theorem p425 : CoverBook.AtBlocks record.model prior425 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t195.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t195 (by exact fun _ h => h))
def prior426 : List Block := [⟨26653,1,198195⟩,⟨32768,2,20480⟩]
private def next426 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨66720,1,166768⟩,⟨70176,1,167344⟩]
theorem p426 : CoverBook.AtBlocks record.model prior426 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next426) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior426) (dest:=prior97) (by decide +kernel) p97),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior426) (dest:=prior218) (by decide +kernel) p218),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66720,1,166768⟩::prior426) (dest:=prior303) (by decide +kernel) p303),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70176,1,167344⟩::prior426) (dest:=prior303) (by decide +kernel) p303),(by simp)⟩)⟩)⟩)⟩)
def prior427 : List Block := [⟨26653,1,198195⟩,⟨98562,2,221379⟩]
theorem p427 : CoverBook.AtBlocks record.model prior427 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t196.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t196 (by exact fun _ h => h))
def prior428 : List Block := [⟨26653,1,198195⟩,⟨98624,2,209088⟩]
theorem p428 : CoverBook.AtBlocks record.model prior428 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t197.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t197 (by exact fun _ h => h))
def prior429 : List Block := [⟨26709,1,222783⟩,⟨33032,2,118988⟩]
private def next429 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨66720,1,166768⟩,⟨70176,1,167344⟩]
theorem p429 : CoverBook.AtBlocks record.model prior429 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next429) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior429) (dest:=prior98) (by decide +kernel) p98),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior429) (dest:=prior219) (by decide +kernel) p219),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66720,1,166768⟩::prior429) (dest:=prior304) (by decide +kernel) p304),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70176,1,167344⟩::prior429) (dest:=prior304) (by decide +kernel) p304),(by simp)⟩)⟩)⟩)⟩)
def prior430 : List Block := [⟨26709,1,222783⟩,⟨98304,2,184320⟩]
private def next430 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨906,1,112911⟩,⟨930,1,112947⟩]
theorem p430 : CoverBook.AtBlocks record.model prior430 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next430) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior430) (dest:=prior99) (by decide +kernel) p99),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior430) (dest:=prior99) (by decide +kernel) p99),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨906,1,112911⟩::prior430) (dest:=prior118) (by decide +kernel) p118),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨930,1,112947⟩::prior430) (dest:=prior118) (by decide +kernel) p118),(by simp)⟩)⟩)⟩)⟩)
def prior431 : List Block := [⟨26709,1,222783⟩,⟨98562,2,221379⟩]
private def next431 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p431 : CoverBook.AtBlocks record.model prior431 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next431) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior431) (dest:=prior100) (by decide +kernel) p100),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior431) (dest:=prior100) (by decide +kernel) p100),(by simp)⟩)⟩)
def prior432 : List Block := [⟨26967,1,186108⟩,⟨32768,2,20480⟩]
theorem p432 : CoverBook.AtBlocks record.model prior432 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior433 : List Block := [⟨26967,1,186108⟩,⟨65536,2,163840⟩]
theorem p433 : CoverBook.AtBlocks record.model prior433 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t220.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t220 (by exact fun _ h => h))
def prior434 : List Block := [⟨26967,1,186108⟩,⟨98304,2,184320⟩]
private def next434 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p434 : CoverBook.AtBlocks record.model prior434 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next434) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior434) (dest:=prior101) (by decide +kernel) p101),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior434) (dest:=prior101) (by decide +kernel) p101),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior434) (dest:=prior142) (by decide +kernel) p142),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨1184,1,2928⟩::prior434) (dest:=prior142) (by decide +kernel) p142),(by simp)⟩)⟩)⟩)⟩)
def prior435 : List Block := [⟨32768,2,20480⟩,⟨83989,1,165439⟩]
private def next435 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1474,1,121731⟩,⟨4520,1,99516⟩,⟨9162,1,186639⟩,⟨9186,1,186675⟩,⟨9384,1,199548⟩,⟨12482,1,218179⟩]
theorem p435 : CoverBook.AtBlocks record.model prior435 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next435) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior435) (dest:=prior102) (by decide +kernel) p102),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior435) (dest:=prior102) (by decide +kernel) p102),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1474,1,121731⟩::prior435) (dest:=prior149) (by decide +kernel) p149),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨4520,1,99516⟩::prior435) (dest:=prior150) (by decide +kernel) p150),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9162,1,186639⟩::prior435) (dest:=prior256) (by decide +kernel) p256),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨9186,1,186675⟩::prior435) (dest:=prior256) (by decide +kernel) p256),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9384,1,199548⟩::prior435) (dest:=prior259) (by decide +kernel) p259),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨12482,1,218179⟩::prior435) (dest:=prior266) (by decide +kernel) p266),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior436 : List Block := [⟨32768,2,20480⟩,⟨92503,1,22268⟩]
theorem p436 : CoverBook.AtBlocks record.model prior436 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior437 : List Block := [⟨41226,2,188623⟩,⟨83989,1,165439⟩]
theorem p437 : CoverBook.AtBlocks record.model prior437 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t201.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t201 (by exact fun _ h => h))
def prior438 : List Block := [⟨41282,2,164035⟩,⟨83989,1,165439⟩]
private def next438 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p438 : CoverBook.AtBlocks record.model prior438 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next438) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior438) (dest:=prior103) (by decide +kernel) p103),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior438) (dest:=prior103) (by decide +kernel) p103),(by simp)⟩)⟩)
def prior439 : List Block := [⟨41288,2,176332⟩,⟨83989,1,165439⟩]
private def next439 : List Block := [⟨642,1,14787⟩,⟨5122,1,16131⟩]
theorem p439 : CoverBook.AtBlocks record.model prior439 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next439) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior439) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,16131⟩::prior439) (dest:=prior205) (by decide +kernel) p205),(by simp)⟩)⟩)
def prior440 : List Block := [⟨49429,1,119039⟩,⟨67586,2,177667⟩]
private def next440 : List Block := [⟨1216,1,27456⟩,⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨9384,1,199548⟩,⟨13384,1,225036⟩,⟨13408,1,225072⟩]
theorem p440 : CoverBook.AtBlocks record.model prior440 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next440) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1216,1,27456⟩::prior440) (dest:=prior147) (by decide +kernel) p147),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior440) (dest:=prior220) (by decide +kernel) p220),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior440) (dest:=prior220) (by decide +kernel) p220),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9384,1,199548⟩::prior440) (dest:=prior260) (by decide +kernel) p260),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13384,1,225036⟩::prior440) (dest:=prior272) (by decide +kernel) p272),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨13408,1,225072⟩::prior440) (dest:=prior272) (by decide +kernel) p272),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior441 : List Block := [⟨49429,1,119039⟩,⟨67648,2,189952⟩]
private def next441 : List Block := [⟨1154,1,15171⟩,⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨9384,1,199548⟩,⟨13322,1,212751⟩,⟨13346,1,212787⟩]
theorem p441 : CoverBook.AtBlocks record.model prior441 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next441) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior441) (dest:=prior126) (by decide +kernel) p126),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior441) (dest:=prior221) (by decide +kernel) p221),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior441) (dest:=prior221) (by decide +kernel) p221),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9384,1,199548⟩::prior441) (dest:=prior261) (by decide +kernel) p261),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13322,1,212751⟩::prior441) (dest:=prior271) (by decide +kernel) p271),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨13346,1,212787⟩::prior441) (dest:=prior271) (by decide +kernel) p271),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior442 : List Block := [⟨49429,1,119039⟩,⟨75842,2,120323⟩]
private def next442 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p442 : CoverBook.AtBlocks record.model prior442 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next442) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior442) (dest:=prior104) (by decide +kernel) p104),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior442) (dest:=prior104) (by decide +kernel) p104),(by simp)⟩)⟩)
def prior443 : List Block := [⟨51221,1,22079⟩,⟨65536,2,163840⟩]
private def next443 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1154,1,15171⟩,⟨1216,1,27456⟩,⟨9162,1,186639⟩,⟨9186,1,186675⟩,⟨9642,1,179135⟩,⟨9704,1,191420⟩]
theorem p443 : CoverBook.AtBlocks record.model prior443 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next443) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior443) (dest:=prior105) (by decide +kernel) p105),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior443) (dest:=prior105) (by decide +kernel) p105),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior443) (dest:=prior127) (by decide +kernel) p127),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1216,1,27456⟩::prior443) (dest:=prior148) (by decide +kernel) p148),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9162,1,186639⟩::prior443) (dest:=prior257) (by decide +kernel) p257),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨9186,1,186675⟩::prior443) (dest:=prior257) (by decide +kernel) p257),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9642,1,179135⟩::prior443) (dest:=prior263) (by decide +kernel) p263),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9704,1,191420⟩::prior443) (dest:=prior264) (by decide +kernel) p264),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior444 : List Block := [⟨51221,1,22079⟩,⟨74050,2,20675⟩]
private def next444 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p444 : CoverBook.AtBlocks record.model prior444 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next444) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior444) (dest:=prior106) (by decide +kernel) p106),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior444) (dest:=prior106) (by decide +kernel) p106),(by simp)⟩)⟩)
def prior445 : List Block := [⟨57365,1,217151⟩,⟨67586,2,177667⟩]
private def next445 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨968,1,125196⟩,⟨992,1,125232⟩]
theorem p445 : CoverBook.AtBlocks record.model prior445 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next445) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior445) (dest:=prior107) (by decide +kernel) p107),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior445) (dest:=prior107) (by decide +kernel) p107),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨968,1,125196⟩::prior445) (dest:=prior120) (by decide +kernel) p120),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨992,1,125232⟩::prior445) (dest:=prior120) (by decide +kernel) p120),(by simp)⟩)⟩)⟩)⟩)
def prior446 : List Block := [⟨57365,1,217151⟩,⟨67648,2,189952⟩]
private def next446 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨5386,1,114639⟩,⟨5410,1,114675⟩]
theorem p446 : CoverBook.AtBlocks record.model prior446 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next446) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior446) (dest:=prior222) (by decide +kernel) p222),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior446) (dest:=prior222) (by decide +kernel) p222),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5386,1,114639⟩::prior446) (dest:=prior227) (by decide +kernel) p227),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5410,1,114675⟩::prior446) (dest:=prior227) (by decide +kernel) p227),(by simp)⟩)⟩)⟩)⟩)
def prior447 : List Block := [⟨57365,1,217151⟩,⟨67906,2,218819⟩]
private def next447 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p447 : CoverBook.AtBlocks record.model prior447 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next447) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior447) (dest:=prior108) (by decide +kernel) p108),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior447) (dest:=prior108) (by decide +kernel) p108),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior447) (dest:=prior143) (by decide +kernel) p143),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨1184,1,2928⟩::prior447) (dest:=prior143) (by decide +kernel) p143),(by simp)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis.p447
