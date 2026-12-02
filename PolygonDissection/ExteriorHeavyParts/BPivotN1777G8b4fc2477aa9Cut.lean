import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotCut1
import PolygonDissection.ExteriorHeavyParts.BPivotCut2
import PolygonDissection.ExteriorHeavyParts.BPivotCut4
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN414G7897c8f296bbCut
import PolygonDissection.ExteriorHeavyParts.BPivotN511G34d16ecf6239Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN576Gad9ee3f393adCut
import PolygonDissection.ExteriorHeavyParts.BPivotN621G8f7193aedc4fCut
import PolygonDissection.ExteriorHeavyParts.BPivotN649Gb9a653d04a8bCut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1777 : List Block := [⟨258,2,195⟩,⟨18453,1,13887⟩,⟨238280,1,14796⟩]
private def next1777 : List Block := [⟨5152,1,3888⟩]
theorem p1777 : CoverBook.AtBlocks record.model prior1777 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1777) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1777) (dest:=prior611) (by decide +kernel) p611),(by simp)⟩)
def prior1778 : List Block := [⟨258,2,195⟩,⟨21512,1,16140⟩,⟨108629,1,177727⟩]
private def next1778 : List Block := [⟨672,1,2544⟩,⟨131744,1,166384⟩]
theorem p1778 : CoverBook.AtBlocks record.model prior1778 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1778) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨672,1,2544⟩::prior1778) (dest:=prior476) (by decide +kernel) p476),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131744,1,166384⟩::prior1778) (dest:=prior649) (by decide +kernel) p649),(by simp)⟩)⟩)
def prior1780 : List Block := [⟨258,2,195⟩,⟨25256,1,211452⟩,⟨100373,1,120383⟩]
private def next1780 : List Block := [⟨136256,1,192256⟩]
theorem p1780 : CoverBook.AtBlocks record.model prior1780 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1780) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136256,1,192256⟩::prior1780) (dest:=prior652) (by decide +kernel) p652),(by simp)⟩)
def prior1783 : List Block := [⟨258,2,195⟩,⟨66184,1,100812⟩,⟨157781,1,120383⟩]
private def next1783 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p1783 : CoverBook.AtBlocks record.model prior1783 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1783) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1783) (dest:=prior614) (by decide +kernel) p614),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction8.act) GBAction16.act) (prior:=⟨37920,1,24368⟩::prior1783) (dest:=prior649) (by decide +kernel) p649),(by simp)⟩)⟩)
def prior1784 : List Block := [⟨258,2,195⟩,⟨66184,1,100812⟩,⟨190517,1,124431⟩]
private def next1784 : List Block := [⟨5184,1,28416⟩]
theorem p1784 : CoverBook.AtBlocks record.model prior1784 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1784) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior1784) (dest:=prior625) (by decide +kernel) p625),(by simp)⟩)
def prior1785 : List Block := [⟨258,2,195⟩,⟨66184,1,100812⟩,⟨190549,1,99903⟩]
private def next1785 : List Block := [⟨5152,1,3888⟩]
theorem p1785 : CoverBook.AtBlocks record.model prior1785 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1785) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1785) (dest:=prior615) (by decide +kernel) p615),(by simp)⟩)
def prior1786 : List Block := [⟨258,2,195⟩,⟨66240,1,125376⟩,⟨149525,1,177727⟩]
private def next1786 : List Block := [⟨5128,1,3852⟩,⟨40968,2,217100⟩,⟨46120,1,220988⟩]
theorem p1786 : CoverBook.AtBlocks record.model prior1786 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1786) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior1786) (dest:=prior616) (by decide +kernel) p616),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨40968,2,217100⟩::prior1786) (dest:=prior651) (by decide +kernel) p651),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨46120,1,220988⟩::prior1786) (dest:=prior656) (by decide +kernel) p656),(by simp)⟩)⟩)⟩)
def prior1787 : List Block := [⟨258,2,195⟩,⟨67605,1,99903⟩,⟨156360,1,121292⟩]
private def next1787 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p1787 : CoverBook.AtBlocks record.model prior1787 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1787) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1787) (dest:=prior618) (by decide +kernel) p618),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction8.act) GBAction16.act) (prior:=⟨37920,1,24368⟩::prior1787) (dest:=prior650) (by decide +kernel) p650),(by simp)⟩)⟩)
def prior1788 : List Block := [⟨258,2,195⟩,⟨67605,1,99903⟩,⟨189096,1,125436⟩]
private def next1788 : List Block := [⟨5184,1,28416⟩]
theorem p1788 : CoverBook.AtBlocks record.model prior1788 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1788) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior1788) (dest:=prior626) (by decide +kernel) p626),(by simp)⟩)
def prior1789 : List Block := [⟨258,2,195⟩,⟨67605,1,99903⟩,⟨189128,1,100812⟩]
private def next1789 : List Block := [⟨5152,1,3888⟩]
theorem p1789 : CoverBook.AtBlocks record.model prior1789 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1789) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1789) (dest:=prior619) (by decide +kernel) p619),(by simp)⟩)
def prior1790 : List Block := [⟨258,2,195⟩,⟨70664,1,102156⟩,⟨157781,1,120383⟩]
private def next1790 : List Block := [⟨672,1,2544⟩,⟨33440,1,23024⟩]
theorem p1790 : CoverBook.AtBlocks record.model prior1790 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1790) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨672,1,2544⟩::prior1790) (dest:=prior490) (by decide +kernel) p490),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction8.act) GBAction16.act) (prior:=⟨33440,1,23024⟩::prior1790) (dest:=prior644) (by decide +kernel) p644),(by simp)⟩)⟩)
def prior1791 : List Block := [⟨258,2,195⟩,⟨70664,1,102156⟩,⟨190517,1,124431⟩]
private def next1791 : List Block := [⟨704,1,27072⟩]
theorem p1791 : CoverBook.AtBlocks record.model prior1791 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1791) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior1791) (dest:=prior522) (by decide +kernel) p522),(by simp)⟩)
def prior1792 : List Block := [⟨258,2,195⟩,⟨70664,1,102156⟩,⟨190549,1,99903⟩]
private def next1792 : List Block := [⟨672,1,2544⟩]
theorem p1792 : CoverBook.AtBlocks record.model prior1792 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1792) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨672,1,2544⟩::prior1792) (dest:=prior491) (by decide +kernel) p491),(by simp)⟩)
def prior1793 : List Block := [⟨258,2,195⟩,⟨82568,1,113100⟩,⟨165909,1,185919⟩]
private def next1793 : List Block := [⟨5152,1,3888⟩,⟨13408,1,225072⟩]
theorem p1793 : CoverBook.AtBlocks record.model prior1793 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1793) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1793) (dest:=prior620) (by decide +kernel) p620),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨13408,1,225072⟩::prior1793) (dest:=prior638) (by decide +kernel) p638),(by simp)⟩)⟩)
def prior1794 : List Block := [⟨258,2,195⟩,⟨82568,1,113100⟩,⟨174165,1,112191⟩]
private def next1794 : List Block := [⟨5152,1,3888⟩]
theorem p1794 : CoverBook.AtBlocks record.model prior1794 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1794) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1794) (dest:=prior621) (by decide +kernel) p621),(by simp)⟩)
def prior1795 : List Block := [⟨258,2,195⟩,⟨83989,1,112191⟩,⟨172744,1,113100⟩]
private def next1795 : List Block := [⟨5152,1,3888⟩]
theorem p1795 : CoverBook.AtBlocks record.model prior1795 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1795) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1795) (dest:=prior622) (by decide +kernel) p622),(by simp)⟩)
def prior1796 : List Block := [⟨258,2,195⟩,⟨87048,1,114444⟩,⟨174165,1,112191⟩]
private def next1796 : List Block := [⟨672,1,2544⟩]
theorem p1796 : CoverBook.AtBlocks record.model prior1796 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1796) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨672,1,2544⟩::prior1796) (dest:=prior498) (by decide +kernel) p498),(by simp)⟩)
def prior1797 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨2069,1,1599⟩]
theorem p1797 : CoverBook.AtBlocks record.model prior1797 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1798 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨10269,1,198195⟩]
theorem p1798 : CoverBook.AtBlocks record.model prior1798 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut4.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t2 (by exact fun _ h => h))
def prior1799 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨67605,1,99903⟩]
theorem p1799 : CoverBook.AtBlocks record.model prior1799 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t0 (by exact fun _ h => h))
def prior1800 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨124957,1,190003⟩]
theorem p1800 : CoverBook.AtBlocks record.model prior1800 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t2 (by exact fun _ h => h))
def prior1801 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨247829,1,222783⟩]
theorem p1801 : CoverBook.AtBlocks record.model prior1801 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut7.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t3 (by exact fun _ h => h))
def prior1803 : List Block := [⟨320,2,24768⟩,⟨2069,1,1599⟩,⟨8842,1,199119⟩]
theorem p1803 : CoverBook.AtBlocks record.model prior1803 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t0 (by exact fun _ h => h))
def prior1804 : List Block := [⟨320,2,24768⟩,⟨2069,1,1599⟩,⟨66178,1,100803⟩]
theorem p1804 : CoverBook.AtBlocks record.model prior1804 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut2.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t0 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1804
