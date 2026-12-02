import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P15L2Data
import PolygonDissection.ExteriorHeavyParts.S1P15L2GT2To35
import PolygonDissection.ExteriorHeavyParts.S1P15L2GT36To68
import PolygonDissection.ExteriorHeavyParts.S1P15L2GuidedN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.SelfS1P15L2G1
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨2184,1,5708⟩,⟨5173,1,3855⟩,⟨16384,2,40960⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT2To35.t32.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT2To35.t32 (by exact fun _ h => h))
def prior33 : List Block := [⟨2498,1,46723⟩,⟨5149,1,3891⟩,⟨16384,2,40960⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT2To35.t33.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT2To35.t33 (by exact fun _ h => h))
def prior34 : List Block := [⟨3266,1,46403⟩,⟨4381,1,3315⟩,⟨16384,2,40960⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT2To35.t34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT2To35.t34 (by exact fun _ h => h))
def prior35 : List Block := [⟨4381,1,3315⟩,⟨9410,1,43843⟩,⟨16384,2,40960⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT2To35.t35.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT2To35.t35 (by exact fun _ h => h))
def prior36 : List Block := [⟨4381,1,3315⟩,⟨9794,1,47747⟩,⟨16384,2,40960⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t36.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t36 (by exact fun _ h => h))
def prior37 : List Block := [⟨4381,1,3315⟩,⟨11330,1,48387⟩,⟨16384,2,40960⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t37 (by exact fun _ h => h))
def prior38 : List Block := [⟨258,2,24771⟩,⟨4117,1,3135⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t38.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t38 (by exact fun _ h => h))
def prior39 : List Block := [⟨258,2,24771⟩,⟨5149,1,3891⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t39 (by exact fun _ h => h))
def prior40 : List Block := [⟨264,2,204⟩,⟨4117,1,3135⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t40.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t40 (by exact fun _ h => h))
def prior41 : List Block := [⟨264,2,204⟩,⟨5143,1,28476⟩]
private def next41 : List Block := [⟨17056,1,45552⟩,⟨26656,1,48688⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next41) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17056,1,45552⟩::prior41) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26656,1,48688⟩::prior41) (dest:=prior6) (by decide +kernel) p6),(by simp)⟩)⟩)
def prior42 : List Block := [⟨264,2,204⟩,⟨5173,1,3855⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t42.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t42 (by exact fun _ h => h))
def prior43 : List Block := [⟨264,2,204⟩,⟨5205,1,53055⟩]
private def next43 : List Block := [⟨642,1,29123⟩,⟨10242,1,32259⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next43) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,29123⟩::prior43) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10242,1,32259⟩::prior43) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)⟩)
def prior44 : List Block := [⟨264,2,204⟩,⟨20501,1,44095⟩]
private def next44 : List Block := [⟨672,1,4592⟩,⟨1730,1,45763⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next44) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,4592⟩::prior44) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1730,1,45763⟩::prior44) (dest:=prior4) (by decide +kernel) p4),(by simp)⟩)⟩)
def prior45 : List Block := [⟨264,2,204⟩,⟨21557,1,44815⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t45.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t45 (by exact fun _ h => h))
def prior46 : List Block := [⟨320,2,49344⟩,⟨4117,1,3135⟩]
private def next46 : List Block := [⟨648,1,4556⟩,⟨672,1,4592⟩,⟨18058,1,53967⟩,⟨18082,1,54003⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next46) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,4556⟩::prior46) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨672,1,4592⟩::prior46) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18058,1,53967⟩::prior46) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨18082,1,54003⟩::prior46) (dest:=prior9) (by decide +kernel) p9),(by simp)⟩)⟩)⟩)⟩)
def prior47 : List Block := [⟨320,2,49344⟩,⟨5149,1,3891⟩]
private def next47 : List Block := [⟨18592,1,46704⟩,⟨25120,1,47536⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next47) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18592,1,46704⟩::prior47) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨25120,1,47536⟩::prior47) (dest:=prior11) (by decide +kernel) p11),(by simp)⟩)⟩)
def prior48 : List Block := [⟨1026,2,25347⟩,⟨4117,1,3135⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t48.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t48 (by exact fun _ h => h))
def prior49 : List Block := [⟨1026,2,25347⟩,⟨4381,1,3315⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t49.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t49 (by exact fun _ h => h))
def prior50 : List Block := [⟨1032,2,780⟩,⟨8610,1,26803⟩]
private def next50 : List Block := [⟨20501,1,44095⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next50) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨20501,1,44095⟩::prior50) (dest:=prior22) (by decide +kernel) p22),(by simp)⟩)
def prior51 : List Block := [⟨1032,2,780⟩,⟨8672,1,51376⟩]
private def next51 : List Block := [⟨2562,1,26499⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next51) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2562,1,26499⟩::prior51) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)
def prior52 : List Block := [⟨1032,2,780⟩,⟨24706,1,51267⟩]
private def next52 : List Block := [⟨2592,1,1968⟩,⟨2624,1,51072⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 9)) (next:=next52) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2592,1,1968⟩::prior52) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2624,1,51072⟩::prior52) (dest:=prior19) (by decide +kernel) p19),(by simp)⟩)⟩)
def prior53 : List Block := [⟨1032,2,780⟩,⟨24768,1,26688⟩]
private def next53 : List Block := [⟨4375,1,27900⟩,⟨4405,1,3279⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next53) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4375,1,27900⟩::prior53) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4405,1,3279⟩::prior53) (dest:=prior21) (by decide +kernel) p21),(by simp)⟩)⟩)
def prior54 : List Block := [⟨1088,2,49920⟩,⟨4117,1,3135⟩]
private def next54 : List Block := [⟨642,1,29123⟩,⟨906,1,28943⟩,⟨930,1,28979⟩,⟨17032,1,45516⟩,⟨17056,1,45552⟩,⟨17320,1,45372⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next54) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,29123⟩::prior54) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨906,1,28943⟩::prior54) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨930,1,28979⟩::prior54) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17032,1,45516⟩::prior54) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨17056,1,45552⟩::prior54) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17320,1,45372⟩::prior54) (dest:=prior25) (by decide +kernel) p25),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior55 : List Block := [⟨1088,2,49920⟩,⟨4381,1,3315⟩]
private def next55 : List Block := [⟨642,1,29123⟩,⟨2178,1,30275⟩,⟨8706,1,31107⟩,⟨10242,1,32259⟩,⟨24706,1,51267⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next55) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,29123⟩::prior55) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2178,1,30275⟩::prior55) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8706,1,31107⟩::prior55) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10242,1,32259⟩::prior55) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨24706,1,51267⟩::prior55) (dest:=prior28) (by decide +kernel) p28),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior56 : List Block := [⟨1290,2,25551⟩,⟨4117,1,3135⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t56.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t56 (by exact fun _ h => h))
def prior57 : List Block := [⟨1320,2,1020⟩,⟨2178,1,30275⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t57.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t57 (by exact fun _ h => h))
def prior58 : List Block := [⟨1320,2,1020⟩,⟨8706,1,31107⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t58.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t58 (by exact fun _ h => h))
def prior59 : List Block := [⟨1352,2,50124⟩,⟨4117,1,3135⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t59.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t59 (by exact fun _ h => h))
def prior60 : List Block := [⟨4117,1,3135⟩,⟨16384,2,40960⟩]
private def next60 : List Block := [⟨648,1,4556⟩,⟨672,1,4592⟩,⟨936,1,4412⟩,⟨1730,1,45763⟩,⟨1994,1,45583⟩,⟨2018,1,45619⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next60) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,4556⟩::prior60) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨672,1,4592⟩::prior60) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨936,1,4412⟩::prior60) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1730,1,45763⟩::prior60) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1994,1,45583⟩::prior60) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨2018,1,45619⟩::prior60) (dest:=prior31) (by decide +kernel) p31),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior61 : List Block := [⟨4117,1,3135⟩,⟨16648,2,41164⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t61.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t61 (by exact fun _ h => h))
def prior62 : List Block := [⟨4117,1,3135⟩,⟨17416,2,41740⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t62.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t62 (by exact fun _ h => h))
def prior63 : List Block := [⟨4117,1,3135⟩,⟨17704,2,41980⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t63.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t63 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.Guided
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.Guided.p63
