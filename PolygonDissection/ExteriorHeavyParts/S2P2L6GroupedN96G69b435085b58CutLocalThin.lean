import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L6Data
import PolygonDissection.ExteriorHeavyParts.S2P2L6GroupedN0G02631793446bCutLocalThin
import PolygonDissection.ExteriorHeavyParts.S2P2L6GroupedN32G54ccfa872435CutLocalThin
import PolygonDissection.ExteriorHeavyParts.S2P2L6GroupedN64G7f618829351dCutLocalThin
import PolygonDissection.ExteriorHeavyParts.S2P2L6ZEGT103To154
import PolygonDissection.ExteriorHeavyParts.S2P2L6ZEGT70To102
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L6G1x2x4
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior96 : List Block := [⟨2357,1,1743⟩,⟨16384,2,98304⟩,⟨42178,1,121667⟩]
theorem p96 : CoverBook.AtBlocks record.model prior96 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT70To102.t96 (fun _ h => h)
def prior97 : List Block := [⟨2357,1,1743⟩,⟨16384,2,98304⟩,⟨46146,1,122627⟩]
theorem p97 : CoverBook.AtBlocks record.model prior97 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT70To102.t97 (fun _ h => h)
def prior98 : List Block := [⟨2389,1,26367⟩,⟨16384,2,98304⟩,⟨41610,1,125391⟩]
theorem p98 : CoverBook.AtBlocks record.model prior98 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT70To102.t98 (fun _ h => h)
def prior99 : List Block := [⟨2389,1,26367⟩,⟨16384,2,98304⟩,⟨42122,1,125775⟩]
theorem p99 : CoverBook.AtBlocks record.model prior99 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT70To102.t99 (fun _ h => h)
def prior100 : List Block := [⟨2389,1,26367⟩,⟨16384,2,98304⟩,⟨46090,1,126735⟩]
theorem p100 : CoverBook.AtBlocks record.model prior100 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT70To102.t100 (fun _ h => h)
def prior101 : List Block := [⟨5122,1,16131⟩,⟨16384,2,98304⟩,⟨43357,1,112371⟩]
theorem p101 : CoverBook.AtBlocks record.model prior101 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT70To102.t101 (fun _ h => h)
def prior102 : List Block := [⟨5122,1,16131⟩,⟨18453,1,99903⟩,⟨41288,2,110796⟩]
theorem p102 : CoverBook.AtBlocks record.model prior102 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT70To102.t102 (fun _ h => h)
def prior103 : List Block := [⟨5152,1,3888⟩,⟨8194,2,208899⟩,⟨18717,1,120563⟩]
theorem p103 : CoverBook.AtBlocks record.model prior103 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t103 (fun _ h => h)
def prior104 : List Block := [⟨5152,1,3888⟩,⟨10263,1,210492⟩,⟨16648,2,118988⟩]
theorem p104 : CoverBook.AtBlocks record.model prior104 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t104 (fun _ h => h)
def prior105 : List Block := [⟨5152,1,3888⟩,⟨10325,1,222783⟩,⟨16642,2,110787⟩]
theorem p105 : CoverBook.AtBlocks record.model prior105 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t105 (fun _ h => h)
def prior106 : List Block := [⟨8194,2,208899⟩,⟨17032,1,121292⟩,⟨35157,1,190207⟩]
theorem p106 : CoverBook.AtBlocks record.model prior106 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t106 (fun _ h => h)
def prior107 : List Block := [⟨8194,2,208899⟩,⟨17544,1,121676⟩,⟨35157,1,190207⟩]
theorem p107 : CoverBook.AtBlocks record.model prior107 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t107 (fun _ h => h)
def prior108 : List Block := [⟨8194,2,208899⟩,⟨18773,1,124671⟩,⟨37896,1,188172⟩]
theorem p108 : CoverBook.AtBlocks record.model prior108 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t108 (fun _ h => h)
def prior109 : List Block := [⟨8256,2,221184⟩,⟨17026,1,113091⟩,⟨35101,1,186099⟩]
theorem p109 : CoverBook.AtBlocks record.model prior109 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t109 (fun _ h => h)
def prior110 : List Block := [⟨8256,2,221184⟩,⟨17538,1,113475⟩,⟨35101,1,186099⟩]
private def next110 : List Block := [⟨4640,1,3504⟩]
theorem p110 : CoverBook.AtBlocks record.model prior110 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next110) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act2) SelfS2P2L6G1x2x4.act4) (prior:=⟨4640,1,3504⟩::prior110) (dest:=prior2) (by decide +kernel) p2),(by simp)⟩)
def prior111 : List Block := [⟨8256,2,221184⟩,⟨18711,1,112380⟩,⟨37896,1,188172⟩]
theorem p111 : CoverBook.AtBlocks record.model prior111 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t111 (fun _ h => h)
def prior112 : List Block := [⟨10263,1,210492⟩,⟨16648,2,118988⟩,⟨33952,1,166768⟩]
theorem p112 : CoverBook.AtBlocks record.model prior112 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t112 (fun _ h => h)
def prior113 : List Block := [⟨10263,1,210492⟩,⟨16704,2,123072⟩,⟨33416,1,186828⟩]
theorem p113 : CoverBook.AtBlocks record.model prior113 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t113 (fun _ h => h)
def prior114 : List Block := [⟨10263,1,210492⟩,⟨16704,2,123072⟩,⟨37896,1,188172⟩]
theorem p114 : CoverBook.AtBlocks record.model prior114 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t114 (fun _ h => h)
def prior115 : List Block := [⟨10325,1,222783⟩,⟨16642,2,110787⟩,⟨33952,1,166768⟩]
theorem p115 : CoverBook.AtBlocks record.model prior115 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t115 (fun _ h => h)
def prior116 : List Block := [⟨258,2,12483⟩,⟨2069,1,1599⟩]
private def next116 : List Block := [⟨25288,1,178636⟩,⟨29768,1,179980⟩,⟨41672,1,113100⟩,⟨46152,1,114444⟩,⟨58056,1,14796⟩,⟨62536,1,16140⟩]
theorem p116 : CoverBook.AtBlocks record.model prior116 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next116) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨25288,1,178636⟩::prior116) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨29768,1,179980⟩::prior116) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨41672,1,113100⟩::prior116) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨46152,1,114444⟩::prior116) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨58056,1,14796⟩::prior116) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨62536,1,16140⟩::prior116) (dest:=prior8) (by decide +kernel) p8),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior117 : List Block := [⟨258,2,12483⟩,⟨10293,1,198159⟩]
theorem p117 : CoverBook.AtBlocks record.model prior117 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L6.ZEGT103To154.t117 (fun _ h => h)
def prior118 : List Block := [⟨258,2,12483⟩,⟨18453,1,99903⟩]
private def next118 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨9384,1,220028⟩,⟨9440,1,224112⟩,⟨12840,1,220604⟩,⟨12896,1,224688⟩]
theorem p118 : CoverBook.AtBlocks record.model prior118 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next118) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨672,1,2544⟩::prior118) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5152,1,3888⟩::prior118) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨9384,1,220028⟩::prior118) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨9440,1,224112⟩::prior118) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act2 (prior:=⟨12840,1,220604⟩::prior118) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act2 (prior:=⟨12896,1,224688⟩::prior118) (dest:=prior11) (by decide +kernel) p11),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior119 : List Block := [⟨288,2,240⟩,⟨2069,1,1599⟩]
private def next119 : List Block := [⟨642,1,14787⟩,⟨648,1,22988⟩,⟨704,1,27072⟩,⟨17026,1,113091⟩,⟨17032,1,121292⟩,⟨17088,1,125376⟩,⟨25226,1,190927⟩,⟨25282,1,186819⟩,⟨25288,1,178636⟩,⟨33410,1,178627⟩,⟨33416,1,186828⟩,⟨33472,1,190912⟩,⟨41610,1,125391⟩,⟨41666,1,121283⟩,⟨41672,1,113100⟩,⟨57994,1,27087⟩,⟨58050,1,22979⟩,⟨58056,1,14796⟩]
theorem p119 : CoverBook.AtBlocks record.model prior119 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next119) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨642,1,14787⟩::prior119) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨648,1,22988⟩::prior119) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨704,1,27072⟩::prior119) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17026,1,113091⟩::prior119) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨17032,1,121292⟩::prior119) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17088,1,125376⟩::prior119) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨25226,1,190927⟩::prior119) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨25282,1,186819⟩::prior119) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨25288,1,178636⟩::prior119) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33410,1,178627⟩::prior119) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act4) (prior:=⟨33416,1,186828⟩::prior119) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33472,1,190912⟩::prior119) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨41610,1,125391⟩::prior119) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨41666,1,121283⟩::prior119) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act4) (prior:=⟨41672,1,113100⟩::prior119) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨57994,1,27087⟩::prior119) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨58050,1,22979⟩::prior119) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨58056,1,14796⟩::prior119) (dest:=prior21) (by decide +kernel) p21),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior120 : List Block := [⟨288,2,240⟩,⟨10263,1,210492⟩]
private def next120 : List Block := [⟨17032,1,121292⟩,⟨21512,1,122636⟩,⟨33416,1,186828⟩,⟨37896,1,188172⟩]
theorem p120 : CoverBook.AtBlocks record.model prior120 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next120) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17032,1,121292⟩::prior120) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨21512,1,122636⟩::prior120) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33416,1,186828⟩::prior120) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨37896,1,188172⟩::prior120) (dest:=prior23) (by decide +kernel) p23),(by simp)⟩)⟩)⟩)⟩)
def prior121 : List Block := [⟨288,2,240⟩,⟨10325,1,222783⟩]
private def next121 : List Block := [⟨17026,1,113091⟩,⟨17032,1,121292⟩,⟨33410,1,178627⟩,⟨33416,1,186828⟩]
theorem p121 : CoverBook.AtBlocks record.model prior121 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next121) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17026,1,113091⟩::prior121) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨17032,1,121292⟩::prior121) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33410,1,178627⟩::prior121) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act4) (prior:=⟨33416,1,186828⟩::prior121) (dest:=prior24) (by decide +kernel) p24),(by simp)⟩)⟩)⟩)⟩)
def prior122 : List Block := [⟨288,2,240⟩,⟨18453,1,99903⟩]
private def next122 : List Block := [⟨642,1,14787⟩,⟨648,1,22988⟩,⟨704,1,27072⟩,⟨41610,1,125391⟩,⟨41666,1,121283⟩,⟨41672,1,113100⟩]
theorem p122 : CoverBook.AtBlocks record.model prior122 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next122) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨642,1,14787⟩::prior122) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨648,1,22988⟩::prior122) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨704,1,27072⟩::prior122) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41610,1,125391⟩::prior122) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41666,1,121283⟩::prior122) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨41672,1,113100⟩::prior122) (dest:=prior26) (by decide +kernel) p26),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior123 : List Block := [⟨320,2,24768⟩,⟨2069,1,1599⟩]
private def next123 : List Block := [⟨672,1,2544⟩,⟨17056,1,100848⟩,⟨25226,1,190927⟩,⟨33440,1,166384⟩,⟨41610,1,125391⟩,⟨57994,1,27087⟩]
theorem p123 : CoverBook.AtBlocks record.model prior123 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next123) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨672,1,2544⟩::prior123) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17056,1,100848⟩::prior123) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨25226,1,190927⟩::prior123) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33440,1,166384⟩::prior123) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨41610,1,125391⟩::prior123) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨57994,1,27087⟩::prior123) (dest:=prior31) (by decide +kernel) p31),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior124 : List Block := [⟨320,2,24768⟩,⟨10293,1,198159⟩]
private def next124 : List Block := [⟨17538,1,113475⟩,⟨20994,1,114051⟩,⟨33922,1,179011⟩,⟨37378,1,179587⟩]
theorem p124 : CoverBook.AtBlocks record.model prior124 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next124) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17538,1,113475⟩::prior124) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act2 (prior:=⟨20994,1,114051⟩::prior124) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33922,1,179011⟩::prior124) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act1 SelfS2P2L6G1x2x4.act2) (prior:=⟨37378,1,179587⟩::prior124) (dest:=prior34) (by decide +kernel) p34),(by simp)⟩)⟩)⟩)⟩)
def prior125 : List Block := [⟨320,2,24768⟩,⟨18453,1,99903⟩]
private def next125 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨9378,1,211827⟩,⟨9384,1,220028⟩,⟨12834,1,212403⟩,⟨12840,1,220604⟩]
theorem p125 : CoverBook.AtBlocks record.model prior125 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next125) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨672,1,2544⟩::prior125) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5152,1,3888⟩::prior125) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨9378,1,211827⟩::prior125) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨9384,1,220028⟩::prior125) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act2 (prior:=⟨12834,1,212403⟩::prior125) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L6G1x2x4.act2 SelfS2P2L6G1x2x4.act4) (prior:=⟨12840,1,220604⟩::prior125) (dest:=prior33) (by decide +kernel) p33),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior126 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩]
private def next126 : List Block := [⟨16648,2,118988⟩,⟨17032,1,121292⟩,⟨17320,1,121148⟩,⟨21512,1,122636⟩,⟨21800,1,122876⟩,⟨33032,2,184524⟩,⟨33416,1,186828⟩,⟨33704,1,186684⟩,⟨37896,1,188172⟩,⟨38184,1,188412⟩,⟨50120,1,211212⟩,⟨54600,1,212940⟩]
theorem p126 : CoverBook.AtBlocks record.model prior126 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next126) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨16648,2,118988⟩::prior126) (dest:=prior58) (by decide +kernel) p58),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17032,1,121292⟩::prior126) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17320,1,121148⟩::prior126) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨21512,1,122636⟩::prior126) (dest:=prior61) (by decide +kernel) p61),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨21800,1,122876⟩::prior126) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33032,2,184524⟩::prior126) (dest:=prior58) (by decide +kernel) p58),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33416,1,186828⟩::prior126) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨33704,1,186684⟩::prior126) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨37896,1,188172⟩::prior126) (dest:=prior61) (by decide +kernel) p61),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act1 (prior:=⟨38184,1,188412⟩::prior126) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨50120,1,211212⟩::prior126) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨54600,1,212940⟩::prior126) (dest:=prior64) (by decide +kernel) p64),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior127 : List Block := [⟨2069,1,1599⟩,⟨8224,2,196656⟩]
private def next127 : List Block := [⟨642,1,14787⟩,⟨648,1,22988⟩,⟨704,1,27072⟩,⟨50058,1,223503⟩,⟨50114,1,219395⟩,⟨50120,1,211212⟩]
theorem p127 : CoverBook.AtBlocks record.model prior127 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next127) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨642,1,14787⟩::prior127) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨648,1,22988⟩::prior127) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨704,1,27072⟩::prior127) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨50058,1,223503⟩::prior127) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨50114,1,219395⟩::prior127) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L6G1x2x4.act4 (prior:=⟨50120,1,211212⟩::prior127) (dest:=prior66) (by decide +kernel) p66),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L6.Grouped.p127
