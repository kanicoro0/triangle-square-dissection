import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L158Data
import PolygonDissection.ExteriorHeavyParts.S2P1L158GroupedN0G02631793446bCutLocal
import PolygonDissection.ExteriorHeavyParts.S2P1L158ZEGT126To174
import PolygonDissection.ExteriorHeavyParts.S2P1L158ZEGT88To125
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L158G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior96 : List Block := [⟨642,1,2499⟩,⟨57365,1,208959⟩,⟨198984,2,210636⟩]
theorem p96 : CoverBook.AtBlocks record.model prior96 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t96 (fun _ h => h)
def prior97 : List Block := [⟨642,1,2499⟩,⟨59741,1,186099⟩,⟨196608,2,184320⟩]
theorem p97 : CoverBook.AtBlocks record.model prior97 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t97 (fun _ h => h)
def prior98 : List Block := [⟨642,1,2499⟩,⟨106824,2,164044⟩,⟨149525,1,165439⟩]
theorem p98 : CoverBook.AtBlocks record.model prior98 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t98 (fun _ h => h)
def prior99 : List Block := [⟨642,1,2499⟩,⟨125277,1,165619⟩,⟨131072,2,163840⟩]
theorem p99 : CoverBook.AtBlocks record.model prior99 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t99 (fun _ h => h)
def prior100 : List Block := [⟨704,1,27072⟩,⟨2050,2,1539⟩,⟨16661,1,98559⟩]
theorem p100 : CoverBook.AtBlocks record.model prior100 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t100 (fun _ h => h)
def prior101 : List Block := [⟨704,1,27072⟩,⟨2050,2,1539⟩,⟨24597,1,196671⟩]
private def next101 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨234792,1,225276⟩]
theorem p101 : CoverBook.AtBlocks record.model prior101 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next101) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior101) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior101) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234792,1,225276⟩::prior101) (dest:=prior5) (by decide +kernel) p5),(by simp)⟩)⟩)⟩)
def prior102 : List Block := [⟨704,1,27072⟩,⟨2050,2,1539⟩,⟨253973,1,122943⟩]
theorem p102 : CoverBook.AtBlocks record.model prior102 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t102 (fun _ h => h)
def prior103 : List Block := [⟨704,1,27072⟩,⟨8194,2,196611⟩,⟨18453,1,1599⟩]
private def next103 : List Block := [⟨229640,2,221388⟩,⟨229664,2,221424⟩,⟨234792,1,225276⟩]
theorem p103 : CoverBook.AtBlocks record.model prior103 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 8)) (next:=next103) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨229640,2,221388⟩::prior103) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨229664,2,221424⟩::prior103) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234792,1,225276⟩::prior103) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)⟩)⟩)
def prior104 : List Block := [⟨704,1,27072⟩,⟨8194,2,196611⟩,⟨248093,1,222963⟩]
theorem p104 : CoverBook.AtBlocks record.model prior104 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t104 (fun _ h => h)
def prior105 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨106762,2,188623⟩]
theorem p105 : CoverBook.AtBlocks record.model prior105 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t105 (fun _ h => h)
def prior106 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨131072,2,163840⟩]
theorem p106 : CoverBook.AtBlocks record.model prior106 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t106 (fun _ h => h)
def prior107 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨229634,2,221379⟩]
theorem p107 : CoverBook.AtBlocks record.model prior107 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t107 (fun _ h => h)
def prior108 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨237570,2,122883⟩]
theorem p108 : CoverBook.AtBlocks record.model prior108 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t108 (fun _ h => h)
def prior109 : List Block := [⟨704,1,27072⟩,⟨18453,1,1599⟩,⟨237834,2,24783⟩]
theorem p109 : CoverBook.AtBlocks record.model prior109 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t109 (fun _ h => h)
def prior110 : List Block := [⟨704,1,27072⟩,⟨18711,1,100092⟩,⟨237576,2,122892⟩]
theorem p110 : CoverBook.AtBlocks record.model prior110 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t110 (fun _ h => h)
def prior111 : List Block := [⟨906,1,100623⟩,⟨2080,2,1584⟩,⟨253973,1,122943⟩]
theorem p111 : CoverBook.AtBlocks record.model prior111 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t111 (fun _ h => h)
def prior112 : List Block := [⟨906,1,100623⟩,⟨2112,2,26112⟩,⟨253973,1,122943⟩]
theorem p112 : CoverBook.AtBlocks record.model prior112 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t112 (fun _ h => h)
def prior113 : List Block := [⟨906,1,100623⟩,⟨32768,2,12288⟩,⟨223317,1,112191⟩]
theorem p113 : CoverBook.AtBlocks record.model prior113 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t113 (fun _ h => h)
def prior114 : List Block := [⟨962,1,125187⟩,⟨2056,2,1548⟩,⟨57365,1,208959⟩]
theorem p114 : CoverBook.AtBlocks record.model prior114 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t114 (fun _ h => h)
def prior115 : List Block := [⟨962,1,125187⟩,⟨2056,2,1548⟩,⟨253973,1,122943⟩]
private def next115 : List Block := [⟨5152,1,3888⟩]
theorem p115 : CoverBook.AtBlocks record.model prior115 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next115) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior115) (dest:=prior8) (by decide +kernel) p8),(by simp)⟩)
def prior116 : List Block := [⟨962,1,125187⟩,⟨40968,2,208908⟩,⟨215061,1,185919⟩]
theorem p116 : CoverBook.AtBlocks record.model prior116 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t116 (fun _ h => h)
def prior117 : List Block := [⟨962,1,125187⟩,⟨57365,1,208959⟩,⟨198664,2,185868⟩]
theorem p117 : CoverBook.AtBlocks record.model prior117 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t117 (fun _ h => h)
def prior118 : List Block := [⟨1154,1,2883⟩,⟨2344,2,100092⟩,⟨253973,1,122943⟩]
theorem p118 : CoverBook.AtBlocks record.model prior118 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t118 (fun _ h => h)
def prior119 : List Block := [⟨1154,1,2883⟩,⟨2376,2,124620⟩,⟨57365,1,208959⟩]
theorem p119 : CoverBook.AtBlocks record.model prior119 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t119 (fun _ h => h)
def prior120 : List Block := [⟨1154,1,2883⟩,⟨2376,2,124620⟩,⟨253973,1,122943⟩]
theorem p120 : CoverBook.AtBlocks record.model prior120 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t120 (fun _ h => h)
def prior121 : List Block := [⟨1154,1,2883⟩,⟨8200,2,196620⟩,⟨248149,1,198399⟩]
private def next121 : List Block := [⟨4640,1,3504⟩]
theorem p121 : CoverBook.AtBlocks record.model prior121 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next121) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act2 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior121) (dest:=prior9) (by decide +kernel) p9),(by simp)⟩)
def prior122 : List Block := [⟨1154,1,2883⟩,⟨8256,2,221184⟩,⟨51485,1,112371⟩]
private def next122 : List Block := [⟨4640,1,3504⟩,⟨201248,1,187824⟩]
theorem p122 : CoverBook.AtBlocks record.model prior122 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next122) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act2 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior122) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨201248,1,187824⟩::prior122) (dest:=prior15) (by decide +kernel) p15),(by simp)⟩)⟩)
def prior123 : List Block := [⟨1154,1,2883⟩,⟨8256,2,221184⟩,⟨248093,1,222963⟩]
private def next123 : List Block := [⟨4640,1,3504⟩]
theorem p123 : CoverBook.AtBlocks record.model prior123 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next123) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act2 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior123) (dest:=prior11) (by decide +kernel) p11),(by simp)⟩)
def prior124 : List Block := [⟨1154,1,2883⟩,⟨18773,1,124671⟩,⟨237576,2,122892⟩]
theorem p124 : CoverBook.AtBlocks record.model prior124 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t124 (fun _ h => h)
def prior125 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
theorem p125 : CoverBook.AtBlocks record.model prior125 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT88To125.t125 (fun _ h => h)
def prior126 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨166216,2,218828⟩]
theorem p126 : CoverBook.AtBlocks record.model prior126 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t126 (fun _ h => h)
def prior127 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨231720,2,222972⟩]
theorem p127 : CoverBook.AtBlocks record.model prior127 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t127 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.Grouped.p127
