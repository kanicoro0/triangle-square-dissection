import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN128G80ca0aac5d9bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN192Gc86862422163Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN224G902b517c5e7eCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN256G3a02576d3920CutEmpty
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN288Gcfac0aa0a9b7Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN64G7f618829351dCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN96G69b435085b58Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT128To159
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT160To191
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L28G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior384 : List Block := [⟨18453,1,1599⟩,⟨33416,1,22988⟩]
theorem p384 : CoverBook.AtBlocks record.model prior384 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT128To159.t158.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t158 (by exact fun _ h => h))
def prior385 : List Block := [⟨18453,1,1599⟩,⟨33704,1,121148⟩]
theorem p385 : CoverBook.AtBlocks record.model prior385 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT128To159.t159.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t159 (by exact fun _ h => h))
def prior386 : List Block := [⟨18453,1,1599⟩,⟨41640,1,219644⟩]
theorem p386 : CoverBook.AtBlocks record.model prior386 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t161.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t161 (by exact fun _ h => h))
def prior387 : List Block := [⟨18453,1,1599⟩,⟨41898,1,190783⟩]
theorem p387 : CoverBook.AtBlocks record.model prior387 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t162.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t162 (by exact fun _ h => h))
def prior388 : List Block := [⟨18453,1,1599⟩,⟨41930,1,166159⟩]
theorem p388 : CoverBook.AtBlocks record.model prior388 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t163.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t163 (by exact fun _ h => h))
def prior389 : List Block := [⟨18453,1,1599⟩,⟨41960,1,178492⟩]
theorem p389 : CoverBook.AtBlocks record.model prior389 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t164.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t164 (by exact fun _ h => h))
def prior390 : List Block := [⟨18453,1,1599⟩,⟨66178,1,178627⟩]
theorem p390 : CoverBook.AtBlocks record.model prior390 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t166.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t166 (by exact fun _ h => h))
def prior391 : List Block := [⟨18453,1,1599⟩,⟨66184,1,166348⟩]
theorem p391 : CoverBook.AtBlocks record.model prior391 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t167.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t167 (by exact fun _ h => h))
def prior392 : List Block := [⟨18453,1,1599⟩,⟨66240,1,190912⟩]
private def next392 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨5386,1,114639⟩,⟨5410,1,114675⟩,⟨13322,1,212751⟩,⟨13346,1,212787⟩,⟨38184,1,122876⟩,⟨46120,1,220988⟩,⟨46378,1,192511⟩]
theorem p392 : CoverBook.AtBlocks record.model prior392 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next392) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior392) (dest:=prior213) (by decide +kernel) p213),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior392) (dest:=prior213) (by decide +kernel) p213),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5386,1,114639⟩::prior392) (dest:=prior226) (by decide +kernel) p226),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5410,1,114675⟩::prior392) (dest:=prior226) (by decide +kernel) p226),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13322,1,212751⟩::prior392) (dest:=prior270) (by decide +kernel) p270),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨13346,1,212787⟩::prior392) (dest:=prior270) (by decide +kernel) p270),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨38184,1,122876⟩::prior392) (dest:=prior283) (by decide +kernel) p283),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨46120,1,220988⟩::prior392) (dest:=prior284) (by decide +kernel) p284),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨46378,1,192511⟩::prior392) (dest:=prior285) (by decide +kernel) p285),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior393 : List Block := [⟨18453,1,1599⟩,⟨66498,1,219395⟩]
theorem p393 : CoverBook.AtBlocks record.model prior393 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t168.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t168 (by exact fun _ h => h))
def prior394 : List Block := [⟨18453,1,1599⟩,⟨74434,1,121283⟩]
theorem p394 : CoverBook.AtBlocks record.model prior394 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t169.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t169 (by exact fun _ h => h))
def prior395 : List Block := [⟨18453,1,1599⟩,⟨74698,1,22799⟩]
theorem p395 : CoverBook.AtBlocks record.model prior395 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t170.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t170 (by exact fun _ h => h))
def prior396 : List Block := [⟨18453,1,1599⟩,⟨98952,1,186828⟩]
theorem p396 : CoverBook.AtBlocks record.model prior396 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t171.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t171 (by exact fun _ h => h))
def prior397 : List Block := [⟨18453,1,1599⟩,⟨99210,1,223503⟩]
theorem p397 : CoverBook.AtBlocks record.model prior397 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t172.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t172 (by exact fun _ h => h))
def prior398 : List Block := [⟨18453,1,1599⟩,⟨99266,1,198915⟩]
theorem p398 : CoverBook.AtBlocks record.model prior398 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t173.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t173 (by exact fun _ h => h))
def prior399 : List Block := [⟨18453,1,1599⟩,⟨99272,1,211212⟩]
theorem p399 : CoverBook.AtBlocks record.model prior399 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t174.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t174 (by exact fun _ h => h))
def prior400 : List Block := [⟨18453,1,1599⟩,⟨107146,1,125391⟩]
theorem p400 : CoverBook.AtBlocks record.model prior400 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t176.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t176 (by exact fun _ h => h))
def prior401 : List Block := [⟨18453,1,1599⟩,⟨107202,1,100803⟩]
theorem p401 : CoverBook.AtBlocks record.model prior401 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t177.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t177 (by exact fun _ h => h))
def prior402 : List Block := [⟨18453,1,1599⟩,⟨107208,1,113100⟩]
theorem p402 : CoverBook.AtBlocks record.model prior402 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t178.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t178 (by exact fun _ h => h))
def prior403 : List Block := [⟨18453,1,1599⟩,⟨107434,1,26943⟩]
theorem p403 : CoverBook.AtBlocks record.model prior403 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t179.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t179 (by exact fun _ h => h))
def prior404 : List Block := [⟨18453,1,1599⟩,⟨107466,1,2319⟩]
theorem p404 : CoverBook.AtBlocks record.model prior404 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t180.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t180 (by exact fun _ h => h))
def prior405 : List Block := [⟨18453,1,1599⟩,⟨107496,1,14652⟩]
theorem p405 : CoverBook.AtBlocks record.model prior405 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t181.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t181 (by exact fun _ h => h))
def prior406 : List Block := [⟨18711,1,112380⟩,⟨40968,2,217100⟩]
private def next406 : List Block := [⟨672,1,2544⟩,⟨1184,1,2928⟩,⟨4640,1,3504⟩,⟨5152,1,3888⟩]
theorem p406 : CoverBook.AtBlocks record.model prior406 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next406) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior406) (dest:=prior88) (by decide +kernel) p88),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨1184,1,2928⟩::prior406) (dest:=prior134) (by decide +kernel) p134),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L28G1x2.act1 SelfS2P1L28G1x2.act2) (prior:=⟨4640,1,3504⟩::prior406) (dest:=prior134) (by decide +kernel) p134),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior406) (dest:=prior214) (by decide +kernel) p214),(by simp)⟩)⟩)⟩)⟩)
def prior407 : List Block := [⟨18711,1,112380⟩,⟨98304,2,184320⟩]
private def next407 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩,⟨8904,1,223692⟩,⟨8928,1,223728⟩,⟨9416,1,224076⟩,⟨9440,1,224112⟩]
theorem p407 : CoverBook.AtBlocks record.model prior407 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next407) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior407) (dest:=prior89) (by decide +kernel) p89),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior407) (dest:=prior89) (by decide +kernel) p89),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior407) (dest:=prior135) (by decide +kernel) p135),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨1184,1,2928⟩::prior407) (dest:=prior135) (by decide +kernel) p135),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8904,1,223692⟩::prior407) (dest:=prior255) (by decide +kernel) p255),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨8928,1,223728⟩::prior407) (dest:=prior255) (by decide +kernel) p255),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9416,1,224076⟩::prior407) (dest:=prior262) (by decide +kernel) p262),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨9440,1,224112⟩::prior407) (dest:=prior262) (by decide +kernel) p262),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior408 : List Block := [⟨18711,1,112380⟩,⟨106560,2,110592⟩]
private def next408 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p408 : CoverBook.AtBlocks record.model prior408 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next408) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior408) (dest:=prior90) (by decide +kernel) p90),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior408) (dest:=prior90) (by decide +kernel) p90),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior408) (dest:=prior136) (by decide +kernel) p136),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨1184,1,2928⟩::prior408) (dest:=prior136) (by decide +kernel) p136),(by simp)⟩)⟩)⟩)⟩)
def prior409 : List Block := [⟨18717,1,100083⟩,⟨32768,2,20480⟩]
private def next409 : List Block := [⟨74434,1,121283⟩,⟨74946,1,121667⟩,⟨78402,1,122243⟩,⟨78914,1,122627⟩]
theorem p409 : CoverBook.AtBlocks record.model prior409 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next409) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨74434,1,121283⟩::prior409) (dest:=prior286) (by decide +kernel) p286),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨74946,1,121667⟩::prior409) (dest:=prior287) (by decide +kernel) p287),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨78402,1,122243⟩::prior409) (dest:=prior287) (by decide +kernel) p287),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨78914,1,122627⟩::prior409) (dest:=prior288) (by decide +kernel) p288),(by simp)⟩)⟩)⟩)⟩)
def prior410 : List Block := [⟨18717,1,100083⟩,⟨106498,2,122883⟩]
private def next410 : List Block := [⟨704,1,27072⟩,⟨1216,1,27456⟩,⟨4672,1,28032⟩,⟨5184,1,28416⟩]
theorem p410 : CoverBook.AtBlocks record.model prior410 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next410) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior410) (dest:=prior116) (by decide +kernel) p116),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1216,1,27456⟩::prior410) (dest:=prior146) (by decide +kernel) p146),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨4672,1,28032⟩::prior410) (dest:=prior146) (by decide +kernel) p146),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior410) (dest:=prior224) (by decide +kernel) p224),(by simp)⟩)⟩)⟩)⟩)
def prior411 : List Block := [⟨18717,1,100083⟩,⟨106560,2,110592⟩]
theorem p411 : CoverBook.AtBlocks record.model prior411 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t182.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t182 (by exact fun _ h => h))
def prior412 : List Block := [⟨18773,1,124671⟩,⟨40968,2,217100⟩]
private def next412 : List Block := [⟨66178,1,178627⟩,⟨66690,1,179011⟩,⟨70146,1,179587⟩,⟨70658,1,179971⟩]
theorem p412 : CoverBook.AtBlocks record.model prior412 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next412) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66178,1,178627⟩::prior412) (dest:=prior289) (by decide +kernel) p289),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66690,1,179011⟩::prior412) (dest:=prior290) (by decide +kernel) p290),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70146,1,179587⟩::prior412) (dest:=prior290) (by decide +kernel) p290),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70658,1,179971⟩::prior412) (dest:=prior291) (by decide +kernel) p291),(by simp)⟩)⟩)⟩)⟩)
def prior413 : List Block := [⟨18773,1,124671⟩,⟨98304,2,184320⟩]
theorem p413 : CoverBook.AtBlocks record.model prior413 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t185.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t185 (by exact fun _ h => h))
def prior414 : List Block := [⟨18773,1,124671⟩,⟨106498,2,122883⟩]
private def next414 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p414 : CoverBook.AtBlocks record.model prior414 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next414) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior414) (dest:=prior91) (by decide +kernel) p91),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior414) (dest:=prior91) (by decide +kernel) p91),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior414) (dest:=prior137) (by decide +kernel) p137),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨1184,1,2928⟩::prior414) (dest:=prior137) (by decide +kernel) p137),(by simp)⟩)⟩)⟩)⟩)
def prior415 : List Block := [⟨24597,1,196671⟩,⟨32768,2,20480⟩]
private def next415 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩,⟨2728,1,4092⟩,⟨3266,1,23875⟩,⟨6312,1,636⟩,⟨66498,1,219395⟩,⟨66984,1,199612⟩,⟨68554,1,220943⟩,⟨68578,1,220979⟩,⟨69066,1,220559⟩,⟨69090,1,220595⟩,⟨70082,1,218243⟩]
theorem p415 : CoverBook.AtBlocks record.model prior415 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next415) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior415) (dest:=prior92) (by decide +kernel) p92),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior415) (dest:=prior92) (by decide +kernel) p92),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior415) (dest:=prior138) (by decide +kernel) p138),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨1184,1,2928⟩::prior415) (dest:=prior138) (by decide +kernel) p138),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2728,1,4092⟩::prior415) (dest:=prior199) (by decide +kernel) p199),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨3266,1,23875⟩::prior415) (dest:=prior200) (by decide +kernel) p200),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨6312,1,636⟩::prior415) (dest:=prior201) (by decide +kernel) p201),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66498,1,219395⟩::prior415) (dest:=prior292) (by decide +kernel) p292),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66984,1,199612⟩::prior415) (dest:=prior293) (by decide +kernel) p293),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨68554,1,220943⟩::prior415) (dest:=prior295) (by decide +kernel) p295),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨68578,1,220979⟩::prior415) (dest:=prior295) (by decide +kernel) p295),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨69066,1,220559⟩::prior415) (dest:=prior296) (by decide +kernel) p296),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨69090,1,220595⟩::prior415) (dest:=prior296) (by decide +kernel) p296),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70082,1,218243⟩::prior415) (dest:=prior294) (by decide +kernel) p294),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis.p415
