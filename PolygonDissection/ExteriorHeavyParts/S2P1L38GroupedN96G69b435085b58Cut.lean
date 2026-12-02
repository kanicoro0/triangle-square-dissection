import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L38ZEGT57To97
import PolygonDissection.ExteriorHeavyParts.S2P1L38ZEGT98To133
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L38G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior96 : List Block := [⟨264,2,204⟩,⟨74434,1,186819⟩,⟨182293,1,185919⟩]
theorem p96 : CoverBook.AtBlocks record.model prior96 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t96.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t96 (by exact fun _ h => h))
def prior97 : List Block := [⟨264,2,204⟩,⟨83989,1,99903⟩,⟨172706,1,125427⟩]
theorem p97 : CoverBook.AtBlocks record.model prior97 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t97.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t97 (by exact fun _ h => h))
def prior98 : List Block := [⟨264,2,204⟩,⟨83989,1,99903⟩,⟨172738,1,100803⟩]
theorem p98 : CoverBook.AtBlocks record.model prior98 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t98.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t98 (by exact fun _ h => h))
def prior99 : List Block := [⟨264,2,204⟩,⟨83989,1,99903⟩,⟨172768,1,113136⟩]
theorem p99 : CoverBook.AtBlocks record.model prior99 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t99.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t99 (by exact fun _ h => h))
def prior100 : List Block := [⟨320,2,24768⟩,⟨648,1,2508⟩,⟨26677,1,198159⟩]
theorem p100 : CoverBook.AtBlocks record.model prior100 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t100.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t100 (by exact fun _ h => h))
def prior101 : List Block := [⟨320,2,24768⟩,⟨1154,1,15171⟩,⟨24597,1,196671⟩]
theorem p101 : CoverBook.AtBlocks record.model prior101 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t101.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t101 (by exact fun _ h => h))
def prior102 : List Block := [⟨320,2,24768⟩,⟨3594,1,13455⟩,⟨24597,1,196671⟩]
theorem p102 : CoverBook.AtBlocks record.model prior102 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t102.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t102 (by exact fun _ h => h))
def prior103 : List Block := [⟨320,2,24768⟩,⟨5128,1,3852⟩,⟨24597,1,196671⟩]
theorem p103 : CoverBook.AtBlocks record.model prior103 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t103.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t103 (by exact fun _ h => h))
def prior104 : List Block := [⟨320,2,24768⟩,⟨5128,1,3852⟩,⟨26677,1,198159⟩]
theorem p104 : CoverBook.AtBlocks record.model prior104 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t104.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t104 (by exact fun _ h => h))
def prior105 : List Block := [⟨320,2,24768⟩,⟨7208,1,2364⟩,⟨24597,1,196671⟩]
theorem p105 : CoverBook.AtBlocks record.model prior105 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t105.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t105 (by exact fun _ h => h))
def prior106 : List Block := [⟨320,2,24768⟩,⟨9354,1,211791⟩,⟨83989,1,99903⟩]
private def next106 : List Block := [⟨168480,1,187824⟩]
theorem p106 : CoverBook.AtBlocks record.model prior106 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next106) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168480,1,187824⟩::prior106) (dest:=prior20) (by decide +kernel) p20),(by simp)⟩)
def prior107 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨33928,1,23372⟩]
theorem p107 : CoverBook.AtBlocks record.model prior107 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t107.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t107 (by exact fun _ h => h))
def prior108 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨36392,1,21692⟩]
theorem p108 : CoverBook.AtBlocks record.model prior108 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t108.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t108 (by exact fun _ h => h))
def prior109 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨198146,1,209539⟩]
private def next109 : List Block := [⟨39080,1,21116⟩]
theorem p109 : CoverBook.AtBlocks record.model prior109 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next109) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act2 (prior:=⟨39080,1,21116⟩::prior109) (dest:=prior21) (by decide +kernel) p21),(by simp)⟩)
def prior110 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨199818,1,212303⟩]
theorem p110 : CoverBook.AtBlocks record.model prior110 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t110.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t110 (by exact fun _ h => h))
def prior111 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨230920,1,217740⟩]
theorem p111 : CoverBook.AtBlocks record.model prior111 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t111.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t111 (by exact fun _ h => h))
def prior112 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨232616,1,220540⟩]
theorem p112 : CoverBook.AtBlocks record.model prior112 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t112.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t112 (by exact fun _ h => h))
def prior113 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨234498,1,225027⟩]
theorem p113 : CoverBook.AtBlocks record.model prior113 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t113.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t113 (by exact fun _ h => h))
def prior114 : List Block := [⟨320,2,24768⟩,⟨24597,1,196671⟩,⟨236554,1,223503⟩]
theorem p114 : CoverBook.AtBlocks record.model prior114 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t114.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t114 (by exact fun _ h => h))
def prior115 : List Block := [⟨320,2,24768⟩,⟨26653,1,198195⟩,⟨99488,1,121712⟩]
theorem p115 : CoverBook.AtBlocks record.model prior115 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t115.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t115 (by exact fun _ h => h))
def prior116 : List Block := [⟨320,2,24768⟩,⟨42152,1,220028⟩,⟨83989,1,99903⟩]
theorem p116 : CoverBook.AtBlocks record.model prior116 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t116.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t116 (by exact fun _ h => h))
def prior117 : List Block := [⟨320,2,24768⟩,⟨83989,1,99903⟩,⟨172034,2,122883⟩]
private def next117 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p117 : CoverBook.AtBlocks record.model prior117 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next117) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior117) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior117) (dest:=prior18) (by decide +kernel) p18),(by simp)⟩)⟩)
def prior118 : List Block := [⟨320,2,24768⟩,⟨83989,1,99903⟩,⟨172682,1,125391⟩]
theorem p118 : CoverBook.AtBlocks record.model prior118 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t118.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t118 (by exact fun _ h => h))
def prior119 : List Block := [⟨320,2,24768⟩,⟨83989,1,99903⟩,⟨177162,1,126735⟩]
private def next119 : List Block := [⟨672,1,2544⟩]
theorem p119 : CoverBook.AtBlocks record.model prior119 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next119) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior119) (dest:=prior19) (by decide +kernel) p19),(by simp)⟩)
def prior120 : List Block := [⟨642,1,14787⟩,⟨2344,2,1788⟩,⟨24597,1,196671⟩]
theorem p120 : CoverBook.AtBlocks record.model prior120 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t120.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t120 (by exact fun _ h => h))
def prior121 : List Block := [⟨642,1,14787⟩,⟨8200,2,196620⟩,⟨248149,1,210687⟩]
theorem p121 : CoverBook.AtBlocks record.model prior121 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t121.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t121 (by exact fun _ h => h))
def prior122 : List Block := [⟨642,1,14787⟩,⟨18717,1,1779⟩,⟨106560,2,176128⟩]
theorem p122 : CoverBook.AtBlocks record.model prior122 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t122.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t122 (by exact fun _ h => h))
def prior123 : List Block := [⟨642,1,14787⟩,⟨18717,1,1779⟩,⟨237632,2,12288⟩]
theorem p123 : CoverBook.AtBlocks record.model prior123 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t123.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t123 (by exact fun _ h => h))
def prior124 : List Block := [⟨642,1,14787⟩,⟨24597,1,196671⟩,⟨231752,2,210636⟩]
theorem p124 : CoverBook.AtBlocks record.model prior124 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t124.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t124 (by exact fun _ h => h))
def prior125 : List Block := [⟨642,1,14787⟩,⟨65536,2,98304⟩,⟨190813,1,112371⟩]
theorem p125 : CoverBook.AtBlocks record.model prior125 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t125.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t125 (by exact fun _ h => h))
def prior126 : List Block := [⟨642,1,14787⟩,⟨82197,1,98559⟩,⟨174152,2,112140⟩]
theorem p126 : CoverBook.AtBlocks record.model prior126 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t126.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t126 (by exact fun _ h => h))
def prior127 : List Block := [⟨642,1,14787⟩,⟨83989,1,99903⟩,⟨172360,2,110796⟩]
theorem p127 : CoverBook.AtBlocks record.model prior127 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT98To133.t127.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT98To133.t127 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped.p127
