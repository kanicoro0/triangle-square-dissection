import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L87Data
import PolygonDissection.ExteriorHeavyParts.S2P2L87GroupedN0G02631793446bCutLocalThin
import PolygonDissection.ExteriorHeavyParts.S2P2L87ZEGT49To86
import PolygonDissection.ExteriorHeavyParts.S2P2L87ZEGT87To118
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L87G1x2x4x8
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior64 : List Block := [⟨962,1,26883⟩,⟨2069,1,99903⟩,⟨122888,2,122892⟩]
theorem p64 : CoverBook.AtBlocks record.model prior64 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t64 (fun _ h => h)
def prior65 : List Block := [⟨1154,1,2883⟩,⟨2389,1,124671⟩,⟨122888,2,122892⟩]
theorem p65 : CoverBook.AtBlocks record.model prior65 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t65 (fun _ h => h)
def prior66 : List Block := [⟨1154,1,2883⟩,⟨8200,2,196620⟩,⟨117077,1,198399⟩]
private def next66 : List Block := [⟨4640,1,3504⟩]
theorem p66 : CoverBook.AtBlocks record.model prior66 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next66) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act2 SelfS2P2L87G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior66) (dest:=prior9) (by decide +kernel) p9),(by simp)⟩)
def prior67 : List Block := [⟨1154,1,2883⟩,⟨8256,2,221184⟩,⟨18717,1,112371⟩]
private def next67 : List Block := [⟨4640,1,3504⟩,⟨102944,1,187824⟩]
theorem p67 : CoverBook.AtBlocks record.model prior67 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next67) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act2 SelfS2P2L87G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior67) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨102944,1,187824⟩::prior67) (dest:=prior15) (by decide +kernel) p15),(by simp)⟩)⟩)
def prior68 : List Block := [⟨1154,1,2883⟩,⟨8256,2,221184⟩,⟨117021,1,222963⟩]
private def next68 : List Block := [⟨4640,1,3504⟩]
theorem p68 : CoverBook.AtBlocks record.model prior68 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next68) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act2 SelfS2P2L87G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior68) (dest:=prior11) (by decide +kernel) p11),(by simp)⟩)
def prior69 : List Block := [⟨1154,1,2883⟩,⟨18717,1,112371⟩,⟨98304,2,184320⟩]
private def next69 : List Block := [⟨4640,1,3504⟩,⟨12896,1,224688⟩]
theorem p69 : CoverBook.AtBlocks record.model prior69 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next69) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act2 SelfS2P2L87G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior69) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act4 SelfS2P2L87G1x2x4x8.act8) (prior:=⟨12896,1,224688⟩::prior69) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)⟩)
def prior70 : List Block := [⟨1154,1,2883⟩,⟨18717,1,112371⟩,⟨106560,2,110592⟩]
private def next70 : List Block := [⟨4640,1,3504⟩]
theorem p70 : CoverBook.AtBlocks record.model prior70 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next70) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act2 SelfS2P2L87G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior70) (dest:=prior13) (by decide +kernel) p13),(by simp)⟩)
def prior71 : List Block := [⟨1154,1,2883⟩,⟨24584,2,208908⟩,⟨100693,1,210687⟩]
theorem p71 : CoverBook.AtBlocks record.model prior71 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t71 (fun _ h => h)
def prior72 : List Block := [⟨1154,1,2883⟩,⟨26973,1,186099⟩,⟨98304,2,184320⟩]
private def next72 : List Block := [⟨4640,1,3504⟩]
theorem p72 : CoverBook.AtBlocks record.model prior72 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next72) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L87G1x2x4x8.act2 SelfS2P2L87G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior72) (dest:=prior14) (by decide +kernel) p14),(by simp)⟩)
def prior73 : List Block := [⟨1154,1,2883⟩,⟨59741,1,165619⟩,⟨65536,2,163840⟩]
theorem p73 : CoverBook.AtBlocks record.model prior73 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t73 (fun _ h => h)
def prior74 : List Block := [⟨1216,1,27456⟩,⟨2327,1,100092⟩,⟨122888,2,122892⟩]
theorem p74 : CoverBook.AtBlocks record.model prior74 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t74 (fun _ h => h)
def prior75 : List Block := [⟨1216,1,27456⟩,⟨8194,2,196611⟩,⟨117021,1,222963⟩]
theorem p75 : CoverBook.AtBlocks record.model prior75 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t75 (fun _ h => h)
def prior76 : List Block := [⟨1216,1,27456⟩,⟨18453,1,112191⟩,⟨98562,2,184515⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t76 (fun _ h => h)
def prior77 : List Block := [⟨2069,1,99903⟩,⟨9354,1,199503⟩,⟨16384,2,12288⟩]
theorem p77 : CoverBook.AtBlocks record.model prior77 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t77 (fun _ h => h)
def prior78 : List Block := [⟨2069,1,99903⟩,⟨9410,1,224067⟩,⟨16648,2,12492⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t78 (fun _ h => h)
def prior79 : List Block := [⟨2069,1,99903⟩,⟨10026,1,197247⟩,⟨16384,2,12288⟩]
theorem p79 : CoverBook.AtBlocks record.model prior79 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t79 (fun _ h => h)
def prior80 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨42442,1,211855⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t80 (fun _ h => h)
def prior81 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨42562,1,209539⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t81 (fun _ h => h)
def prior82 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨66690,1,166723⟩]
theorem p82 : CoverBook.AtBlocks record.model prior82 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t82 (fun _ h => h)
def prior83 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨67338,1,164431⟩]
theorem p83 : CoverBook.AtBlocks record.model prior83 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t83 (fun _ h => h)
def prior84 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨99778,1,179075⟩]
theorem p84 : CoverBook.AtBlocks record.model prior84 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t84 (fun _ h => h)
def prior85 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨99904,1,176768⟩]
theorem p85 : CoverBook.AtBlocks record.model prior85 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t85 (fun _ h => h)
def prior86 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨107202,1,113091⟩]
theorem p86 : CoverBook.AtBlocks record.model prior86 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT49To86.t86 (fun _ h => h)
def prior87 : List Block := [⟨2069,1,99903⟩,⟨16384,2,12288⟩,⟨107466,1,112911⟩]
theorem p87 : CoverBook.AtBlocks record.model prior87 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT87To118.t87 (fun _ h => h)
def prior88 : List Block := [⟨2069,1,99903⟩,⟨16642,2,12483⟩,⟨66752,1,191296⟩]
theorem p88 : CoverBook.AtBlocks record.model prior88 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT87To118.t88 (fun _ h => h)
def prior89 : List Block := [⟨2069,1,99903⟩,⟨16642,2,12483⟩,⟨106560,2,110592⟩]
theorem p89 : CoverBook.AtBlocks record.model prior89 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT87To118.t89 (fun _ h => h)
def prior90 : List Block := [⟨2069,1,99903⟩,⟨16642,2,12483⟩,⟨107208,1,113100⟩]
theorem p90 : CoverBook.AtBlocks record.model prior90 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT87To118.t90 (fun _ h => h)
def prior91 : List Block := [⟨2069,1,99903⟩,⟨16642,2,12483⟩,⟨111688,1,114444⟩]
theorem p91 : CoverBook.AtBlocks record.model prior91 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT87To118.t91 (fun _ h => h)
def prior92 : List Block := [⟨2069,1,99903⟩,⟨17026,1,14787⟩,⟨106824,2,110796⟩]
theorem p92 : CoverBook.AtBlocks record.model prior92 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT87To118.t92 (fun _ h => h)
def prior93 : List Block := [⟨2327,1,100092⟩,⟨5184,1,28416⟩,⟨122888,2,122892⟩]
theorem p93 : CoverBook.AtBlocks record.model prior93 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT87To118.t93 (fun _ h => h)
def prior94 : List Block := [⟨2327,1,100092⟩,⟨16384,2,12288⟩,⟨34368,1,12928⟩]
theorem p94 : CoverBook.AtBlocks record.model prior94 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT87To118.t94 (fun _ h => h)
def prior95 : List Block := [⟨2327,1,100092⟩,⟨16384,2,12288⟩,⟨106560,2,110592⟩]
theorem p95 : CoverBook.AtBlocks record.model prior95 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L87.ZEGT87To118.t95 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L87.Grouped.p95
