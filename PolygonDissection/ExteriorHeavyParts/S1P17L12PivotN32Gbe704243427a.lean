import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action1
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action2
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action4
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action8
import PolygonDissection.ExteriorHeavyParts.S1P17L12Data
import PolygonDissection.ExteriorHeavyParts.S1P17L12O105To312
import PolygonDissection.ExteriorHeavyParts.S1P17L12PivotN0Gbe2af200787b
import PolygonDissection.ExteriorHeavyParts.S1P17L12PivotN16Gd9e8e6b40ac3
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨2240,1,54848⟩,⟨4362,2,3279⟩,⟨17429,1,25407⟩,⟨41504,1,47536⟩]
private def terminal32 : RejectedPartition record.model := ⟨HeavyS1P17L12.O105To312.c273,HeavyS1P17L12.O105To312.rejects _ (by decide +kernel)⟩
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  FamilyAction.fromSubset GS1P17L12Action2.act (dest:=terminal32.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal32 (by exact fun _ h => h))
def prior33 : List Block := [⟨2562,1,1923⟩,⟨4392,2,3324⟩,⟨17429,1,25407⟩,⟨41152,1,26688⟩]
private def terminal33 : RejectedPartition record.model := ⟨HeavyS1P17L12.O105To312.c260,HeavyS1P17L12.O105To312.rejects _ (by decide +kernel)⟩
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal33.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal33 (by exact fun _ h => h))
def prior34 : List Block := [⟨2562,1,1923⟩,⟨5437,1,4035⟩,⟨16384,2,24576⟩,⟨41152,1,26688⟩]
private def terminal34 : RejectedPartition record.model := ⟨HeavyS1P17L12.O105To312.c242,HeavyS1P17L12.O105To312.rejects _ (by decide +kernel)⟩
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action4.act) (dest:=terminal34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal34 (by exact fun _ h => h))
def prior35 : List Block := [⟨258,2,195⟩,⟨704,1,53696⟩,⟨17429,1,25407⟩]
private def next35 : List Block := [⟨4104,2,3084⟩,⟨43016,1,48652⟩,⟨47144,1,45628⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next35) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4104,2,3084⟩::prior35) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43016,1,48652⟩::prior35) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨47144,1,45628⟩::prior35) (dest:=prior4) (by decide +kernel) p4),(by simp)⟩)⟩)⟩)
def prior36 : List Block := [⟨258,2,195⟩,⟨704,1,53696⟩,⟨21533,1,28467⟩]
private def next36 : List Block := [⟨43040,1,48688⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next36) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43040,1,48688⟩::prior36) (dest:=prior5) (by decide +kernel) p5),(by simp)⟩)
def prior37 : List Block := [⟨258,2,195⟩,⟨4808,1,56780⟩,⟨17429,1,25407⟩]
private def next37 : List Block := [⟨43040,1,48688⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next37) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43040,1,48688⟩::prior37) (dest:=prior6) (by decide +kernel) p6),(by simp)⟩)
def prior38 : List Block := [⟨258,2,195⟩,⟨5205,1,53055⟩,⟨17032,1,29132⟩]
private def next38 : List Block := [⟨43040,1,48688⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next38) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43040,1,48688⟩::prior38) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)
def prior39 : List Block := [⟨258,2,195⟩,⟨5205,1,53055⟩,⟨26632,1,32268⟩]
private def next39 : List Block := [⟨33440,1,45552⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next39) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action4.act) GS1P17L12Action8.act) (prior:=⟨33440,1,45552⟩::prior39) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)
def prior40 : List Block := [⟨258,2,195⟩,⟨10304,1,56832⟩,⟨17429,1,25407⟩]
private def next40 : List Block := [⟨4104,2,3084⟩,⟨33416,1,45516⟩,⟨37544,1,48636⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next40) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS1P17L12Action2.act GS1P17L12Action8.act) GS1P17L12Action4.act) (prior:=⟨4104,2,3084⟩::prior40) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨33416,1,45516⟩::prior40) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37544,1,48636⟩::prior40) (dest:=prior10) (by decide +kernel) p10),(by simp)⟩)⟩)⟩)
def prior41 : List Block := [⟨258,2,195⟩,⟨10304,1,56832⟩,⟨21533,1,28467⟩]
private def next41 : List Block := [⟨33440,1,45552⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next41) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action4.act) GS1P17L12Action8.act) (prior:=⟨33440,1,45552⟩::prior41) (dest:=prior9) (by decide +kernel) p9),(by simp)⟩)
def prior42 : List Block := [⟨258,2,195⟩,⟨14408,1,53772⟩,⟨17429,1,25407⟩]
private def next42 : List Block := [⟨33440,1,45552⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next42) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨33440,1,45552⟩::prior42) (dest:=prior11) (by decide +kernel) p11),(by simp)⟩)
def prior43 : List Block := [⟨320,2,49344⟩,⟨1045,1,831⟩,⟨28810,1,25679⟩]
private def next43 : List Block := [⟨35360,1,42928⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next43) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action4.act) (prior:=⟨35360,1,42928⟩::prior43) (dest:=prior12) (by decide +kernel) p12),(by simp)⟩)
def prior44 : List Block := [⟨320,2,49344⟩,⟨5143,1,3900⟩,⟨18568,1,30284⟩]
private def next44 : List Block := [⟨41504,1,47536⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next44) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41504,1,47536⟩::prior44) (dest:=prior13) (by decide +kernel) p13),(by simp)⟩)
def prior45 : List Block := [⟨320,2,49344⟩,⟨5143,1,3900⟩,⟨25096,1,31116⟩]
private def next45 : List Block := [⟨34976,1,46704⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next45) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action4.act) GS1P17L12Action8.act) (prior:=⟨34976,1,46704⟩::prior45) (dest:=prior13) (by decide +kernel) p13),(by simp)⟩)
def prior46 : List Block := [⟨1045,1,831⟩,⟨2562,1,1923⟩,⟨4392,2,3324⟩]
private def next46 : List Block := [⟨24768,1,43072⟩,⟨41152,1,26688⟩,⟨57536,1,2112⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next46) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨24768,1,43072⟩::prior46) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨41152,1,26688⟩::prior46) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57536,1,2112⟩::prior46) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)⟩)⟩)
def prior47 : List Block := [⟨1045,1,831⟩,⟨2562,1,1923⟩,⟨4424,2,52428⟩]
private def next47 : List Block := [⟨57504,1,51312⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next47) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57504,1,51312⟩::prior47) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots.p47
