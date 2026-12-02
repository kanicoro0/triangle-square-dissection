import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.BPivotCut4
import PolygonDissection.ExteriorHeavyParts.BPivotCut5
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN865G81e83b40c4e6Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN941G40f7fa927845Cut
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1855 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨90176,2,184320⟩]
theorem p1855 : CoverBook.AtBlocks record.model prior1855 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior1856 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨122912,2,188464⟩]
theorem p1856 : CoverBook.AtBlocks record.model prior1856 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior1857 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨122944,2,163840⟩]
theorem p1857 : CoverBook.AtBlocks record.model prior1857 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior1858 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨221248,2,20480⟩]
theorem p1858 : CoverBook.AtBlocks record.model prior1858 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior1859 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨245760,2,221184⟩]
theorem p1859 : CoverBook.AtBlocks record.model prior1859 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior1860 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨253984,2,24624⟩]
theorem p1860 : CoverBook.AtBlocks record.model prior1860 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior1861 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨254016,2,0⟩]
theorem p1861 : CoverBook.AtBlocks record.model prior1861 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
def prior1862 : List Block := [⟨642,1,2499⟩,⟨2389,1,26367⟩,⟨8200,2,196620⟩]
theorem p1862 : CoverBook.AtBlocks record.model prior1862 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t3 (by exact fun _ h => h))
def prior1863 : List Block := [⟨642,1,2499⟩,⟨2389,1,26367⟩,⟨65536,2,98304⟩]
theorem p1863 : CoverBook.AtBlocks record.model prior1863 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t3 (by exact fun _ h => h))
def prior1865 : List Block := [⟨642,1,2499⟩,⟨2389,1,26367⟩,⟨245760,2,221184⟩]
theorem p1865 : CoverBook.AtBlocks record.model prior1865 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t3 (by exact fun _ h => h))
def prior1866 : List Block := [⟨642,1,2499⟩,⟨2389,1,26367⟩,⟨253960,2,24588⟩]
theorem p1866 : CoverBook.AtBlocks record.model prior1866 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t3 (by exact fun _ h => h))
def prior1867 : List Block := [⟨642,1,2499⟩,⟨8200,2,196620⟩,⟨18453,1,13887⟩]
theorem p1867 : CoverBook.AtBlocks record.model prior1867 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t0 (by exact fun _ h => h))
def prior1870 : List Block := [⟨642,1,2499⟩,⟨8200,2,196620⟩,⟨247829,1,222783⟩]
theorem p1870 : CoverBook.AtBlocks record.model prior1870 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut7.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t3 (by exact fun _ h => h))
def prior1873 : List Block := [⟨642,1,2499⟩,⟨8256,2,221184⟩,⟨83989,1,112191⟩]
theorem p1873 : CoverBook.AtBlocks record.model prior1873 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t2 (by exact fun _ h => h))
def prior1874 : List Block := [⟨642,1,2499⟩,⟨8256,2,221184⟩,⟨84253,1,112371⟩]
private def next1874 : List Block := [⟨5152,1,3888⟩,⟨168992,1,188208⟩]
theorem p1874 : CoverBook.AtBlocks record.model prior1874 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1874) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1874) (dest:=prior902) (by decide +kernel) p902),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168992,1,188208⟩::prior1874) (dest:=prior1007) (by decide +kernel) p1007),(by simp)⟩)⟩)
def prior1875 : List Block := [⟨642,1,2499⟩,⟨8256,2,221184⟩,⟨247829,1,222783⟩]
theorem p1875 : CoverBook.AtBlocks record.model prior1875 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut7.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t3 (by exact fun _ h => h))
def prior1877 : List Block := [⟨642,1,2499⟩,⟨8488,2,196860⟩,⟨18453,1,13887⟩]
theorem p1877 : CoverBook.AtBlocks record.model prior1877 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t0 (by exact fun _ h => h))
def prior1878 : List Block := [⟨642,1,2499⟩,⟨8488,2,196860⟩,⟨247829,1,222783⟩]
theorem p1878 : CoverBook.AtBlocks record.model prior1878 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut7.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t3 (by exact fun _ h => h))
def prior1879 : List Block := [⟨642,1,2499⟩,⟨8520,2,221388⟩,⟨83989,1,112191⟩]
theorem p1879 : CoverBook.AtBlocks record.model prior1879 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t2 (by exact fun _ h => h))
def prior1880 : List Block := [⟨642,1,2499⟩,⟨8520,2,221388⟩,⟨247829,1,222783⟩]
theorem p1880 : CoverBook.AtBlocks record.model prior1880 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut7.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t3 (by exact fun _ h => h))
def prior1881 : List Block := [⟨642,1,2499⟩,⟨10269,1,198195⟩,⟨16384,2,12288⟩]
theorem p1881 : CoverBook.AtBlocks record.model prior1881 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut4.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t2 (by exact fun _ h => h))
def prior1882 : List Block := [⟨642,1,2499⟩,⟨10269,1,198195⟩,⟨16672,2,12528⟩]
theorem p1882 : CoverBook.AtBlocks record.model prior1882 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut4.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t2 (by exact fun _ h => h))
def prior1883 : List Block := [⟨642,1,2499⟩,⟨10269,1,198195⟩,⟨213312,2,217280⟩]
theorem p1883 : CoverBook.AtBlocks record.model prior1883 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut4.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t2 (by exact fun _ h => h))
def prior1884 : List Block := [⟨642,1,2499⟩,⟨10269,1,198195⟩,⟨245760,2,221184⟩]
theorem p1884 : CoverBook.AtBlocks record.model prior1884 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut4.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t2 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1884
