import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P15L12Data
import PolygonDissection.ExteriorHeavyParts.S1P15L12ZEGL420To486
import PolygonDissection.ExteriorHeavyParts.S1P15L12ZEGT2To43
import PolygonDissection.ExteriorHeavyParts.SelfS1P15L12G1x2x4
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L12.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨258,2,195⟩,⟨5205,1,53055⟩,⟨17032,1,29132⟩,⟨43040,1,48688⟩]
private def terminal0 : RejectedPartition record.model := ⟨HeavyS1P15L12.ZEGL420To486.c486,HeavyS1P15L12.ZEGL420To486.rejects _ (by decide +kernel)⟩
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal0 (by exact fun _ h => h))
def prior1 : List Block := [⟨1026,2,771⟩,⟨2568,1,1932⟩,⟨4437,1,52479⟩,⟨57504,1,51312⟩]
private def terminal1 : RejectedPartition record.model := ⟨HeavyS1P15L12.ZEGL420To486.c420,HeavyS1P15L12.ZEGL420To486.rejects _ (by decide +kernel)⟩
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1 (by exact fun _ h => h))
def prior2 : List Block := [⟨258,2,195⟩,⟨648,1,4556⟩,⟨20501,1,27711⟩]
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t2 (fun _ h => h)
def prior3 : List Block := [⟨258,2,195⟩,⟨5205,1,53055⟩,⟨17032,1,29132⟩]
private def next3 : List Block := [⟨43040,1,48688⟩]
theorem p3 : CoverBook.AtBlocks record.model prior3 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next3) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨43040,1,48688⟩::prior3) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior4 : List Block := [⟨258,2,195⟩,⟨18120,1,45772⟩,⟨36885,1,44095⟩]
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t4 (fun _ h => h)
def prior5 : List Block := [⟨320,2,49344⟩,⟨642,1,4547⟩,⟨4117,1,3135⟩]
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t5 (fun _ h => h)
def prior6 : List Block := [⟨320,2,49344⟩,⟨4117,1,3135⟩,⟨50826,1,53967⟩]
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t6 (fun _ h => h)
def prior7 : List Block := [⟨320,2,49344⟩,⟨5143,1,3900⟩,⟨18568,1,30284⟩]
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t7 (fun _ h => h)
def prior8 : List Block := [⟨642,1,4547⟩,⟨4117,1,3135⟩,⟨16384,2,24576⟩]
theorem p8 : CoverBook.AtBlocks record.model prior8 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t8 (fun _ h => h)
def prior9 : List Block := [⟨906,1,4367⟩,⟨4117,1,3135⟩,⟨16384,2,24576⟩]
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t9 (fun _ h => h)
def prior10 : List Block := [⟨1026,2,771⟩,⟨4437,1,52479⟩,⟨57480,1,51276⟩]
private def next10 : List Block := [⟨2592,1,1968⟩]
theorem p10 : CoverBook.AtBlocks record.model prior10 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next10) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨2592,1,1968⟩::prior10) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
def prior11 : List Block := [⟨1026,2,771⟩,⟨8648,1,51340⟩,⟨20501,1,27711⟩]
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t11 (fun _ h => h)
def prior12 : List Block := [⟨1026,2,771⟩,⟨20501,1,27711⟩,⟨41384,1,43196⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t12 (fun _ h => h)
def prior13 : List Block := [⟨1088,2,49920⟩,⟨4117,1,3135⟩,⟨17026,1,29123⟩]
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t13 (fun _ h => h)
def prior14 : List Block := [⟨1088,2,49920⟩,⟨4117,1,3135⟩,⟨17290,1,28943⟩]
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t14 (fun _ h => h)
def prior15 : List Block := [⟨1088,2,49920⟩,⟨4375,1,3324⟩,⟨17032,1,29132⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t15 (fun _ h => h)
def prior16 : List Block := [⟨1088,2,49920⟩,⟨4375,1,3324⟩,⟨18568,1,30284⟩]
theorem p16 : CoverBook.AtBlocks record.model prior16 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t16 (fun _ h => h)
def prior17 : List Block := [⟨1088,2,49920⟩,⟨4375,1,3324⟩,⟨57480,1,51276⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t17 (fun _ h => h)
def prior18 : List Block := [⟨2178,1,5699⟩,⟨5149,1,3891⟩,⟨16384,2,24576⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t18 (fun _ h => h)
def prior19 : List Block := [⟨4117,1,3135⟩,⟨16384,2,24576⟩,⟨34498,1,29379⟩]
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t19 (fun _ h => h)
def prior20 : List Block := [⟨4117,1,3135⟩,⟨16384,2,24576⟩,⟨34762,1,29199⟩]
theorem p20 : CoverBook.AtBlocks record.model prior20 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t20 (fun _ h => h)
def prior21 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩,⟨34504,1,29388⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t21 (fun _ h => h)
def prior22 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩,⟨36040,1,30028⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t22 (fun _ h => h)
def prior23 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩,⟨41152,1,26688⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t23 (fun _ h => h)
def prior24 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩,⟨42184,1,27468⟩]
theorem p24 : CoverBook.AtBlocks record.model prior24 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t24 (fun _ h => h)
def prior25 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩,⟨42568,1,31372⟩]
theorem p25 : CoverBook.AtBlocks record.model prior25 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t25 (fun _ h => h)
def prior26 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩,⟨44104,1,32012⟩]
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t26 (fun _ h => h)
def prior27 : List Block := [⟨5143,1,3900⟩,⟨16384,2,24576⟩,⟨35272,1,30348⟩]
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t27 (fun _ h => h)
def prior28 : List Block := [⟨258,2,195⟩,⟨4117,1,3135⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t28 (fun _ h => h)
def prior29 : List Block := [⟨258,2,195⟩,⟨5149,1,3891⟩]
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t29 (fun _ h => h)
def prior30 : List Block := [⟨258,2,195⟩,⟨5205,1,53055⟩]
private def next30 : List Block := [⟨17032,1,29132⟩,⟨17056,1,29168⟩,⟨33416,1,45516⟩,⟨33440,1,45552⟩]
theorem p30 : CoverBook.AtBlocks record.model prior30 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next30) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17032,1,29132⟩::prior30) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨17056,1,29168⟩::prior30) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act1 (prior:=⟨33416,1,45516⟩::prior30) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P15L12G1x2x4.act1 SelfS1P15L12G1x2x4.act2) SelfS1P15L12G1x2x4.act4) (prior:=⟨33440,1,45552⟩::prior30) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)⟩)⟩)⟩)
def prior31 : List Block := [⟨258,2,195⟩,⟨20501,1,27711⟩]
private def next31 : List Block := [⟨648,1,4556⟩,⟨672,1,4592⟩,⟨34504,1,29388⟩,⟨34528,1,29424⟩]
theorem p31 : CoverBook.AtBlocks record.model prior31 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next31) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨648,1,4556⟩::prior31) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨672,1,4592⟩::prior31) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act1 (prior:=⟨34504,1,29388⟩::prior31) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P15L12G1x2x4.act1 SelfS1P15L12G1x2x4.act2) SelfS1P15L12G1x2x4.act4) (prior:=⟨34528,1,29424⟩::prior31) (dest:=prior4) (by decide +kernel) p4),(by simp)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L12.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L12.Grouped.p31
