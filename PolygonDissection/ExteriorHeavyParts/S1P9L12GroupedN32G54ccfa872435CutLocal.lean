import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P9L12Data
import PolygonDissection.ExteriorHeavyParts.S1P9L12GroupedN0G02631793446bCutLocal
import PolygonDissection.ExteriorHeavyParts.S1P9L12ZEGT1To33
import PolygonDissection.ExteriorHeavyParts.S1P9L12ZEGT34To45
import PolygonDissection.ExteriorHeavyParts.SelfS1P9L12G1x2x4
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L12.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨4418,2,52419⟩,⟨10248,1,7692⟩,⟨16917,1,25023⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t32 (fun _ h => h)
def prior33 : List Block := [⟨4631,1,3516⟩,⟨8616,1,2236⟩,⟨16384,2,24576⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT1To33.t33 (fun _ h => h)
def prior34 : List Block := [⟨4631,1,3516⟩,⟨16384,2,24576⟩,⟨34248,1,29580⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT34To45.t34 (fun _ h => h)
def prior35 : List Block := [⟨4631,1,3516⟩,⟨16384,2,24576⟩,⟨35272,1,30348⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT34To45.t35 (fun _ h => h)
def prior36 : List Block := [⟨4693,1,52671⟩,⟨16642,2,24771⟩,⟨33928,1,45900⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT34To45.t36 (fun _ h => h)
def prior37 : List Block := [⟨4693,1,52671⟩,⟨16642,2,24771⟩,⟨34952,1,46668⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT34To45.t37 (fun _ h => h)
def prior38 : List Block := [⟨9218,1,6915⟩,⟨16648,2,24780⟩,⟨37429,1,44431⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT34To45.t38 (fun _ h => h)
def prior39 : List Block := [⟨10242,1,7683⟩,⟨16384,2,24576⟩,⟨33621,1,24959⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT34To45.t39 (fun _ h => h)
def prior40 : List Block := [⟨10242,1,7683⟩,⟨16648,2,24780⟩,⟨33301,1,41407⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT34To45.t40 (fun _ h => h)
def prior41 : List Block := [⟨10242,1,7683⟩,⟨16648,2,24780⟩,⟨37429,1,44431⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT34To45.t41 (fun _ h => h)
def prior42 : List Block := [⟨10242,1,7683⟩,⟨16917,1,25023⟩,⟨37160,2,44284⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT34To45.t42 (fun _ h => h)
def prior43 : List Block := [⟨10242,1,7683⟩,⟨17237,1,41343⟩,⟨36872,2,44044⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT34To45.t43 (fun _ h => h)
def prior44 : List Block := [⟨14346,1,4623⟩,⟨16384,2,24576⟩,⟨33621,1,24959⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT34To45.t44 (fun _ h => h)
def prior45 : List Block := [⟨14346,1,4623⟩,⟨16672,2,24816⟩,⟨33301,1,41407⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  CoverBook.atBlocks_of_partition HeavyS1P9L12.ZEGT34To45.t45 (fun _ h => h)
def prior46 : List Block := [⟨320,2,49344⟩,⟨16917,1,25023⟩]
private def next46 : List Block := [⟨10242,1,7683⟩,⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨14346,1,4623⟩,⟨14370,1,4659⟩,⟨14376,1,4668⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next46) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10242,1,7683⟩::prior46) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act4 SelfS1P9L12G1x2x4.act4) (prior:=⟨10248,1,7692⟩::prior46) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act2 (prior:=⟨10272,1,7728⟩::prior46) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨14346,1,4623⟩::prior46) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act4 (prior:=⟨14370,1,4659⟩::prior46) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act2 (prior:=⟨14376,1,4668⟩::prior46) (dest:=prior2) (by decide +kernel) p2),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior47 : List Block := [⟨320,2,49344⟩,⟨21015,1,28092⟩]
private def next47 : List Block := [⟨33928,1,45900⟩,⟨33952,1,45936⟩,⟨34952,1,46668⟩,⟨34976,1,46704⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next47) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P9L12G1x2x4.act1 SelfS1P9L12G1x2x4.act4) SelfS1P9L12G1x2x4.act2) (prior:=⟨33928,1,45900⟩::prior47) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act1 SelfS1P9L12G1x2x4.act4) (prior:=⟨33952,1,45936⟩::prior47) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P9L12G1x2x4.act1 SelfS1P9L12G1x2x4.act4) SelfS1P9L12G1x2x4.act2) (prior:=⟨34952,1,46668⟩::prior47) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act1 SelfS1P9L12G1x2x4.act4) (prior:=⟨34976,1,46704⟩::prior47) (dest:=prior4) (by decide +kernel) p4),(by simp)⟩)⟩)⟩)⟩)
def prior48 : List Block := [⟨533,1,447⟩,⟨4098,2,3075⟩]
private def next48 : List Block := [⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨10304,1,56832⟩,⟨26632,1,32268⟩,⟨26656,1,32304⟩,⟨43016,1,48652⟩,⟨43040,1,48688⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next48) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior48) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act2 SelfS1P9L12G1x2x4.act4) (prior:=⟨10272,1,7728⟩::prior48) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10304,1,56832⟩::prior48) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26632,1,32268⟩::prior48) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act2 SelfS1P9L12G1x2x4.act4) (prior:=⟨26656,1,32304⟩::prior48) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act1 (prior:=⟨43016,1,48652⟩::prior48) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P9L12G1x2x4.act1 SelfS1P9L12G1x2x4.act2) SelfS1P9L12G1x2x4.act4) (prior:=⟨43040,1,48688⟩::prior48) (dest:=prior8) (by decide +kernel) p8),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior49 : List Block := [⟨533,1,447⟩,⟨4160,2,52224⟩]
private def next49 : List Block := [⟨10242,1,7683⟩,⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨18562,1,30275⟩,⟨18568,1,30284⟩,⟨18592,1,30320⟩,⟨34946,1,46659⟩,⟨34952,1,46668⟩,⟨34976,1,46704⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next49) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10242,1,7683⟩::prior49) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act4 SelfS1P9L12G1x2x4.act4) (prior:=⟨10248,1,7692⟩::prior49) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act2 (prior:=⟨10272,1,7728⟩::prior49) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18562,1,30275⟩::prior49) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act4 SelfS1P9L12G1x2x4.act4) (prior:=⟨18568,1,30284⟩::prior49) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act2 (prior:=⟨18592,1,30320⟩::prior49) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act1 (prior:=⟨34946,1,46659⟩::prior49) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P9L12G1x2x4.act1 SelfS1P9L12G1x2x4.act4) SelfS1P9L12G1x2x4.act4) (prior:=⟨34952,1,46668⟩::prior49) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act1 SelfS1P9L12G1x2x4.act2) (prior:=⟨34976,1,46704⟩::prior49) (dest:=prior10) (by decide +kernel) p10),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior50 : List Block := [⟨533,1,447⟩,⟨16384,2,24576⟩]
private def next50 : List Block := [⟨2178,1,5699⟩,⟨2184,1,5708⟩,⟨2208,1,5744⟩,⟨7466,1,2559⟩,⟨10242,1,7683⟩,⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨14346,1,4623⟩,⟨14370,1,4659⟩,⟨14376,1,4668⟩,⟨36162,1,26051⟩,⟨36168,1,26060⟩,⟨36192,1,26096⟩,⟨39106,1,31299⟩,⟨39112,1,31308⟩,⟨39136,1,31344⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next50) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2178,1,5699⟩::prior50) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act4 SelfS1P9L12G1x2x4.act4) (prior:=⟨2184,1,5708⟩::prior50) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act2 (prior:=⟨2208,1,5744⟩::prior50) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7466,1,2559⟩::prior50) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10242,1,7683⟩::prior50) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act4 SelfS1P9L12G1x2x4.act4) (prior:=⟨10248,1,7692⟩::prior50) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act2 (prior:=⟨10272,1,7728⟩::prior50) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨14346,1,4623⟩::prior50) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act4 (prior:=⟨14370,1,4659⟩::prior50) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act2 (prior:=⟨14376,1,4668⟩::prior50) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨36162,1,26051⟩::prior50) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act4 SelfS1P9L12G1x2x4.act4) (prior:=⟨36168,1,26060⟩::prior50) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act2 (prior:=⟨36192,1,26096⟩::prior50) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨39106,1,31299⟩::prior50) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act4 SelfS1P9L12G1x2x4.act4) (prior:=⟨39112,1,31308⟩::prior50) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act2 (prior:=⟨39136,1,31344⟩::prior50) (dest:=prior15) (by decide +kernel) p15),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior51 : List Block := [⟨533,1,447⟩,⟨20482,2,27651⟩]
private def next51 : List Block := [⟨34248,1,29580⟩,⟨34272,1,29616⟩,⟨34952,1,46668⟩,⟨34976,1,46704⟩,⟨42280,1,48124⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next51) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P9L12G1x2x4.act1 SelfS1P9L12G1x2x4.act4) SelfS1P9L12G1x2x4.act2) (prior:=⟨34248,1,29580⟩::prior51) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act1 SelfS1P9L12G1x2x4.act4) (prior:=⟨34272,1,29616⟩::prior51) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P9L12G1x2x4.act1 SelfS1P9L12G1x2x4.act4) SelfS1P9L12G1x2x4.act2) (prior:=⟨34952,1,46668⟩::prior51) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act1 SelfS1P9L12G1x2x4.act4) (prior:=⟨34976,1,46704⟩::prior51) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨42280,1,48124⟩::prior51) (dest:=prior18) (by decide +kernel) p18),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior52 : List Block := [⟨4098,2,3075⟩,⟨16917,1,25023⟩]
private def next52 : List Block := [⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨10568,1,57036⟩,⟨10592,1,57072⟩,⟨43304,1,48892⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next52) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior52) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act2 SelfS1P9L12G1x2x4.act4) (prior:=⟨10272,1,7728⟩::prior52) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10568,1,57036⟩::prior52) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act2 SelfS1P9L12G1x2x4.act4) (prior:=⟨10592,1,57072⟩::prior52) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43304,1,48892⟩::prior52) (dest:=prior29) (by decide +kernel) p29),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior53 : List Block := [⟨4098,2,3075⟩,⟨17237,1,41343⟩]
private def next53 : List Block := [⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨43016,1,48652⟩,⟨43040,1,48688⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next53) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior53) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act2 SelfS1P9L12G1x2x4.act4) (prior:=⟨10272,1,7728⟩::prior53) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43016,1,48652⟩::prior53) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act2 SelfS1P9L12G1x2x4.act4) (prior:=⟨43040,1,48688⟩::prior53) (dest:=prior30) (by decide +kernel) p30),(by simp)⟩)⟩)⟩)⟩)
def prior54 : List Block := [⟨4098,2,3075⟩,⟨49949,1,49523⟩]
private def next54 : List Block := [⟨10272,1,7728⟩,⟨10304,1,56832⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next54) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act2 SelfS1P9L12G1x2x4.act4) (prior:=⟨10272,1,7728⟩::prior54) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10304,1,56832⟩::prior54) (dest:=prior27) (by decide +kernel) p27),(by simp)⟩)⟩)
def prior55 : List Block := [⟨4098,2,3075⟩,⟨50005,1,383⟩]
private def next55 : List Block := [⟨10248,1,7692⟩,⟨10272,1,7728⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next55) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior55) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act2 SelfS1P9L12G1x2x4.act4) (prior:=⟨10272,1,7728⟩::prior55) (dest:=prior26) (by decide +kernel) p26),(by simp)⟩)⟩)
def prior56 : List Block := [⟨4160,2,52224⟩,⟨49943,1,49532⟩]
private def next56 : List Block := [⟨10248,1,7692⟩,⟨10272,1,7728⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next56) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act4 SelfS1P9L12G1x2x4.act2) (prior:=⟨10248,1,7692⟩::prior56) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act4 (prior:=⟨10272,1,7728⟩::prior56) (dest:=prior31) (by decide +kernel) p31),(by simp)⟩)⟩)
def prior57 : List Block := [⟨4418,2,52419⟩,⟨16917,1,25023⟩]
private def next57 : List Block := [⟨2184,1,5708⟩,⟨2208,1,5744⟩,⟨10248,1,7692⟩,⟨10272,1,7728⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next57) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act4 SelfS1P9L12G1x2x4.act2) (prior:=⟨2184,1,5708⟩::prior57) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act4 (prior:=⟨2208,1,5744⟩::prior57) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior57) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act2 SelfS1P9L12G1x2x4.act4) (prior:=⟨10272,1,7728⟩::prior57) (dest:=prior32) (by decide +kernel) p32),(by simp)⟩)⟩)⟩)⟩)
def prior58 : List Block := [⟨4631,1,3516⟩,⟨16384,2,24576⟩]
private def next58 : List Block := [⟨8616,1,2236⟩,⟨34248,1,29580⟩,⟨34272,1,29616⟩,⟨35272,1,30348⟩,⟨35296,1,30384⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next58) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8616,1,2236⟩::prior58) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34248,1,29580⟩::prior58) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act2 SelfS1P9L12G1x2x4.act4) (prior:=⟨34272,1,29616⟩::prior58) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨35272,1,30348⟩::prior58) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act2 SelfS1P9L12G1x2x4.act4) (prior:=⟨35296,1,30384⟩::prior58) (dest:=prior35) (by decide +kernel) p35),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior59 : List Block := [⟨4693,1,52671⟩,⟨16642,2,24771⟩]
private def next59 : List Block := [⟨33928,1,45900⟩,⟨33952,1,45936⟩,⟨34952,1,46668⟩,⟨34976,1,46704⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next59) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33928,1,45900⟩::prior59) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act2 SelfS1P9L12G1x2x4.act4) (prior:=⟨33952,1,45936⟩::prior59) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34952,1,46668⟩::prior59) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act2 SelfS1P9L12G1x2x4.act4) (prior:=⟨34976,1,46704⟩::prior59) (dest:=prior37) (by decide +kernel) p37),(by simp)⟩)⟩)⟩)⟩)
def prior60 : List Block := [⟨16384,2,24576⟩,⟨33621,1,24959⟩]
private def next60 : List Block := [⟨10242,1,7683⟩,⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨14346,1,4623⟩,⟨14370,1,4659⟩,⟨14376,1,4668⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next60) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10242,1,7683⟩::prior60) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act4 SelfS1P9L12G1x2x4.act4) (prior:=⟨10248,1,7692⟩::prior60) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act2 (prior:=⟨10272,1,7728⟩::prior60) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨14346,1,4623⟩::prior60) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act4 (prior:=⟨14370,1,4659⟩::prior60) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act2 (prior:=⟨14376,1,4668⟩::prior60) (dest:=prior44) (by decide +kernel) p44),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior61 : List Block := [⟨16384,2,24576⟩,⟨37719,1,28028⟩]
private def next61 : List Block := [⟨1160,1,4940⟩,⟨1184,1,4976⟩,⟨2184,1,5708⟩,⟨2208,1,5744⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next61) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act4 SelfS1P9L12G1x2x4.act2) (prior:=⟨1160,1,4940⟩::prior61) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act4 (prior:=⟨1184,1,4976⟩::prior61) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act4 SelfS1P9L12G1x2x4.act2) (prior:=⟨2184,1,5708⟩::prior61) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act4 (prior:=⟨2208,1,5744⟩::prior61) (dest:=prior21) (by decide +kernel) p21),(by simp)⟩)⟩)⟩)⟩)
def prior62 : List Block := [⟨16642,2,24771⟩,⟨33301,1,41407⟩]
private def next62 : List Block := [⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨14376,1,4668⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next62) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P9L12G1x2x4.act4 SelfS1P9L12G1x2x4.act2) (prior:=⟨10248,1,7692⟩::prior62) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act4 (prior:=⟨10272,1,7728⟩::prior62) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act2 (prior:=⟨14376,1,4668⟩::prior62) (dest:=prior45) (by decide +kernel) p45),(by simp)⟩)⟩)⟩)
def prior63 : List Block := [⟨16642,2,24771⟩,⟨37405,1,44467⟩]
private def next63 : List Block := [⟨9248,1,6960⟩,⟨10272,1,7728⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next63) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act4 (prior:=⟨9248,1,6960⟩::prior63) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P9L12G1x2x4.act4 (prior:=⟨10272,1,7728⟩::prior63) (dest:=prior41) (by decide +kernel) p41),(by simp)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L12.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P9L12.Grouped.p63
