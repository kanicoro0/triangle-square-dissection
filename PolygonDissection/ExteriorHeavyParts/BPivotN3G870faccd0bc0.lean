import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BU1To15
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior3 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨8256,2,221184⟩,⟨245760,2,221184⟩]
private def terminal3 : RejectedPartition record.model := ⟨HeavyB.U1To15.c1,HeavyB.U1To15.rejects _ (by decide +kernel)⟩
theorem p3 : CoverBook.AtBlocks record.model prior3 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal3 (by exact fun _ h => h))
def prior9 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5184,1,28416⟩,⟨8224,2,196656⟩,⟨245760,2,221184⟩]
private def terminal9 : RejectedPartition record.model := ⟨HeavyB.U1To15.c7,HeavyB.U1To15.rejects _ (by decide +kernel)⟩
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal9.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal9 (by exact fun _ h => h))
def prior56 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨245760,2,221184⟩]
private def next56 : List Block := [⟨8256,2,221184⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next56) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8256,2,221184⟩::prior56) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)
def prior63 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨8224,2,196656⟩,⟨245760,2,221184⟩]
private def next63 : List Block := [⟨5184,1,28416⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next63) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior63) (dest:=prior9) (by decide +kernel) p9),(by simp)⟩)
def prior68 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨13408,1,225072⟩,⟨245760,2,221184⟩]
private def terminal68 : RejectedPartition record.model := ⟨HeavyB.U1To15.c11,HeavyB.U1To15.rejects _ (by decide +kernel)⟩
theorem p68 : CoverBook.AtBlocks record.model prior68 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal68.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal68 (by exact fun _ h => h))
def prior435 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩,⟨245760,2,221184⟩]
private def next435 : List Block := [⟨5152,1,3888⟩,⟨8224,2,196656⟩,⟨13408,1,225072⟩]
theorem p435 : CoverBook.AtBlocks record.model prior435 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next435) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior435) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8224,2,196656⟩::prior435) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13408,1,225072⟩::prior435) (dest:=prior68) (by decide +kernel) p68),(by simp)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p435
