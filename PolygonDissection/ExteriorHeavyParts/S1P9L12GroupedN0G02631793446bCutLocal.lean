import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P9L12Data
import PolygonDissection.ExteriorHeavyParts.S1P9L12ZEGL11To11
import PolygonDissection.ExteriorHeavyParts.S1P9L12ZEGT1To33
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L12.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨533,1,447⟩,⟨4098,2,3075⟩,⟨10304,1,56832⟩,⟨50600,1,54204⟩]
private def terminal0 : RejectedPartition record.model := ⟨HeavyS1P9L12.ZEGL11To11.c11,HeavyS1P9L12.ZEGL11To11.rejects _ (by decide +kernel)⟩
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal0 (by exact fun _ h => h))
def prior1 : List Block := [⟨320,2,49344⟩,⟨10242,1,7683⟩,⟨16917,1,25023⟩]
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t1 (fun _ h => h)
def prior2 : List Block := [⟨320,2,49344⟩,⟨14346,1,4623⟩,⟨16917,1,25023⟩]
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t2 (fun _ h => h)
def prior3 : List Block := [⟨320,2,49344⟩,⟨17538,1,29507⟩,⟨37405,1,44467⟩]
theorem p3 : CoverBook.AtBlocks record.model prior3 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t3 (fun _ h => h)
def prior4 : List Block := [⟨320,2,49344⟩,⟨18562,1,30275⟩,⟨37405,1,44467⟩]
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t4 (fun _ h => h)
def prior5 : List Block := [⟨533,1,447⟩,⟨2178,1,5699⟩,⟨16384,2,24576⟩]
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t5 (fun _ h => h)
def prior6 : List Block := [⟨533,1,447⟩,⟨4098,2,3075⟩,⟨10248,1,7692⟩]
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t6 (fun _ h => h)
def prior7 : List Block := [⟨533,1,447⟩,⟨4098,2,3075⟩,⟨10304,1,56832⟩]
private def next7 : List Block := [⟨50600,1,54204⟩]
theorem p7 : CoverBook.AtBlocks record.model prior7 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next7) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨50600,1,54204⟩::prior7) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior8 : List Block := [⟨533,1,447⟩,⟨4098,2,3075⟩,⟨26632,1,32268⟩]
theorem p8 : CoverBook.AtBlocks record.model prior8 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t8 (fun _ h => h)
def prior9 : List Block := [⟨533,1,447⟩,⟨4160,2,52224⟩,⟨10242,1,7683⟩]
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t9 (fun _ h => h)
def prior10 : List Block := [⟨533,1,447⟩,⟨4160,2,52224⟩,⟨18562,1,30275⟩]
theorem p10 : CoverBook.AtBlocks record.model prior10 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t10 (fun _ h => h)
def prior11 : List Block := [⟨533,1,447⟩,⟨7466,1,2559⟩,⟨16384,2,24576⟩]
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t11 (fun _ h => h)
def prior12 : List Block := [⟨533,1,447⟩,⟨10242,1,7683⟩,⟨16384,2,24576⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t12 (fun _ h => h)
def prior13 : List Block := [⟨533,1,447⟩,⟨14346,1,4623⟩,⟨16384,2,24576⟩]
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t13 (fun _ h => h)
def prior14 : List Block := [⟨533,1,447⟩,⟨16384,2,24576⟩,⟨36162,1,26051⟩]
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t14 (fun _ h => h)
def prior15 : List Block := [⟨533,1,447⟩,⟨16384,2,24576⟩,⟨39106,1,31299⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t15 (fun _ h => h)
def prior16 : List Block := [⟨533,1,447⟩,⟨17858,1,45955⟩,⟨36872,2,44044⟩]
theorem p16 : CoverBook.AtBlocks record.model prior16 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t16 (fun _ h => h)
def prior17 : List Block := [⟨533,1,447⟩,⟨18562,1,30275⟩,⟨36872,2,44044⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t17 (fun _ h => h)
def prior18 : List Block := [⟨533,1,447⟩,⟨20482,2,27651⟩,⟨42280,1,48124⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t18 (fun _ h => h)
def prior19 : List Block := [⟨1154,1,4931⟩,⟨16384,2,24576⟩,⟨37725,1,28019⟩]
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t19 (fun _ h => h)
def prior20 : List Block := [⟨2178,1,5699⟩,⟨4424,2,52428⟩,⟨16917,1,25023⟩]
theorem p20 : CoverBook.AtBlocks record.model prior20 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t20 (fun _ h => h)
def prior21 : List Block := [⟨2178,1,5699⟩,⟨16384,2,24576⟩,⟨37725,1,28019⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t21 (fun _ h => h)
def prior22 : List Block := [⟨2178,1,5699⟩,⟨16917,1,25023⟩,⟨37160,2,44284⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t22 (fun _ h => h)
def prior23 : List Block := [⟨4098,2,3075⟩,⟨10248,1,7692⟩,⟨16917,1,25023⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t23 (fun _ h => h)
def prior24 : List Block := [⟨4098,2,3075⟩,⟨10248,1,7692⟩,⟨17237,1,41343⟩]
theorem p24 : CoverBook.AtBlocks record.model prior24 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t24 (fun _ h => h)
def prior25 : List Block := [⟨4098,2,3075⟩,⟨10248,1,7692⟩,⟨49973,1,49487⟩]
theorem p25 : CoverBook.AtBlocks record.model prior25 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t25 (fun _ h => h)
def prior26 : List Block := [⟨4098,2,3075⟩,⟨10248,1,7692⟩,⟨50005,1,383⟩]
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t26 (fun _ h => h)
def prior27 : List Block := [⟨4098,2,3075⟩,⟨10304,1,56832⟩,⟨49949,1,49523⟩]
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t27 (fun _ h => h)
def prior28 : List Block := [⟨4098,2,3075⟩,⟨10568,1,57036⟩,⟨16917,1,25023⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t28 (fun _ h => h)
def prior29 : List Block := [⟨4098,2,3075⟩,⟨16917,1,25023⟩,⟨43304,1,48892⟩]
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t29 (fun _ h => h)
def prior30 : List Block := [⟨4098,2,3075⟩,⟨17237,1,41343⟩,⟨43016,1,48652⟩]
theorem p30 : CoverBook.AtBlocks record.model prior30 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t30 (fun _ h => h)
def prior31 : List Block := [⟨4160,2,52224⟩,⟨10242,1,7683⟩,⟨49949,1,49523⟩]
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t31 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L12.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L12.Grouped.p31
