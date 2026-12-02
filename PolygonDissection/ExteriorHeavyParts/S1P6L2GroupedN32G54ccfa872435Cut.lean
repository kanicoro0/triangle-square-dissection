import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P6L2Data
import PolygonDissection.ExteriorHeavyParts.S1P6L2GroupedN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S1P6L2ZEGT32To53
import PolygonDissection.ExteriorHeavyParts.SelfS1P6L2G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L2.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨1994,1,45583⟩,⟨4117,1,3135⟩,⟨16384,2,40960⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P6L2.ZEGT32To53.t32.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P6L2.ZEGT32To53.t32 (by exact fun _ h => h))
def prior33 : List Block := [⟨2178,1,30275⟩,⟨4693,1,52671⟩,⟨16648,2,41164⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P6L2.ZEGT32To53.t33.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P6L2.ZEGT32To53.t33 (by exact fun _ h => h))
def prior34 : List Block := [⟨2184,1,5708⟩,⟨4375,1,27900⟩,⟨16928,2,41392⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P6L2.ZEGT32To53.t34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P6L2.ZEGT32To53.t34 (by exact fun _ h => h))
def prior35 : List Block := [⟨2184,1,5708⟩,⟨4951,1,44412⟩,⟨16384,2,40960⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P6L2.ZEGT32To53.t35.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P6L2.ZEGT32To53.t35 (by exact fun _ h => h))
def prior36 : List Block := [⟨2498,1,46723⟩,⟨4637,1,3507⟩,⟨16384,2,40960⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P6L2.ZEGT32To53.t36.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P6L2.ZEGT32To53.t36 (by exact fun _ h => h))
def prior37 : List Block := [⟨4117,1,3135⟩,⟨10242,1,32259⟩,⟨17224,2,24908⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P6L2.ZEGT32To53.t37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P6L2.ZEGT32To53.t37 (by exact fun _ h => h))
def prior38 : List Block := [⟨4117,1,3135⟩,⟨10506,1,32463⟩,⟨16928,2,41392⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P6L2.ZEGT32To53.t38.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P6L2.ZEGT32To53.t38 (by exact fun _ h => h))
def prior39 : List Block := [⟨4375,1,27900⟩,⟨10248,1,7692⟩,⟨16928,2,41392⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P6L2.ZEGT32To53.t39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P6L2.ZEGT32To53.t39 (by exact fun _ h => h))
def prior40 : List Block := [⟨258,2,24771⟩,⟨4117,1,3135⟩]
private def next40 : List Block := [⟨1216,1,54080⟩,⟨17544,1,45900⟩,⟨17568,1,45936⟩,⟨18120,1,29388⟩,⟨18144,1,29424⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next40) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1216,1,54080⟩::prior40) (dest:=prior0) (by decide +kernel) p0),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17544,1,45900⟩::prior40) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨17568,1,45936⟩::prior40) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18120,1,29388⟩::prior40) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨18144,1,29424⟩::prior40) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior41 : List Block := [⟨258,2,24771⟩,⟨4693,1,52671⟩]
private def next41 : List Block := [⟨17544,1,45900⟩,⟨17568,1,45936⟩,⟨18568,1,46668⟩,⟨18592,1,46704⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next41) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17544,1,45900⟩::prior41) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨17568,1,45936⟩::prior41) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18568,1,46668⟩::prior41) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨18592,1,46704⟩::prior41) (dest:=prior5) (by decide +kernel) p5),(by simp)⟩)⟩)⟩)⟩)
def prior42 : List Block := [⟨258,2,24771⟩,⟨21021,1,44467⟩]
private def next42 : List Block := [⟨9248,1,6960⟩,⟨10272,1,7728⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next42) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨9248,1,6960⟩::prior42) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨10272,1,7728⟩::prior42) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)⟩)
def prior43 : List Block := [⟨264,2,204⟩,⟨4117,1,3135⟩]
private def next43 : List Block := [⟨1730,1,45763⟩,⟨10304,1,56832⟩,⟨18114,1,4803⟩,⟨18144,1,29424⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next43) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1730,1,45763⟩::prior43) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10304,1,56832⟩::prior43) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18114,1,4803⟩::prior43) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18144,1,29424⟩::prior43) (dest:=prior13) (by decide +kernel) p13),(by simp)⟩)⟩)⟩)⟩)
def prior44 : List Block := [⟨264,2,204⟩,⟨20501,1,44095⟩]
private def next44 : List Block := [⟨1730,1,45763⟩,⟨2722,1,30707⟩,⟨9218,1,31491⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next44) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1730,1,45763⟩::prior44) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2722,1,30707⟩::prior44) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9218,1,31491⟩::prior44) (dest:=prior14) (by decide +kernel) p14),(by simp)⟩)⟩)⟩)
def prior45 : List Block := [⟨320,2,49344⟩,⟨4117,1,3135⟩]
private def next45 : List Block := [⟨1154,1,29507⟩,⟨17544,1,45900⟩,⟨17568,1,45936⟩,⟨18058,1,53967⟩,⟨18082,1,54003⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next45) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,29507⟩::prior45) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17544,1,45900⟩::prior45) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨17568,1,45936⟩::prior45) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18058,1,53967⟩::prior45) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨18082,1,54003⟩::prior45) (dest:=prior19) (by decide +kernel) p19),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior46 : List Block := [⟨320,2,49344⟩,⟨4631,1,28092⟩]
private def next46 : List Block := [⟨17544,1,45900⟩,⟨17568,1,45936⟩,⟨18568,1,46668⟩,⟨18592,1,46704⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next46) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17544,1,45900⟩::prior46) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨17568,1,45936⟩::prior46) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18568,1,46668⟩::prior46) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨18592,1,46704⟩::prior46) (dest:=prior21) (by decide +kernel) p21),(by simp)⟩)⟩)⟩)⟩)
def prior47 : List Block := [⟨320,2,49344⟩,⟨21021,1,44467⟩]
private def next47 : List Block := [⟨1154,1,29507⟩,⟨2178,1,30275⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next47) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,29507⟩::prior47) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2178,1,30275⟩::prior47) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)⟩)
def prior48 : List Block := [⟨834,2,41283⟩,⟨10248,1,7692⟩]
private def next48 : List Block := [⟨4117,1,3135⟩,⟨20501,1,44095⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next48) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior48) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨20501,1,44095⟩::prior48) (dest:=prior23) (by decide +kernel) p23),(by simp)⟩)⟩)
def prior49 : List Block := [⟨834,2,41283⟩,⟨26632,1,48652⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P6L2.ZEGT32To53.t49.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P6L2.ZEGT32To53.t49 (by exact fun _ h => h))
def prior50 : List Block := [⟨4117,1,3135⟩,⟨16384,2,40960⟩]
private def next50 : List Block := [⟨1160,1,4940⟩,⟨1184,1,4976⟩,⟨1474,1,45955⟩,⟨1730,1,45763⟩,⟨1994,1,45583⟩,⟨2018,1,45619⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next50) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,4940⟩::prior50) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨1184,1,4976⟩::prior50) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1474,1,45955⟩::prior50) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act1 (prior:=⟨1730,1,45763⟩::prior50) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1994,1,45583⟩::prior50) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨2018,1,45619⟩::prior50) (dest:=prior32) (by decide +kernel) p32),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior51 : List Block := [⟨4117,1,3135⟩,⟨16648,2,41164⟩]
private def next51 : List Block := [⟨514,2,24963⟩,⟨1154,1,29507⟩,⟨1730,1,45763⟩,⟨10786,1,32691⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next51) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act1 (prior:=⟨514,2,24963⟩::prior51) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,29507⟩::prior51) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act1 (prior:=⟨1730,1,45763⟩::prior51) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P6L2G1x2.act1 SelfS1P6L2G1x2.act2) (prior:=⟨10786,1,32691⟩::prior51) (dest:=prior38) (by decide +kernel) p38),(by simp)⟩)⟩)⟩)⟩)
def prior52 : List Block := [⟨4117,1,3135⟩,⟨17162,2,49487⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P6L2.ZEGT32To53.t52.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P6L2.ZEGT32To53.t52 (by exact fun _ h => h))
def prior53 : List Block := [⟨4117,1,3135⟩,⟨17218,2,323⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P6L2.ZEGT32To53.t53.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P6L2.ZEGT32To53.t53 (by exact fun _ h => h))
def prior54 : List Block := [⟨4117,1,3135⟩,⟨17224,2,24908⟩]
private def next54 : List Block := [⟨1154,1,29507⟩,⟨10242,1,32259⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next54) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,29507⟩::prior54) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10242,1,32259⟩::prior54) (dest:=prior37) (by decide +kernel) p37),(by simp)⟩)⟩)
def prior55 : List Block := [⟨4375,1,27900⟩,⟨16904,2,41356⟩]
private def next55 : List Block := [⟨2208,1,5744⟩,⟨10272,1,7728⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next55) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨2208,1,5744⟩::prior55) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨10272,1,7728⟩::prior55) (dest:=prior39) (by decide +kernel) p39),(by simp)⟩)⟩)
def prior56 : List Block := [⟨4381,1,3315⟩,⟨16384,2,40960⟩]
private def next56 : List Block := [⟨1730,1,45763⟩,⟨9794,1,47747⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next56) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act1 (prior:=⟨1730,1,45763⟩::prior56) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act1 (prior:=⟨9794,1,47747⟩::prior56) (dest:=prior36) (by decide +kernel) p36),(by simp)⟩)⟩)
def prior57 : List Block := [⟨4437,1,52479⟩,⟨16904,2,41356⟩]
private def next57 : List Block := [⟨1154,1,29507⟩,⟨9218,1,31491⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next57) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,29507⟩::prior57) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act1 (prior:=⟨9218,1,31491⟩::prior57) (dest:=prior33) (by decide +kernel) p33),(by simp)⟩)⟩)
def prior58 : List Block := [⟨4951,1,44412⟩,⟨16384,2,40960⟩]
private def next58 : List Block := [⟨1160,1,4940⟩,⟨1184,1,4976⟩,⟨2184,1,5708⟩,⟨2208,1,5744⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next58) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,4940⟩::prior58) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨1184,1,4976⟩::prior58) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2184,1,5708⟩::prior58) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨2208,1,5744⟩::prior58) (dest:=prior35) (by decide +kernel) p35),(by simp)⟩)⟩)⟩)⟩)
def prior59 : List Block := [⟨258,2,24771⟩]
private def next59 : List Block := [⟨4117,1,3135⟩,⟨4693,1,52671⟩,⟨21021,1,44467⟩,⟨21045,1,44431⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next59) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior59) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4693,1,52671⟩::prior59) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21021,1,44467⟩::prior59) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨21045,1,44431⟩::prior59) (dest:=prior42) (by decide +kernel) p42),(by simp)⟩)⟩)⟩)⟩)
def prior60 : List Block := [⟨264,2,204⟩]
private def next60 : List Block := [⟨4117,1,3135⟩,⟨20501,1,44095⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next60) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior60) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨20501,1,44095⟩::prior60) (dest:=prior44) (by decide +kernel) p44),(by simp)⟩)⟩)
def prior61 : List Block := [⟨320,2,49344⟩]
private def next61 : List Block := [⟨4117,1,3135⟩,⟨4631,1,28092⟩,⟨21021,1,44467⟩,⟨21045,1,44431⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next61) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior61) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4631,1,28092⟩::prior61) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21021,1,44467⟩::prior61) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨21045,1,44431⟩::prior61) (dest:=prior47) (by decide +kernel) p47),(by simp)⟩)⟩)⟩)⟩)
def prior62 : List Block := [⟨834,2,41283⟩]
private def next62 : List Block := [⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨26632,1,48652⟩,⟨26656,1,48688⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next62) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior62) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨10272,1,7728⟩::prior62) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26632,1,48652⟩::prior62) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨26656,1,48688⟩::prior62) (dest:=prior49) (by decide +kernel) p49),(by simp)⟩)⟩)⟩)⟩)
def prior63 : List Block := [⟨16384,2,40960⟩]
private def next63 : List Block := [⟨4117,1,3135⟩,⟨4381,1,3315⟩,⟨4405,1,3279⟩,⟨4637,1,3507⟩,⟨4661,1,3471⟩,⟨4951,1,44412⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next63) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior63) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4381,1,3315⟩::prior63) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act2 (prior:=⟨4405,1,3279⟩::prior63) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P6L2G1x2.act1 (prior:=⟨4637,1,3507⟩::prior63) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P6L2G1x2.act1 SelfS1P6L2G1x2.act2) (prior:=⟨4661,1,3471⟩::prior63) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4951,1,44412⟩::prior63) (dest:=prior58) (by decide +kernel) p58),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L2.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P6L2.Grouped.p63
