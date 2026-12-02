import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut4
import PolygonDissection.ExteriorHeavyParts.BPivotCut5
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN1023Ga3a9d83e74baCut
import PolygonDissection.ExteriorHeavyParts.BPivotN865G81e83b40c4e6Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN941G40f7fa927845Cut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1885 : List Block := [⟨642,1,2499⟩,⟨10269,1,198195⟩,⟨246048,2,221424⟩]
theorem p1885 : CoverBook.AtBlocks record.model prior1885 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut4.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t2 (by exact fun _ h => h))
def prior1886 : List Block := [⟨642,1,2499⟩,⟨10269,1,198195⟩,⟨246080,2,196800⟩]
theorem p1886 : CoverBook.AtBlocks record.model prior1886 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut4.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t2 (by exact fun _ h => h))
def prior1887 : List Block := [⟨642,1,2499⟩,⟨10325,1,222783⟩,⟨81920,2,110592⟩]
theorem p1887 : CoverBook.AtBlocks record.model prior1887 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut4.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t3 (by exact fun _ h => h))
def prior1888 : List Block := [⟨642,1,2499⟩,⟨10325,1,222783⟩,⟨82184,2,110796⟩]
theorem p1888 : CoverBook.AtBlocks record.model prior1888 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut4.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t3 (by exact fun _ h => h))
def prior1889 : List Block := [⟨642,1,2499⟩,⟨10325,1,222783⟩,⟨245760,2,221184⟩]
theorem p1889 : CoverBook.AtBlocks record.model prior1889 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut4.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t3 (by exact fun _ h => h))
def prior1890 : List Block := [⟨642,1,2499⟩,⟨10325,1,222783⟩,⟨246024,2,221388⟩]
theorem p1890 : CoverBook.AtBlocks record.model prior1890 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut4.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t3 (by exact fun _ h => h))
def prior1891 : List Block := [⟨642,1,2499⟩,⟨10557,1,198339⟩,⟨16384,2,12288⟩]
private def next1891 : List Block := [⟨234560,1,212736⟩]
theorem p1891 : CoverBook.AtBlocks record.model prior1891 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1891) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234560,1,212736⟩::prior1891) (dest:=prior1018) (by decide +kernel) p1018),(by simp)⟩)
def prior1892 : List Block := [⟨642,1,2499⟩,⟨10557,1,198339⟩,⟨245760,2,221184⟩]
private def next1892 : List Block := [⟨5184,1,28416⟩]
theorem p1892 : CoverBook.AtBlocks record.model prior1892 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1892) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior1892) (dest:=prior973) (by decide +kernel) p973),(by simp)⟩)
def prior1893 : List Block := [⟨642,1,2499⟩,⟨10589,1,222963⟩,⟨81920,2,110592⟩]
private def next1893 : List Block := [⟨5152,1,3888⟩,⟨168992,1,188208⟩]
theorem p1893 : CoverBook.AtBlocks record.model prior1893 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1893) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1893) (dest:=prior915) (by decide +kernel) p915),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168992,1,188208⟩::prior1893) (dest:=prior1019) (by decide +kernel) p1019),(by simp)⟩)⟩)
def prior1894 : List Block := [⟨642,1,2499⟩,⟨10589,1,222963⟩,⟨245760,2,221184⟩]
private def next1894 : List Block := [⟨5152,1,3888⟩]
theorem p1894 : CoverBook.AtBlocks record.model prior1894 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1894) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1894) (dest:=prior916) (by decide +kernel) p916),(by simp)⟩)
def prior1895 : List Block := [⟨642,1,2499⟩,⟨16384,2,12288⟩,⟨67605,1,99903⟩]
theorem p1895 : CoverBook.AtBlocks record.model prior1895 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t0 (by exact fun _ h => h))
def prior1896 : List Block := [⟨642,1,2499⟩,⟨16384,2,12288⟩,⟨67869,1,100083⟩]
private def next1896 : List Block := [⟨5152,1,3888⟩,⟨177248,1,114480⟩]
theorem p1896 : CoverBook.AtBlocks record.model prior1896 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1896) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1896) (dest:=prior918) (by decide +kernel) p918),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨177248,1,114480⟩::prior1896) (dest:=prior1030) (by decide +kernel) p1030),(by simp)⟩)⟩)
def prior1897 : List Block := [⟨642,1,2499⟩,⟨16384,2,12288⟩,⟨108629,1,177727⟩]
theorem p1897 : CoverBook.AtBlocks record.model prior1897 :=
  FamilyAction.fromSubset GBAction2.act (dest:=HeavyB.Cut7.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t0 (by exact fun _ h => h))
def prior1898 : List Block := [⟨642,1,2499⟩,⟨16384,2,12288⟩,⟨108893,1,177907⟩]
private def next1898 : List Block := [⟨5152,1,3888⟩,⟨136224,1,167728⟩]
theorem p1898 : CoverBook.AtBlocks record.model prior1898 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1898) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1898) (dest:=prior920) (by decide +kernel) p920),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction8.act) GBAction16.act) (prior:=⟨136224,1,167728⟩::prior1898) (dest:=prior1032) (by decide +kernel) p1032),(by simp)⟩)⟩)
def prior1902 : List Block := [⟨642,1,2499⟩,⟨16648,2,12492⟩,⟨67605,1,99903⟩]
theorem p1902 : CoverBook.AtBlocks record.model prior1902 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t0 (by exact fun _ h => h))
def prior1903 : List Block := [⟨642,1,2499⟩,⟨16648,2,12492⟩,⟨108629,1,177727⟩]
theorem p1903 : CoverBook.AtBlocks record.model prior1903 :=
  FamilyAction.fromSubset GBAction2.act (dest:=HeavyB.Cut7.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t0 (by exact fun _ h => h))
def prior1905 : List Block := [⟨642,1,2499⟩,⟨18453,1,13887⟩,⟨65536,2,98304⟩]
theorem p1905 : CoverBook.AtBlocks record.model prior1905 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t0 (by exact fun _ h => h))
def prior1906 : List Block := [⟨642,1,2499⟩,⟨18453,1,13887⟩,⟨65800,2,98508⟩]
theorem p1906 : CoverBook.AtBlocks record.model prior1906 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t0 (by exact fun _ h => h))
def prior1907 : List Block := [⟨642,1,2499⟩,⟨18453,1,13887⟩,⟨106560,2,176128⟩]
theorem p1907 : CoverBook.AtBlocks record.model prior1907 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t0 (by exact fun _ h => h))
def prior1908 : List Block := [⟨642,1,2499⟩,⟨18453,1,13887⟩,⟨106824,2,176332⟩]
theorem p1908 : CoverBook.AtBlocks record.model prior1908 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t0 (by exact fun _ h => h))
def prior1909 : List Block := [⟨642,1,2499⟩,⟨18453,1,13887⟩,⟨229696,2,209088⟩]
theorem p1909 : CoverBook.AtBlocks record.model prior1909 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t0 (by exact fun _ h => h))
def prior1910 : List Block := [⟨642,1,2499⟩,⟨18453,1,13887⟩,⟨237632,2,12288⟩]
theorem p1910 : CoverBook.AtBlocks record.model prior1910 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t0 (by exact fun _ h => h))
def prior1911 : List Block := [⟨642,1,2499⟩,⟨18453,1,13887⟩,⟨237896,2,12492⟩]
theorem p1911 : CoverBook.AtBlocks record.model prior1911 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut5.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t0 (by exact fun _ h => h))
def prior1912 : List Block := [⟨642,1,2499⟩,⟨18717,1,14067⟩,⟨65536,2,98304⟩]
private def next1912 : List Block := [⟨5152,1,3888⟩,⟨177248,1,114480⟩]
theorem p1912 : CoverBook.AtBlocks record.model prior1912 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1912) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1912) (dest:=prior934) (by decide +kernel) p934),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨177248,1,114480⟩::prior1912) (dest:=prior1046) (by decide +kernel) p1046),(by simp)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1912
