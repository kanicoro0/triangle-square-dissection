import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotCut2
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.BPivotN649Gb9a653d04a8bCut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1805 : List Block := [⟨320,2,24768⟩,⟨2069,1,1599⟩,⟨123530,1,190927⟩]
theorem p1805 : CoverBook.AtBlocks record.model prior1805 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut2.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t3 (by exact fun _ h => h))
def prior1806 : List Block := [⟨320,2,24768⟩,⟨2069,1,1599⟩,⟨246402,1,223683⟩]
theorem p1806 : CoverBook.AtBlocks record.model prior1806 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t0 (by exact fun _ h => h))
def prior1807 : List Block := [⟨320,2,24768⟩,⟨2069,1,1599⟩,⟨254602,1,27087⟩]
private def next1807 : List Block := [⟨5152,1,3888⟩]
theorem p1807 : CoverBook.AtBlocks record.model prior1807 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1807) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior1807) (dest:=prior681) (by decide +kernel) p681),(by simp)⟩)
def prior1808 : List Block := [⟨320,2,24768⟩,⟨5122,1,3843⟩,⟨10269,1,198195⟩]
private def next1808 : List Block := [⟨672,1,2544⟩,⟨246432,1,223728⟩]
theorem p1808 : CoverBook.AtBlocks record.model prior1808 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1808) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior1808) (dest:=prior666) (by decide +kernel) p666),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨246432,1,223728⟩::prior1808) (dest:=prior689) (by decide +kernel) p689),(by simp)⟩)⟩)
def prior1809 : List Block := [⟨320,2,24768⟩,⟨5122,1,3843⟩,⟨124957,1,190003⟩]
private def next1809 : List Block := [⟨672,1,2544⟩,⟨131744,1,166384⟩]
theorem p1809 : CoverBook.AtBlocks record.model prior1809 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1809) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior1809) (dest:=prior668) (by decide +kernel) p668),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction8.act) GBAction16.act) (prior:=⟨131744,1,166384⟩::prior1809) (dest:=prior690) (by decide +kernel) p690),(by simp)⟩)⟩)
def prior1812 : List Block := [⟨320,2,24768⟩,⟨10263,1,198204⟩,⟨83080,1,113484⟩]
private def next1812 : List Block := [⟨168480,1,187824⟩]
theorem p1812 : CoverBook.AtBlocks record.model prior1812 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1812) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168480,1,187824⟩::prior1812) (dest:=prior692) (by decide +kernel) p692),(by simp)⟩)
def prior1813 : List Block := [⟨320,2,24768⟩,⟨10263,1,198204⟩,⟨246408,1,223692⟩]
private def next1813 : List Block := [⟨5152,1,3888⟩]
theorem p1813 : CoverBook.AtBlocks record.model prior1813 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1813) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior1813) (dest:=prior689) (by decide +kernel) p689),(by simp)⟩)
def prior1814 : List Block := [⟨320,2,24768⟩,⟨10263,1,198204⟩,⟨250888,1,225036⟩]
private def next1814 : List Block := [⟨672,1,2544⟩]
theorem p1814 : CoverBook.AtBlocks record.model prior1814 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1814) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior1814) (dest:=prior672) (by decide +kernel) p672),(by simp)⟩)
def prior1815 : List Block := [⟨320,2,24768⟩,⟨25738,1,211791⟩,⟨67605,1,99903⟩]
private def next1815 : List Block := [⟨168480,1,187824⟩]
theorem p1815 : CoverBook.AtBlocks record.model prior1815 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1815) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168480,1,187824⟩::prior1815) (dest:=prior693) (by decide +kernel) p693),(by simp)⟩)
def prior1816 : List Block := [⟨320,2,24768⟩,⟨66178,1,100803⟩,⟨190493,1,124467⟩]
private def next1816 : List Block := [⟨5152,1,3888⟩]
theorem p1816 : CoverBook.AtBlocks record.model prior1816 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1816) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior1816) (dest:=prior690) (by decide +kernel) p690),(by simp)⟩)
def prior1817 : List Block := [⟨320,2,24768⟩,⟨67605,1,99903⟩,⟨148610,1,179011⟩]
private def next1817 : List Block := [⟨45608,1,220604⟩]
theorem p1817 : CoverBook.AtBlocks record.model prior1817 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1817) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction4.act) GBAction8.act) (prior:=⟨45608,1,220604⟩::prior1817) (dest:=prior693) (by decide +kernel) p693),(by simp)⟩)
def prior1818 : List Block := [⟨320,2,24768⟩,⟨67605,1,99903⟩,⟨189066,1,125391⟩]
private def next1818 : List Block := [⟨5152,1,3888⟩]
theorem p1818 : CoverBook.AtBlocks record.model prior1818 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1818) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior1818) (dest:=prior691) (by decide +kernel) p691),(by simp)⟩)
def prior1819 : List Block := [⟨320,2,24768⟩,⟨70658,1,102147⟩,⟨190493,1,124467⟩]
private def next1819 : List Block := [⟨672,1,2544⟩]
theorem p1819 : CoverBook.AtBlocks record.model prior1819 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1819) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior1819) (dest:=prior676) (by decide +kernel) p676),(by simp)⟩)
def prior1820 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨8200,2,196620⟩]
theorem p1820 : CoverBook.AtBlocks record.model prior1820 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1821 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨8256,2,221184⟩]
theorem p1821 : CoverBook.AtBlocks record.model prior1821 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1822 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨8488,2,196860⟩]
theorem p1822 : CoverBook.AtBlocks record.model prior1822 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1823 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨8520,2,221388⟩]
theorem p1823 : CoverBook.AtBlocks record.model prior1823 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1824 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨16384,2,12288⟩]
theorem p1824 : CoverBook.AtBlocks record.model prior1824 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1825 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨16648,2,12492⟩]
theorem p1825 : CoverBook.AtBlocks record.model prior1825 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1826 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨24584,2,208908⟩]
theorem p1826 : CoverBook.AtBlocks record.model prior1826 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1827 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨24872,2,209148⟩]
theorem p1827 : CoverBook.AtBlocks record.model prior1827 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1828 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨65536,2,98304⟩]
theorem p1828 : CoverBook.AtBlocks record.model prior1828 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1829 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨65800,2,98508⟩]
theorem p1829 : CoverBook.AtBlocks record.model prior1829 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1830 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨65856,2,123072⟩]
theorem p1830 : CoverBook.AtBlocks record.model prior1830 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1830
