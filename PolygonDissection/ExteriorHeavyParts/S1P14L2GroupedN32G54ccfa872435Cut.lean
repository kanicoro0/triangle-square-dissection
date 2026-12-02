import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P14L2Data
import PolygonDissection.ExteriorHeavyParts.S1P14L2GroupedN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S1P14L2ZEGT2To35
import PolygonDissection.ExteriorHeavyParts.S1P14L2ZEGT36To81
import PolygonDissection.ExteriorHeavyParts.SelfS1P14L2G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨2498,1,46723⟩,⟨21533,1,3891⟩,⟨32768,2,40960⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t32.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t32 (by exact fun _ h => h))
def prior33 : List Block := [⟨3266,1,46403⟩,⟨20765,1,3315⟩,⟨32768,2,40960⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t33.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t33 (by exact fun _ h => h))
def prior34 : List Block := [⟨4362,2,27855⟩,⟨17429,1,831⟩,⟨41152,1,26688⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t34 (by exact fun _ h => h))
def prior35 : List Block := [⟨4392,2,3324⟩,⟨17429,1,831⟩,⟨41152,1,26688⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t35.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t35 (by exact fun _ h => h))
def prior36 : List Block := [⟨9410,1,43843⟩,⟨20765,1,3315⟩,⟨32768,2,40960⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t36.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t36 (by exact fun _ h => h))
def prior37 : List Block := [⟨258,2,24771⟩,⟨21533,1,3891⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t37 (by exact fun _ h => h))
def prior38 : List Block := [⟨264,2,204⟩,⟨21527,1,28476⟩]
private def next38 : List Block := [⟨33440,1,45552⟩,⟨43040,1,48688⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next38) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33440,1,45552⟩::prior38) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43040,1,48688⟩::prior38) (dest:=prior12) (by decide +kernel) p12),(by simp)⟩)⟩)
def prior39 : List Block := [⟨264,2,204⟩,⟨21557,1,3855⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t39 (by exact fun _ h => h))
def prior40 : List Block := [⟨264,2,204⟩,⟨21589,1,53055⟩]
private def next40 : List Block := [⟨642,1,29123⟩,⟨10242,1,32259⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next40) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,29123⟩::prior40) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10242,1,32259⟩::prior40) (dest:=prior8) (by decide +kernel) p8),(by simp)⟩)⟩)
def prior41 : List Block := [⟨264,2,204⟩,⟨50197,1,41791⟩]
private def next41 : List Block := [⟨642,1,29123⟩,⟨4770,1,32243⟩,⟨10242,1,32259⟩,⟨14370,1,29235⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next41) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,29123⟩::prior41) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4770,1,32243⟩::prior41) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10242,1,32259⟩::prior41) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨14370,1,29235⟩::prior41) (dest:=prior10) (by decide +kernel) p10),(by simp)⟩)⟩)⟩)⟩)
def prior42 : List Block := [⟨264,2,204⟩,⟨53269,1,44095⟩]
private def next42 : List Block := [⟨672,1,4592⟩,⟨1730,1,45763⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next42) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,4592⟩::prior42) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1730,1,45763⟩::prior42) (dest:=prior6) (by decide +kernel) p6),(by simp)⟩)⟩)
def prior43 : List Block := [⟨264,2,204⟩,⟨54325,1,44815⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t43.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t43 (by exact fun _ h => h))
def prior44 : List Block := [⟨320,2,49344⟩,⟨21533,1,3891⟩]
private def next44 : List Block := [⟨34976,1,46704⟩,⟨41504,1,47536⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next44) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34976,1,46704⟩::prior44) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41504,1,47536⟩::prior44) (dest:=prior14) (by decide +kernel) p14),(by simp)⟩)⟩)
def prior45 : List Block := [⟨642,1,29123⟩,⟨20501,1,3135⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t45.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t45 (by exact fun _ h => h))
def prior46 : List Block := [⟨648,1,4556⟩,⟨20501,1,3135⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t46.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t46 (by exact fun _ h => h))
def prior47 : List Block := [⟨704,1,53696⟩,⟨20501,1,3135⟩]
private def next47 : List Block := [⟨264,2,204⟩,⟨288,2,240⟩,⟨1026,2,25347⟩,⟨1290,2,25551⟩,⟨1314,2,25587⟩,⟨33800,2,41740⟩,⟨33824,2,41776⟩,⟨34088,2,41980⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next47) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨264,2,204⟩::prior47) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act2 (prior:=⟨288,2,240⟩::prior47) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1026,2,25347⟩::prior47) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1290,2,25551⟩::prior47) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act2 (prior:=⟨1314,2,25587⟩::prior47) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33800,2,41740⟩::prior47) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act2 (prior:=⟨33824,2,41776⟩::prior47) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34088,2,41980⟩::prior47) (dest:=prior20) (by decide +kernel) p20),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior48 : List Block := [⟨906,1,28943⟩,⟨20501,1,3135⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t48.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t48 (by exact fun _ h => h))
def prior49 : List Block := [⟨936,1,4412⟩,⟨20501,1,3135⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t49.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t49 (by exact fun _ h => h))
def prior50 : List Block := [⟨968,1,53516⟩,⟨20501,1,3135⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t50.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t50 (by exact fun _ h => h))
def prior51 : List Block := [⟨1026,2,25347⟩,⟨20765,1,3315⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t51.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t51 (by exact fun _ h => h))
def prior52 : List Block := [⟨1032,2,780⟩,⟨20759,1,27900⟩]
private def next52 : List Block := [⟨2592,1,1968⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next52) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2592,1,1968⟩::prior52) (dest:=prior22) (by decide +kernel) p22),(by simp)⟩)
def prior53 : List Block := [⟨1032,2,780⟩,⟨20789,1,3279⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t53.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t53 (by exact fun _ h => h))
def prior54 : List Block := [⟨1032,2,780⟩,⟨20821,1,52479⟩]
private def next54 : List Block := [⟨41090,1,51267⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next54) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41090,1,51267⟩::prior54) (dest:=prior24) (by decide +kernel) p24),(by simp)⟩)
def prior55 : List Block := [⟨1032,2,780⟩,⟨49429,1,41215⟩]
private def next55 : List Block := [⟨2562,1,26499⟩,⟨12450,1,25715⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next55) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2562,1,26499⟩::prior55) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨12450,1,25715⟩::prior55) (dest:=prior23) (by decide +kernel) p23),(by simp)⟩)⟩)
def prior56 : List Block := [⟨1032,2,780⟩,⟨53557,1,44239⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t56.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t56 (by exact fun _ h => h))
def prior57 : List Block := [⟨1088,2,49920⟩,⟨20765,1,3315⟩]
private def next57 : List Block := [⟨642,1,29123⟩,⟨2178,1,30275⟩,⟨8706,1,31107⟩,⟨10242,1,32259⟩,⟨41090,1,51267⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next57) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,29123⟩::prior57) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2178,1,30275⟩::prior57) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨8706,1,31107⟩::prior57) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨10242,1,32259⟩::prior57) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41090,1,51267⟩::prior57) (dest:=prior26) (by decide +kernel) p26),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior58 : List Block := [⟨1320,2,1020⟩,⟨53269,1,44095⟩]
private def next58 : List Block := [⟨2178,1,30275⟩,⟨8706,1,31107⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next58) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2178,1,30275⟩::prior58) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8706,1,31107⟩::prior58) (dest:=prior28) (by decide +kernel) p28),(by simp)⟩)⟩)
def prior59 : List Block := [⟨1730,1,45763⟩,⟨20501,1,3135⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t59.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t59 (by exact fun _ h => h))
def prior60 : List Block := [⟨1994,1,45583⟩,⟨20501,1,3135⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t60.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t60 (by exact fun _ h => h))
def prior61 : List Block := [⟨4392,2,3324⟩,⟨50197,1,41791⟩]
private def next61 : List Block := [⟨642,1,29123⟩,⟨2178,1,30275⟩,⟨8706,1,31107⟩,⟨10242,1,32259⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next61) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,29123⟩::prior61) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2178,1,30275⟩::prior61) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨8706,1,31107⟩::prior61) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨10242,1,32259⟩::prior61) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)⟩)⟩)⟩)
def prior62 : List Block := [⟨8586,1,26767⟩,⟨17429,1,831⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t62.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t62 (by exact fun _ h => h))
def prior63 : List Block := [⟨8616,1,2236⟩,⟨17429,1,831⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t63.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t63 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.Grouped.p63
