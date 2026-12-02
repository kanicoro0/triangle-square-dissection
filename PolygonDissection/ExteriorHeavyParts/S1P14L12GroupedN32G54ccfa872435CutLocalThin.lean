import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P14L12Data
import PolygonDissection.ExteriorHeavyParts.S1P14L12GroupedN0G02631793446bCutLocalThin
import PolygonDissection.ExteriorHeavyParts.S1P14L12ZEGT3To43
import PolygonDissection.ExteriorHeavyParts.S1P14L12ZEGT46To72
import PolygonDissection.ExteriorHeavyParts.SelfS1P14L12G1x2x4x8
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨258,2,195⟩,⟨21589,1,53055⟩]
private def next32 : List Block := [⟨33416,1,29132⟩,⟨33440,1,29168⟩,⟨66184,1,45516⟩,⟨66208,1,45552⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next32) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33416,1,29132⟩::prior32) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act4 SelfS1P14L12G1x2x4x8.act8) (prior:=⟨33440,1,29168⟩::prior32) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act1 (prior:=⟨66184,1,45516⟩::prior32) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P14L12G1x2x4x8.act1 SelfS1P14L12G1x2x4x8.act4) SelfS1P14L12G1x2x4x8.act8) (prior:=⟨66208,1,45552⟩::prior32) (dest:=prior9) (by decide +kernel) p9),(by simp)⟩)⟩)⟩)⟩)
def prior33 : List Block := [⟨258,2,195⟩,⟨50197,1,25407⟩]
private def next33 : List Block := [⟨704,1,53696⟩,⟨4808,1,56780⟩,⟨4832,1,56816⟩,⟨10304,1,56832⟩,⟨14408,1,53772⟩,⟨14432,1,53808⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next33) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨704,1,53696⟩::prior33) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4808,1,56780⟩::prior33) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act4 SelfS1P14L12G1x2x4x8.act8) (prior:=⟨4832,1,56816⟩::prior33) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨10304,1,56832⟩::prior33) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨14408,1,53772⟩::prior33) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act4 SelfS1P14L12G1x2x4x8.act8) (prior:=⟨14432,1,53808⟩::prior33) (dest:=prior8) (by decide +kernel) p8),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior34 : List Block := [⟨258,2,195⟩,⟨53269,1,27711⟩]
private def next34 : List Block := [⟨648,1,4556⟩,⟨672,1,4592⟩,⟨67272,1,29388⟩,⟨67296,1,29424⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next34) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨648,1,4556⟩::prior34) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act4 SelfS1P14L12G1x2x4x8.act8) (prior:=⟨672,1,4592⟩::prior34) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act1 (prior:=⟨67272,1,29388⟩::prior34) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P14L12G1x2x4x8.act1 SelfS1P14L12G1x2x4x8.act4) SelfS1P14L12G1x2x4x8.act8) (prior:=⟨67296,1,29424⟩::prior34) (dest:=prior10) (by decide +kernel) p10),(by simp)⟩)⟩)⟩)⟩)
def prior35 : List Block := [⟨258,2,195⟩,⟨54301,1,28467⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t35 (fun _ h => h)
def prior36 : List Block := [⟨642,1,4547⟩,⟨20501,1,3135⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t36 (fun _ h => h)
def prior37 : List Block := [⟨704,1,53696⟩,⟨20501,1,3135⟩]
private def next37 : List Block := [⟨258,2,195⟩,⟨264,2,204⟩,⟨288,2,240⟩,⟨33794,2,25347⟩,⟨33800,2,25356⟩,⟨33824,2,25392⟩,⟨34058,2,25551⟩,⟨34082,2,25587⟩,⟨34088,2,25596⟩,⟨66562,2,41731⟩,⟨66568,2,41740⟩,⟨66592,2,41776⟩,⟨66826,2,41935⟩,⟨66850,2,41971⟩,⟨66856,2,41980⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next37) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨258,2,195⟩::prior37) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act8 SelfS1P14L12G1x2x4x8.act8) (prior:=⟨264,2,204⟩::prior37) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act4 (prior:=⟨288,2,240⟩::prior37) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33794,2,25347⟩::prior37) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act8 SelfS1P14L12G1x2x4x8.act8) (prior:=⟨33800,2,25356⟩::prior37) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act4 (prior:=⟨33824,2,25392⟩::prior37) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨34058,2,25551⟩::prior37) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act8 (prior:=⟨34082,2,25587⟩::prior37) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act4 (prior:=⟨34088,2,25596⟩::prior37) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act1 (prior:=⟨66562,2,41731⟩::prior37) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P14L12G1x2x4x8.act1 SelfS1P14L12G1x2x4x8.act8) SelfS1P14L12G1x2x4x8.act8) (prior:=⟨66568,2,41740⟩::prior37) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act1 SelfS1P14L12G1x2x4x8.act4) (prior:=⟨66592,2,41776⟩::prior37) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act1 (prior:=⟨66826,2,41935⟩::prior37) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act1 SelfS1P14L12G1x2x4x8.act8) (prior:=⟨66850,2,41971⟩::prior37) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act1 SelfS1P14L12G1x2x4x8.act4) (prior:=⟨66856,2,41980⟩::prior37) (dest:=prior12) (by decide +kernel) p12),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior38 : List Block := [⟨906,1,4367⟩,⟨20501,1,3135⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t38 (fun _ h => h)
def prior39 : List Block := [⟨962,1,53507⟩,⟨20501,1,3135⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t39 (fun _ h => h)
def prior40 : List Block := [⟨1026,2,771⟩,⟨20765,1,3315⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t40 (fun _ h => h)
def prior41 : List Block := [⟨1026,2,771⟩,⟨20821,1,52479⟩]
private def next41 : List Block := [⟨106632,1,51276⟩,⟨106656,1,51312⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next41) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨106632,1,51276⟩::prior41) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act4 SelfS1P14L12G1x2x4x8.act8) (prior:=⟨106656,1,51312⟩::prior41) (dest:=prior14) (by decide +kernel) p14),(by simp)⟩)⟩)
def prior42 : List Block := [⟨1026,2,771⟩,⟨49429,1,24831⟩]
private def next42 : List Block := [⟨12488,1,50252⟩,⟨12512,1,50288⟩,⟨77992,1,42108⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next42) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act2 (prior:=⟨12488,1,50252⟩::prior42) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P14L12G1x2x4x8.act2 SelfS1P14L12G1x2x4x8.act4) SelfS1P14L12G1x2x4x8.act8) (prior:=⟨12512,1,50288⟩::prior42) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act1 SelfS1P14L12G1x2x4x8.act2) (prior:=⟨77992,1,42108⟩::prior42) (dest:=prior15) (by decide +kernel) p15),(by simp)⟩)⟩)⟩)
def prior43 : List Block := [⟨1026,2,771⟩,⟨53533,1,27891⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT3To43.t43 (fun _ h => h)
def prior44 : List Block := [⟨1088,2,49920⟩,⟨20759,1,3324⟩]
private def next44 : List Block := [⟨33416,1,29132⟩,⟨33440,1,29168⟩,⟨34952,1,30284⟩,⟨34976,1,30320⟩,⟨66184,1,45516⟩,⟨66208,1,45552⟩,⟨67720,1,46668⟩,⟨67744,1,46704⟩,⟨106632,1,51276⟩,⟨106656,1,51312⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next44) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33416,1,29132⟩::prior44) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act4 SelfS1P14L12G1x2x4x8.act8) (prior:=⟨33440,1,29168⟩::prior44) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨34952,1,30284⟩::prior44) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act4 SelfS1P14L12G1x2x4x8.act8) (prior:=⟨34976,1,30320⟩::prior44) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act1 (prior:=⟨66184,1,45516⟩::prior44) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P14L12G1x2x4x8.act1 SelfS1P14L12G1x2x4x8.act4) SelfS1P14L12G1x2x4x8.act8) (prior:=⟨66208,1,45552⟩::prior44) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act1 (prior:=⟨67720,1,46668⟩::prior44) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P14L12G1x2x4x8.act1 SelfS1P14L12G1x2x4x8.act4) SelfS1P14L12G1x2x4x8.act8) (prior:=⟨67744,1,46704⟩::prior44) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨106632,1,51276⟩::prior44) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act4 SelfS1P14L12G1x2x4x8.act8) (prior:=⟨106656,1,51312⟩::prior44) (dest:=prior18) (by decide +kernel) p18),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior45 : List Block := [⟨1290,2,975⟩,⟨53269,1,27711⟩]
private def next45 : List Block := [⟨8768,1,55680⟩,⟨74272,1,47536⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 9)) (next:=next45) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8768,1,55680⟩::prior45) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act1 (prior:=⟨74272,1,47536⟩::prior45) (dest:=prior20) (by decide +kernel) p20),(by simp)⟩)⟩)
def prior46 : List Block := [⟨2178,1,5699⟩,⟨21533,1,3891⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT46To72.t46 (fun _ h => h)
def prior47 : List Block := [⟨2240,1,54848⟩,⟨21527,1,3900⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT46To72.t47 (fun _ h => h)
def prior48 : List Block := [⟨4362,2,3279⟩,⟨50197,1,25407⟩]
private def next48 : List Block := [⟨2592,1,1968⟩,⟨66208,1,45552⟩,⟨67744,1,46704⟩,⟨74272,1,47536⟩,⟨75808,1,48688⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next48) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act4 (prior:=⟨2592,1,1968⟩::prior48) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act1 (prior:=⟨66208,1,45552⟩::prior48) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act1 (prior:=⟨67744,1,46704⟩::prior48) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act1 SelfS1P14L12G1x2x4x8.act2) (prior:=⟨74272,1,47536⟩::prior48) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act1 SelfS1P14L12G1x2x4x8.act2) (prior:=⟨75808,1,48688⟩::prior48) (dest:=prior24) (by decide +kernel) p24),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior49 : List Block := [⟨8586,1,2191⟩,⟨17429,1,831⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT46To72.t49 (fun _ h => h)
def prior50 : List Block := [⟨8642,1,51331⟩,⟨17429,1,831⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT46To72.t50 (fun _ h => h)
def prior51 : List Block := [⟨16661,1,255⟩,⟨43010,1,32259⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT46To72.t51 (fun _ h => h)
def prior52 : List Block := [⟨16661,1,255⟩,⟨44098,1,48387⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT46To72.t52 (fun _ h => h)
def prior53 : List Block := [⟨16661,1,255⟩,⟨47114,1,29199⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT46To72.t53 (fun _ h => h)
def prior54 : List Block := [⟨16661,1,255⟩,⟨48202,1,45327⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT46To72.t54 (fun _ h => h)
def prior55 : List Block := [⟨16661,1,255⟩,⟨109578,1,56591⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT46To72.t55 (fun _ h => h)
def prior56 : List Block := [⟨16661,1,255⟩,⟨109634,1,7427⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT46To72.t56 (fun _ h => h)
def prior57 : List Block := [⟨16661,1,255⟩,⟨113706,1,53567⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT46To72.t57 (fun _ h => h)
def prior58 : List Block := [⟨16661,1,255⟩,⟨113738,1,4367⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT46To72.t58 (fun _ h => h)
def prior59 : List Block := [⟨17429,1,831⟩,⟨41152,1,43072⟩]
private def next59 : List Block := [⟨4362,2,3279⟩,⟨4386,2,3315⟩,⟨4392,2,3324⟩,⟨65536,2,40960⟩,⟨69898,2,44239⟩,⟨69922,2,44275⟩,⟨69928,2,44284⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next59) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4362,2,3279⟩::prior59) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act8 (prior:=⟨4386,2,3315⟩::prior59) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act4 (prior:=⟨4392,2,3324⟩::prior59) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act1 (prior:=⟨65536,2,40960⟩::prior59) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act1 (prior:=⟨69898,2,44239⟩::prior59) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act1 SelfS1P14L12G1x2x4x8.act8) (prior:=⟨69922,2,44275⟩::prior59) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L12G1x2x4x8.act1 SelfS1P14L12G1x2x4x8.act4) (prior:=⟨69928,2,44284⟩::prior59) (dest:=prior27) (by decide +kernel) p27),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior60 : List Block := [⟨17429,1,831⟩,⟨41354,1,26767⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT46To72.t60 (fun _ h => h)
def prior61 : List Block := [⟨17429,1,831⟩,⟨45514,1,42127⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT46To72.t61 (fun _ h => h)
def prior62 : List Block := [⟨17429,1,831⟩,⟨106626,1,51267⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 :=
  CoverBook.atBlocks_of_partition HeavyS1P14L12.ZEGT46To72.t62 (fun _ h => h)
def prior63 : List Block := [⟨17429,1,831⟩,⟨106688,1,2112⟩]
private def next63 : List Block := [⟨4362,2,3279⟩,⟨4386,2,3315⟩,⟨4392,2,3324⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next63) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨4362,2,3279⟩::prior63) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act8 (prior:=⟨4386,2,3315⟩::prior63) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L12G1x2x4x8.act4 (prior:=⟨4392,2,3324⟩::prior63) (dest:=prior23) (by decide +kernel) p23),(by simp)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L12.Grouped.p63
