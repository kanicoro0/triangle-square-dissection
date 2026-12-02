import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.GS2P0L12Action1
import PolygonDissection.ExteriorHeavyParts.GS2P0L12Action2
import PolygonDissection.ExteriorHeavyParts.GS2P0L12Action4
import PolygonDissection.ExteriorHeavyParts.GS2P0L12Action8
import PolygonDissection.ExteriorHeavyParts.S2P0L12Data
import PolygonDissection.ExteriorHeavyParts.S2P0L12PivotN7Gfa6c8639c917Cut
import PolygonDissection.ExteriorHeavyParts.S2P0L12T54To82
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior56 : List Block := [⟨642,1,2499⟩,⟨49160,2,217100⟩,⟨76117,1,218879⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T54To82.t56.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T54To82.t56 (by exact fun _ h => h))
def prior57 : List Block := [⟨642,1,2499⟩,⟨51541,1,190207⟩,⟨73736,2,188428⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T54To82.t57.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T54To82.t57 (by exact fun _ h => h))
def prior58 : List Block := [⟨642,1,2499⟩,⟨59477,1,177727⟩,⟨65800,2,176332⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T54To82.t58.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T54To82.t58 (by exact fun _ h => h))
def prior59 : List Block := [⟨642,1,2499⟩,⟨59741,1,165619⟩,⟨65536,2,163840⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T54To82.t59.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T54To82.t59 (by exact fun _ h => h))
def prior60 : List Block := [⟨1154,1,2883⟩,⟨8200,2,24588⟩,⟨51541,1,190207⟩]
private def next60 : List Block := [⟨4640,1,3504⟩,⟨70176,1,167344⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next60) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action1.act GS2P0L12Action8.act) (prior:=⟨4640,1,3504⟩::prior60) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70176,1,167344⟩::prior60) (dest:=prior36) (by decide +kernel) p36),(by simp)⟩)⟩)
def prior61 : List Block := [⟨1154,1,2883⟩,⟨8200,2,24588⟩,⟨117077,1,26367⟩]
private def next61 : List Block := [⟨4640,1,3504⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next61) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action1.act GS2P0L12Action8.act) (prior:=⟨4640,1,3504⟩::prior61) (dest:=prior29) (by decide +kernel) p29),(by simp)⟩)
def prior63 : List Block := [⟨1154,1,2883⟩,⟨26973,1,186099⟩,⟨98304,2,184320⟩]
private def next63 : List Block := [⟨4640,1,3504⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next63) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action1.act GS2P0L12Action8.act) (prior:=⟨4640,1,3504⟩::prior63) (dest:=prior31) (by decide +kernel) p31),(by simp)⟩)
def prior65 : List Block := [⟨1154,1,2883⟩,⟨32768,2,20480⟩,⟨92509,1,22259⟩]
private def next65 : List Block := [⟨4640,1,3504⟩]
theorem p65 : CoverBook.AtBlocks record.model prior65 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next65) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action1.act GS2P0L12Action8.act) (prior:=⟨4640,1,3504⟩::prior65) (dest:=prior33) (by decide +kernel) p33),(by simp)⟩)
def prior66 : List Block := [⟨1154,1,2883⟩,⟨49160,2,217100⟩,⟨76117,1,218879⟩]
private def next66 : List Block := [⟨4640,1,3504⟩]
theorem p66 : CoverBook.AtBlocks record.model prior66 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next66) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action1.act GS2P0L12Action8.act) (prior:=⟨4640,1,3504⟩::prior66) (dest:=prior34) (by decide +kernel) p34),(by simp)⟩)
def prior67 : List Block := [⟨2698,1,102351⟩,⟨32768,2,20480⟩,⟨90453,1,119039⟩]
private def next67 : List Block := [⟨5152,1,3888⟩]
theorem p67 : CoverBook.AtBlocks record.model prior67 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next67) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action2.act GS2P0L12Action4.act) (prior:=⟨5152,1,3888⟩::prior67) (dest:=prior19) (by decide +kernel) p19),(by simp)⟩)
def prior68 : List Block := [⟨8194,2,24579⟩,⟨51541,1,190207⟩,⟨66184,1,166348⟩]
private def next68 : List Block := [⟨5152,1,3888⟩]
theorem p68 : CoverBook.AtBlocks record.model prior68 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next68) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action2.act GS2P0L12Action8.act) (prior:=⟨5152,1,3888⟩::prior68) (dest:=prior24) (by decide +kernel) p24),(by simp)⟩)
def prior69 : List Block := [⟨8194,2,24579⟩,⟨51541,1,190207⟩,⟨66696,1,166732⟩]
theorem p69 : CoverBook.AtBlocks record.model prior69 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T54To82.t69.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T54To82.t69 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.Pivots.p69
