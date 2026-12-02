import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT160To191
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT192To220
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT64To95
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT96To127
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L28G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior192 : List Block := [⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨66954,1,211855⟩]
theorem p192 : CoverBook.AtBlocks record.model prior192 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT160To191.t191.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT160To191.t191 (by exact fun _ h => h))
def prior193 : List Block := [⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨99210,1,223503⟩]
private def next193 : List Block := [⟨5152,1,3888⟩]
theorem p193 : CoverBook.AtBlocks record.model prior193 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next193) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (prior:=⟨5152,1,3888⟩::prior193) (dest:=prior30) (by decide +kernel) p30),(by simp)⟩)
def prior194 : List Block := [⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨99752,1,220092⟩]
theorem p194 : CoverBook.AtBlocks record.model prior194 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t81.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t81 (by exact fun _ h => h))
def prior195 : List Block := [⟨2314,2,112335⟩,⟨5152,1,3888⟩,⟨57365,1,217151⟩]
theorem p195 : CoverBook.AtBlocks record.model prior195 :=
  FamilyAction.fromSubset SelfS2P1L28G1x2.act2 (dest:=HeavyS2P1L28.HZEGT64To95.t95.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t95 (by exact fun _ h => h))
def prior196 : List Block := [⟨2376,2,124620⟩,⟨57365,1,217151⟩,⟨66178,1,178627⟩]
theorem p196 : CoverBook.AtBlocks record.model prior196 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t208.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t208 (by exact fun _ h => h))
def prior197 : List Block := [⟨2376,2,124620⟩,⟨57365,1,217151⟩,⟨66690,1,179011⟩]
theorem p197 : CoverBook.AtBlocks record.model prior197 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t209.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t209 (by exact fun _ h => h))
def prior198 : List Block := [⟨2376,2,124620⟩,⟨57365,1,217151⟩,⟨70658,1,179971⟩]
theorem p198 : CoverBook.AtBlocks record.model prior198 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t210.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t210 (by exact fun _ h => h))
def prior199 : List Block := [⟨2728,1,4092⟩,⟨24597,1,196671⟩,⟨32768,2,20480⟩]
theorem p199 : CoverBook.AtBlocks record.model prior199 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior200 : List Block := [⟨3266,1,23875⟩,⟨24597,1,196671⟩,⟨32768,2,20480⟩]
theorem p200 : CoverBook.AtBlocks record.model prior200 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior201 : List Block := [⟨3624,1,1212⟩,⟨24597,1,196671⟩,⟨32768,2,20480⟩]
theorem p201 : CoverBook.AtBlocks record.model prior201 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior202 : List Block := [⟨5122,1,16131⟩,⟨8200,2,196620⟩,⟨117077,1,210687⟩]
theorem p202 : CoverBook.AtBlocks record.model prior202 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t86.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t86 (by exact fun _ h => h))
def prior203 : List Block := [⟨5122,1,16131⟩,⟨16661,1,98559⟩,⟨108616,2,112140⟩]
theorem p203 : CoverBook.AtBlocks record.model prior203 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t82.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t82 (by exact fun _ h => h))
def prior204 : List Block := [⟨5122,1,16131⟩,⟨24597,1,196671⟩,⟨100680,2,210636⟩]
theorem p204 : CoverBook.AtBlocks record.model prior204 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t83.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t83 (by exact fun _ h => h))
def prior205 : List Block := [⟨5122,1,16131⟩,⟨41288,2,176332⟩,⟨83989,1,165439⟩]
theorem p205 : CoverBook.AtBlocks record.model prior205 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t84.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t84 (by exact fun _ h => h))
def prior206 : List Block := [⟨5122,1,16131⟩,⟨59741,1,177907⟩,⟨65536,2,163840⟩]
theorem p206 : CoverBook.AtBlocks record.model prior206 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t220.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t220 (by exact fun _ h => h))
def prior207 : List Block := [⟨5128,1,3852⟩,⟨8194,2,208899⟩,⟨49429,1,119039⟩]
theorem p207 : CoverBook.AtBlocks record.model prior207 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t94.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t94 (by exact fun _ h => h))
def prior208 : List Block := [⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨117015,1,222972⟩]
theorem p208 : CoverBook.AtBlocks record.model prior208 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t99.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t99 (by exact fun _ h => h))
def prior209 : List Block := [⟨5128,1,3852⟩,⟨8256,2,221184⟩,⟨49429,1,119039⟩]
theorem p209 : CoverBook.AtBlocks record.model prior209 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t94.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t94 (by exact fun _ h => h))
def prior210 : List Block := [⟨5128,1,3852⟩,⟨10274,2,210483⟩,⟨49429,1,119039⟩]
theorem p210 : CoverBook.AtBlocks record.model prior210 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t94.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t94 (by exact fun _ h => h))
def prior211 : List Block := [⟨5128,1,3852⟩,⟨10336,2,222768⟩,⟨49429,1,119039⟩]
theorem p211 : CoverBook.AtBlocks record.model prior211 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t94.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t94 (by exact fun _ h => h))
def prior212 : List Block := [⟨5128,1,3852⟩,⟨16661,1,98559⟩,⟨106498,2,122883⟩]
theorem p212 : CoverBook.AtBlocks record.model prior212 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t88.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t88 (by exact fun _ h => h))
def prior213 : List Block := [⟨5128,1,3852⟩,⟨18453,1,1599⟩,⟨66240,1,190912⟩]
theorem p213 : CoverBook.AtBlocks record.model prior213 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t89.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t89 (by exact fun _ h => h))
def prior214 : List Block := [⟨5128,1,3852⟩,⟨18711,1,112380⟩,⟨40992,2,217136⟩]
theorem p214 : CoverBook.AtBlocks record.model prior214 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t90.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t90 (by exact fun _ h => h))
def prior215 : List Block := [⟨5128,1,3852⟩,⟨24597,1,196671⟩,⟨98562,2,221379⟩]
theorem p215 : CoverBook.AtBlocks record.model prior215 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t91.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t91 (by exact fun _ h => h))
def prior216 : List Block := [⟨5128,1,3852⟩,⟨24597,1,196671⟩,⟨100642,2,222963⟩]
theorem p216 : CoverBook.AtBlocks record.model prior216 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t91.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t91 (by exact fun _ h => h))
def prior217 : List Block := [⟨5128,1,3852⟩,⟨26647,1,210492⟩,⟨33056,2,119024⟩]
theorem p217 : CoverBook.AtBlocks record.model prior217 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t92.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t92 (by exact fun _ h => h))
def prior218 : List Block := [⟨5128,1,3852⟩,⟨26677,1,198159⟩,⟨32768,2,20480⟩]
theorem p218 : CoverBook.AtBlocks record.model prior218 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior219 : List Block := [⟨5128,1,3852⟩,⟨26709,1,222783⟩,⟨33056,2,119024⟩]
theorem p219 : CoverBook.AtBlocks record.model prior219 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t93.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t93 (by exact fun _ h => h))
def prior220 : List Block := [⟨5128,1,3852⟩,⟨49429,1,119039⟩,⟨67586,2,177667⟩]
theorem p220 : CoverBook.AtBlocks record.model prior220 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t94.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t94 (by exact fun _ h => h))
def prior221 : List Block := [⟨5128,1,3852⟩,⟨49429,1,119039⟩,⟨67648,2,189952⟩]
theorem p221 : CoverBook.AtBlocks record.model prior221 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t94.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t94 (by exact fun _ h => h))
def prior222 : List Block := [⟨5128,1,3852⟩,⟨57365,1,217151⟩,⟨67648,2,189952⟩]
theorem p222 : CoverBook.AtBlocks record.model prior222 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t95.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t95 (by exact fun _ h => h))
def prior223 : List Block := [⟨5184,1,28416⟩,⟨16661,1,98559⟩,⟨106498,2,122883⟩]
theorem p223 : CoverBook.AtBlocks record.model prior223 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT96To127.t104.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT96To127.t104 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis.p223
