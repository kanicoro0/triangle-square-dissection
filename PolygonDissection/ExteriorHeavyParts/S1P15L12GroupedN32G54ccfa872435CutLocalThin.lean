import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P15L12Data
import PolygonDissection.ExteriorHeavyParts.S1P15L12GroupedN0G02631793446bCutLocalThin
import PolygonDissection.ExteriorHeavyParts.S1P15L12ZEGT2To43
import PolygonDissection.ExteriorHeavyParts.S1P15L12ZEGT44To54
import PolygonDissection.ExteriorHeavyParts.SelfS1P15L12G1x2x4
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L12.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨258,2,195⟩,⟨21533,1,28467⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t32 (fun _ h => h)
def prior33 : List Block := [⟨320,2,49344⟩,⟨4117,1,3135⟩]
private def next33 : List Block := [⟨642,1,4547⟩,⟨648,1,4556⟩,⟨672,1,4592⟩,⟨50826,1,53967⟩,⟨50850,1,54003⟩,⟨50856,1,54012⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next33) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨642,1,4547⟩::prior33) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act4 SelfS1P15L12G1x2x4.act4) (prior:=⟨648,1,4556⟩::prior33) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act2 (prior:=⟨672,1,4592⟩::prior33) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨50826,1,53967⟩::prior33) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act4 (prior:=⟨50850,1,54003⟩::prior33) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act2 (prior:=⟨50856,1,54012⟩::prior33) (dest:=prior6) (by decide +kernel) p6),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior34 : List Block := [⟨320,2,49344⟩,⟨5143,1,3900⟩]
private def next34 : List Block := [⟨18568,1,30284⟩,⟨18592,1,30320⟩,⟨34952,1,46668⟩,⟨34976,1,46704⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next34) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨18568,1,30284⟩::prior34) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨18592,1,30320⟩::prior34) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act1 (prior:=⟨34952,1,46668⟩::prior34) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P15L12G1x2x4.act1 SelfS1P15L12G1x2x4.act2) SelfS1P15L12G1x2x4.act4) (prior:=⟨34976,1,46704⟩::prior34) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)⟩)⟩)⟩)
def prior35 : List Block := [⟨1026,2,771⟩,⟨4117,1,3135⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t35 (fun _ h => h)
def prior36 : List Block := [⟨1026,2,771⟩,⟨4381,1,3315⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t36 (fun _ h => h)
def prior37 : List Block := [⟨1026,2,771⟩,⟨4437,1,52479⟩]
private def next37 : List Block := [⟨57480,1,51276⟩,⟨57504,1,51312⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next37) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨57480,1,51276⟩::prior37) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨57504,1,51312⟩::prior37) (dest:=prior10) (by decide +kernel) p10),(by simp)⟩)⟩)
def prior38 : List Block := [⟨1026,2,771⟩,⟨20501,1,27711⟩]
private def next38 : List Block := [⟨8648,1,51340⟩,⟨8672,1,51376⟩,⟨41384,1,43196⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next38) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8648,1,51340⟩::prior38) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨8672,1,51376⟩::prior38) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41384,1,43196⟩::prior38) (dest:=prior12) (by decide +kernel) p12),(by simp)⟩)⟩)⟩)
def prior39 : List Block := [⟨1026,2,771⟩,⟨20765,1,27891⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t39 (fun _ h => h)
def prior40 : List Block := [⟨1088,2,49920⟩,⟨4117,1,3135⟩]
private def next40 : List Block := [⟨17026,1,29123⟩,⟨17032,1,29132⟩,⟨17056,1,29168⟩,⟨17290,1,28943⟩,⟨17314,1,28979⟩,⟨17320,1,28988⟩,⟨33410,1,45507⟩,⟨33416,1,45516⟩,⟨33440,1,45552⟩,⟨33674,1,45327⟩,⟨33698,1,45363⟩,⟨33704,1,45372⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next40) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17026,1,29123⟩::prior40) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act4 SelfS1P15L12G1x2x4.act4) (prior:=⟨17032,1,29132⟩::prior40) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act2 (prior:=⟨17056,1,29168⟩::prior40) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17290,1,28943⟩::prior40) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act4 (prior:=⟨17314,1,28979⟩::prior40) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act2 (prior:=⟨17320,1,28988⟩::prior40) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act1 (prior:=⟨33410,1,45507⟩::prior40) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P15L12G1x2x4.act1 SelfS1P15L12G1x2x4.act4) SelfS1P15L12G1x2x4.act4) (prior:=⟨33416,1,45516⟩::prior40) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act1 SelfS1P15L12G1x2x4.act2) (prior:=⟨33440,1,45552⟩::prior40) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act1 (prior:=⟨33674,1,45327⟩::prior40) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act1 SelfS1P15L12G1x2x4.act4) (prior:=⟨33698,1,45363⟩::prior40) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act1 SelfS1P15L12G1x2x4.act2) (prior:=⟨33704,1,45372⟩::prior40) (dest:=prior14) (by decide +kernel) p14),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior41 : List Block := [⟨1088,2,49920⟩,⟨4375,1,3324⟩]
private def next41 : List Block := [⟨17032,1,29132⟩,⟨17056,1,29168⟩,⟨18568,1,30284⟩,⟨18592,1,30320⟩,⟨33416,1,45516⟩,⟨33440,1,45552⟩,⟨34952,1,46668⟩,⟨34976,1,46704⟩,⟨57480,1,51276⟩,⟨57504,1,51312⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next41) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨17032,1,29132⟩::prior41) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨17056,1,29168⟩::prior41) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨18568,1,30284⟩::prior41) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨18592,1,30320⟩::prior41) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act1 (prior:=⟨33416,1,45516⟩::prior41) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P15L12G1x2x4.act1 SelfS1P15L12G1x2x4.act2) SelfS1P15L12G1x2x4.act4) (prior:=⟨33440,1,45552⟩::prior41) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act1 (prior:=⟨34952,1,46668⟩::prior41) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P15L12G1x2x4.act1 SelfS1P15L12G1x2x4.act2) SelfS1P15L12G1x2x4.act4) (prior:=⟨34976,1,46704⟩::prior41) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨57480,1,51276⟩::prior41) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨57504,1,51312⟩::prior41) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior42 : List Block := [⟨1290,2,975⟩,⟨8736,1,6576⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t42 (fun _ h => h)
def prior43 : List Block := [⟨1290,2,975⟩,⟨8768,1,55680⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT2To43.t43 (fun _ h => h)
def prior44 : List Block := [⟨1290,2,975⟩,⟨25120,1,31152⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT44To54.t44 (fun _ h => h)
def prior45 : List Block := [⟨1346,2,50115⟩,⟨4117,1,3135⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT44To54.t45 (fun _ h => h)
def prior46 : List Block := [⟨4117,1,3135⟩,⟨16384,2,24576⟩]
private def next46 : List Block := [⟨642,1,4547⟩,⟨648,1,4556⟩,⟨672,1,4592⟩,⟨906,1,4367⟩,⟨930,1,4403⟩,⟨936,1,4412⟩,⟨34498,1,29379⟩,⟨34504,1,29388⟩,⟨34528,1,29424⟩,⟨34762,1,29199⟩,⟨34786,1,29235⟩,⟨34792,1,29244⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next46) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨642,1,4547⟩::prior46) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act4 SelfS1P15L12G1x2x4.act4) (prior:=⟨648,1,4556⟩::prior46) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act2 (prior:=⟨672,1,4592⟩::prior46) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨906,1,4367⟩::prior46) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act4 (prior:=⟨930,1,4403⟩::prior46) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act2 (prior:=⟨936,1,4412⟩::prior46) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨34498,1,29379⟩::prior46) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act4 SelfS1P15L12G1x2x4.act4) (prior:=⟨34504,1,29388⟩::prior46) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act2 (prior:=⟨34528,1,29424⟩::prior46) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨34762,1,29199⟩::prior46) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act4 (prior:=⟨34786,1,29235⟩::prior46) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act2 (prior:=⟨34792,1,29244⟩::prior46) (dest:=prior20) (by decide +kernel) p20),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior47 : List Block := [⟨4117,1,3135⟩,⟨16642,2,24771⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT44To54.t47 (fun _ h => h)
def prior48 : List Block := [⟨4117,1,3135⟩,⟨17410,2,25347⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT44To54.t48 (fun _ h => h)
def prior49 : List Block := [⟨4117,1,3135⟩,⟨17674,2,25551⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT44To54.t49 (fun _ h => h)
def prior50 : List Block := [⟨4375,1,3324⟩,⟨16384,2,24576⟩]
private def next50 : List Block := [⟨34504,1,29388⟩,⟨34528,1,29424⟩,⟨36040,1,30028⟩,⟨36064,1,30064⟩,⟨41152,1,26688⟩,⟨42184,1,27468⟩,⟨42208,1,27504⟩,⟨42568,1,31372⟩,⟨42592,1,31408⟩,⟨44104,1,32012⟩,⟨44128,1,32048⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next50) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨34504,1,29388⟩::prior50) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨34528,1,29424⟩::prior50) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨36040,1,30028⟩::prior50) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨36064,1,30064⟩::prior50) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41152,1,26688⟩::prior50) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨42184,1,27468⟩::prior50) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨42208,1,27504⟩::prior50) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨42568,1,31372⟩::prior50) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨42592,1,31408⟩::prior50) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨44104,1,32012⟩::prior50) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨44128,1,32048⟩::prior50) (dest:=prior26) (by decide +kernel) p26),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior51 : List Block := [⟨4375,1,3324⟩,⟨17416,2,25356⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT44To54.t51 (fun _ h => h)
def prior52 : List Block := [⟨5143,1,3900⟩,⟨16384,2,24576⟩]
private def next52 : List Block := [⟨2184,1,5708⟩,⟨2208,1,5744⟩,⟨35272,1,30348⟩,⟨35296,1,30384⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next52) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act4 SelfS1P15L12G1x2x4.act2) (prior:=⟨2184,1,5708⟩::prior52) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act4 (prior:=⟨2208,1,5744⟩::prior52) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨35272,1,30348⟩::prior52) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨35296,1,30384⟩::prior52) (dest:=prior27) (by decide +kernel) p27),(by simp)⟩)⟩)⟩)⟩)
def prior53 : List Block := [⟨5143,1,3900⟩,⟨16648,2,24780⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT44To54.t53 (fun _ h => h)
def prior54 : List Block := [⟨5407,1,4080⟩,⟨16384,2,24576⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 :=
  CoverBook.atBlocks_of_partition HeavyS1P15L12.ZEGT44To54.t54 (fun _ h => h)
def prior55 : List Block := [⟨258,2,195⟩]
private def next55 : List Block := [⟨4117,1,3135⟩,⟨5149,1,3891⟩,⟨5173,1,3855⟩,⟨5205,1,53055⟩,⟨20501,1,27711⟩,⟨21533,1,28467⟩,⟨21557,1,28431⟩,⟨36885,1,44095⟩,⟨37917,1,44851⟩,⟨37941,1,44815⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next55) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4117,1,3135⟩::prior55) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5149,1,3891⟩::prior55) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨5173,1,3855⟩::prior55) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5205,1,53055⟩::prior55) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨20501,1,27711⟩::prior55) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨21533,1,28467⟩::prior55) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨21557,1,28431⟩::prior55) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act1 (prior:=⟨36885,1,44095⟩::prior55) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act1 (prior:=⟨37917,1,44851⟩::prior55) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P15L12G1x2x4.act1 SelfS1P15L12G1x2x4.act2) SelfS1P15L12G1x2x4.act4) (prior:=⟨37941,1,44815⟩::prior55) (dest:=prior32) (by decide +kernel) p32),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior56 : List Block := [⟨320,2,49344⟩]
private def next56 : List Block := [⟨4117,1,3135⟩,⟨5143,1,3900⟩,⟨5149,1,3891⟩,⟨5173,1,3855⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next56) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4117,1,3135⟩::prior56) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5143,1,3900⟩::prior56) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act4 SelfS1P15L12G1x2x4.act4) (prior:=⟨5149,1,3891⟩::prior56) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act2 (prior:=⟨5173,1,3855⟩::prior56) (dest:=prior34) (by decide +kernel) p34),(by simp)⟩)⟩)⟩)⟩)
def prior57 : List Block := [⟨1026,2,771⟩]
private def next57 : List Block := [⟨4117,1,3135⟩,⟨4381,1,3315⟩,⟨4405,1,3279⟩,⟨4437,1,52479⟩,⟨20501,1,27711⟩,⟨20765,1,27891⟩,⟨20789,1,27855⟩,⟨36885,1,44095⟩,⟨37149,1,44275⟩,⟨37173,1,44239⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next57) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4117,1,3135⟩::prior57) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4381,1,3315⟩::prior57) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨4405,1,3279⟩::prior57) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4437,1,52479⟩::prior57) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨20501,1,27711⟩::prior57) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨20765,1,27891⟩::prior57) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act2 SelfS1P15L12G1x2x4.act4) (prior:=⟨20789,1,27855⟩::prior57) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act1 (prior:=⟨36885,1,44095⟩::prior57) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act1 (prior:=⟨37149,1,44275⟩::prior57) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P15L12G1x2x4.act1 SelfS1P15L12G1x2x4.act2) SelfS1P15L12G1x2x4.act4) (prior:=⟨37173,1,44239⟩::prior57) (dest:=prior39) (by decide +kernel) p39),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior58 : List Block := [⟨1088,2,49920⟩]
private def next58 : List Block := [⟨4117,1,3135⟩,⟨4375,1,3324⟩,⟨4381,1,3315⟩,⟨4405,1,3279⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next58) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4117,1,3135⟩::prior58) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4375,1,3324⟩::prior58) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act4 SelfS1P15L12G1x2x4.act4) (prior:=⟨4381,1,3315⟩::prior58) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act2 (prior:=⟨4405,1,3279⟩::prior58) (dest:=prior41) (by decide +kernel) p41),(by simp)⟩)⟩)⟩)⟩)
def prior59 : List Block := [⟨1290,2,975⟩]
private def next59 : List Block := [⟨8736,1,6576⟩,⟨8768,1,55680⟩,⟨25120,1,31152⟩,⟨41504,1,47536⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 9)) (next:=next59) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8736,1,6576⟩::prior59) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8768,1,55680⟩::prior59) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨25120,1,31152⟩::prior59) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act1 (prior:=⟨41504,1,47536⟩::prior59) (dest:=prior44) (by decide +kernel) p44),(by simp)⟩)⟩)⟩)⟩)
def prior60 : List Block := [⟨1346,2,50115⟩]
private def next60 : List Block := [⟨4117,1,3135⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next60) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4117,1,3135⟩::prior60) (dest:=prior45) (by decide +kernel) p45),(by simp)⟩)
def prior61 : List Block := [⟨16384,2,24576⟩]
private def next61 : List Block := [⟨4117,1,3135⟩,⟨4375,1,3324⟩,⟨4381,1,3315⟩,⟨4405,1,3279⟩,⟨5143,1,3900⟩,⟨5149,1,3891⟩,⟨5173,1,3855⟩,⟨5407,1,4080⟩,⟨5431,1,4044⟩,⟨5437,1,4035⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next61) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4117,1,3135⟩::prior61) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4375,1,3324⟩::prior61) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act4 SelfS1P15L12G1x2x4.act4) (prior:=⟨4381,1,3315⟩::prior61) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act2 (prior:=⟨4405,1,3279⟩::prior61) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5143,1,3900⟩::prior61) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act4 SelfS1P15L12G1x2x4.act4) (prior:=⟨5149,1,3891⟩::prior61) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act2 (prior:=⟨5173,1,3855⟩::prior61) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5407,1,4080⟩::prior61) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act4 (prior:=⟨5431,1,4044⟩::prior61) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act2 (prior:=⟨5437,1,4035⟩::prior61) (dest:=prior54) (by decide +kernel) p54),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior62 : List Block := [⟨16642,2,24771⟩]
private def next62 : List Block := [⟨4117,1,3135⟩,⟨5149,1,3891⟩,⟨5173,1,3855⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next62) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4117,1,3135⟩::prior62) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act4 SelfS1P15L12G1x2x4.act2) (prior:=⟨5149,1,3891⟩::prior62) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act4 (prior:=⟨5173,1,3855⟩::prior62) (dest:=prior53) (by decide +kernel) p53),(by simp)⟩)⟩)⟩)
def prior63 : List Block := [⟨17410,2,25347⟩]
private def next63 : List Block := [⟨4117,1,3135⟩,⟨4381,1,3315⟩,⟨4405,1,3279⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next63) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4117,1,3135⟩::prior63) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P15L12G1x2x4.act4 SelfS1P15L12G1x2x4.act2) (prior:=⟨4381,1,3315⟩::prior63) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L12G1x2x4.act4 (prior:=⟨4405,1,3279⟩::prior63) (dest:=prior51) (by decide +kernel) p51),(by simp)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L12.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L12.Grouped.p63
