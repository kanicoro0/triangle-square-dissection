import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P4L2Data
import PolygonDissection.ExteriorHeavyParts.S1P4L2EGT44To94
import PolygonDissection.ExteriorHeavyParts.S1P4L2EvenN0G05b3cfb5ffbdCut
import PolygonDissection.ExteriorHeavyParts.S1P4L2EvenN40G23121442aad3Cut
import PolygonDissection.ExteriorHeavyParts.SelfS1P4L2G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior80 : List Block := [⟨10248,1,7692⟩,⟨50005,1,24959⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t80.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t80 (by exact fun _ h => h))
def prior81 : List Block := [⟨10304,1,56832⟩,⟨49943,1,49532⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t81.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t81 (by exact fun _ h => h))
def prior82 : List Block := [⟨14346,1,29199⟩,⟨50005,1,24959⟩]
theorem p82 : CoverBook.AtBlocks record.model prior82 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t82.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t82 (by exact fun _ h => h))
def prior83 : List Block := [⟨14376,1,4668⟩,⟨49943,1,49532⟩]
theorem p83 : CoverBook.AtBlocks record.model prior83 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t83.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t83 (by exact fun _ h => h))
def prior84 : List Block := [⟨14376,1,4668⟩,⟨50005,1,24959⟩]
theorem p84 : CoverBook.AtBlocks record.model prior84 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t84.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t84 (by exact fun _ h => h))
def prior85 : List Block := [⟨14408,1,53772⟩,⟨49943,1,49532⟩]
theorem p85 : CoverBook.AtBlocks record.model prior85 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t85.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t85 (by exact fun _ h => h))
def prior86 : List Block := [⟨16661,1,255⟩,⟨32768,2,40960⟩]
private def next86 : List Block := [⟨8898,1,43459⟩,⟨9224,1,6924⟩,⟨9248,1,6960⟩,⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨13378,1,46851⟩,⟨14376,1,4668⟩]
theorem p86 : CoverBook.AtBlocks record.model prior86 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 13)) (next:=next86) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨8898,1,43459⟩::prior86) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨9224,1,6924⟩::prior86) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L2G1x2.act1 SelfS1P4L2G1x2.act2) (prior:=⟨9248,1,6960⟩::prior86) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior86) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨10272,1,7728⟩::prior86) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨13378,1,46851⟩::prior86) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨14376,1,4668⟩::prior86) (dest:=prior58) (by decide +kernel) p58),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior87 : List Block := [⟨16661,1,255⟩,⟨36872,2,44044⟩]
private def next87 : List Block := [⟨1730,1,45763⟩,⟨2722,1,30707⟩,⟨9218,1,31491⟩]
theorem p87 : CoverBook.AtBlocks record.model prior87 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next87) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨1730,1,45763⟩::prior87) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨2722,1,30707⟩::prior87) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨9218,1,31491⟩::prior87) (dest:=prior33) (by decide +kernel) p33),(by simp)⟩)⟩)⟩)
def prior88 : List Block := [⟨20501,1,3135⟩,⟨33928,1,45900⟩]
theorem p88 : CoverBook.AtBlocks record.model prior88 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t88.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t88 (by exact fun _ h => h))
def prior89 : List Block := [⟨20501,1,3135⟩,⟨34186,1,54159⟩]
private def next89 : List Block := [⟨544,2,432⟩,⟨576,2,49536⟩]
theorem p89 : CoverBook.AtBlocks record.model prior89 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next89) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L2G1x2.act1 SelfS1P4L2G1x2.act2) (prior:=⟨544,2,432⟩::prior89) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨576,2,49536⟩::prior89) (dest:=prior19) (by decide +kernel) p19),(by simp)⟩)⟩)
def prior90 : List Block := [⟨20501,1,3135⟩,⟨34242,1,4995⟩]
theorem p90 : CoverBook.AtBlocks record.model prior90 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t90.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t90 (by exact fun _ h => h))
def prior91 : List Block := [⟨20501,1,3135⟩,⟨34248,1,29580⟩]
theorem p91 : CoverBook.AtBlocks record.model prior91 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t91.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t91 (by exact fun _ h => h))
def prior92 : List Block := [⟨20501,1,3135⟩,⟨34730,1,53823⟩]
theorem p92 : CoverBook.AtBlocks record.model prior92 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t92.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t92 (by exact fun _ h => h))
def prior93 : List Block := [⟨20501,1,3135⟩,⟨34762,1,4623⟩]
theorem p93 : CoverBook.AtBlocks record.model prior93 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t93.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t93 (by exact fun _ h => h))
def prior94 : List Block := [⟨20501,1,3135⟩,⟨34792,1,29244⟩]
theorem p94 : CoverBook.AtBlocks record.model prior94 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t94.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t94 (by exact fun _ h => h))
def prior95 : List Block := [⟨20759,1,27900⟩,⟨33288,2,41356⟩]
private def next95 : List Block := [⟨2208,1,5744⟩,⟨10272,1,7728⟩]
theorem p95 : CoverBook.AtBlocks record.model prior95 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next95) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨2208,1,5744⟩::prior95) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨10272,1,7728⟩::prior95) (dest:=prior57) (by decide +kernel) p57),(by simp)⟩)⟩)
def prior96 : List Block := [⟨20765,1,3315⟩,⟨32768,2,40960⟩]
private def next96 : List Block := [⟨1730,1,45763⟩,⟨9794,1,47747⟩]
theorem p96 : CoverBook.AtBlocks record.model prior96 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next96) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨1730,1,45763⟩::prior96) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨9794,1,47747⟩::prior96) (dest:=prior39) (by decide +kernel) p39),(by simp)⟩)⟩)
def prior97 : List Block := [⟨20821,1,52479⟩,⟨33288,2,41356⟩]
private def next97 : List Block := [⟨1154,1,29507⟩,⟨9218,1,31491⟩]
theorem p97 : CoverBook.AtBlocks record.model prior97 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next97) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,29507⟩::prior97) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨9218,1,31491⟩::prior97) (dest:=prior34) (by decide +kernel) p34),(by simp)⟩)⟩)
def prior98 : List Block := [⟨21335,1,44412⟩,⟨32768,2,40960⟩]
private def next98 : List Block := [⟨1160,1,4940⟩,⟨1184,1,4976⟩,⟨2184,1,5708⟩,⟨2208,1,5744⟩]
theorem p98 : CoverBook.AtBlocks record.model prior98 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next98) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,4940⟩::prior98) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨1184,1,4976⟩::prior98) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2184,1,5708⟩::prior98) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨2208,1,5744⟩::prior98) (dest:=prior38) (by decide +kernel) p38),(by simp)⟩)⟩)⟩)⟩)
def prior99 : List Block := [⟨16661,1,255⟩]
private def next99 : List Block := [⟨4098,2,27651⟩,⟨4104,2,3084⟩,⟨4128,2,3120⟩,⟨4160,2,52224⟩,⟨32768,2,40960⟩,⟨36872,2,44044⟩,⟨36896,2,44080⟩]
theorem p99 : CoverBook.AtBlocks record.model prior99 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next99) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4098,2,27651⟩::prior99) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4104,2,3084⟩::prior99) (dest:=prior73) (by decide +kernel) p73),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨4128,2,3120⟩::prior99) (dest:=prior73) (by decide +kernel) p73),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4160,2,52224⟩::prior99) (dest:=prior75) (by decide +kernel) p75),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,40960⟩::prior99) (dest:=prior86) (by decide +kernel) p86),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨36872,2,44044⟩::prior99) (dest:=prior87) (by decide +kernel) p87),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨36896,2,44080⟩::prior99) (dest:=prior87) (by decide +kernel) p87),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior100 : List Block := [⟨20501,1,3135⟩]
private def next100 : List Block := [⟨1154,1,29507⟩,⟨1160,1,4940⟩,⟨1184,1,4976⟩,⟨1216,1,54080⟩,⟨1474,1,45955⟩,⟨1730,1,45763⟩,⟨1994,1,45583⟩,⟨2018,1,45619⟩,⟨33928,1,45900⟩,⟨33952,1,45936⟩,⟨34186,1,54159⟩,⟨34210,1,54195⟩,⟨34242,1,4995⟩,⟨34248,1,29580⟩,⟨34272,1,29616⟩,⟨34442,1,53967⟩,⟨34466,1,54003⟩,⟨34498,1,4803⟩,⟨34504,1,29388⟩,⟨34528,1,29424⟩,⟨34730,1,53823⟩,⟨34762,1,4623⟩,⟨34786,1,4659⟩,⟨34792,1,29244⟩]
theorem p100 : CoverBook.AtBlocks record.model prior100 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next100) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,29507⟩::prior100) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,4940⟩::prior100) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨1184,1,4976⟩::prior100) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1216,1,54080⟩::prior100) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1474,1,45955⟩::prior100) (dest:=prior70) (by decide +kernel) p70),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨1730,1,45763⟩::prior100) (dest:=prior70) (by decide +kernel) p70),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1994,1,45583⟩::prior100) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨2018,1,45619⟩::prior100) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33928,1,45900⟩::prior100) (dest:=prior88) (by decide +kernel) p88),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨33952,1,45936⟩::prior100) (dest:=prior88) (by decide +kernel) p88),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34186,1,54159⟩::prior100) (dest:=prior89) (by decide +kernel) p89),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨34210,1,54195⟩::prior100) (dest:=prior89) (by decide +kernel) p89),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34242,1,4995⟩::prior100) (dest:=prior90) (by decide +kernel) p90),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34248,1,29580⟩::prior100) (dest:=prior91) (by decide +kernel) p91),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨34272,1,29616⟩::prior100) (dest:=prior91) (by decide +kernel) p91),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨34442,1,53967⟩::prior100) (dest:=prior89) (by decide +kernel) p89),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L2G1x2.act1 SelfS1P4L2G1x2.act2) (prior:=⟨34466,1,54003⟩::prior100) (dest:=prior89) (by decide +kernel) p89),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨34498,1,4803⟩::prior100) (dest:=prior90) (by decide +kernel) p90),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨34504,1,29388⟩::prior100) (dest:=prior91) (by decide +kernel) p91),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L2G1x2.act1 SelfS1P4L2G1x2.act2) (prior:=⟨34528,1,29424⟩::prior100) (dest:=prior91) (by decide +kernel) p91),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34730,1,53823⟩::prior100) (dest:=prior92) (by decide +kernel) p92),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34762,1,4623⟩::prior100) (dest:=prior93) (by decide +kernel) p93),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨34786,1,4659⟩::prior100) (dest:=prior93) (by decide +kernel) p93),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34792,1,29244⟩::prior100) (dest:=prior94) (by decide +kernel) p94),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior101 : List Block := [⟨20759,1,27900⟩]
private def next101 : List Block := [⟨576,2,49536⟩,⟨33288,2,41356⟩,⟨33312,2,41392⟩]
theorem p101 : CoverBook.AtBlocks record.model prior101 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next101) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨576,2,49536⟩::prior101) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33288,2,41356⟩::prior101) (dest:=prior95) (by decide +kernel) p95),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨33312,2,41392⟩::prior101) (dest:=prior95) (by decide +kernel) p95),(by simp)⟩)⟩)⟩)
def prior102 : List Block := [⟨20765,1,3315⟩]
private def next102 : List Block := [⟨32768,2,40960⟩]
theorem p102 : CoverBook.AtBlocks record.model prior102 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next102) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,40960⟩::prior102) (dest:=prior96) (by decide +kernel) p96),(by simp)⟩)
def prior103 : List Block := [⟨20821,1,52479⟩]
private def next103 : List Block := [⟨514,2,24963⟩,⟨33288,2,41356⟩,⟨33312,2,41392⟩]
theorem p103 : CoverBook.AtBlocks record.model prior103 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next103) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨514,2,24963⟩::prior103) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33288,2,41356⟩::prior103) (dest:=prior97) (by decide +kernel) p97),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨33312,2,41392⟩::prior103) (dest:=prior97) (by decide +kernel) p97),(by simp)⟩)⟩)⟩)
def prior104 : List Block := [⟨21335,1,44412⟩]
private def next104 : List Block := [⟨32768,2,40960⟩]
theorem p104 : CoverBook.AtBlocks record.model prior104 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next104) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,40960⟩::prior104) (dest:=prior98) (by decide +kernel) p98),(by simp)⟩)
def prior105 : List Block := [⟨49429,1,41215⟩]
private def next105 : List Block := [⟨514,2,24963⟩,⟨576,2,49536⟩,⟨4104,2,3084⟩,⟨4128,2,3120⟩,⟨4618,2,28047⟩,⟨4642,2,28083⟩,⟨4680,2,52620⟩,⟨4704,2,52656⟩]
theorem p105 : CoverBook.AtBlocks record.model prior105 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next105) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨514,2,24963⟩::prior105) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨576,2,49536⟩::prior105) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4104,2,3084⟩::prior105) (dest:=prior74) (by decide +kernel) p74),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨4128,2,3120⟩::prior105) (dest:=prior74) (by decide +kernel) p74),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨4618,2,28047⟩::prior105) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L2G1x2.act1 SelfS1P4L2G1x2.act2) (prior:=⟨4642,2,28083⟩::prior105) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨4680,2,52620⟩::prior105) (dest:=prior77) (by decide +kernel) p77),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L2G1x2.act1 SelfS1P4L2G1x2.act2) (prior:=⟨4704,2,52656⟩::prior105) (dest:=prior77) (by decide +kernel) p77),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior106 : List Block := [⟨49943,1,49532⟩]
private def next106 : List Block := [⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨10304,1,56832⟩,⟨14376,1,4668⟩,⟨14408,1,53772⟩,⟨14432,1,53808⟩]
theorem p106 : CoverBook.AtBlocks record.model prior106 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next106) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior106) (dest:=prior79) (by decide +kernel) p79),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨10272,1,7728⟩::prior106) (dest:=prior79) (by decide +kernel) p79),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10304,1,56832⟩::prior106) (dest:=prior81) (by decide +kernel) p81),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨14376,1,4668⟩::prior106) (dest:=prior83) (by decide +kernel) p83),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨14408,1,53772⟩::prior106) (dest:=prior85) (by decide +kernel) p85),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨14432,1,53808⟩::prior106) (dest:=prior85) (by decide +kernel) p85),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior107 : List Block := [⟨50005,1,24959⟩]
private def next107 : List Block := [⟨10242,1,32259⟩,⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨14346,1,29199⟩,⟨14370,1,29235⟩,⟨14376,1,4668⟩]
theorem p107 : CoverBook.AtBlocks record.model prior107 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next107) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10242,1,32259⟩::prior107) (dest:=prior78) (by decide +kernel) p78),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior107) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨10272,1,7728⟩::prior107) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨14346,1,29199⟩::prior107) (dest:=prior82) (by decide +kernel) p82),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨14370,1,29235⟩::prior107) (dest:=prior82) (by decide +kernel) p82),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨14376,1,4668⟩::prior107) (dest:=prior84) (by decide +kernel) p84),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior108 : List Block := [⟨53269,1,44095⟩]
private def next108 : List Block := [⟨264,2,204⟩,⟨288,2,240⟩,⟨520,2,396⟩,⟨544,2,432⟩,⟨834,2,41283⟩]
theorem p108 : CoverBook.AtBlocks record.model prior108 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next108) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨264,2,204⟩::prior108) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨288,2,240⟩::prior108) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨520,2,396⟩::prior108) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L2G1x2.act1 SelfS1P4L2G1x2.act2) (prior:=⟨544,2,432⟩::prior108) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨834,2,41283⟩::prior108) (dest:=prior66) (by decide +kernel) p66),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior109 : List Block := [⟨53533,1,44275⟩]
private def next109 : List Block := [⟨514,2,24963⟩,⟨576,2,49536⟩]
theorem p109 : CoverBook.AtBlocks record.model prior109 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next109) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨514,2,24963⟩::prior109) (dest:=prior61) (by decide +kernel) p61),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨576,2,49536⟩::prior109) (dest:=prior65) (by decide +kernel) p65),(by simp)⟩)⟩)
def prior110 : List Block := [⟨54047,1,52592⟩]
private def next110 : List Block := []
theorem p110 : CoverBook.AtBlocks record.model prior110 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next110) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next110] at h)
def prior111 : List Block := [⟨54103,1,3452⟩]
private def next111 : List Block := []
theorem p111 : CoverBook.AtBlocks record.model prior111 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next111) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next111] at h)
def prior112 : List Block := [⟨54109,1,28019⟩]
private def next112 : List Block := []
theorem p112 : CoverBook.AtBlocks record.model prior112 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next112) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next112] at h)
def prior113 : List Block := []
private def next113 : List Block := [⟨16661,1,255⟩,⟨16917,1,447⟩,⟨20501,1,3135⟩,⟨20759,1,27900⟩,⟨20765,1,3315⟩,⟨20789,1,3279⟩,⟨20821,1,52479⟩,⟨21015,1,28092⟩,⟨21021,1,3507⟩,⟨21045,1,3471⟩,⟨21077,1,52671⟩,⟨21335,1,44412⟩,⟨49429,1,41215⟩,⟨49685,1,41407⟩,⟨49943,1,49532⟩,⟨50005,1,24959⟩,⟨53269,1,44095⟩,⟨53533,1,44275⟩,⟨53557,1,44239⟩,⟨53789,1,44467⟩,⟨53813,1,44431⟩,⟨54047,1,52592⟩,⟨54071,1,52556⟩,⟨54103,1,3452⟩,⟨54109,1,28019⟩,⟨54133,1,27983⟩]
theorem p113 : CoverBook.AtBlocks record.model prior113 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next113) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16661,1,255⟩::prior113) (dest:=prior99) (by decide +kernel) p99),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨16917,1,447⟩::prior113) (dest:=prior99) (by decide +kernel) p99),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨20501,1,3135⟩::prior113) (dest:=prior100) (by decide +kernel) p100),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨20759,1,27900⟩::prior113) (dest:=prior101) (by decide +kernel) p101),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨20765,1,3315⟩::prior113) (dest:=prior102) (by decide +kernel) p102),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨20789,1,3279⟩::prior113) (dest:=prior102) (by decide +kernel) p102),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨20821,1,52479⟩::prior113) (dest:=prior103) (by decide +kernel) p103),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨21015,1,28092⟩::prior113) (dest:=prior101) (by decide +kernel) p101),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨21021,1,3507⟩::prior113) (dest:=prior102) (by decide +kernel) p102),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L2G1x2.act1 SelfS1P4L2G1x2.act2) (prior:=⟨21045,1,3471⟩::prior113) (dest:=prior102) (by decide +kernel) p102),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨21077,1,52671⟩::prior113) (dest:=prior103) (by decide +kernel) p103),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21335,1,44412⟩::prior113) (dest:=prior104) (by decide +kernel) p104),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨49429,1,41215⟩::prior113) (dest:=prior105) (by decide +kernel) p105),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨49685,1,41407⟩::prior113) (dest:=prior105) (by decide +kernel) p105),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨49943,1,49532⟩::prior113) (dest:=prior106) (by decide +kernel) p106),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨50005,1,24959⟩::prior113) (dest:=prior107) (by decide +kernel) p107),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨53269,1,44095⟩::prior113) (dest:=prior108) (by decide +kernel) p108),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨53533,1,44275⟩::prior113) (dest:=prior109) (by decide +kernel) p109),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨53557,1,44239⟩::prior113) (dest:=prior109) (by decide +kernel) p109),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨53789,1,44467⟩::prior113) (dest:=prior109) (by decide +kernel) p109),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L2G1x2.act1 SelfS1P4L2G1x2.act2) (prior:=⟨53813,1,44431⟩::prior113) (dest:=prior109) (by decide +kernel) p109),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨54047,1,52592⟩::prior113) (dest:=prior110) (by decide +kernel) p110),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨54071,1,52556⟩::prior113) (dest:=prior110) (by decide +kernel) p110),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨54103,1,3452⟩::prior113) (dest:=prior111) (by decide +kernel) p111),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨54109,1,28019⟩::prior113) (dest:=prior112) (by decide +kernel) p112),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨54133,1,27983⟩::prior113) (dest:=prior112) (by decide +kernel) p112),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.Even.p113
