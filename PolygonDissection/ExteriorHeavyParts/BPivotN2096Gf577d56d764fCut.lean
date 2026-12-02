import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut1
import PolygonDissection.ExteriorHeavyParts.BPivotCut2
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.BPivotN1071Gc456a6f80f3eCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1315Gb20170071d68Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1409G7b84284423c9Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1466Gc9d4768666e1Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN511G34d16ecf6239Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN649Gb9a653d04a8bCut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2096 : List Block := [⟨2069,1,1599⟩,⟨8458,2,196815⟩,⟨250912,1,225072⟩]
private def next2096 : List Block := [⟨704,1,27072⟩]
theorem p2096 : CoverBook.AtBlocks record.model prior2096 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2096) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior2096) (dest:=prior1088) (by decide +kernel) p1088),(by simp)⟩)
def prior2097 : List Block := [⟨2069,1,1599⟩,⟨8514,2,221379⟩,⟨82568,1,113100⟩]
theorem p2097 : CoverBook.AtBlocks record.model prior2097 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut2.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t1 (by exact fun _ h => h))
def prior2098 : List Block := [⟨2069,1,1599⟩,⟨8514,2,221379⟩,⟨87048,1,114444⟩]
private def next2098 : List Block := [⟨672,1,2544⟩,⟨164512,1,186864⟩]
theorem p2098 : CoverBook.AtBlocks record.model prior2098 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2098) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2098) (dest:=prior757) (by decide +kernel) p757),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction8.act) GBAction16.act) (prior:=⟨164512,1,186864⟩::prior2098) (dest:=prior1468) (by decide +kernel) p1468),(by simp)⟩)⟩)
def prior2099 : List Block := [⟨2069,1,1599⟩,⟨8514,2,221379⟩,⟨246408,1,223692⟩]
theorem p2099 : CoverBook.AtBlocks record.model prior2099 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut3.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t0 (by exact fun _ h => h))
def prior2100 : List Block := [⟨2069,1,1599⟩,⟨8514,2,221379⟩,⟨250888,1,225036⟩]
private def next2100 : List Block := [⟨672,1,2544⟩]
theorem p2100 : CoverBook.AtBlocks record.model prior2100 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2100) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2100) (dest:=prior759) (by decide +kernel) p759),(by simp)⟩)
def prior2101 : List Block := [⟨2069,1,1599⟩,⟨8842,1,199119⟩,⟨16384,2,12288⟩]
theorem p2101 : CoverBook.AtBlocks record.model prior2101 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t0 (by exact fun _ h => h))
def prior2102 : List Block := [⟨2069,1,1599⟩,⟨8842,1,199119⟩,⟨16672,2,12528⟩]
theorem p2102 : CoverBook.AtBlocks record.model prior2102 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t0 (by exact fun _ h => h))
def prior2103 : List Block := [⟨2069,1,1599⟩,⟨8842,1,199119⟩,⟨213312,2,217280⟩]
theorem p2103 : CoverBook.AtBlocks record.model prior2103 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t0 (by exact fun _ h => h))
def prior2104 : List Block := [⟨2069,1,1599⟩,⟨8842,1,199119⟩,⟨245760,2,221184⟩]
theorem p2104 : CoverBook.AtBlocks record.model prior2104 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t0 (by exact fun _ h => h))
def prior2105 : List Block := [⟨2069,1,1599⟩,⟨8842,1,199119⟩,⟨246048,2,221424⟩]
theorem p2105 : CoverBook.AtBlocks record.model prior2105 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t0 (by exact fun _ h => h))
def prior2106 : List Block := [⟨2069,1,1599⟩,⟨8842,1,199119⟩,⟨246080,2,196800⟩]
theorem p2106 : CoverBook.AtBlocks record.model prior2106 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t0 (by exact fun _ h => h))
def prior2107 : List Block := [⟨2069,1,1599⟩,⟨8898,1,223683⟩,⟨81920,2,110592⟩]
theorem p2107 : CoverBook.AtBlocks record.model prior2107 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t1 (by exact fun _ h => h))
def prior2108 : List Block := [⟨2069,1,1599⟩,⟨8898,1,223683⟩,⟨82184,2,110796⟩]
theorem p2108 : CoverBook.AtBlocks record.model prior2108 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t1 (by exact fun _ h => h))
def prior2109 : List Block := [⟨2069,1,1599⟩,⟨8898,1,223683⟩,⟨245760,2,221184⟩]
theorem p2109 : CoverBook.AtBlocks record.model prior2109 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t1 (by exact fun _ h => h))
def prior2110 : List Block := [⟨2069,1,1599⟩,⟨8898,1,223683⟩,⟨246024,2,221388⟩]
theorem p2110 : CoverBook.AtBlocks record.model prior2110 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut1.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t1 (by exact fun _ h => h))
def prior2111 : List Block := [⟨2069,1,1599⟩,⟨9130,1,198975⟩,⟨16384,2,12288⟩]
private def next2111 : List Block := [⟨234560,1,212736⟩]
theorem p2111 : CoverBook.AtBlocks record.model prior2111 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2111) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234560,1,212736⟩::prior2111) (dest:=prior1476) (by decide +kernel) p1476),(by simp)⟩)
def prior2112 : List Block := [⟨2069,1,1599⟩,⟨9130,1,198975⟩,⟨245760,2,221184⟩]
private def next2112 : List Block := [⟨5184,1,28416⟩]
theorem p2112 : CoverBook.AtBlocks record.model prior2112 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2112) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior2112) (dest:=prior1418) (by decide +kernel) p1418),(by simp)⟩)
def prior2113 : List Block := [⟨2069,1,1599⟩,⟨9162,1,223503⟩,⟨81920,2,110592⟩]
private def next2113 : List Block := [⟨5152,1,3888⟩,⟨168992,1,188208⟩]
theorem p2113 : CoverBook.AtBlocks record.model prior2113 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2113) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2113) (dest:=prior1350) (by decide +kernel) p1350),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168992,1,188208⟩::prior2113) (dest:=prior1477) (by decide +kernel) p1477),(by simp)⟩)⟩)
def prior2114 : List Block := [⟨2069,1,1599⟩,⟨9162,1,223503⟩,⟨245760,2,221184⟩]
private def next2114 : List Block := [⟨5152,1,3888⟩]
theorem p2114 : CoverBook.AtBlocks record.model prior2114 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2114) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2114) (dest:=prior1351) (by decide +kernel) p1351),(by simp)⟩)
def prior2115 : List Block := [⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨66178,1,100803⟩]
theorem p2115 : CoverBook.AtBlocks record.model prior2115 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut2.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t0 (by exact fun _ h => h))
def prior2116 : List Block := [⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨66442,1,100623⟩]
private def next2116 : List Block := [⟨5152,1,3888⟩,⟨177248,1,114480⟩]
theorem p2116 : CoverBook.AtBlocks record.model prior2116 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2116) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2116) (dest:=prior1353) (by decide +kernel) p1353),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨177248,1,114480⟩::prior2116) (dest:=prior1491) (by decide +kernel) p1491),(by simp)⟩)⟩)
def prior2117 : List Block := [⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨107202,1,178627⟩]
theorem p2117 : CoverBook.AtBlocks record.model prior2117 :=
  FamilyAction.fromSubset GBAction2.act (dest:=HeavyB.Cut2.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t2 (by exact fun _ h => h))
def prior2118 : List Block := [⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨107466,1,178447⟩]
private def next2118 : List Block := [⟨5152,1,3888⟩,⟨136224,1,167728⟩]
theorem p2118 : CoverBook.AtBlocks record.model prior2118 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2118) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2118) (dest:=prior1355) (by decide +kernel) p1355),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction8.act) (prior:=⟨136224,1,167728⟩::prior2118) (dest:=prior1493) (by decide +kernel) p1493),(by simp)⟩)⟩)
def prior2119 : List Block := [⟨2069,1,1599⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
private def next2119 : List Block := [⟨258,2,195⟩,⟨5122,1,3843⟩,⟨5386,1,4047⟩,⟨5410,1,4083⟩,⟨8194,2,196611⟩,⟨8458,2,196815⟩,⟨8482,2,196851⟩,⟨13322,1,200463⟩,⟨13346,1,200499⟩,⟨13610,1,200703⟩]
theorem p2119 : CoverBook.AtBlocks record.model prior2119 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next2119) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,195⟩::prior2119) (dest:=prior558) (by decide +kernel) p558),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,3843⟩::prior2119) (dest:=prior1356) (by decide +kernel) p1356),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5386,1,4047⟩::prior2119) (dest:=prior1431) (by decide +kernel) p1431),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5410,1,4083⟩::prior2119) (dest:=prior1431) (by decide +kernel) p1431),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,196611⟩::prior2119) (dest:=prior1451) (by decide +kernel) p1451),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8458,2,196815⟩::prior2119) (dest:=prior1464) (by decide +kernel) p1464),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨8482,2,196851⟩::prior2119) (dest:=prior1464) (by decide +kernel) p1464),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13322,1,200463⟩::prior2119) (dest:=prior1478) (by decide +kernel) p1478),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨13346,1,200499⟩::prior2119) (dest:=prior1478) (by decide +kernel) p1478),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13610,1,200703⟩::prior2119) (dest:=prior1485) (by decide +kernel) p1485),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2119
