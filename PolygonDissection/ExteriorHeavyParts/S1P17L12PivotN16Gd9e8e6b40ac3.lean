import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action1
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action4
import PolygonDissection.ExteriorHeavyParts.S1P17L12Data
import PolygonDissection.ExteriorHeavyParts.S1P17L12O0To103
import PolygonDissection.ExteriorHeavyParts.S1P17L12O105To312
import PolygonDissection.ExteriorHeavyParts.S1P17L12PivotN0Gbe2af200787b
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior16 : List Block := [⟨1045,1,831⟩,⟨2562,1,1923⟩,⟨4392,2,3324⟩,⟨57536,1,2112⟩]
private def terminal16 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c2,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p16 : CoverBook.AtBlocks record.model prior16 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal16.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal16 (by exact fun _ h => h))
def prior17 : List Block := [⟨1045,1,831⟩,⟨2562,1,1923⟩,⟨4424,2,52428⟩,⟨57504,1,51312⟩]
private def terminal17 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c3,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal17.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal17 (by exact fun _ h => h))
def prior18 : List Block := [⟨1045,1,831⟩,⟨2562,1,1923⟩,⟨16384,2,24576⟩,⟨41152,1,26688⟩]
private def next18 : List Block := [⟨4392,2,3324⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next18) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4392,2,3324⟩::prior18) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
def prior19 : List Block := [⟨1045,1,831⟩,⟨2562,1,1923⟩,⟨16384,2,24576⟩,⟨45544,1,25788⟩]
private def terminal19 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c5,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  FamilyAction.fromSubset GS1P17L12Action1.act (dest:=terminal19.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal19 (by exact fun _ h => h))
def prior20 : List Block := [⟨1045,1,831⟩,⟨2562,1,1923⟩,⟨20776,2,27900⟩,⟨41152,1,26688⟩]
private def terminal20 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c4,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p20 : CoverBook.AtBlocks record.model prior20 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal20.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal20 (by exact fun _ h => h))
def prior21 : List Block := [⟨1045,1,831⟩,⟨2624,1,51072⟩,⟨4362,2,3279⟩,⟨57504,1,51312⟩]
private def terminal21 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c14,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal21.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal21 (by exact fun _ h => h))
def prior22 : List Block := [⟨1045,1,831⟩,⟨2624,1,51072⟩,⟨16642,2,24771⟩,⟨45224,1,42108⟩]
private def terminal22 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c43,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal22.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal22 (by exact fun _ h => h))
def prior23 : List Block := [⟨1045,1,831⟩,⟨4362,2,3279⟩,⟨16384,2,24576⟩,⟨41152,1,26688⟩]
private def next23 : List Block := [⟨2592,1,1968⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next23) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action4.act (prior:=⟨2592,1,1968⟩::prior23) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
def prior24 : List Block := [⟨1045,1,831⟩,⟨4362,2,3279⟩,⟨18976,1,26544⟩,⟨41152,1,26688⟩]
private def terminal24 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c12,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p24 : CoverBook.AtBlocks record.model prior24 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal24.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal24 (by exact fun _ h => h))
def prior25 : List Block := [⟨1045,1,831⟩,⟨6954,1,2943⟩,⟨16384,2,24576⟩,⟨41152,1,26688⟩]
private def terminal25 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c23,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p25 : CoverBook.AtBlocks record.model prior25 :=
  FamilyAction.fromSubset GS1P17L12Action1.act (dest:=terminal25.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal25 (by exact fun _ h => h))
def prior26 : List Block := [⟨1045,1,831⟩,⟨8586,1,2191⟩,⟨16384,2,24576⟩,⟨39520,1,27568⟩]
private def terminal26 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c25,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  FamilyAction.fromSubset GS1P17L12Action1.act (dest:=terminal26.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal26 (by exact fun _ h => h))
def prior27 : List Block := [⟨1045,1,831⟩,⟨8642,1,51331⟩,⟨18952,1,26508⟩,⟨36896,2,44080⟩]
private def terminal27 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c29,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal27.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal27 (by exact fun _ h => h))
def prior28 : List Block := [⟨1303,1,1020⟩,⟨2184,1,5708⟩,⟨16384,2,24576⟩,⟨45664,1,30128⟩]
private def terminal28 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c98,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  FamilyAction.fromSubset GS1P17L12Action1.act (dest:=terminal28.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal28 (by exact fun _ h => h))
def prior29 : List Block := [⟨1303,1,1020⟩,⟨2240,1,54848⟩,⟨20488,2,27660⟩,⟨41504,1,47536⟩]
private def terminal29 : RejectedPartition record.model := ⟨HeavyS1P17L12.O105To312.c105,HeavyS1P17L12.O105To312.rejects _ (by decide +kernel)⟩
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal29.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal29 (by exact fun _ h => h))
def prior30 : List Block := [⟨1303,1,1020⟩,⟨8712,1,6540⟩,⟨16384,2,24576⟩,⟨39136,1,31344⟩]
private def terminal30 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c100,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p30 : CoverBook.AtBlocks record.model prior30 :=
  FamilyAction.fromSubset GS1P17L12Action1.act (dest:=terminal30.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal30 (by exact fun _ h => h))
def prior31 : List Block := [⟨1303,1,1020⟩,⟨8768,1,55680⟩,⟨18568,1,30284⟩,⟨36896,2,44080⟩]
private def terminal31 : RejectedPartition record.model := ⟨HeavyS1P17L12.O0To103.c102,HeavyS1P17L12.O0To103.rejects _ (by decide +kernel)⟩
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal31.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal31 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots.p31
