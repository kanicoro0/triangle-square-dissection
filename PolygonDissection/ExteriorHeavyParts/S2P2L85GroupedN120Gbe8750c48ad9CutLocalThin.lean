import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L85Data
import PolygonDissection.ExteriorHeavyParts.S2P2L85GroupedN0G33d8962ae075CutLocal
import PolygonDissection.ExteriorHeavyParts.S2P2L85VZEGT113To138
import PolygonDissection.ExteriorHeavyParts.S2P2L85VZEGT139To162
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L85G1x2x4x8
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior120 : List Block := [⟨2069,1,1599⟩,⟨8898,1,223683⟩,⟨16648,2,110796⟩]
theorem p120 : CoverBook.AtBlocks record.model prior120 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t120 (fun _ h => h)
def prior121 : List Block := [⟨2069,1,1599⟩,⟨8898,1,223683⟩,⟨81920,2,176128⟩]
theorem p121 : CoverBook.AtBlocks record.model prior121 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t121 (fun _ h => h)
def prior122 : List Block := [⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨41930,1,178447⟩]
theorem p122 : CoverBook.AtBlocks record.model prior122 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t122 (fun _ h => h)
def prior123 : List Block := [⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨66178,1,166339⟩]
theorem p123 : CoverBook.AtBlocks record.model prior123 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t123 (fun _ h => h)
def prior124 : List Block := [⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨99266,1,211203⟩]
theorem p124 : CoverBook.AtBlocks record.model prior124 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t124 (fun _ h => h)
def prior125 : List Block := [⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨107202,1,113091⟩]
theorem p125 : CoverBook.AtBlocks record.model prior125 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t125 (fun _ h => h)
def prior126 : List Block := [⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨107466,1,14607⟩]
theorem p126 : CoverBook.AtBlocks record.model prior126 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t126 (fun _ h => h)
def prior127 : List Block := [⟨2069,1,1599⟩,⟨16642,2,110787⟩,⟨41640,1,219644⟩]
theorem p127 : CoverBook.AtBlocks record.model prior127 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t127 (fun _ h => h)
def prior128 : List Block := [⟨2069,1,1599⟩,⟨16642,2,110787⟩,⟨66240,1,190912⟩]
private def next128 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨46120,1,220988⟩]
theorem p128 : CoverBook.AtBlocks record.model prior128 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next128) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L85G1x2x4x8.act8 SelfS2P2L85G1x2x4x8.act4) (prior:=⟨5128,1,3852⟩::prior128) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L85G1x2x4x8.act8 (prior:=⟨5152,1,3888⟩::prior128) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨46120,1,220988⟩::prior128) (dest:=prior13) (by decide +kernel) p13),(by simp)⟩)⟩)⟩)
def prior129 : List Block := [⟨2069,1,1599⟩,⟨16642,2,110787⟩,⟨98952,1,186828⟩]
theorem p129 : CoverBook.AtBlocks record.model prior129 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t129 (fun _ h => h)
def prior130 : List Block := [⟨2069,1,1599⟩,⟨16642,2,110787⟩,⟨107208,1,113100⟩]
theorem p130 : CoverBook.AtBlocks record.model prior130 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t130 (fun _ h => h)
def prior131 : List Block := [⟨2069,1,1599⟩,⟨17026,1,14787⟩,⟨65536,2,163840⟩]
theorem p131 : CoverBook.AtBlocks record.model prior131 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t131 (fun _ h => h)
def prior132 : List Block := [⟨2069,1,1599⟩,⟨17026,1,14787⟩,⟨98624,2,209088⟩]
theorem p132 : CoverBook.AtBlocks record.model prior132 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t132 (fun _ h => h)
def prior133 : List Block := [⟨2069,1,1599⟩,⟨17026,1,14787⟩,⟨106560,2,110592⟩]
theorem p133 : CoverBook.AtBlocks record.model prior133 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t133 (fun _ h => h)
def prior134 : List Block := [⟨2069,1,1599⟩,⟨17290,1,112911⟩,⟨40992,2,217136⟩]
theorem p134 : CoverBook.AtBlocks record.model prior134 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t134 (fun _ h => h)
def prior135 : List Block := [⟨2069,1,1599⟩,⟨17290,1,112911⟩,⟨98304,2,184320⟩]
theorem p135 : CoverBook.AtBlocks record.model prior135 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t135 (fun _ h => h)
def prior136 : List Block := [⟨2069,1,1599⟩,⟨17290,1,112911⟩,⟨106560,2,110592⟩]
theorem p136 : CoverBook.AtBlocks record.model prior136 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t136 (fun _ h => h)
def prior137 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨66240,1,190912⟩]
private def next137 : List Block := [⟨33032,2,118988⟩,⟨33056,2,119024⟩,⟨38184,1,122876⟩]
theorem p137 : CoverBook.AtBlocks record.model prior137 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 8)) (next:=next137) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P2L85G1x2x4x8.act1 SelfS2P2L85G1x2x4x8.act8) SelfS2P2L85G1x2x4x8.act4) (prior:=⟨33032,2,118988⟩::prior137) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L85G1x2x4x8.act1 SelfS2P2L85G1x2x4x8.act8) (prior:=⟨33056,2,119024⟩::prior137) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L85G1x2x4x8.act1 SelfS2P2L85G1x2x4x8.act4) (prior:=⟨38184,1,122876⟩::prior137) (dest:=prior14) (by decide +kernel) p14),(by simp)⟩)⟩)⟩)
def prior138 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨98952,1,186828⟩]
theorem p138 : CoverBook.AtBlocks record.model prior138 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT113To138.t138 (fun _ h => h)
def prior139 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨99272,1,211212⟩]
theorem p139 : CoverBook.AtBlocks record.model prior139 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT139To162.t139 (fun _ h => h)
def prior140 : List Block := [⟨2069,1,1599⟩,⟨25226,1,211407⟩,⟨98304,2,184320⟩]
theorem p140 : CoverBook.AtBlocks record.model prior140 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT139To162.t140 (fun _ h => h)
def prior141 : List Block := [⟨2069,1,1599⟩,⟨25226,1,211407⟩,⟨98624,2,209088⟩]
theorem p141 : CoverBook.AtBlocks record.model prior141 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT139To162.t141 (fun _ h => h)
def prior142 : List Block := [⟨2069,1,1599⟩,⟨25546,1,186639⟩,⟨65536,2,163840⟩]
theorem p142 : CoverBook.AtBlocks record.model prior142 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT139To162.t142 (fun _ h => h)
def prior143 : List Block := [⟨2069,1,1599⟩,⟨25546,1,186639⟩,⟨98304,2,184320⟩]
theorem p143 : CoverBook.AtBlocks record.model prior143 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT139To162.t143 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped.p143
