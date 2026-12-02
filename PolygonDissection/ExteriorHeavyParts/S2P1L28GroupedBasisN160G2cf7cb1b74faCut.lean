import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT128To159
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT160To191
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT192To220
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT64To95
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L28G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior160 : List Block := [⟨2056,2,1548⟩,⟨5152,1,3888⟩,⟨16661,1,98559⟩]
theorem p160 : CoverBook.AtBlocks record.model prior160 :=
  FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (dest:=HeavyS2P1L28.HZEGT64To95.t88.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t88 (by exact fun _ h => h))
def prior161 : List Block := [⟨2056,2,1548⟩,⟨5152,1,3888⟩,⟨24597,1,196671⟩]
theorem p161 : CoverBook.AtBlocks record.model prior161 :=
  FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (dest:=HeavyS2P1L28.HZEGT64To95.t91.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t91 (by exact fun _ h => h))
def prior162 : List Block := [⟨2056,2,1548⟩,⟨5152,1,3888⟩,⟨49429,1,119039⟩]
theorem p162 : CoverBook.AtBlocks record.model prior162 :=
  FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (dest:=HeavyS2P1L28.HZEGT64To95.t94.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t94 (by exact fun _ h => h))
def prior163 : List Block := [⟨2056,2,1548⟩,⟨5152,1,3888⟩,⟨57365,1,217151⟩]
theorem p163 : CoverBook.AtBlocks record.model prior163 :=
  FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (dest:=HeavyS2P1L28.HZEGT64To95.t95.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t95 (by exact fun _ h => h))
def prior164 : List Block := [⟨2056,2,1548⟩,⟨5410,1,114675⟩,⟨57365,1,217151⟩]
theorem p164 : CoverBook.AtBlocks record.model prior164 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t74.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t74 (by exact fun _ h => h))
def prior165 : List Block := [⟨2056,2,1548⟩,⟨5472,1,126960⟩,⟨57365,1,217151⟩]
private def next165 : List Block := [⟨66178,1,178627⟩]
theorem p165 : CoverBook.AtBlocks record.model prior165 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next165) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66178,1,178627⟩::prior165) (dest:=prior25) (by decide +kernel) p25),(by simp)⟩)
def prior166 : List Block := [⟨2056,2,1548⟩,⟨13346,1,212787⟩,⟨49429,1,119039⟩]
theorem p166 : CoverBook.AtBlocks record.model prior166 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t75.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t75 (by exact fun _ h => h))
def prior167 : List Block := [⟨2056,2,1548⟩,⟨13408,1,225072⟩,⟨49429,1,119039⟩]
private def next167 : List Block := [⟨66178,1,178627⟩]
theorem p167 : CoverBook.AtBlocks record.model prior167 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next167) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66178,1,178627⟩::prior167) (dest:=prior28) (by decide +kernel) p28),(by simp)⟩)
def prior168 : List Block := [⟨2056,2,1548⟩,⟨16661,1,98559⟩,⟨33440,1,23024⟩]
theorem p168 : CoverBook.AtBlocks record.model prior168 :=
  FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (dest:=HeavyS2P1L28.HZEGT128To159.t148.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t148 (by exact fun _ h => h))
def prior169 : List Block := [⟨2056,2,1548⟩,⟨16661,1,98559⟩,⟨37920,1,24368⟩]
theorem p169 : CoverBook.AtBlocks record.model prior169 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT128To159.t152.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t152 (by exact fun _ h => h))
def prior170 : List Block := [⟨2056,2,1548⟩,⟨16661,1,98559⟩,⟨107170,1,125427⟩]
private def next170 : List Block := [⟨5184,1,28416⟩]
theorem p170 : CoverBook.AtBlocks record.model prior170 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next170) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior170) (dest:=prior23) (by decide +kernel) p23),(by simp)⟩)
def prior171 : List Block := [⟨2056,2,1548⟩,⟨16661,1,98559⟩,⟨107232,1,113136⟩]
theorem p171 : CoverBook.AtBlocks record.model prior171 :=
  FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (dest:=HeavyS2P1L28.HZEGT128To159.t155.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t155 (by exact fun _ h => h))
def prior172 : List Block := [⟨2056,2,1548⟩,⟨16661,1,98559⟩,⟨111650,1,126771⟩]
theorem p172 : CoverBook.AtBlocks record.model prior172 :=
  FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (dest:=HeavyS2P1L28.HZEGT128To159.t157.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t157 (by exact fun _ h => h))
def prior173 : List Block := [⟨2056,2,1548⟩,⟨16661,1,98559⟩,⟨111712,1,114480⟩]
theorem p173 : CoverBook.AtBlocks record.model prior173 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t76.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t76 (by exact fun _ h => h))
def prior174 : List Block := [⟨2056,2,1548⟩,⟨24597,1,196671⟩,⟨33440,1,23024⟩]
theorem p174 : CoverBook.AtBlocks record.model prior174 :=
  FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (dest:=HeavyS2P1L28.HZEGT160To191.t186.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t186 (by exact fun _ h => h))
def prior175 : List Block := [⟨2056,2,1548⟩,⟨24597,1,196671⟩,⟨37920,1,24368⟩]
theorem p175 : CoverBook.AtBlocks record.model prior175 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t190.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t190 (by exact fun _ h => h))
def prior176 : List Block := [⟨2056,2,1548⟩,⟨24597,1,196671⟩,⟨99234,1,223539⟩]
private def next176 : List Block := [⟨5184,1,28416⟩]
theorem p176 : CoverBook.AtBlocks record.model prior176 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next176) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior176) (dest:=prior24) (by decide +kernel) p24),(by simp)⟩)
def prior177 : List Block := [⟨2056,2,1548⟩,⟨24597,1,196671⟩,⟨99296,1,211248⟩]
private def next177 : List Block := [⟨5122,1,16131⟩]
theorem p177 : CoverBook.AtBlocks record.model prior177 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next177) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,16131⟩::prior177) (dest:=prior22) (by decide +kernel) p22),(by simp)⟩)
def prior178 : List Block := [⟨2056,2,1548⟩,⟨24597,1,196671⟩,⟨103714,1,225267⟩]
private def next178 : List Block := [⟨704,1,27072⟩]
theorem p178 : CoverBook.AtBlocks record.model prior178 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next178) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior178) (dest:=prior5) (by decide +kernel) p5),(by simp)⟩)
def prior179 : List Block := [⟨2056,2,1548⟩,⟨24597,1,196671⟩,⟨103776,1,212976⟩]
private def next179 : List Block := [⟨642,1,14787⟩]
theorem p179 : CoverBook.AtBlocks record.model prior179 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next179) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior179) (dest:=prior2) (by decide +kernel) p2),(by simp)⟩)
def prior180 : List Block := [⟨2056,2,1548⟩,⟨49429,1,119039⟩,⟨70658,1,179971⟩]
theorem p180 : CoverBook.AtBlocks record.model prior180 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t202.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t202 (by exact fun _ h => h))
def prior181 : List Block := [⟨2056,2,1548⟩,⟨49429,1,119039⟩,⟨70720,1,192256⟩]
private def next181 : List Block := [⟨8194,2,208899⟩,⟨8866,1,211443⟩]
theorem p181 : CoverBook.AtBlocks record.model prior181 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next181) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,208899⟩::prior181) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8866,1,211443⟩::prior181) (dest:=prior27) (by decide +kernel) p27),(by simp)⟩)⟩)
def prior182 : List Block := [⟨2056,2,1548⟩,⟨49429,1,119039⟩,⟨78914,1,122627⟩]
theorem p182 : CoverBook.AtBlocks record.model prior182 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t77.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t77 (by exact fun _ h => h))
def prior183 : List Block := [⟨2056,2,1548⟩,⟨57365,1,217151⟩,⟨70658,1,179971⟩]
theorem p183 : CoverBook.AtBlocks record.model prior183 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t210.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t210 (by exact fun _ h => h))
def prior184 : List Block := [⟨2056,2,1548⟩,⟨57365,1,217151⟩,⟨70720,1,192256⟩]
private def next184 : List Block := [⟨258,2,110787⟩,⟨930,1,112947⟩]
theorem p184 : CoverBook.AtBlocks record.model prior184 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next184) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,110787⟩::prior184) (dest:=prior0) (by decide +kernel) p0),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨930,1,112947⟩::prior184) (dest:=prior8) (by decide +kernel) p8),(by simp)⟩)⟩)
def prior185 : List Block := [⟨2056,2,1548⟩,⟨57365,1,217151⟩,⟨70978,1,221123⟩]
theorem p185 : CoverBook.AtBlocks record.model prior185 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t78.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t78 (by exact fun _ h => h))
def prior186 : List Block := [⟨2112,2,26112⟩,⟨9354,1,211791⟩,⟨16661,1,98559⟩]
theorem p186 : CoverBook.AtBlocks record.model prior186 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t79.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t79 (by exact fun _ h => h))
def prior187 : List Block := [⟨2112,2,26112⟩,⟨16661,1,98559⟩,⟨42152,1,220028⟩]
theorem p187 : CoverBook.AtBlocks record.model prior187 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t80.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t80 (by exact fun _ h => h))
def prior188 : List Block := [⟨2112,2,26112⟩,⟨16661,1,98559⟩,⟨106498,2,122883⟩]
private def next188 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p188 : CoverBook.AtBlocks record.model prior188 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next188) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior188) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨672,1,2544⟩::prior188) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)⟩)
def prior189 : List Block := [⟨2112,2,26112⟩,⟨16661,1,98559⟩,⟨107146,1,125391⟩]
private def next189 : List Block := [⟨5152,1,3888⟩]
theorem p189 : CoverBook.AtBlocks record.model prior189 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next189) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior189) (dest:=prior29) (by decide +kernel) p29),(by simp)⟩)
def prior190 : List Block := [⟨2112,2,26112⟩,⟨16661,1,98559⟩,⟨111626,1,126735⟩]
theorem p190 : CoverBook.AtBlocks record.model prior190 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT128To159.t157.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t157 (by exact fun _ h => h))
def prior191 : List Block := [⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨33928,1,23372⟩]
theorem p191 : CoverBook.AtBlocks record.model prior191 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t187.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t187 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis.p191
