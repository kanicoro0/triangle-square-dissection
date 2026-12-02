import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1831 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨81920,2,110592⟩]
theorem p1831 : CoverBook.AtBlocks record.model prior1831 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1832 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨82184,2,110796⟩]
theorem p1832 : CoverBook.AtBlocks record.model prior1832 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1833 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨90176,2,184320⟩]
theorem p1833 : CoverBook.AtBlocks record.model prior1833 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1834 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨90440,2,184524⟩]
theorem p1834 : CoverBook.AtBlocks record.model prior1834 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1835 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨122888,2,188428⟩]
theorem p1835 : CoverBook.AtBlocks record.model prior1835 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1836 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨122944,2,163840⟩]
theorem p1836 : CoverBook.AtBlocks record.model prior1836 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1837 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨123176,2,188668⟩]
theorem p1837 : CoverBook.AtBlocks record.model prior1837 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1838 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨123208,2,164044⟩]
theorem p1838 : CoverBook.AtBlocks record.model prior1838 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1839 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨213312,2,217280⟩]
theorem p1839 : CoverBook.AtBlocks record.model prior1839 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1840 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨221248,2,20480⟩]
theorem p1840 : CoverBook.AtBlocks record.model prior1840 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1841 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨221512,2,20684⟩]
theorem p1841 : CoverBook.AtBlocks record.model prior1841 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1842 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨245760,2,221184⟩]
theorem p1842 : CoverBook.AtBlocks record.model prior1842 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1843 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨246024,2,221388⟩]
theorem p1843 : CoverBook.AtBlocks record.model prior1843 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1844 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨246080,2,196800⟩]
theorem p1844 : CoverBook.AtBlocks record.model prior1844 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1845 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨253960,2,24588⟩]
theorem p1845 : CoverBook.AtBlocks record.model prior1845 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1846 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨254016,2,0⟩]
theorem p1846 : CoverBook.AtBlocks record.model prior1846 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1847 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨254248,2,24828⟩]
theorem p1847 : CoverBook.AtBlocks record.model prior1847 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1848 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨254280,2,204⟩]
theorem p1848 : CoverBook.AtBlocks record.model prior1848 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1849 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨8224,2,196656⟩]
theorem p1849 : CoverBook.AtBlocks record.model prior1849 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior1850 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨8256,2,221184⟩]
theorem p1850 : CoverBook.AtBlocks record.model prior1850 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior1851 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨16384,2,12288⟩]
theorem p1851 : CoverBook.AtBlocks record.model prior1851 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior1852 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨24608,2,208944⟩]
theorem p1852 : CoverBook.AtBlocks record.model prior1852 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior1853 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨65536,2,98304⟩]
theorem p1853 : CoverBook.AtBlocks record.model prior1853 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior1854 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨81920,2,110592⟩]
theorem p1854 : CoverBook.AtBlocks record.model prior1854 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1854
