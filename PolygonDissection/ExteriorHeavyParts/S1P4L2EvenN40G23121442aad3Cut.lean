import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P4L2Data
import PolygonDissection.ExteriorHeavyParts.S1P4L2EGT0To43
import PolygonDissection.ExteriorHeavyParts.S1P4L2EGT44To94
import PolygonDissection.ExteriorHeavyParts.S1P4L2EvenN0G05b3cfb5ffbdCut
import PolygonDissection.ExteriorHeavyParts.SelfS1P4L2G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior40 : List Block := [⟨2698,1,30671⟩,⟨16661,1,255⟩,⟨36896,2,44080⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT0To43.t40.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT0To43.t40 (by exact fun _ h => h))
def prior41 : List Block := [⟨2760,1,55244⟩,⟨4098,2,27651⟩,⟨16661,1,255⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT0To43.t41.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT0To43.t41 (by exact fun _ h => h))
def prior42 : List Block := [⟨3394,1,42435⟩,⟨16917,1,447⟩,⟨32768,2,40960⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT0To43.t42.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT0To43.t42 (by exact fun _ h => h))
def prior43 : List Block := [⟨4098,2,27651⟩,⟨10248,1,7692⟩,⟨16661,1,255⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT0To43.t43.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT0To43.t43 (by exact fun _ h => h))
def prior44 : List Block := [⟨4098,2,27651⟩,⟨16661,1,255⟩,⟨35496,1,47100⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t44.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t44 (by exact fun _ h => h))
def prior45 : List Block := [⟨4104,2,3084⟩,⟨10242,1,32259⟩,⟨16661,1,255⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t45.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t45 (by exact fun _ h => h))
def prior46 : List Block := [⟨4104,2,3084⟩,⟨10272,1,7728⟩,⟨16661,1,255⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t46.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t46 (by exact fun _ h => h))
def prior47 : List Block := [⟨4104,2,3084⟩,⟨10272,1,7728⟩,⟨49429,1,41215⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t47.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t47 (by exact fun _ h => h))
def prior48 : List Block := [⟨4104,2,3084⟩,⟨10304,1,56832⟩,⟨16661,1,255⟩]
private def next48 : List Block := [⟨34466,1,54003⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next48) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34466,1,54003⟩::prior48) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)
def prior49 : List Block := [⟨4104,2,3084⟩,⟨10530,1,32499⟩,⟨49685,1,41407⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t49.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t49 (by exact fun _ h => h))
def prior50 : List Block := [⟨4104,2,3084⟩,⟨10592,1,57072⟩,⟨49685,1,41407⟩]
private def next50 : List Block := [⟨1154,1,29507⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next50) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,29507⟩::prior50) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
def prior51 : List Block := [⟨4104,2,3084⟩,⟨16661,1,255⟩,⟨43040,1,48688⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t51.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t51 (by exact fun _ h => h))
def prior52 : List Block := [⟨4160,2,52224⟩,⟨10248,1,7692⟩,⟨16661,1,255⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t52.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t52 (by exact fun _ h => h))
def prior53 : List Block := [⟨4160,2,52224⟩,⟨16661,1,255⟩,⟨41992,1,47884⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t53.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t53 (by exact fun _ h => h))
def prior54 : List Block := [⟨4362,2,27855⟩,⟨10272,1,7728⟩,⟨49685,1,41407⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t54.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t54 (by exact fun _ h => h))
def prior55 : List Block := [⟨6338,1,47683⟩,⟨16917,1,447⟩,⟨32768,2,40960⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t55.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t55 (by exact fun _ h => h))
def prior56 : List Block := [⟨10248,1,7692⟩,⟨16661,1,255⟩,⟨32768,2,40960⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t56.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t56 (by exact fun _ h => h))
def prior57 : List Block := [⟨10248,1,7692⟩,⟨20759,1,27900⟩,⟨33312,2,41392⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t57.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t57 (by exact fun _ h => h))
def prior58 : List Block := [⟨14376,1,4668⟩,⟨16661,1,255⟩,⟨32768,2,40960⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t58.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t58 (by exact fun _ h => h))
def prior59 : List Block := [⟨258,2,24771⟩,⟨21077,1,52671⟩]
private def next59 : List Block := [⟨33928,1,45900⟩,⟨33952,1,45936⟩,⟨34952,1,46668⟩,⟨34976,1,46704⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next59) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33928,1,45900⟩::prior59) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨33952,1,45936⟩::prior59) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34952,1,46668⟩::prior59) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨34976,1,46704⟩::prior59) (dest:=prior10) (by decide +kernel) p10),(by simp)⟩)⟩)⟩)⟩)
def prior60 : List Block := [⟨258,2,24771⟩,⟨49685,1,41407⟩]
private def next60 : List Block := [⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨14376,1,4668⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next60) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior60) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨10272,1,7728⟩::prior60) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨14376,1,4668⟩::prior60) (dest:=prior8) (by decide +kernel) p8),(by simp)⟩)⟩)⟩)
def prior61 : List Block := [⟨258,2,24771⟩,⟨53789,1,44467⟩]
private def next61 : List Block := [⟨9248,1,6960⟩,⟨10272,1,7728⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next61) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨9248,1,6960⟩::prior61) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨10272,1,7728⟩::prior61) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)⟩)
def prior62 : List Block := [⟨264,2,204⟩,⟨53269,1,44095⟩]
private def next62 : List Block := [⟨1730,1,45763⟩,⟨2722,1,30707⟩,⟨9218,1,31491⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next62) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1730,1,45763⟩::prior62) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2722,1,30707⟩::prior62) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9218,1,31491⟩::prior62) (dest:=prior13) (by decide +kernel) p13),(by simp)⟩)⟩)⟩)
def prior63 : List Block := [⟨320,2,49344⟩,⟨21015,1,28092⟩]
private def next63 : List Block := [⟨33928,1,45900⟩,⟨33952,1,45936⟩,⟨34952,1,46668⟩,⟨34976,1,46704⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next63) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33928,1,45900⟩::prior63) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨33952,1,45936⟩::prior63) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34952,1,46668⟩::prior63) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨34976,1,46704⟩::prior63) (dest:=prior21) (by decide +kernel) p21),(by simp)⟩)⟩)⟩)⟩)
def prior64 : List Block := [⟨320,2,49344⟩,⟨49685,1,41407⟩]
private def next64 : List Block := [⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨14376,1,4668⟩]
theorem p64 : CoverBook.AtBlocks record.model prior64 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next64) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior64) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨10272,1,7728⟩::prior64) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨14376,1,4668⟩::prior64) (dest:=prior18) (by decide +kernel) p18),(by simp)⟩)⟩)⟩)
def prior65 : List Block := [⟨320,2,49344⟩,⟨53789,1,44467⟩]
private def next65 : List Block := [⟨1154,1,29507⟩,⟨2178,1,30275⟩]
theorem p65 : CoverBook.AtBlocks record.model prior65 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next65) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,29507⟩::prior65) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2178,1,30275⟩::prior65) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)⟩)
def prior66 : List Block := [⟨834,2,41283⟩,⟨53269,1,44095⟩]
private def next66 : List Block := [⟨1160,1,4940⟩,⟨1184,1,4976⟩]
theorem p66 : CoverBook.AtBlocks record.model prior66 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next66) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,4940⟩::prior66) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨1184,1,4976⟩::prior66) (dest:=prior22) (by decide +kernel) p22),(by simp)⟩)⟩)
def prior67 : List Block := [⟨1154,1,29507⟩,⟨20501,1,3135⟩]
theorem p67 : CoverBook.AtBlocks record.model prior67 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t67.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t67 (by exact fun _ h => h))
def prior68 : List Block := [⟨1160,1,4940⟩,⟨20501,1,3135⟩]
theorem p68 : CoverBook.AtBlocks record.model prior68 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t68.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t68 (by exact fun _ h => h))
def prior69 : List Block := [⟨1216,1,54080⟩,⟨20501,1,3135⟩]
private def next69 : List Block := [⟨258,2,24771⟩,⟨514,2,24963⟩,⟨33032,2,41164⟩,⟨33056,2,41200⟩,⟨33288,2,41356⟩,⟨33312,2,41392⟩,⟨33546,2,49487⟩,⟨33570,2,49523⟩]
theorem p69 : CoverBook.AtBlocks record.model prior69 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next69) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,24771⟩::prior69) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨514,2,24963⟩::prior69) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33032,2,41164⟩::prior69) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨33056,2,41200⟩::prior69) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨33288,2,41356⟩::prior69) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L2G1x2.act1 SelfS1P4L2G1x2.act2) (prior:=⟨33312,2,41392⟩::prior69) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33546,2,49487⟩::prior69) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨33570,2,49523⟩::prior69) (dest:=prior27) (by decide +kernel) p27),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior70 : List Block := [⟨1474,1,45955⟩,⟨20501,1,3135⟩]
theorem p70 : CoverBook.AtBlocks record.model prior70 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t70.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t70 (by exact fun _ h => h))
def prior71 : List Block := [⟨1994,1,45583⟩,⟨20501,1,3135⟩]
private def next71 : List Block := [⟨32768,2,40960⟩]
theorem p71 : CoverBook.AtBlocks record.model prior71 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next71) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,40960⟩::prior71) (dest:=prior30) (by decide +kernel) p30),(by simp)⟩)
def prior72 : List Block := [⟨4098,2,27651⟩,⟨16661,1,255⟩]
private def next72 : List Block := [⟨2760,1,55244⟩,⟨2784,1,55280⟩,⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨35496,1,47100⟩]
theorem p72 : CoverBook.AtBlocks record.model prior72 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next72) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2760,1,55244⟩::prior72) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨2784,1,55280⟩::prior72) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior72) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨10272,1,7728⟩::prior72) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨35496,1,47100⟩::prior72) (dest:=prior44) (by decide +kernel) p44),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior73 : List Block := [⟨4104,2,3084⟩,⟨16661,1,255⟩]
private def next73 : List Block := [⟨10242,1,32259⟩,⟨10272,1,7728⟩,⟨10304,1,56832⟩,⟨43040,1,48688⟩]
theorem p73 : CoverBook.AtBlocks record.model prior73 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next73) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10242,1,32259⟩::prior73) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10272,1,7728⟩::prior73) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10304,1,56832⟩::prior73) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43040,1,48688⟩::prior73) (dest:=prior51) (by decide +kernel) p51),(by simp)⟩)⟩)⟩)⟩)
def prior74 : List Block := [⟨4104,2,3084⟩,⟨49429,1,41215⟩]
private def next74 : List Block := [⟨10272,1,7728⟩,⟨10786,1,32691⟩,⟨10848,1,57264⟩]
theorem p74 : CoverBook.AtBlocks record.model prior74 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next74) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10272,1,7728⟩::prior74) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨10786,1,32691⟩::prior74) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨10848,1,57264⟩::prior74) (dest:=prior50) (by decide +kernel) p50),(by simp)⟩)⟩)⟩)
def prior75 : List Block := [⟨4160,2,52224⟩,⟨16661,1,255⟩]
private def next75 : List Block := [⟨9218,1,31491⟩,⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨41992,1,47884⟩,⟨42016,1,47920⟩]
theorem p75 : CoverBook.AtBlocks record.model prior75 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 13)) (next:=next75) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨9218,1,31491⟩::prior75) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior75) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨10272,1,7728⟩::prior75) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41992,1,47884⟩::prior75) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨42016,1,47920⟩::prior75) (dest:=prior53) (by decide +kernel) p53),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior76 : List Block := [⟨4362,2,27855⟩,⟨49685,1,41407⟩]
private def next76 : List Block := [⟨2208,1,5744⟩,⟨10272,1,7728⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next76) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act2 (prior:=⟨2208,1,5744⟩::prior76) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10272,1,7728⟩::prior76) (dest:=prior54) (by decide +kernel) p54),(by simp)⟩)⟩)
def prior77 : List Block := [⟨4424,2,52428⟩,⟨49685,1,41407⟩]
private def next77 : List Block := [⟨1154,1,29507⟩,⟨9218,1,31491⟩]
theorem p77 : CoverBook.AtBlocks record.model prior77 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next77) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,29507⟩::prior77) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L2G1x2.act1 (prior:=⟨9218,1,31491⟩::prior77) (dest:=prior32) (by decide +kernel) p32),(by simp)⟩)⟩)
def prior78 : List Block := [⟨10242,1,32259⟩,⟨50005,1,24959⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t78.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t78 (by exact fun _ h => h))
def prior79 : List Block := [⟨10248,1,7692⟩,⟨49943,1,49532⟩]
theorem p79 : CoverBook.AtBlocks record.model prior79 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L2.EGT44To94.t79.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L2.EGT44To94.t79 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L2.Even.p79
