import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P14L2Data
import PolygonDissection.ExteriorHeavyParts.S1P14L2ZEGL130To258
import PolygonDissection.ExteriorHeavyParts.S1P14L2ZEGT2To35
import PolygonDissection.ExteriorHeavyParts.SelfS1P14L2G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨264,2,204⟩,⟨10242,1,32259⟩,⟨21589,1,53055⟩,⟨33440,1,45552⟩]
private def terminal0 : RejectedPartition record.model := ⟨HeavyS1P14L2.ZEGL130To258.c130,HeavyS1P14L2.ZEGL130To258.rejects _ (by decide +kernel)⟩
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (dest:=terminal0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal0 (by exact fun _ h => h))
def prior1 : List Block := [⟨1032,2,780⟩,⟨2592,1,1968⟩,⟨20821,1,52479⟩,⟨41090,1,51267⟩]
private def terminal1 : RejectedPartition record.model := ⟨HeavyS1P14L2.ZEGL130To258.c258,HeavyS1P14L2.ZEGL130To258.rejects _ (by decide +kernel)⟩
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1 (by exact fun _ h => h))
def prior2 : List Block := [⟨264,2,204⟩,⟨642,1,29123⟩,⟨21589,1,53055⟩]
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t2 (by exact fun _ h => h))
def prior3 : List Block := [⟨264,2,204⟩,⟨642,1,29123⟩,⟨50197,1,41791⟩]
theorem p3 : CoverBook.AtBlocks record.model prior3 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t3 (by exact fun _ h => h))
def prior4 : List Block := [⟨264,2,204⟩,⟨672,1,4592⟩,⟨53269,1,44095⟩]
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t4.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t4 (by exact fun _ h => h))
def prior5 : List Block := [⟨264,2,204⟩,⟨704,1,53696⟩,⟨20501,1,3135⟩]
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t5.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t5 (by exact fun _ h => h))
def prior6 : List Block := [⟨264,2,204⟩,⟨1730,1,45763⟩,⟨53269,1,44095⟩]
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t6.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t6 (by exact fun _ h => h))
def prior7 : List Block := [⟨264,2,204⟩,⟨4770,1,32243⟩,⟨50197,1,41791⟩]
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t7.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t7 (by exact fun _ h => h))
def prior8 : List Block := [⟨264,2,204⟩,⟨10242,1,32259⟩,⟨21589,1,53055⟩]
private def next8 : List Block := [⟨33440,1,45552⟩]
theorem p8 : CoverBook.AtBlocks record.model prior8 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next8) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33440,1,45552⟩::prior8) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior9 : List Block := [⟨264,2,204⟩,⟨10242,1,32259⟩,⟨50197,1,41791⟩]
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t9.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t9 (by exact fun _ h => h))
def prior10 : List Block := [⟨264,2,204⟩,⟨14370,1,29235⟩,⟨50197,1,41791⟩]
theorem p10 : CoverBook.AtBlocks record.model prior10 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t10.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t10 (by exact fun _ h => h))
def prior11 : List Block := [⟨264,2,204⟩,⟨21527,1,28476⟩,⟨33440,1,45552⟩]
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t11.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t11 (by exact fun _ h => h))
def prior12 : List Block := [⟨264,2,204⟩,⟨21527,1,28476⟩,⟨43040,1,48688⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t12.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t12 (by exact fun _ h => h))
def prior13 : List Block := [⟨320,2,49344⟩,⟨21533,1,3891⟩,⟨34976,1,46704⟩]
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t13.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t13 (by exact fun _ h => h))
def prior14 : List Block := [⟨320,2,49344⟩,⟨21533,1,3891⟩,⟨41504,1,47536⟩]
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t14.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t14 (by exact fun _ h => h))
def prior15 : List Block := [⟨642,1,29123⟩,⟨1088,2,49920⟩,⟨20765,1,3315⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t15.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t15 (by exact fun _ h => h))
def prior16 : List Block := [⟨642,1,29123⟩,⟨4392,2,3324⟩,⟨50197,1,41791⟩]
theorem p16 : CoverBook.AtBlocks record.model prior16 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t16.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t16 (by exact fun _ h => h))
def prior17 : List Block := [⟨704,1,53696⟩,⟨1026,2,25347⟩,⟨20501,1,3135⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t17.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t17 (by exact fun _ h => h))
def prior18 : List Block := [⟨704,1,53696⟩,⟨1290,2,25551⟩,⟨20501,1,3135⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t18.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t18 (by exact fun _ h => h))
def prior19 : List Block := [⟨704,1,53696⟩,⟨20501,1,3135⟩,⟨33800,2,41740⟩]
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t19.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t19 (by exact fun _ h => h))
def prior20 : List Block := [⟨704,1,53696⟩,⟨20501,1,3135⟩,⟨34088,2,41980⟩]
theorem p20 : CoverBook.AtBlocks record.model prior20 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t20.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t20 (by exact fun _ h => h))
def prior21 : List Block := [⟨1032,2,780⟩,⟨2562,1,26499⟩,⟨49429,1,41215⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t21.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t21 (by exact fun _ h => h))
def prior22 : List Block := [⟨1032,2,780⟩,⟨2592,1,1968⟩,⟨20759,1,27900⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t22.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t22 (by exact fun _ h => h))
def prior23 : List Block := [⟨1032,2,780⟩,⟨8610,1,26803⟩,⟨53269,1,44095⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t23.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t23 (by exact fun _ h => h))
def prior24 : List Block := [⟨1032,2,780⟩,⟨20821,1,52479⟩,⟨41090,1,51267⟩]
private def next24 : List Block := [⟨2592,1,1968⟩]
theorem p24 : CoverBook.AtBlocks record.model prior24 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next24) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2592,1,1968⟩::prior24) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
def prior25 : List Block := [⟨1088,2,49920⟩,⟨2178,1,30275⟩,⟨20765,1,3315⟩]
theorem p25 : CoverBook.AtBlocks record.model prior25 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t25.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t25 (by exact fun _ h => h))
def prior26 : List Block := [⟨1088,2,49920⟩,⟨20765,1,3315⟩,⟨41090,1,51267⟩]
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t26.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t26 (by exact fun _ h => h))
def prior27 : List Block := [⟨1320,2,1020⟩,⟨2178,1,30275⟩,⟨53269,1,44095⟩]
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t27.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t27 (by exact fun _ h => h))
def prior28 : List Block := [⟨1320,2,1020⟩,⟨8706,1,31107⟩,⟨53269,1,44095⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t28.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t28 (by exact fun _ h => h))
def prior29 : List Block := [⟨1730,1,45763⟩,⟨20765,1,3315⟩,⟨32768,2,40960⟩]
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t29.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t29 (by exact fun _ h => h))
def prior30 : List Block := [⟨2178,1,30275⟩,⟨4392,2,3324⟩,⟨50197,1,41791⟩]
theorem p30 : CoverBook.AtBlocks record.model prior30 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t30.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t30 (by exact fun _ h => h))
def prior31 : List Block := [⟨2184,1,5708⟩,⟨21557,1,3855⟩,⟨32768,2,40960⟩]
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT2To35.t31.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT2To35.t31 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.Grouped.p31
