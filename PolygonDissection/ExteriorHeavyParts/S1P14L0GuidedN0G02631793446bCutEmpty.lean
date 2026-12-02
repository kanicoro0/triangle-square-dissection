import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P14L0Data
import PolygonDissection.ExteriorHeavyParts.S1P14L0GT0To31
import PolygonDissection.ExteriorHeavyParts.SelfS1P14L0G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L0.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨288,2,240⟩,⟨642,1,29123⟩,⟨21533,1,44851⟩]
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t0 (by exact fun _ h => h))
def prior1 : List Block := [⟨288,2,240⟩,⟨642,1,29123⟩,⟨21589,1,53055⟩]
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t1 (by exact fun _ h => h))
def prior2 : List Block := [⟨288,2,240⟩,⟨704,1,53696⟩,⟨20501,1,3135⟩]
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t2 (by exact fun _ h => h))
def prior3 : List Block := [⟨288,2,240⟩,⟨10242,1,32259⟩,⟨21533,1,44851⟩]
theorem p3 : CoverBook.AtBlocks record.model prior3 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t3 (by exact fun _ h => h))
def prior4 : List Block := [⟨320,2,49344⟩,⟨2178,1,30275⟩,⟨21557,1,3855⟩]
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t4.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t4 (by exact fun _ h => h))
def prior5 : List Block := [⟨642,1,29123⟩,⟨1088,2,49920⟩,⟨20789,1,3279⟩]
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t5.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t5 (by exact fun _ h => h))
def prior6 : List Block := [⟨704,1,53696⟩,⟨1026,2,25347⟩,⟨20501,1,3135⟩]
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t6.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t6 (by exact fun _ h => h))
def prior7 : List Block := [⟨704,1,53696⟩,⟨1314,2,25587⟩,⟨20501,1,3135⟩]
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t7.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t7 (by exact fun _ h => h))
def prior8 : List Block := [⟨1088,2,49920⟩,⟨2178,1,30275⟩,⟨20789,1,3279⟩]
theorem p8 : CoverBook.AtBlocks record.model prior8 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t8.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t8 (by exact fun _ h => h))
def prior9 : List Block := [⟨258,2,24771⟩,⟨21557,1,3855⟩]
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t9.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t9 (by exact fun _ h => h))
def prior10 : List Block := [⟨288,2,240⟩,⟨21527,1,28476⟩]
private def next10 : List Block := [⟨648,1,45516⟩,⟨10248,1,48652⟩]
theorem p10 : CoverBook.AtBlocks record.model prior10 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next10) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L0G1x2.act2 (prior:=⟨648,1,45516⟩::prior10) (dest:=prior0) (by decide +kernel) p0),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L0G1x2.act2 (prior:=⟨10248,1,48652⟩::prior10) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)⟩)
def prior11 : List Block := [⟨288,2,240⟩,⟨21589,1,53055⟩]
private def next11 : List Block := [⟨642,1,29123⟩,⟨648,1,45516⟩]
theorem p11 : CoverBook.AtBlocks record.model prior11 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next11) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,29123⟩::prior11) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L0G1x2.act2 (prior:=⟨648,1,45516⟩::prior11) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)⟩)
def prior12 : List Block := [⟨320,2,49344⟩,⟨21557,1,3855⟩]
private def next12 : List Block := [⟨2178,1,30275⟩,⟨2184,1,46668⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next12) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2178,1,30275⟩::prior12) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L0G1x2.act2 (prior:=⟨2184,1,46668⟩::prior12) (dest:=prior4) (by decide +kernel) p4),(by simp)⟩)⟩)
def prior13 : List Block := [⟨642,1,29123⟩,⟨20501,1,3135⟩]
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t13.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t13 (by exact fun _ h => h))
def prior14 : List Block := [⟨672,1,4592⟩,⟨20501,1,3135⟩]
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t14.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t14 (by exact fun _ h => h))
def prior15 : List Block := [⟨704,1,53696⟩,⟨20501,1,3135⟩]
private def next15 : List Block := [⟨288,2,240⟩,⟨1026,2,25347⟩,⟨1032,2,41740⟩,⟨1314,2,25587⟩,⟨1320,2,41980⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next15) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨288,2,240⟩::prior15) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1026,2,25347⟩::prior15) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L0G1x2.act2 (prior:=⟨1032,2,41740⟩::prior15) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1314,2,25587⟩::prior15) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L0G1x2.act2 (prior:=⟨1320,2,41980⟩::prior15) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior16 : List Block := [⟨930,1,28979⟩,⟨20501,1,3135⟩]
theorem p16 : CoverBook.AtBlocks record.model prior16 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t16.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t16 (by exact fun _ h => h))
def prior17 : List Block := [⟨992,1,53552⟩,⟨20501,1,3135⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t17.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t17 (by exact fun _ h => h))
def prior18 : List Block := [⟨1026,2,25347⟩,⟨20789,1,3279⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t18.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t18 (by exact fun _ h => h))
def prior19 : List Block := [⟨1056,2,816⟩,⟨20759,1,27900⟩]
private def next19 : List Block := []
theorem p19 : CoverBook.AtBlocks record.model prior19 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next19) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next19] at h)
def prior20 : List Block := [⟨1056,2,816⟩,⟨20821,1,52479⟩]
private def next20 : List Block := []
theorem p20 : CoverBook.AtBlocks record.model prior20 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next20) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next20] at h)
def prior21 : List Block := [⟨1088,2,49920⟩,⟨20789,1,3279⟩]
private def next21 : List Block := [⟨642,1,29123⟩,⟨2178,1,30275⟩,⟨8706,1,31107⟩,⟨10242,1,32259⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next21) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,29123⟩::prior21) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2178,1,30275⟩::prior21) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L0G1x2.act1 (prior:=⟨8706,1,31107⟩::prior21) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L0G1x2.act1 (prior:=⟨10242,1,32259⟩::prior21) (dest:=prior5) (by decide +kernel) p5),(by simp)⟩)⟩)⟩)⟩)
def prior22 : List Block := [⟨1674,1,53967⟩,⟨20501,1,3135⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t22.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t22 (by exact fun _ h => h))
def prior23 : List Block := [⟨1730,1,45763⟩,⟨20501,1,3135⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t23.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t23 (by exact fun _ h => h))
def prior24 : List Block := [⟨1962,1,53823⟩,⟨20501,1,3135⟩]
theorem p24 : CoverBook.AtBlocks record.model prior24 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t24.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t24 (by exact fun _ h => h))
def prior25 : List Block := [⟨1994,1,4623⟩,⟨20501,1,3135⟩]
theorem p25 : CoverBook.AtBlocks record.model prior25 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t25.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t25 (by exact fun _ h => h))
def prior26 : List Block := [⟨2018,1,45619⟩,⟨20501,1,3135⟩]
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t26.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t26 (by exact fun _ h => h))
def prior27 : List Block := [⟨8610,1,26803⟩,⟨17429,1,831⟩]
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t27.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t27 (by exact fun _ h => h))
def prior28 : List Block := [⟨8672,1,51376⟩,⟨17429,1,831⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t28.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t28 (by exact fun _ h => h))
def prior29 : List Block := [⟨12714,1,50367⟩,⟨17429,1,831⟩]
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t29.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t29 (by exact fun _ h => h))
def prior30 : List Block := [⟨12746,1,1167⟩,⟨17429,1,831⟩]
private def next30 : List Block := []
theorem p30 : CoverBook.AtBlocks record.model prior30 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next30) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next30] at h)
def prior31 : List Block := [⟨12770,1,42163⟩,⟨17429,1,831⟩]
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L0.GT0To31.t31.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L0.GT0To31.t31 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L0.Guided
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L0.Guided.p31
