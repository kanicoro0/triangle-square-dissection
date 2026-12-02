import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L85Data
import PolygonDissection.ExteriorHeavyParts.S2P2L85GroupedN0G33d8962ae075CutLocal
import PolygonDissection.ExteriorHeavyParts.S2P2L85VZEGT113To138
import PolygonDissection.ExteriorHeavyParts.S2P2L85VZEGT83To112
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L85G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior96 : List Block := [⟨1154,1,2883⟩,⟨18717,1,112371⟩,⟨106560,2,110592⟩]
private def next96 : List Block := [⟨4640,1,3504⟩]
theorem p96 : CoverBook.AtBlocks record.model prior96 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next96) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L85G1x2x4x8.act2 SelfS2P2L85G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior96) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)
def prior97 : List Block := [⟨1154,1,2883⟩,⟨24584,2,208908⟩,⟨100693,1,210687⟩]
theorem p97 : CoverBook.AtBlocks record.model prior97 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t97 (fun _ h => h)
def prior98 : List Block := [⟨1154,1,2883⟩,⟨26973,1,186099⟩,⟨98304,2,184320⟩]
private def next98 : List Block := [⟨4640,1,3504⟩]
theorem p98 : CoverBook.AtBlocks record.model prior98 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next98) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L85G1x2x4x8.act2 SelfS2P2L85G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior98) (dest:=prior8) (by decide +kernel) p8),(by simp)⟩)
def prior99 : List Block := [⟨1154,1,2883⟩,⟨59741,1,165619⟩,⟨65536,2,163840⟩]
theorem p99 : CoverBook.AtBlocks record.model prior99 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t99 (fun _ h => h)
def prior100 : List Block := [⟨1216,1,27456⟩,⟨2327,1,100092⟩,⟨122888,2,122892⟩]
theorem p100 : CoverBook.AtBlocks record.model prior100 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t100 (fun _ h => h)
def prior101 : List Block := [⟨1216,1,27456⟩,⟨8194,2,196611⟩,⟨117021,1,222963⟩]
theorem p101 : CoverBook.AtBlocks record.model prior101 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t101 (fun _ h => h)
def prior102 : List Block := [⟨1216,1,27456⟩,⟨16642,2,110787⟩,⟨100373,1,185919⟩]
theorem p102 : CoverBook.AtBlocks record.model prior102 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t102 (fun _ h => h)
def prior103 : List Block := [⟨1216,1,27456⟩,⟨18453,1,13887⟩,⟨65536,2,163840⟩]
theorem p103 : CoverBook.AtBlocks record.model prior103 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t103 (fun _ h => h)
def prior104 : List Block := [⟨1802,1,98895⟩,⟨10293,1,198159⟩,⟨16384,2,12288⟩]
theorem p104 : CoverBook.AtBlocks record.model prior104 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t104 (fun _ h => h)
def prior105 : List Block := [⟨1802,1,98895⟩,⟨16384,2,12288⟩,⟨67605,1,165439⟩]
theorem p105 : CoverBook.AtBlocks record.model prior105 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t105 (fun _ h => h)
def prior106 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨24904,2,184524⟩]
theorem p106 : CoverBook.AtBlocks record.model prior106 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t106 (fun _ h => h)
def prior107 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨57672,2,164044⟩]
theorem p107 : CoverBook.AtBlocks record.model prior107 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t107 (fun _ h => h)
def prior108 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨90440,2,20684⟩]
theorem p108 : CoverBook.AtBlocks record.model prior108 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t108 (fun _ h => h)
def prior109 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨114952,2,221388⟩]
theorem p109 : CoverBook.AtBlocks record.model prior109 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t109 (fun _ h => h)
def prior110 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨17032,1,14796⟩]
theorem p110 : CoverBook.AtBlocks record.model prior110 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t110 (fun _ h => h)
def prior111 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨82888,1,219404⟩]
theorem p111 : CoverBook.AtBlocks record.model prior111 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t111 (fun _ h => h)
def prior112 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨115624,1,223548⟩]
theorem p112 : CoverBook.AtBlocks record.model prior112 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT83To112.t112 (fun _ h => h)
def prior113 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨115656,1,198924⟩]
theorem p113 : CoverBook.AtBlocks record.model prior113 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t113 (fun _ h => h)
def prior114 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨17290,1,112911⟩]
theorem p114 : CoverBook.AtBlocks record.model prior114 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t114 (fun _ h => h)
def prior115 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨82562,1,178627⟩]
theorem p115 : CoverBook.AtBlocks record.model prior115 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t115 (fun _ h => h)
def prior116 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨115594,1,223503⟩]
theorem p116 : CoverBook.AtBlocks record.model prior116 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t116 (fun _ h => h)
def prior117 : List Block := [⟨2069,1,1599⟩,⟨8842,1,199119⟩,⟨16384,2,12288⟩]
theorem p117 : CoverBook.AtBlocks record.model prior117 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t117 (fun _ h => h)
def prior118 : List Block := [⟨2069,1,1599⟩,⟨8842,1,199119⟩,⟨82240,2,217280⟩]
theorem p118 : CoverBook.AtBlocks record.model prior118 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t118 (fun _ h => h)
def prior119 : List Block := [⟨2069,1,1599⟩,⟨8842,1,199119⟩,⟨115008,2,196800⟩]
theorem p119 : CoverBook.AtBlocks record.model prior119 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t119 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped.p119
