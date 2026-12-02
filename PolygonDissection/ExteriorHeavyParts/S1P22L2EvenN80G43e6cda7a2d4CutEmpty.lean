import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P22L2Data
import PolygonDissection.ExteriorHeavyParts.S1P22L2EGT42To81
import PolygonDissection.ExteriorHeavyParts.S1P22L2EGT82To148
import PolygonDissection.ExteriorHeavyParts.S1P22L2EvenN0G05b3cfb5ffbdCut
import PolygonDissection.ExteriorHeavyParts.S1P22L2EvenN40G23121442aad3Cut
import PolygonDissection.ExteriorHeavyParts.SelfS1P22L2G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior80 : List Block := [⟨8194,2,49155⟩,⟨18745,1,28133⟩,⟨33924,1,46726⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT42To81.t80.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT42To81.t80 (by exact fun _ h => h))
def prior81 : List Block := [⟨8194,2,49155⟩,⟨18745,1,28133⟩,⟨37892,1,48646⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT42To81.t81.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT42To81.t81 (by exact fun _ h => h))
def prior82 : List Block := [⟨8194,2,49155⟩,⟨18793,1,28061⟩,⟨33412,1,45958⟩]
theorem p82 : CoverBook.AtBlocks record.model prior82 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t82.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t82 (by exact fun _ h => h))
def prior83 : List Block := [⟨8194,2,49155⟩,⟨18793,1,28061⟩,⟨33924,1,46726⟩]
theorem p83 : CoverBook.AtBlocks record.model prior83 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t83.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t83 (by exact fun _ h => h))
def prior84 : List Block := [⟨8194,2,49155⟩,⟨18793,1,28061⟩,⟨37892,1,48646⟩]
theorem p84 : CoverBook.AtBlocks record.model prior84 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t84.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t84 (by exact fun _ h => h))
def prior85 : List Block := [⟨8208,2,49176⟩,⟨18473,1,3197⟩,⟨34242,1,55139⟩]
theorem p85 : CoverBook.AtBlocks record.model prior85 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t85.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t85 (by exact fun _ h => h))
def prior86 : List Block := [⟨8208,2,49176⟩,⟨18473,1,3197⟩,⟨34244,1,55142⟩]
theorem p86 : CoverBook.AtBlocks record.model prior86 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t86.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t86 (by exact fun _ h => h))
def prior87 : List Block := [⟨9110,1,45597⟩,⟨18473,1,3197⟩,⟨32768,2,40960⟩]
theorem p87 : CoverBook.AtBlocks record.model prior87 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t87.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t87 (by exact fun _ h => h))
def prior88 : List Block := [⟨9424,1,55032⟩,⟨16681,1,25085⟩,⟨34818,2,44035⟩]
theorem p88 : CoverBook.AtBlocks record.model prior88 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t88.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t88 (by exact fun _ h => h))
def prior89 : List Block := [⟨9682,1,46971⟩,⟨18473,1,3197⟩,⟨32768,2,40960⟩]
theorem p89 : CoverBook.AtBlocks record.model prior89 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t89.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t89 (by exact fun _ h => h))
def prior90 : List Block := [⟨10258,2,52251⟩,⟨16681,1,25085⟩,⟨33412,1,45958⟩]
theorem p90 : CoverBook.AtBlocks record.model prior90 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t90.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t90 (by exact fun _ h => h))
def prior91 : List Block := [⟨10258,2,52251⟩,⟨16681,1,25085⟩,⟨37892,1,48646⟩]
theorem p91 : CoverBook.AtBlocks record.model prior91 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t91.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t91 (by exact fun _ h => h))
def prior92 : List Block := [⟨10260,2,52254⟩,⟨16681,1,25085⟩,⟨33410,1,45955⟩]
theorem p92 : CoverBook.AtBlocks record.model prior92 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t92.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t92 (by exact fun _ h => h))
def prior93 : List Block := [⟨10260,2,52254⟩,⟨16681,1,25085⟩,⟨37890,1,48643⟩]
theorem p93 : CoverBook.AtBlocks record.model prior93 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t93.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t93 (by exact fun _ h => h))
def prior94 : List Block := [⟨13330,1,56859⟩,⟨16681,1,25085⟩,⟨34820,2,44038⟩]
theorem p94 : CoverBook.AtBlocks record.model prior94 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t94.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t94 (by exact fun _ h => h))
def prior95 : List Block := [⟨13332,1,56862⟩,⟨16681,1,25085⟩,⟨34818,2,44035⟩]
theorem p95 : CoverBook.AtBlocks record.model prior95 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t95.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t95 (by exact fun _ h => h))
def prior96 : List Block := [⟨258,2,24963⟩,⟨24617,1,49277⟩]
private def next96 : List Block := [⟨5136,1,7704⟩,⟨5184,1,7776⟩,⟨7248,1,4728⟩,⟨37892,1,48646⟩,⟨39956,1,45598⟩,⟨40004,1,45670⟩]
theorem p96 : CoverBook.AtBlocks record.model prior96 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next96) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior96) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,7776⟩::prior96) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7248,1,4728⟩::prior96) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37892,1,48646⟩::prior96) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨39956,1,45598⟩::prior96) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨40004,1,45670⟩::prior96) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior97 : List Block := [⟨258,2,24963⟩,⟨26681,1,52325⟩]
private def next97 : List Block := [⟨704,1,5088⟩,⟨5184,1,7776⟩,⟨33984,1,46816⟩,⟨37440,1,47968⟩]
theorem p97 : CoverBook.AtBlocks record.model prior97 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next97) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior97) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,7776⟩::prior97) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33984,1,46816⟩::prior97) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act1 (prior:=⟨37440,1,47968⟩::prior97) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)⟩)⟩)⟩)
def prior98 : List Block := [⟨258,2,24963⟩,⟨26729,1,52253⟩]
private def next98 : List Block := [⟨656,1,5016⟩,⟨5136,1,7704⟩,⟨33936,1,46744⟩,⟨37392,1,47896⟩]
theorem p98 : CoverBook.AtBlocks record.model prior98 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next98) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior98) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior98) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33936,1,46744⟩::prior98) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act1 (prior:=⟨37392,1,47896⟩::prior98) (dest:=prior18) (by decide +kernel) p18),(by simp)⟩)⟩)⟩)⟩)
def prior99 : List Block := [⟨258,2,24963⟩,⟨51241,1,44157⟩]
private def next99 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩,⟨1156,1,5766⟩,⟨8852,1,54174⟩,⟨8900,1,54246⟩,⟨9424,1,55032⟩]
theorem p99 : CoverBook.AtBlocks record.model prior99 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next99) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior99) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior99) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1156,1,5766⟩::prior99) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8852,1,54174⟩::prior99) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8900,1,54246⟩::prior99) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9424,1,55032⟩::prior99) (dest:=prior13) (by decide +kernel) p13),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior100 : List Block := [⟨272,2,24984⟩,⟨18473,1,3197⟩]
private def next100 : List Block := [⟨704,1,5088⟩,⟨5184,1,7776⟩,⟨9410,1,55011⟩,⟨9412,1,55014⟩,⟨12866,1,56163⟩,⟨12868,1,56166⟩]
theorem p100 : CoverBook.AtBlocks record.model prior100 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next100) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior100) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,7776⟩::prior100) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9410,1,55011⟩::prior100) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9412,1,55014⟩::prior100) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act1 (prior:=⟨12866,1,56163⟩::prior100) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act1 (prior:=⟨12868,1,56166⟩::prior100) (dest:=prior22) (by decide +kernel) p22),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior101 : List Block := [⟨642,1,4995⟩,⟨59437,1,27771⟩]
theorem p101 : CoverBook.AtBlocks record.model prior101 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t101.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t101 (by exact fun _ h => h))
def prior102 : List Block := [⟨656,1,5016⟩,⟨59435,1,27774⟩]
theorem p102 : CoverBook.AtBlocks record.model prior102 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t102.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t102 (by exact fun _ h => h))
def prior103 : List Block := [⟨656,1,5016⟩,⟨59437,1,27771⟩]
theorem p103 : CoverBook.AtBlocks record.model prior103 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t103.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t103 (by exact fun _ h => h))
def prior104 : List Block := [⟨914,1,29211⟩,⟨59437,1,27771⟩]
theorem p104 : CoverBook.AtBlocks record.model prior104 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t104.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t104 (by exact fun _ h => h))
def prior105 : List Block := [⟨916,1,29214⟩,⟨59435,1,27774⟩]
theorem p105 : CoverBook.AtBlocks record.model prior105 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t105.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t105 (by exact fun _ h => h))
def prior106 : List Block := [⟨976,1,29304⟩,⟨59435,1,27774⟩]
private def next106 : List Block := []
theorem p106 : CoverBook.AtBlocks record.model prior106 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next106) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next106] at h)
def prior107 : List Block := [⟨2064,2,3096⟩,⟨16681,1,25085⟩]
private def next107 : List Block := [⟨5184,1,7776⟩,⟨13378,1,56931⟩,⟨13380,1,56934⟩,⟨37890,1,48643⟩,⟨37892,1,48646⟩,⟨46086,1,32261⟩]
theorem p107 : CoverBook.AtBlocks record.model prior107 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next107) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,7776⟩::prior107) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13378,1,56931⟩::prior107) (dest:=prior58) (by decide +kernel) p58),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13380,1,56934⟩::prior107) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37890,1,48643⟩::prior107) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37892,1,48646⟩::prior107) (dest:=prior61) (by decide +kernel) p61),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨46086,1,32261⟩::prior107) (dest:=prior62) (by decide +kernel) p62),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior108 : List Block := [⟨2064,2,3096⟩,⟨24617,1,49277⟩]
private def next108 : List Block := [⟨704,1,5088⟩,⟨962,1,29283⟩,⟨964,1,29286⟩,⟨5184,1,7776⟩,⟨5442,1,32739⟩,⟨5444,1,32742⟩]
theorem p108 : CoverBook.AtBlocks record.model prior108 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next108) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨704,1,5088⟩::prior108) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨962,1,29283⟩::prior108) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨964,1,29286⟩::prior108) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,7776⟩::prior108) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5442,1,32739⟩::prior108) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5444,1,32742⟩::prior108) (dest:=prior57) (by decide +kernel) p57),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior109 : List Block := [⟨2322,2,28059⟩,⟨24617,1,49277⟩]
private def next109 : List Block := [⟨704,1,5088⟩,⟨1216,1,5856⟩,⟨4672,1,7008⟩,⟨5184,1,7776⟩]
theorem p109 : CoverBook.AtBlocks record.model prior109 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next109) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨704,1,5088⟩::prior109) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨1216,1,5856⟩::prior109) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L2G1x2.act1 SelfS1P22L2G1x2.act2) (prior:=⟨4672,1,7008⟩::prior109) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,7776⟩::prior109) (dest:=prior63) (by decide +kernel) p63),(by simp)⟩)⟩)⟩)⟩)
def prior110 : List Block := [⟨2324,2,28062⟩,⟨24617,1,49277⟩]
private def next110 : List Block := [⟨704,1,5088⟩,⟨1216,1,5856⟩,⟨4672,1,7008⟩,⟨5184,1,7776⟩]
theorem p110 : CoverBook.AtBlocks record.model prior110 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next110) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨704,1,5088⟩::prior110) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨1216,1,5856⟩::prior110) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L2G1x2.act1 SelfS1P22L2G1x2.act2) (prior:=⟨4672,1,7008⟩::prior110) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,7776⟩::prior110) (dest:=prior64) (by decide +kernel) p64),(by simp)⟩)⟩)⟩)⟩)
def prior111 : List Block := [⟨5122,1,7683⟩,⟨24877,1,41467⟩]
theorem p111 : CoverBook.AtBlocks record.model prior111 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t111.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t111 (by exact fun _ h => h))
def prior112 : List Block := [⟨5122,1,7683⟩,⟨57645,1,507⟩]
theorem p112 : CoverBook.AtBlocks record.model prior112 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t112.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t112 (by exact fun _ h => h))
def prior113 : List Block := [⟨5136,1,7704⟩,⟨24875,1,41470⟩]
theorem p113 : CoverBook.AtBlocks record.model prior113 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t113.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t113 (by exact fun _ h => h))
def prior114 : List Block := [⟨5136,1,7704⟩,⟨24877,1,41467⟩]
theorem p114 : CoverBook.AtBlocks record.model prior114 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t114.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t114 (by exact fun _ h => h))
def prior115 : List Block := [⟨5136,1,7704⟩,⟨57643,1,510⟩]
theorem p115 : CoverBook.AtBlocks record.model prior115 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t115.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t115 (by exact fun _ h => h))
def prior116 : List Block := [⟨5136,1,7704⟩,⟨57645,1,507⟩]
theorem p116 : CoverBook.AtBlocks record.model prior116 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t116.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t116 (by exact fun _ h => h))
def prior117 : List Block := [⟨7186,1,4635⟩,⟨24877,1,41467⟩]
theorem p117 : CoverBook.AtBlocks record.model prior117 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t117.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t117 (by exact fun _ h => h))
def prior118 : List Block := [⟨7186,1,4635⟩,⟨57645,1,507⟩]
theorem p118 : CoverBook.AtBlocks record.model prior118 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t118.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t118 (by exact fun _ h => h))
def prior119 : List Block := [⟨7188,1,4638⟩,⟨24875,1,41470⟩]
theorem p119 : CoverBook.AtBlocks record.model prior119 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t119.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t119 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.Even.p119
