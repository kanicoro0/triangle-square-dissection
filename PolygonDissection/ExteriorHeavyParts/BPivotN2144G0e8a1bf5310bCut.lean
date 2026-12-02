import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut1
import PolygonDissection.ExteriorHeavyParts.BPivotCut2
import PolygonDissection.ExteriorHeavyParts.BPivotN1357Gfa1c502f538aCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1409G7b84284423c9Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1466Gc9d4768666e1Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1526Ge3d4957b602dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN576Gad9ee3f393adCut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2144 : List Block := [⟨2069,1,1599⟩,⟨24578,2,208899⟩,⟨230344,1,211212⟩]
private def next2144 : List Block := [⟨5152,1,3888⟩]
theorem p2144 : CoverBook.AtBlocks record.model prior2144 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2144) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2144) (dest:=prior1378) (by decide +kernel) p1378),(by simp)⟩)
def prior2145 : List Block := [⟨2069,1,1599⟩,⟨24842,2,209103⟩,⟨98976,1,121328⟩]
theorem p2145 : CoverBook.AtBlocks record.model prior2145 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction8.act) (dest:=HeavyB.Cut2.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t1 (by exact fun _ h => h))
def prior2146 : List Block := [⟨2069,1,1599⟩,⟨24842,2,209103⟩,⟨103456,1,122672⟩]
private def next2146 : List Block := [⟨131776,1,190912⟩]
theorem p2146 : CoverBook.AtBlocks record.model prior2146 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2146) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131776,1,190912⟩::prior2146) (dest:=prior1527) (by decide +kernel) p1527),(by simp)⟩)
def prior2147 : List Block := [⟨2069,1,1599⟩,⟨25226,1,211407⟩,⟨65856,2,123072⟩]
theorem p2147 : CoverBook.AtBlocks record.model prior2147 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t3 (by exact fun _ h => h))
def prior2148 : List Block := [⟨2069,1,1599⟩,⟨25226,1,211407⟩,⟨98304,2,118784⟩]
theorem p2148 : CoverBook.AtBlocks record.model prior2148 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t3 (by exact fun _ h => h))
def prior2149 : List Block := [⟨2069,1,1599⟩,⟨25226,1,211407⟩,⟨98592,2,119024⟩]
theorem p2149 : CoverBook.AtBlocks record.model prior2149 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t3 (by exact fun _ h => h))
def prior2150 : List Block := [⟨2069,1,1599⟩,⟨25226,1,211407⟩,⟨229696,2,209088⟩]
theorem p2150 : CoverBook.AtBlocks record.model prior2150 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t3 (by exact fun _ h => h))
def prior2151 : List Block := [⟨2069,1,1599⟩,⟨25514,1,211263⟩,⟨98304,2,118784⟩]
private def next2151 : List Block := [⟨136256,1,192256⟩]
theorem p2151 : CoverBook.AtBlocks record.model prior2151 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2151) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136256,1,192256⟩::prior2151) (dest:=prior1532) (by decide +kernel) p1532),(by simp)⟩)
def prior2152 : List Block := [⟨2069,1,1599⟩,⟨65536,2,98304⟩,⟨156354,1,121283⟩]
theorem p2152 : CoverBook.AtBlocks record.model prior2152 :=
  FamilyAction.fromSubset GBAction1.act (dest:=HeavyB.Cut2.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t2 (by exact fun _ h => h))
def prior2153 : List Block := [⟨2069,1,1599⟩,⟨65536,2,98304⟩,⟨156618,1,121103⟩]
private def next2153 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p2153 : CoverBook.AtBlocks record.model prior2153 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2153) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2153) (dest:=prior1385) (by decide +kernel) p1385),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction8.act) (prior:=⟨37920,1,24368⟩::prior2153) (dest:=prior1510) (by decide +kernel) p1510),(by simp)⟩)⟩)
def prior2154 : List Block := [⟨2069,1,1599⟩,⟨65536,2,98304⟩,⟨189066,1,125391⟩]
theorem p2154 : CoverBook.AtBlocks record.model prior2154 :=
  FamilyAction.fromSubset GBAction1.act (dest:=HeavyB.Cut2.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t3 (by exact fun _ h => h))
def prior2155 : List Block := [⟨2069,1,1599⟩,⟨65536,2,98304⟩,⟨189122,1,100803⟩]
private def next2155 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2155 : CoverBook.AtBlocks record.model prior2155 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2155) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2155) (dest:=prior580) (by decide +kernel) p580),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2155) (dest:=prior1387) (by decide +kernel) p1387),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2155) (dest:=prior1439) (by decide +kernel) p1439),(by simp)⟩)⟩)⟩)
def prior2156 : List Block := [⟨2069,1,1599⟩,⟨65536,2,98304⟩,⟨189354,1,125247⟩]
private def next2156 : List Block := [⟨5184,1,28416⟩]
theorem p2156 : CoverBook.AtBlocks record.model prior2156 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2156) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior2156) (dest:=prior1419) (by decide +kernel) p1419),(by simp)⟩)
def prior2157 : List Block := [⟨2069,1,1599⟩,⟨65536,2,98304⟩,⟨189386,1,100623⟩]
private def next2157 : List Block := [⟨5152,1,3888⟩]
theorem p2157 : CoverBook.AtBlocks record.model prior2157 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2157) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2157) (dest:=prior1388) (by decide +kernel) p1388),(by simp)⟩)
def prior2158 : List Block := [⟨2069,1,1599⟩,⟨65794,2,98499⟩,⟨156360,1,121292⟩]
theorem p2158 : CoverBook.AtBlocks record.model prior2158 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction16.act) (dest:=HeavyB.Cut2.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t2 (by exact fun _ h => h))
def prior2159 : List Block := [⟨2069,1,1599⟩,⟨65794,2,98499⟩,⟨189096,1,125436⟩]
theorem p2159 : CoverBook.AtBlocks record.model prior2159 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction8.act) (dest:=HeavyB.Cut2.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t3 (by exact fun _ h => h))
def prior2160 : List Block := [⟨2069,1,1599⟩,⟨65794,2,98499⟩,⟨189128,1,100812⟩]
private def next2160 : List Block := [⟨5152,1,3888⟩]
theorem p2160 : CoverBook.AtBlocks record.model prior2160 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2160) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2160) (dest:=prior1390) (by decide +kernel) p1390),(by simp)⟩)
def prior2161 : List Block := [⟨2069,1,1599⟩,⟨65856,2,123072⟩,⟨148098,1,178627⟩]
theorem p2161 : CoverBook.AtBlocks record.model prior2161 :=
  FamilyAction.fromSubset GBAction1.act (dest:=HeavyB.Cut2.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t1 (by exact fun _ h => h))
def prior2162 : List Block := [⟨2069,1,1599⟩,⟨65856,2,123072⟩,⟨189066,1,125391⟩]
theorem p2162 : CoverBook.AtBlocks record.model prior2162 :=
  FamilyAction.fromSubset GBAction1.act (dest:=HeavyB.Cut2.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t3 (by exact fun _ h => h))
def prior2163 : List Block := [⟨2069,1,1599⟩,⟨66178,1,100803⟩,⟨155712,2,118784⟩]
theorem p2163 : CoverBook.AtBlocks record.model prior2163 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut2.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t0 (by exact fun _ h => h))
def prior2164 : List Block := [⟨2069,1,1599⟩,⟨66178,1,100803⟩,⟨155976,2,118988⟩]
theorem p2164 : CoverBook.AtBlocks record.model prior2164 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut2.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t0 (by exact fun _ h => h))
def prior2165 : List Block := [⟨2069,1,1599⟩,⟨66178,1,100803⟩,⟨188424,2,122892⟩]
theorem p2165 : CoverBook.AtBlocks record.model prior2165 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut2.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t0 (by exact fun _ h => h))
def prior2166 : List Block := [⟨2069,1,1599⟩,⟨66178,1,100803⟩,⟨188480,2,98304⟩]
theorem p2166 : CoverBook.AtBlocks record.model prior2166 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut2.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t0 (by exact fun _ h => h))
def prior2167 : List Block := [⟨2069,1,1599⟩,⟨66178,1,100803⟩,⟨188712,2,123132⟩]
theorem p2167 : CoverBook.AtBlocks record.model prior2167 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut2.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t0 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2167
