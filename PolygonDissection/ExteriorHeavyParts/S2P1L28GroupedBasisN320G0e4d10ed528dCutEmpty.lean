import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN128G80ca0aac5d9bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN160G2cf7cb1b74faCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN192Gc86862422163Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN64G7f618829351dCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN96G69b435085b58Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT32To63
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT64To95
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT96To127
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L28G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior320 : List Block := [⟨704,1,27072⟩,⟨124951,1,124476⟩]
theorem p320 : CoverBook.AtBlocks record.model prior320 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT32To63.t47.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT32To63.t47 (by exact fun _ h => h))
def prior321 : List Block := [⟨906,1,112911⟩,⟨18453,1,1599⟩]
theorem p321 : CoverBook.AtBlocks record.model prior321 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT32To63.t49.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT32To63.t49 (by exact fun _ h => h))
def prior322 : List Block := [⟨906,1,112911⟩,⟨125013,1,112191⟩]
theorem p322 : CoverBook.AtBlocks record.model prior322 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT32To63.t51.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT32To63.t51 (by exact fun _ h => h))
def prior323 : List Block := [⟨936,1,100668⟩,⟨18453,1,1599⟩]
theorem p323 : CoverBook.AtBlocks record.model prior323 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT32To63.t52.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT32To63.t52 (by exact fun _ h => h))
def prior324 : List Block := [⟨936,1,100668⟩,⟨124951,1,124476⟩]
private def next324 : List Block := []
theorem p324 : CoverBook.AtBlocks record.model prior324 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next324) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next324] at h)
def prior325 : List Block := [⟨936,1,100668⟩,⟨125013,1,112191⟩]
private def next325 : List Block := []
theorem p325 : CoverBook.AtBlocks record.model prior325 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next325) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next325] at h)
def prior326 : List Block := [⟨968,1,125196⟩,⟨18453,1,1599⟩]
theorem p326 : CoverBook.AtBlocks record.model prior326 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT32To63.t54.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT32To63.t54 (by exact fun _ h => h))
def prior327 : List Block := [⟨968,1,125196⟩,⟨124951,1,124476⟩]
theorem p327 : CoverBook.AtBlocks record.model prior327 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT32To63.t56.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT32To63.t56 (by exact fun _ h => h))
def prior328 : List Block := [⟨2050,2,13827⟩,⟨16661,1,98559⟩]
private def next328 : List Block := [⟨9416,1,224076⟩,⟨9440,1,224112⟩,⟨12872,1,224652⟩,⟨12896,1,224688⟩,⟨66752,1,191296⟩,⟨70208,1,191872⟩,⟨106560,2,110592⟩,⟨107208,1,113100⟩,⟨107232,1,113136⟩,⟨111688,1,114444⟩,⟨111712,1,114480⟩]
theorem p328 : CoverBook.AtBlocks record.model prior328 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next328) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9416,1,224076⟩::prior328) (dest:=prior151) (by decide +kernel) p151),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨9440,1,224112⟩::prior328) (dest:=prior151) (by decide +kernel) p151),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨12872,1,224652⟩::prior328) (dest:=prior151) (by decide +kernel) p151),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L28G1x2.act1 SelfS2P1L28G1x2.act2) (prior:=⟨12896,1,224688⟩::prior328) (dest:=prior151) (by decide +kernel) p151),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66752,1,191296⟩::prior328) (dest:=prior152) (by decide +kernel) p152),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70208,1,191872⟩::prior328) (dest:=prior152) (by decide +kernel) p152),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨106560,2,110592⟩::prior328) (dest:=prior153) (by decide +kernel) p153),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨107208,1,113100⟩::prior328) (dest:=prior154) (by decide +kernel) p154),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨107232,1,113136⟩::prior328) (dest:=prior154) (by decide +kernel) p154),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨111688,1,114444⟩::prior328) (dest:=prior155) (by decide +kernel) p155),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨111712,1,114480⟩::prior328) (dest:=prior155) (by decide +kernel) p155),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior329 : List Block := [⟨2050,2,13827⟩,⟨24597,1,196671⟩]
private def next329 : List Block := [⟨1216,1,27456⟩,⟨4672,1,28032⟩,⟨67016,1,224140⟩,⟨67040,1,224176⟩,⟨70472,1,224588⟩,⟨70496,1,224624⟩,⟨98624,2,209088⟩,⟨99272,1,211212⟩,⟨99296,1,211248⟩,⟨103752,1,212940⟩,⟨103776,1,212976⟩]
theorem p329 : CoverBook.AtBlocks record.model prior329 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next329) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1216,1,27456⟩::prior329) (dest:=prior145) (by decide +kernel) p145),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨4672,1,28032⟩::prior329) (dest:=prior145) (by decide +kernel) p145),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨67016,1,224140⟩::prior329) (dest:=prior156) (by decide +kernel) p156),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨67040,1,224176⟩::prior329) (dest:=prior156) (by decide +kernel) p156),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70472,1,224588⟩::prior329) (dest:=prior156) (by decide +kernel) p156),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L28G1x2.act1 SelfS2P1L28G1x2.act2) (prior:=⟨70496,1,224624⟩::prior329) (dest:=prior156) (by decide +kernel) p156),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨98624,2,209088⟩::prior329) (dest:=prior157) (by decide +kernel) p157),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨99272,1,211212⟩::prior329) (dest:=prior158) (by decide +kernel) p158),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨99296,1,211248⟩::prior329) (dest:=prior158) (by decide +kernel) p158),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨103752,1,212940⟩::prior329) (dest:=prior159) (by decide +kernel) p159),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨103776,1,212976⟩::prior329) (dest:=prior159) (by decide +kernel) p159),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior330 : List Block := [⟨2056,2,1548⟩,⟨16661,1,98559⟩]
private def next330 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨33440,1,23024⟩,⟨37920,1,24368⟩,⟨107170,1,125427⟩,⟨107232,1,113136⟩,⟨111650,1,126771⟩,⟨111712,1,114480⟩]
theorem p330 : CoverBook.AtBlocks record.model prior330 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next330) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior330) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior330) (dest:=prior160) (by decide +kernel) p160),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33440,1,23024⟩::prior330) (dest:=prior168) (by decide +kernel) p168),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37920,1,24368⟩::prior330) (dest:=prior169) (by decide +kernel) p169),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨107170,1,125427⟩::prior330) (dest:=prior170) (by decide +kernel) p170),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨107232,1,113136⟩::prior330) (dest:=prior171) (by decide +kernel) p171),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨111650,1,126771⟩::prior330) (dest:=prior172) (by decide +kernel) p172),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨111712,1,114480⟩::prior330) (dest:=prior173) (by decide +kernel) p173),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior331 : List Block := [⟨2056,2,1548⟩,⟨24597,1,196671⟩]
private def next331 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨33440,1,23024⟩,⟨37920,1,24368⟩,⟨99234,1,223539⟩,⟨99296,1,211248⟩,⟨103714,1,225267⟩,⟨103776,1,212976⟩]
theorem p331 : CoverBook.AtBlocks record.model prior331 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next331) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior331) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior331) (dest:=prior161) (by decide +kernel) p161),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33440,1,23024⟩::prior331) (dest:=prior174) (by decide +kernel) p174),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37920,1,24368⟩::prior331) (dest:=prior175) (by decide +kernel) p175),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨99234,1,223539⟩::prior331) (dest:=prior176) (by decide +kernel) p176),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨99296,1,211248⟩::prior331) (dest:=prior177) (by decide +kernel) p177),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨103714,1,225267⟩::prior331) (dest:=prior178) (by decide +kernel) p178),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨103776,1,212976⟩::prior331) (dest:=prior179) (by decide +kernel) p179),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior332 : List Block := [⟨2056,2,1548⟩,⟨49429,1,119039⟩]
private def next332 : List Block := [⟨5152,1,3888⟩,⟨13346,1,212787⟩,⟨13408,1,225072⟩,⟨70658,1,179971⟩,⟨70720,1,192256⟩,⟨78914,1,122627⟩]
theorem p332 : CoverBook.AtBlocks record.model prior332 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next332) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior332) (dest:=prior162) (by decide +kernel) p162),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13346,1,212787⟩::prior332) (dest:=prior166) (by decide +kernel) p166),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13408,1,225072⟩::prior332) (dest:=prior167) (by decide +kernel) p167),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70658,1,179971⟩::prior332) (dest:=prior180) (by decide +kernel) p180),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70720,1,192256⟩::prior332) (dest:=prior181) (by decide +kernel) p181),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨78914,1,122627⟩::prior332) (dest:=prior182) (by decide +kernel) p182),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior333 : List Block := [⟨2056,2,1548⟩,⟨57365,1,217151⟩]
private def next333 : List Block := [⟨5152,1,3888⟩,⟨5410,1,114675⟩,⟨5472,1,126960⟩,⟨70658,1,179971⟩,⟨70720,1,192256⟩,⟨70978,1,221123⟩]
theorem p333 : CoverBook.AtBlocks record.model prior333 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next333) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior333) (dest:=prior163) (by decide +kernel) p163),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5410,1,114675⟩::prior333) (dest:=prior164) (by decide +kernel) p164),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5472,1,126960⟩::prior333) (dest:=prior165) (by decide +kernel) p165),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70658,1,179971⟩::prior333) (dest:=prior183) (by decide +kernel) p183),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70720,1,192256⟩::prior333) (dest:=prior184) (by decide +kernel) p184),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70978,1,221123⟩::prior333) (dest:=prior185) (by decide +kernel) p185),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior334 : List Block := [⟨2112,2,26112⟩,⟨16661,1,98559⟩]
private def next334 : List Block := [⟨9354,1,211791⟩,⟨9378,1,211827⟩,⟨12810,1,212367⟩,⟨12834,1,212403⟩,⟨42152,1,220028⟩,⟨45608,1,220604⟩,⟨106498,2,122883⟩,⟨107146,1,125391⟩,⟨107170,1,125427⟩,⟨111626,1,126735⟩,⟨111650,1,126771⟩]
theorem p334 : CoverBook.AtBlocks record.model prior334 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 13)) (next:=next334) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9354,1,211791⟩::prior334) (dest:=prior186) (by decide +kernel) p186),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨9378,1,211827⟩::prior334) (dest:=prior186) (by decide +kernel) p186),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨12810,1,212367⟩::prior334) (dest:=prior186) (by decide +kernel) p186),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L28G1x2.act1 SelfS2P1L28G1x2.act2) (prior:=⟨12834,1,212403⟩::prior334) (dest:=prior186) (by decide +kernel) p186),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨42152,1,220028⟩::prior334) (dest:=prior187) (by decide +kernel) p187),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨45608,1,220604⟩::prior334) (dest:=prior187) (by decide +kernel) p187),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨106498,2,122883⟩::prior334) (dest:=prior188) (by decide +kernel) p188),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨107146,1,125391⟩::prior334) (dest:=prior189) (by decide +kernel) p189),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨107170,1,125427⟩::prior334) (dest:=prior189) (by decide +kernel) p189),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨111626,1,126735⟩::prior334) (dest:=prior190) (by decide +kernel) p190),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨111650,1,126771⟩::prior334) (dest:=prior190) (by decide +kernel) p190),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior335 : List Block := [⟨2112,2,26112⟩,⟨24597,1,196671⟩]
private def next335 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1154,1,15171⟩,⟨33928,1,23372⟩,⟨33952,1,23408⟩,⟨66954,1,211855⟩,⟨66978,1,211891⟩,⟨99210,1,223503⟩,⟨99234,1,223539⟩,⟨99752,1,220092⟩]
theorem p335 : CoverBook.AtBlocks record.model prior335 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next335) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior335) (dest:=prior73) (by decide +kernel) p73),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior335) (dest:=prior73) (by decide +kernel) p73),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior335) (dest:=prior121) (by decide +kernel) p121),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33928,1,23372⟩::prior335) (dest:=prior191) (by decide +kernel) p191),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨33952,1,23408⟩::prior335) (dest:=prior191) (by decide +kernel) p191),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66954,1,211855⟩::prior335) (dest:=prior192) (by decide +kernel) p192),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨66978,1,211891⟩::prior335) (dest:=prior192) (by decide +kernel) p192),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨99210,1,223503⟩::prior335) (dest:=prior193) (by decide +kernel) p193),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨99234,1,223539⟩::prior335) (dest:=prior193) (by decide +kernel) p193),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨99752,1,220092⟩::prior335) (dest:=prior194) (by decide +kernel) p194),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior336 : List Block := [⟨2314,2,112335⟩,⟨57365,1,217151⟩]
private def next336 : List Block := [⟨672,1,2544⟩,⟨1184,1,2928⟩,⟨4640,1,3504⟩,⟨5152,1,3888⟩]
theorem p336 : CoverBook.AtBlocks record.model prior336 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next336) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior336) (dest:=prior74) (by decide +kernel) p74),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨1184,1,2928⟩::prior336) (dest:=prior129) (by decide +kernel) p129),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L28G1x2.act1 SelfS2P1L28G1x2.act2) (prior:=⟨4640,1,3504⟩::prior336) (dest:=prior129) (by decide +kernel) p129),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior336) (dest:=prior195) (by decide +kernel) p195),(by simp)⟩)⟩)⟩)⟩)
def prior337 : List Block := [⟨2376,2,124620⟩,⟨57365,1,217151⟩]
private def next337 : List Block := [⟨66178,1,178627⟩,⟨66690,1,179011⟩,⟨70146,1,179587⟩,⟨70658,1,179971⟩]
theorem p337 : CoverBook.AtBlocks record.model prior337 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next337) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66178,1,178627⟩::prior337) (dest:=prior196) (by decide +kernel) p196),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66690,1,179011⟩::prior337) (dest:=prior197) (by decide +kernel) p197),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act1 (prior:=⟨70146,1,179587⟩::prior337) (dest:=prior197) (by decide +kernel) p197),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70658,1,179971⟩::prior337) (dest:=prior198) (by decide +kernel) p198),(by simp)⟩)⟩)⟩)⟩)
def prior338 : List Block := [⟨5122,1,16131⟩,⟨57685,1,176383⟩]
theorem p338 : CoverBook.AtBlocks record.model prior338 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t85.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t85 (by exact fun _ h => h))
def prior339 : List Block := [⟨5122,1,16131⟩,⟨123221,1,12543⟩]
theorem p339 : CoverBook.AtBlocks record.model prior339 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t87.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t87 (by exact fun _ h => h))
def prior340 : List Block := [⟨5128,1,3852⟩,⟨57623,1,188668⟩]
theorem p340 : CoverBook.AtBlocks record.model prior340 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t96.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t96 (by exact fun _ h => h))
def prior341 : List Block := [⟨5128,1,3852⟩,⟨57685,1,176383⟩]
theorem p341 : CoverBook.AtBlocks record.model prior341 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t97.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t97 (by exact fun _ h => h))
def prior342 : List Block := [⟨5128,1,3852⟩,⟨123159,1,24828⟩]
theorem p342 : CoverBook.AtBlocks record.model prior342 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t100.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t100 (by exact fun _ h => h))
def prior343 : List Block := [⟨5128,1,3852⟩,⟨123221,1,12543⟩]
theorem p343 : CoverBook.AtBlocks record.model prior343 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t101.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t101 (by exact fun _ h => h))
def prior344 : List Block := [⟨5184,1,28416⟩,⟨57623,1,188668⟩]
theorem p344 : CoverBook.AtBlocks record.model prior344 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t103.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t103 (by exact fun _ h => h))
def prior345 : List Block := [⟨5184,1,28416⟩,⟨123159,1,24828⟩]
theorem p345 : CoverBook.AtBlocks record.model prior345 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t105.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t105 (by exact fun _ h => h))
def prior346 : List Block := [⟨7178,1,14607⟩,⟨57685,1,176383⟩]
theorem p346 : CoverBook.AtBlocks record.model prior346 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t108.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t108 (by exact fun _ h => h))
def prior347 : List Block := [⟨7178,1,14607⟩,⟨123221,1,12543⟩]
theorem p347 : CoverBook.AtBlocks record.model prior347 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t109.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t109 (by exact fun _ h => h))
def prior348 : List Block := [⟨7208,1,2364⟩,⟨57623,1,188668⟩]
theorem p348 : CoverBook.AtBlocks record.model prior348 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t113.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t113 (by exact fun _ h => h))
def prior349 : List Block := [⟨7208,1,2364⟩,⟨57685,1,176383⟩]
theorem p349 : CoverBook.AtBlocks record.model prior349 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t114.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t114 (by exact fun _ h => h))
def prior350 : List Block := [⟨7208,1,2364⟩,⟨123159,1,24828⟩]
theorem p350 : CoverBook.AtBlocks record.model prior350 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t115.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t115 (by exact fun _ h => h))
def prior351 : List Block := [⟨7208,1,2364⟩,⟨123221,1,12543⟩]
theorem p351 : CoverBook.AtBlocks record.model prior351 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t116.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t116 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis.p351
