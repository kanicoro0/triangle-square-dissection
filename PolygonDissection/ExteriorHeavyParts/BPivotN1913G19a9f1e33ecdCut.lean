import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN1023Ga3a9d83e74baCut
import PolygonDissection.ExteriorHeavyParts.BPivotN414G7897c8f296bbCut
import PolygonDissection.ExteriorHeavyParts.BPivotN865G81e83b40c4e6Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN941G40f7fa927845Cut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1913 : List Block := [⟨642,1,2499⟩,⟨18717,1,14067⟩,⟨106560,2,176128⟩]
private def next1913 : List Block := [⟨5152,1,3888⟩,⟨136224,1,167728⟩]
theorem p1913 : CoverBook.AtBlocks record.model prior1913 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1913) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1913) (dest:=prior935) (by decide +kernel) p935),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136224,1,167728⟩::prior1913) (dest:=prior1047) (by decide +kernel) p1047),(by simp)⟩)⟩)
def prior1914 : List Block := [⟨642,1,2499⟩,⟨18717,1,14067⟩,⟨237632,2,12288⟩]
private def next1914 : List Block := [⟨5152,1,3888⟩]
theorem p1914 : CoverBook.AtBlocks record.model prior1914 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1914) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1914) (dest:=prior936) (by decide +kernel) p936),(by simp)⟩)
def prior1915 : List Block := [⟨642,1,2499⟩,⟨24584,2,208908⟩,⟨67925,1,124671⟩]
private def next1915 : List Block := [⟨5152,1,3888⟩,⟨168992,1,188208⟩]
theorem p1915 : CoverBook.AtBlocks record.model prior1915 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1915) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1915) (dest:=prior937) (by decide +kernel) p937),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168992,1,188208⟩::prior1915) (dest:=prior1058) (by decide +kernel) p1058),(by simp)⟩)⟩)
def prior1916 : List Block := [⟨642,1,2499⟩,⟨24584,2,208908⟩,⟨100373,1,120383⟩]
theorem p1916 : CoverBook.AtBlocks record.model prior1916 :=
  FamilyAction.fromSubset GBAction2.act (dest:=HeavyB.Cut6.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t2 (by exact fun _ h => h))
def prior1917 : List Block := [⟨642,1,2499⟩,⟨24584,2,208908⟩,⟨100661,1,120527⟩]
private def next1917 : List Block := [⟨136256,1,192256⟩]
theorem p1917 : CoverBook.AtBlocks record.model prior1917 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1917) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136256,1,192256⟩::prior1917) (dest:=prior1059) (by decide +kernel) p1059),(by simp)⟩)
def prior1919 : List Block := [⟨642,1,2499⟩,⟨24872,2,209148⟩,⟨100373,1,120383⟩]
theorem p1919 : CoverBook.AtBlocks record.model prior1919 :=
  FamilyAction.fromSubset GBAction2.act (dest:=HeavyB.Cut6.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t2 (by exact fun _ h => h))
def prior1920 : List Block := [⟨642,1,2499⟩,⟨26653,1,210483⟩,⟨65856,2,123072⟩]
private def next1920 : List Block := [⟨5152,1,3888⟩,⟨168992,1,188208⟩]
theorem p1920 : CoverBook.AtBlocks record.model prior1920 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1920) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1920) (dest:=prior940) (by decide +kernel) p940),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168992,1,188208⟩::prior1920) (dest:=prior1062) (by decide +kernel) p1062),(by simp)⟩)⟩)
def prior1921 : List Block := [⟨642,1,2499⟩,⟨26653,1,210483⟩,⟨98304,2,118784⟩]
private def next1921 : List Block := [⟨288,2,240⟩,⟨5152,1,3888⟩,⟨136544,1,192496⟩]
theorem p1921 : CoverBook.AtBlocks record.model prior1921 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1921) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨288,2,240⟩::prior1921) (dest:=prior480) (by decide +kernel) p480),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1921) (dest:=prior941) (by decide +kernel) p941),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136544,1,192496⟩::prior1921) (dest:=prior1064) (by decide +kernel) p1064),(by simp)⟩)⟩)⟩)
def prior1922 : List Block := [⟨642,1,2499⟩,⟨26653,1,210483⟩,⟨98592,2,119024⟩]
private def next1922 : List Block := [⟨136256,1,192256⟩]
theorem p1922 : CoverBook.AtBlocks record.model prior1922 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1922) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136256,1,192256⟩::prior1922) (dest:=prior1063) (by decide +kernel) p1063),(by simp)⟩)
def prior1923 : List Block := [⟨642,1,2499⟩,⟨26653,1,210483⟩,⟨229696,2,209088⟩]
private def next1923 : List Block := [⟨5152,1,3888⟩]
theorem p1923 : CoverBook.AtBlocks record.model prior1923 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1923) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1923) (dest:=prior942) (by decide +kernel) p942),(by simp)⟩)
def prior1924 : List Block := [⟨642,1,2499⟩,⟨26941,1,210627⟩,⟨98304,2,118784⟩]
private def next1924 : List Block := [⟨136256,1,192256⟩]
theorem p1924 : CoverBook.AtBlocks record.model prior1924 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1924) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136256,1,192256⟩::prior1924) (dest:=prior1065) (by decide +kernel) p1065),(by simp)⟩)
def prior1925 : List Block := [⟨642,1,2499⟩,⟨65536,2,98304⟩,⟨157781,1,120383⟩]
theorem p1925 : CoverBook.AtBlocks record.model prior1925 :=
  FamilyAction.fromSubset GBAction1.act (dest:=HeavyB.Cut7.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t0 (by exact fun _ h => h))
def prior1926 : List Block := [⟨642,1,2499⟩,⟨65536,2,98304⟩,⟨158045,1,120563⟩]
private def next1926 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p1926 : CoverBook.AtBlocks record.model prior1926 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1926) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1926) (dest:=prior944) (by decide +kernel) p944),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction8.act) GBAction16.act) (prior:=⟨37920,1,24368⟩::prior1926) (dest:=prior1049) (by decide +kernel) p1049),(by simp)⟩)⟩)
def prior1927 : List Block := [⟨642,1,2499⟩,⟨65536,2,98304⟩,⟨190493,1,124467⟩]
theorem p1927 : CoverBook.AtBlocks record.model prior1927 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction8.act) (dest:=HeavyB.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t2 (by exact fun _ h => h))
def prior1928 : List Block := [⟨642,1,2499⟩,⟨65536,2,98304⟩,⟨190549,1,99903⟩]
private def next1928 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p1928 : CoverBook.AtBlocks record.model prior1928 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1928) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior1928) (dest:=prior484) (by decide +kernel) p484),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior1928) (dest:=prior946) (by decide +kernel) p946),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5416,1,4092⟩::prior1928) (dest:=prior989) (by decide +kernel) p989),(by simp)⟩)⟩)⟩)
def prior1929 : List Block := [⟨642,1,2499⟩,⟨65536,2,98304⟩,⟨190781,1,124611⟩]
private def next1929 : List Block := [⟨5184,1,28416⟩]
theorem p1929 : CoverBook.AtBlocks record.model prior1929 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1929) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior1929) (dest:=prior974) (by decide +kernel) p974),(by simp)⟩)
def prior1930 : List Block := [⟨642,1,2499⟩,⟨65536,2,98304⟩,⟨190813,1,100083⟩]
private def next1930 : List Block := [⟨5152,1,3888⟩]
theorem p1930 : CoverBook.AtBlocks record.model prior1930 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1930) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1930) (dest:=prior947) (by decide +kernel) p947),(by simp)⟩)
def prior1931 : List Block := [⟨642,1,2499⟩,⟨65800,2,98508⟩,⟨157781,1,120383⟩]
theorem p1931 : CoverBook.AtBlocks record.model prior1931 :=
  FamilyAction.fromSubset GBAction1.act (dest:=HeavyB.Cut7.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t0 (by exact fun _ h => h))
def prior1932 : List Block := [⟨642,1,2499⟩,⟨65800,2,98508⟩,⟨190517,1,124431⟩]
theorem p1932 : CoverBook.AtBlocks record.model prior1932 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction16.act) (dest:=HeavyB.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t2 (by exact fun _ h => h))
def prior1933 : List Block := [⟨642,1,2499⟩,⟨65800,2,98508⟩,⟨190549,1,99903⟩]
private def next1933 : List Block := [⟨5152,1,3888⟩]
theorem p1933 : CoverBook.AtBlocks record.model prior1933 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1933) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1933) (dest:=prior949) (by decide +kernel) p949),(by simp)⟩)
def prior1934 : List Block := [⟨642,1,2499⟩,⟨65856,2,123072⟩,⟨149525,1,177727⟩]
theorem p1934 : CoverBook.AtBlocks record.model prior1934 :=
  FamilyAction.fromSubset GBAction1.act (dest:=HeavyB.Cut6.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t2 (by exact fun _ h => h))
def prior1935 : List Block := [⟨642,1,2499⟩,⟨65856,2,123072⟩,⟨190493,1,124467⟩]
theorem p1935 : CoverBook.AtBlocks record.model prior1935 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction8.act) (dest:=HeavyB.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t2 (by exact fun _ h => h))
def prior1936 : List Block := [⟨642,1,2499⟩,⟨67605,1,99903⟩,⟨155712,2,118784⟩]
theorem p1936 : CoverBook.AtBlocks record.model prior1936 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t0 (by exact fun _ h => h))
def prior1937 : List Block := [⟨642,1,2499⟩,⟨67605,1,99903⟩,⟨155976,2,118988⟩]
theorem p1937 : CoverBook.AtBlocks record.model prior1937 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t0 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1937
