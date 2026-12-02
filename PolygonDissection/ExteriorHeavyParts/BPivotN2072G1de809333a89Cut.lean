import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotCut1
import PolygonDissection.ExteriorHeavyParts.BPivotCut2
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.BPivotN1315Gb20170071d68Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1409G7b84284423c9Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1466Gc9d4768666e1Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN511G34d16ecf6239Cut
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2072 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8488,2,196860⟩]
theorem p2072 : CoverBook.AtBlocks record.model prior2072 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior2073 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨8520,2,221388⟩]
theorem p2073 : CoverBook.AtBlocks record.model prior2073 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior2074 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨24872,2,209148⟩]
theorem p2074 : CoverBook.AtBlocks record.model prior2074 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior2075 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨90440,2,184524⟩]
theorem p2075 : CoverBook.AtBlocks record.model prior2075 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior2076 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨123176,2,188668⟩]
theorem p2076 : CoverBook.AtBlocks record.model prior2076 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior2077 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨123208,2,164044⟩]
theorem p2077 : CoverBook.AtBlocks record.model prior2077 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior2078 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨221512,2,20684⟩]
theorem p2078 : CoverBook.AtBlocks record.model prior2078 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior2079 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨254248,2,24828⟩]
theorem p2079 : CoverBook.AtBlocks record.model prior2079 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior2080 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨254280,2,204⟩]
theorem p2080 : CoverBook.AtBlocks record.model prior2080 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior2081 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨17032,1,14796⟩]
theorem p2081 : CoverBook.AtBlocks record.model prior2081 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut1.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t2 (by exact fun _ h => h))
def prior2082 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨17320,1,14652⟩]
private def next2082 : List Block := [⟨234560,1,212736⟩]
theorem p2082 : CoverBook.AtBlocks record.model prior2082 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2082) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234560,1,212736⟩::prior2082) (dest:=prior1456) (by decide +kernel) p1456),(by simp)⟩)
def prior2083 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨213696,1,219584⟩]
private def next2083 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩,⟨33032,2,20684⟩,⟨37896,1,24332⟩,⟨38184,1,24572⟩]
theorem p2083 : CoverBook.AtBlocks record.model prior2083 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2083) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2083) (dest:=prior539) (by decide +kernel) p539),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2083) (dest:=prior1329) (by decide +kernel) p1329),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2083) (dest:=prior1423) (by decide +kernel) p1423),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨33032,2,20684⟩::prior2083) (dest:=prior1453) (by decide +kernel) p1453),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨37896,1,24332⟩::prior2083) (dest:=prior1457) (by decide +kernel) p1457),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨38184,1,24572⟩::prior2083) (dest:=prior1459) (by decide +kernel) p1459),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior2084 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨213960,1,219404⟩]
private def next2084 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p2084 : CoverBook.AtBlocks record.model prior2084 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2084) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2084) (dest:=prior1330) (by decide +kernel) p1330),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction8.act) GBAction16.act) (prior:=⟨37920,1,24368⟩::prior2084) (dest:=prior1458) (by decide +kernel) p1458),(by simp)⟩)⟩)
def prior2085 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨246408,1,223692⟩]
theorem p2085 : CoverBook.AtBlocks record.model prior2085 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut3.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t0 (by exact fun _ h => h))
def prior2086 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨246464,1,199104⟩]
private def next2086 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p2086 : CoverBook.AtBlocks record.model prior2086 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next2086) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior2086) (dest:=prior541) (by decide +kernel) p541),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior2086) (dest:=prior1332) (by decide +kernel) p1332),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior2086) (dest:=prior1424) (by decide +kernel) p1424),(by simp)⟩)⟩)⟩)
def prior2087 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨246696,1,223548⟩]
private def next2087 : List Block := [⟨5184,1,28416⟩]
theorem p2087 : CoverBook.AtBlocks record.model prior2087 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2087) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior2087) (dest:=prior1415) (by decide +kernel) p1415),(by simp)⟩)
def prior2088 : List Block := [⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨246728,1,198924⟩]
private def next2088 : List Block := [⟨5152,1,3888⟩]
theorem p2088 : CoverBook.AtBlocks record.model prior2088 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2088) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5152,1,3888⟩::prior2088) (dest:=prior1333) (by decide +kernel) p1333),(by simp)⟩)
def prior2089 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨82562,1,113091⟩]
theorem p2089 : CoverBook.AtBlocks record.model prior2089 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut2.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t1 (by exact fun _ h => h))
def prior2090 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨82826,1,112911⟩]
private def next2090 : List Block := [⟨5152,1,3888⟩,⟨168992,1,188208⟩]
theorem p2090 : CoverBook.AtBlocks record.model prior2090 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2090) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2090) (dest:=prior1335) (by decide +kernel) p1335),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168992,1,188208⟩::prior2090) (dest:=prior1463) (by decide +kernel) p1463),(by simp)⟩)⟩)
def prior2091 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨246402,1,223683⟩]
theorem p2091 : CoverBook.AtBlocks record.model prior2091 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t0 (by exact fun _ h => h))
def prior2092 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨246666,1,223503⟩]
private def next2092 : List Block := [⟨5152,1,3888⟩]
theorem p2092 : CoverBook.AtBlocks record.model prior2092 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2092) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5152,1,3888⟩::prior2092) (dest:=prior1337) (by decide +kernel) p1337),(by simp)⟩)
def prior2093 : List Block := [⟨2069,1,1599⟩,⟨8458,2,196815⟩,⟨17056,1,14832⟩]
theorem p2093 : CoverBook.AtBlocks record.model prior2093 :=
  FamilyAction.fromSubset GBAction8.act (dest:=HeavyB.Cut1.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t2 (by exact fun _ h => h))
def prior2094 : List Block := [⟨2069,1,1599⟩,⟨8458,2,196815⟩,⟨21536,1,16176⟩]
private def next2094 : List Block := [⟨230080,1,211392⟩]
theorem p2094 : CoverBook.AtBlocks record.model prior2094 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2094) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨230080,1,211392⟩::prior2094) (dest:=prior1466) (by decide +kernel) p1466),(by simp)⟩)
def prior2095 : List Block := [⟨2069,1,1599⟩,⟨8458,2,196815⟩,⟨246432,1,223728⟩]
theorem p2095 : CoverBook.AtBlocks record.model prior2095 :=
  FamilyAction.fromSubset GBAction8.act (dest:=HeavyB.Cut3.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t0 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2095
