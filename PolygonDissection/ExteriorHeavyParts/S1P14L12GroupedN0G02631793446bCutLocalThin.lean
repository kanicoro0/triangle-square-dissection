import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P14L12Data
import PolygonDissection.ExteriorHeavyParts.S1P14L12ZEGL386To931
import PolygonDissection.ExteriorHeavyParts.S1P14L12ZEGT3To43
import PolygonDissection.ExteriorHeavyParts.SelfS1P14L12G1x2x4x8
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨258,2,195⟩,⟨4808,1,56780⟩,⟨43040,1,32304⟩,⟨82965,1,41791⟩]
private def terminal0 : RejectedPartition record.model := ⟨HeavyS1P14L12.ZEGL386To931.c931,HeavyS1P14L12.ZEGL386To931.rejects _ (by decide +kernel)⟩
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act1 (dest:=terminal0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal0 (by exact fun _ h => h))
def prior1 : List Block := [⟨258,2,195⟩,⟨21589,1,53055⟩,⟨33416,1,29132⟩,⟨75808,1,48688⟩]
private def terminal1 : RejectedPartition record.model := ⟨HeavyS1P14L12.ZEGL386To931.c386,HeavyS1P14L12.ZEGL386To931.rejects _ (by decide +kernel)⟩
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp SelfS1P14L12G1x2x4x8.act1 SelfS1P14L12G1x2x4x8.act2) SelfS1P14L12G1x2x4x8.act4) SelfS1P14L12G1x2x4x8.act8) (dest:=terminal1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1 (by exact fun _ h => h))
def prior2 : List Block := [⟨1026,2,771⟩,⟨2568,1,1932⟩,⟨20821,1,52479⟩,⟨106656,1,51312⟩]
private def terminal2 : RejectedPartition record.model := ⟨HeavyS1P14L12.ZEGL386To931.c818,HeavyS1P14L12.ZEGL386To931.rejects _ (by decide +kernel)⟩
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2 (by exact fun _ h => h))
def prior3 : List Block := [⟨258,2,195⟩,⟨648,1,4556⟩,⟨53269,1,27711⟩]
theorem p3 : CoverBook.AtBlocks record.model prior3 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t3 (fun _ h => h)
def prior4 : List Block := [⟨258,2,195⟩,⟨704,1,53696⟩,⟨20501,1,3135⟩]
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t4 (fun _ h => h)
def prior5 : List Block := [⟨258,2,195⟩,⟨704,1,53696⟩,⟨50197,1,25407⟩]
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t5 (fun _ h => h)
def prior6 : List Block := [⟨258,2,195⟩,⟨4808,1,56780⟩,⟨50197,1,25407⟩]
private def next6 : List Block := [⟨75808,1,48688⟩]
theorem p6 : CoverBook.AtBlocks record.model prior6 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next6) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act1 (prior:=⟨75808,1,48688⟩::prior6) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior7 : List Block := [⟨258,2,195⟩,⟨10304,1,56832⟩,⟨50197,1,25407⟩]
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t7 (fun _ h => h)
def prior8 : List Block := [⟨258,2,195⟩,⟨14408,1,53772⟩,⟨50197,1,25407⟩]
theorem p8 : CoverBook.AtBlocks record.model prior8 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t8 (fun _ h => h)
def prior9 : List Block := [⟨258,2,195⟩,⟨21589,1,53055⟩,⟨33416,1,29132⟩]
private def next9 : List Block := [⟨75808,1,48688⟩]
theorem p9 : CoverBook.AtBlocks record.model prior9 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next9) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨75808,1,48688⟩::prior9) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
def prior10 : List Block := [⟨258,2,195⟩,⟨34504,1,45772⟩,⟨86037,1,44095⟩]
theorem p10 : CoverBook.AtBlocks record.model prior10 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t10 (fun _ h => h)
def prior11 : List Block := [⟨704,1,53696⟩,⟨20501,1,3135⟩,⟨33794,2,25347⟩]
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t11 (fun _ h => h)
def prior12 : List Block := [⟨704,1,53696⟩,⟨20501,1,3135⟩,⟨34058,2,25551⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t12 (fun _ h => h)
def prior13 : List Block := [⟨1026,2,771⟩,⟨8648,1,51340⟩,⟨53269,1,27711⟩]
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t13 (fun _ h => h)
def prior14 : List Block := [⟨1026,2,771⟩,⟨20821,1,52479⟩,⟨106632,1,51276⟩]
private def next14 : List Block := [⟨2592,1,1968⟩]
theorem p14 : CoverBook.AtBlocks record.model prior14 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next14) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act4 SelfS1P14L12G1x2x4x8.act8) (prior:=⟨2592,1,1968⟩::prior14) (dest:=prior2) (by decide +kernel) p2),(by simp)⟩)
def prior15 : List Block := [⟨1026,2,771⟩,⟨41384,1,26812⟩,⟨86037,1,44095⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t15 (fun _ h => h)
def prior16 : List Block := [⟨1088,2,49920⟩,⟨20759,1,3324⟩,⟨33416,1,29132⟩]
theorem p16 : CoverBook.AtBlocks record.model prior16 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t16 (fun _ h => h)
def prior17 : List Block := [⟨1088,2,49920⟩,⟨20759,1,3324⟩,⟨34952,1,30284⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t17 (fun _ h => h)
def prior18 : List Block := [⟨1088,2,49920⟩,⟨20759,1,3324⟩,⟨106632,1,51276⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t18 (fun _ h => h)
def prior19 : List Block := [⟨1290,2,975⟩,⟨8768,1,55680⟩,⟨53269,1,27711⟩]
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t19 (fun _ h => h)
def prior20 : List Block := [⟨1290,2,975⟩,⟨41504,1,31152⟩,⟨86037,1,44095⟩]
theorem p20 : CoverBook.AtBlocks record.model prior20 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t20 (fun _ h => h)
def prior21 : List Block := [⟨2562,1,1923⟩,⟨4392,2,3324⟩,⟨50197,1,25407⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t21 (fun _ h => h)
def prior22 : List Block := [⟨4362,2,3279⟩,⟨17429,1,831⟩,⟨41152,1,43072⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t22 (fun _ h => h)
def prior23 : List Block := [⟨4362,2,3279⟩,⟨17429,1,831⟩,⟨106688,1,2112⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t23 (fun _ h => h)
def prior24 : List Block := [⟨4362,2,3279⟩,⟨33440,1,29168⟩,⟨82965,1,41791⟩]
theorem p24 : CoverBook.AtBlocks record.model prior24 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t24 (fun _ h => h)
def prior25 : List Block := [⟨4362,2,3279⟩,⟨34976,1,30320⟩,⟨82965,1,41791⟩]
theorem p25 : CoverBook.AtBlocks record.model prior25 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t25 (fun _ h => h)
def prior26 : List Block := [⟨17429,1,831⟩,⟨32768,2,24576⟩,⟨73920,1,26688⟩]
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t26 (fun _ h => h)
def prior27 : List Block := [⟨17429,1,831⟩,⟨37130,2,27855⟩,⟨73920,1,26688⟩]
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t27 (fun _ h => h)
def prior28 : List Block := [⟨20759,1,3324⟩,⟨32768,2,24576⟩,⟨67272,1,29388⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t28 (fun _ h => h)
def prior29 : List Block := [⟨20759,1,3324⟩,⟨32768,2,24576⟩,⟨68808,1,30028⟩]
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t29 (fun _ h => h)
def prior30 : List Block := [⟨20759,1,3324⟩,⟨32768,2,24576⟩,⟨73920,1,26688⟩]
theorem p30 : CoverBook.AtBlocks record.model prior30 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t30 (fun _ h => h)
def prior31 : List Block := [⟨20759,1,3324⟩,⟨32768,2,24576⟩,⟨74952,1,27468⟩]
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t31 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.Grouped.p31
