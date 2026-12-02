import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L85Data
import PolygonDissection.ExteriorHeavyParts.S2P2L85GroupedN0G33d8962ae075CutLocal
import PolygonDissection.ExteriorHeavyParts.S2P2L85VZEGT163To187
import PolygonDissection.ExteriorHeavyParts.S2P2L85VZEGT188To251
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L85G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior168 : List Block := [⟨8194,2,196611⟩,⟨18453,1,13887⟩,⟨67016,1,224140⟩]
theorem p168 : CoverBook.AtBlocks record.model prior168 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t168 (fun _ h => h)
def prior169 : List Block := [⟨8194,2,196611⟩,⟨18453,1,13887⟩,⟨98624,2,209088⟩]
theorem p169 : CoverBook.AtBlocks record.model prior169 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t169 (fun _ h => h)
def prior170 : List Block := [⟨8194,2,196611⟩,⟨18453,1,13887⟩,⟨99272,1,211212⟩]
theorem p170 : CoverBook.AtBlocks record.model prior170 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t170 (fun _ h => h)
def prior171 : List Block := [⟨8194,2,196611⟩,⟨18453,1,13887⟩,⟨99752,1,220092⟩]
theorem p171 : CoverBook.AtBlocks record.model prior171 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t171 (fun _ h => h)
def prior172 : List Block := [⟨8194,2,196611⟩,⟨18453,1,13887⟩,⟨103752,1,212940⟩]
private def next172 : List Block := [⟨672,1,2544⟩]
theorem p172 : CoverBook.AtBlocks record.model prior172 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next172) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L85G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior172) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior173 : List Block := [⟨8194,2,196611⟩,⟨21512,1,16140⟩,⟨100693,1,210687⟩]
theorem p173 : CoverBook.AtBlocks record.model prior173 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t173 (fun _ h => h)
def prior174 : List Block := [⟨8256,2,221184⟩,⟨17290,1,112911⟩,⟨100373,1,185919⟩]
theorem p174 : CoverBook.AtBlocks record.model prior174 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t174 (fun _ h => h)
def prior175 : List Block := [⟨8256,2,221184⟩,⟨18711,1,112380⟩,⟨98952,1,186828⟩]
theorem p175 : CoverBook.AtBlocks record.model prior175 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t175 (fun _ h => h)
def prior176 : List Block := [⟨8256,2,221184⟩,⟨18711,1,112380⟩,⟨99464,1,187212⟩]
theorem p176 : CoverBook.AtBlocks record.model prior176 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t176 (fun _ h => h)
def prior177 : List Block := [⟨8898,1,223683⟩,⟨16648,2,110796⟩,⟨100373,1,185919⟩]
theorem p177 : CoverBook.AtBlocks record.model prior177 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t177 (fun _ h => h)
def prior178 : List Block := [⟨8898,1,223683⟩,⟨18717,1,112371⟩,⟨98304,2,184320⟩]
theorem p178 : CoverBook.AtBlocks record.model prior178 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t178 (fun _ h => h)
def prior179 : List Block := [⟨9354,1,199503⟩,⟨16384,2,12288⟩,⟨67605,1,165439⟩]
theorem p179 : CoverBook.AtBlocks record.model prior179 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t179 (fun _ h => h)
def prior180 : List Block := [⟨9354,1,199503⟩,⟨16672,2,110832⟩,⟨100373,1,185919⟩]
theorem p180 : CoverBook.AtBlocks record.model prior180 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t180 (fun _ h => h)
def prior181 : List Block := [⟨9410,1,224067⟩,⟨18717,1,112371⟩,⟨98304,2,184320⟩]
theorem p181 : CoverBook.AtBlocks record.model prior181 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t181 (fun _ h => h)
def prior182 : List Block := [⟨9674,1,191375⟩,⟨18453,1,13887⟩,⟨65536,2,163840⟩]
theorem p182 : CoverBook.AtBlocks record.model prior182 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t182 (fun _ h => h)
def prior183 : List Block := [⟨10263,1,198204⟩,⟨16384,2,12288⟩,⟨34248,1,113548⟩]
theorem p183 : CoverBook.AtBlocks record.model prior183 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t183 (fun _ h => h)
def prior184 : List Block := [⟨10263,1,198204⟩,⟨16384,2,12288⟩,⟨66696,1,166732⟩]
theorem p184 : CoverBook.AtBlocks record.model prior184 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t184 (fun _ h => h)
def prior185 : List Block := [⟨10263,1,198204⟩,⟨16384,2,12288⟩,⟨99272,1,211212⟩]
theorem p185 : CoverBook.AtBlocks record.model prior185 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t185 (fun _ h => h)
def prior186 : List Block := [⟨10263,1,198204⟩,⟨16384,2,12288⟩,⟨99904,1,176768⟩]
theorem p186 : CoverBook.AtBlocks record.model prior186 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t186 (fun _ h => h)
def prior187 : List Block := [⟨10325,1,222783⟩,⟨16642,2,110787⟩,⟨33928,1,23372⟩]
theorem p187 : CoverBook.AtBlocks record.model prior187 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT163To187.t187 (fun _ h => h)
def prior188 : List Block := [⟨10325,1,222783⟩,⟨16642,2,110787⟩,⟨66696,1,166732⟩]
theorem p188 : CoverBook.AtBlocks record.model prior188 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT188To251.t188 (fun _ h => h)
def prior189 : List Block := [⟨10325,1,222783⟩,⟨16642,2,110787⟩,⟨98952,1,186828⟩]
theorem p189 : CoverBook.AtBlocks record.model prior189 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT188To251.t189 (fun _ h => h)
def prior190 : List Block := [⟨10325,1,222783⟩,⟨17290,1,112911⟩,⟨98304,2,184320⟩]
theorem p190 : CoverBook.AtBlocks record.model prior190 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT188To251.t190 (fun _ h => h)
def prior191 : List Block := [⟨16384,2,12288⟩,⟨34242,1,113539⟩,⟨67605,1,165439⟩]
theorem p191 : CoverBook.AtBlocks record.model prior191 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT188To251.t191 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped.p191
