import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotN926Gd1867cd5a2a9
import PolygonDissection.ExteriorHeavyParts.BPivotN93G811afb638cf8
import PolygonDissection.ExteriorHeavyParts.BU880To895
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1302 : List Block := [⟨1154,1,2883⟩,⟨12840,1,200124⟩,⟨16384,2,12288⟩,⟨231765,1,210687⟩]
private def terminal1302 : RejectedPartition record.model := ⟨HeavyB.U880To895.c887,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p1302 : CoverBook.AtBlocks record.model prior1302 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1302.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1302 (by exact fun _ h => h))
def prior1620 : List Block := [⟨5122,1,3843⟩,⟨8200,2,196620⟩,⟨17056,1,14832⟩,⟨231765,1,210687⟩]
private def terminal1620 : RejectedPartition record.model := ⟨HeavyB.U880To895.c888,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p1620 : CoverBook.AtBlocks record.model prior1620 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1620.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1620 (by exact fun _ h => h))
def prior1629 : List Block := [⟨5122,1,3843⟩,⟨8872,1,199164⟩,⟨16384,2,12288⟩,⟨231765,1,210687⟩]
private def terminal1629 : RejectedPartition record.model := ⟨HeavyB.U880To895.c889,HeavyB.U880To895.rejects _ (by decide +kernel)⟩
theorem p1629 : CoverBook.AtBlocks record.model prior1629 :=
  FamilyAction.fromSubset GBAction2.act (dest:=terminal1629.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1629 (by exact fun _ h => h))
def prior1727 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨223317,1,22079⟩]
private def next1727 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p1727 : CoverBook.AtBlocks record.model prior1727 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1727) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior1727) (dest:=prior446) (by decide +kernel) p446),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨37920,1,24368⟩::prior1727) (dest:=prior477) (by decide +kernel) p477),(by simp)⟩)⟩)
def prior1729 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨256053,1,26127⟩]
private def next1729 : List Block := [⟨5184,1,28416⟩]
theorem p1729 : CoverBook.AtBlocks record.model prior1729 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1729) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior1729) (dest:=prior451) (by decide +kernel) p451),(by simp)⟩)
def prior1730 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨256085,1,1599⟩]
private def next1730 : List Block := [⟨5152,1,3888⟩]
theorem p1730 : CoverBook.AtBlocks record.model prior1730 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1730) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior1730) (dest:=prior448) (by decide +kernel) p448),(by simp)⟩)
def prior1733 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨247829,1,222783⟩]
private def next1733 : List Block := [⟨5128,1,3852⟩,⟨8200,2,196620⟩,⟨13352,1,200508⟩]
theorem p1733 : CoverBook.AtBlocks record.model prior1733 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1733) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior1733) (dest:=prior513) (by decide +kernel) p513),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior1733) (dest:=prior515) (by decide +kernel) p515),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13352,1,200508⟩::prior1733) (dest:=prior518) (by decide +kernel) p518),(by simp)⟩)⟩)⟩)
def prior1756 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨223317,1,22079⟩]
private def next1756 : List Block := [⟨672,1,2544⟩,⟨33440,1,23024⟩]
theorem p1756 : CoverBook.AtBlocks record.model prior1756 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1756) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨672,1,2544⟩::prior1756) (dest:=prior446) (by decide +kernel) p446),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨33440,1,23024⟩::prior1756) (dest:=prior607) (by decide +kernel) p607),(by simp)⟩)⟩)
def prior1757 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨256053,1,26127⟩]
private def next1757 : List Block := [⟨704,1,27072⟩]
theorem p1757 : CoverBook.AtBlocks record.model prior1757 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1757) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior1757) (dest:=prior514) (by decide +kernel) p514),(by simp)⟩)
def prior1758 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨256085,1,1599⟩]
private def next1758 : List Block := [⟨672,1,2544⟩]
theorem p1758 : CoverBook.AtBlocks record.model prior1758 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1758) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨672,1,2544⟩::prior1758) (dest:=prior448) (by decide +kernel) p448),(by simp)⟩)
def prior1760 : List Block := [⟨258,2,195⟩,⟨8872,1,199164⟩,⟨247829,1,222783⟩]
private def next1760 : List Block := [⟨5184,1,28416⟩]
theorem p1760 : CoverBook.AtBlocks record.model prior1760 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1760) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior1760) (dest:=prior623) (by decide +kernel) p623),(by simp)⟩)
def prior1762 : List Block := [⟨258,2,195⟩,⟨8904,1,223692⟩,⟨247829,1,222783⟩]
private def next1762 : List Block := [⟨5152,1,3888⟩]
theorem p1762 : CoverBook.AtBlocks record.model prior1762 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1762) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1762) (dest:=prior600) (by decide +kernel) p600),(by simp)⟩)
def prior1773 : List Block := [⟨258,2,195⟩,⟨17032,1,14796⟩,⟨239701,1,13887⟩]
private def next1773 : List Block := [⟨5152,1,3888⟩]
theorem p1773 : CoverBook.AtBlocks record.model prior1773 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1773) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1773) (dest:=prior607) (by decide +kernel) p607),(by simp)⟩)
def prior1779 : List Block := [⟨258,2,195⟩,⟨21512,1,16140⟩,⟨239701,1,13887⟩]
private def next1779 : List Block := [⟨672,1,2544⟩]
theorem p1779 : CoverBook.AtBlocks record.model prior1779 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1779) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨672,1,2544⟩::prior1779) (dest:=prior477) (by decide +kernel) p477),(by simp)⟩)
def prior1802 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨256029,1,26163⟩]
private def next1802 : List Block := [⟨5152,1,3888⟩]
theorem p1802 : CoverBook.AtBlocks record.model prior1802 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1802) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1802) (dest:=prior670) (by decide +kernel) p670),(by simp)⟩)
def prior1810 : List Block := [⟨320,2,24768⟩,⟨5122,1,3843⟩,⟨256029,1,26163⟩]
private def next1810 : List Block := [⟨672,1,2544⟩]
theorem p1810 : CoverBook.AtBlocks record.model prior1810 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1810) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior1810) (dest:=prior670) (by decide +kernel) p670),(by simp)⟩)
def prior1811 : List Block := [⟨320,2,24768⟩,⟨8842,1,199119⟩,⟨247829,1,222783⟩]
private def next1811 : List Block := [⟨5152,1,3888⟩]
theorem p1811 : CoverBook.AtBlocks record.model prior1811 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1811) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior1811) (dest:=prior688) (by decide +kernel) p688),(by simp)⟩)
def prior1869 : List Block := [⟨642,1,2499⟩,⟨8200,2,196620⟩,⟨215381,1,218879⟩]
private def next1869 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p1869 : CoverBook.AtBlocks record.model prior1869 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1869) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1869) (dest:=prior898) (by decide +kernel) p898),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨37920,1,24368⟩::prior1869) (dest:=prior1003) (by decide +kernel) p1003),(by simp)⟩)⟩)
def prior1871 : List Block := [⟨642,1,2499⟩,⟨8200,2,196620⟩,⟨248117,1,222927⟩]
private def next1871 : List Block := [⟨5184,1,28416⟩]
theorem p1871 : CoverBook.AtBlocks record.model prior1871 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1871) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior1871) (dest:=prior970) (by decide +kernel) p970),(by simp)⟩)
def prior1872 : List Block := [⟨642,1,2499⟩,⟨8200,2,196620⟩,⟨248149,1,198399⟩]
private def next1872 : List Block := [⟨5152,1,3888⟩]
theorem p1872 : CoverBook.AtBlocks record.model prior1872 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1872) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1872) (dest:=prior900) (by decide +kernel) p900),(by simp)⟩)
def prior1876 : List Block := [⟨642,1,2499⟩,⟨8256,2,221184⟩,⟨248093,1,222963⟩]
private def next1876 : List Block := [⟨5152,1,3888⟩]
theorem p1876 : CoverBook.AtBlocks record.model prior1876 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1876) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1876) (dest:=prior904) (by decide +kernel) p904),(by simp)⟩)
def prior1899 : List Block := [⟨642,1,2499⟩,⟨16384,2,12288⟩,⟨231765,1,210687⟩]
private def next1899 : List Block := [⟨5128,1,3852⟩,⟨8200,2,196620⟩,⟨13352,1,200508⟩]
theorem p1899 : CoverBook.AtBlocks record.model prior1899 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1899) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior1899) (dest:=prior921) (by decide +kernel) p921),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior1899) (dest:=prior999) (by decide +kernel) p999),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13352,1,200508⟩::prior1899) (dest:=prior1020) (by decide +kernel) p1020),(by simp)⟩)⟩)⟩)
def prior1900 : List Block := [⟨642,1,2499⟩,⟨16384,2,12288⟩,⟨239701,1,13887⟩]
private def next1900 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p1900 : CoverBook.AtBlocks record.model prior1900 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1900) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior1900) (dest:=prior468) (by decide +kernel) p468),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior1900) (dest:=prior922) (by decide +kernel) p922),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5416,1,4092⟩::prior1900) (dest:=prior984) (by decide +kernel) p984),(by simp)⟩)⟩)⟩)
def prior1901 : List Block := [⟨642,1,2499⟩,⟨16384,2,12288⟩,⟨239965,1,14067⟩]
private def next1901 : List Block := [⟨5152,1,3888⟩]
theorem p1901 : CoverBook.AtBlocks record.model prior1901 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1901) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1901) (dest:=prior923) (by decide +kernel) p923),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1901
