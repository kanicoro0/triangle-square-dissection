import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN1023Ga3a9d83e74baCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1071Gc456a6f80f3eCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1097Gd55ede9753e2Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN414G7897c8f296bbCut
import PolygonDissection.ExteriorHeavyParts.BPivotN941G40f7fa927845Cut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1938 : List Block := [⟨642,1,2499⟩,⟨67605,1,99903⟩,⟨188424,2,122892⟩]
theorem p1938 : CoverBook.AtBlocks record.model prior1938 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t0 (by exact fun _ h => h))
def prior1939 : List Block := [⟨642,1,2499⟩,⟨67605,1,99903⟩,⟨188480,2,98304⟩]
theorem p1939 : CoverBook.AtBlocks record.model prior1939 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t0 (by exact fun _ h => h))
def prior1940 : List Block := [⟨642,1,2499⟩,⟨67605,1,99903⟩,⟨188712,2,123132⟩]
theorem p1940 : CoverBook.AtBlocks record.model prior1940 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t0 (by exact fun _ h => h))
def prior1941 : List Block := [⟨642,1,2499⟩,⟨67605,1,99903⟩,⟨188744,2,98508⟩]
theorem p1941 : CoverBook.AtBlocks record.model prior1941 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t0 (by exact fun _ h => h))
def prior1942 : List Block := [⟨642,1,2499⟩,⟨67869,1,100083⟩,⟨155712,2,118784⟩]
private def next1942 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p1942 : CoverBook.AtBlocks record.model prior1942 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1942) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1942) (dest:=prior957) (by decide +kernel) p957),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction8.act) GBAction16.act) (prior:=⟨37920,1,24368⟩::prior1942) (dest:=prior1053) (by decide +kernel) p1053),(by simp)⟩)⟩)
def prior1943 : List Block := [⟨642,1,2499⟩,⟨67869,1,100083⟩,⟨188448,2,122928⟩]
private def next1943 : List Block := [⟨5184,1,28416⟩]
theorem p1943 : CoverBook.AtBlocks record.model prior1943 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1943) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior1943) (dest:=prior977) (by decide +kernel) p977),(by simp)⟩)
def prior1944 : List Block := [⟨642,1,2499⟩,⟨67869,1,100083⟩,⟨188480,2,98304⟩]
private def next1944 : List Block := [⟨5152,1,3888⟩]
theorem p1944 : CoverBook.AtBlocks record.model prior1944 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1944) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1944) (dest:=prior958) (by decide +kernel) p958),(by simp)⟩)
def prior1945 : List Block := [⟨642,1,2499⟩,⟨67925,1,124671⟩,⟨147456,2,176128⟩]
private def next1945 : List Block := [⟨5128,1,3852⟩,⟨40968,2,217100⟩,⟨46120,1,220988⟩]
theorem p1945 : CoverBook.AtBlocks record.model prior1945 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1945) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior1945) (dest:=prior959) (by decide +kernel) p959),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨40968,2,217100⟩::prior1945) (dest:=prior1057) (by decide +kernel) p1057),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨46120,1,220988⟩::prior1945) (dest:=prior1067) (by decide +kernel) p1067),(by simp)⟩)⟩)⟩)
def prior1946 : List Block := [⟨642,1,2499⟩,⟨67925,1,124671⟩,⟨188424,2,122892⟩]
private def next1946 : List Block := [⟨5152,1,3888⟩]
theorem p1946 : CoverBook.AtBlocks record.model prior1946 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1946) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1946) (dest:=prior960) (by decide +kernel) p960),(by simp)⟩)
def prior1947 : List Block := [⟨642,1,2499⟩,⟨81920,2,110592⟩,⟨165909,1,185919⟩]
theorem p1947 : CoverBook.AtBlocks record.model prior1947 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut6.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t2 (by exact fun _ h => h))
def prior1948 : List Block := [⟨642,1,2499⟩,⟨81920,2,110592⟩,⟨166173,1,186099⟩]
private def next1948 : List Block := [⟨5152,1,3888⟩,⟨13408,1,225072⟩]
theorem p1948 : CoverBook.AtBlocks record.model prior1948 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1948) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1948) (dest:=prior962) (by decide +kernel) p962),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨13408,1,225072⟩::prior1948) (dest:=prior1023) (by decide +kernel) p1023),(by simp)⟩)⟩)
def prior1949 : List Block := [⟨642,1,2499⟩,⟨81920,2,110592⟩,⟨174165,1,112191⟩]
theorem p1949 : CoverBook.AtBlocks record.model prior1949 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut7.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t0 (by exact fun _ h => h))
def prior1950 : List Block := [⟨642,1,2499⟩,⟨81920,2,110592⟩,⟨174429,1,112371⟩]
private def next1950 : List Block := [⟨5152,1,3888⟩]
theorem p1950 : CoverBook.AtBlocks record.model prior1950 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1950) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1950) (dest:=prior964) (by decide +kernel) p964),(by simp)⟩)
def prior1951 : List Block := [⟨642,1,2499⟩,⟨82184,2,110796⟩,⟨165909,1,185919⟩]
theorem p1951 : CoverBook.AtBlocks record.model prior1951 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut6.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t2 (by exact fun _ h => h))
def prior1952 : List Block := [⟨642,1,2499⟩,⟨82184,2,110796⟩,⟨174165,1,112191⟩]
theorem p1952 : CoverBook.AtBlocks record.model prior1952 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=HeavyB.Cut7.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t0 (by exact fun _ h => h))
def prior1953 : List Block := [⟨642,1,2499⟩,⟨83989,1,112191⟩,⟨172096,2,110592⟩]
theorem p1953 : CoverBook.AtBlocks record.model prior1953 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t2 (by exact fun _ h => h))
def prior1954 : List Block := [⟨642,1,2499⟩,⟨83989,1,112191⟩,⟨172360,2,110796⟩]
theorem p1954 : CoverBook.AtBlocks record.model prior1954 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t2 (by exact fun _ h => h))
def prior1955 : List Block := [⟨642,1,2499⟩,⟨84253,1,112371⟩,⟨172096,2,110592⟩]
private def next1955 : List Block := [⟨5152,1,3888⟩]
theorem p1955 : CoverBook.AtBlocks record.model prior1955 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1955) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1955) (dest:=prior969) (by decide +kernel) p969),(by simp)⟩)
def prior1956 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8194,2,196611⟩]
private def next1956 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩,⟨246024,2,221388⟩,⟨250888,1,225036⟩,⟨251176,1,225276⟩]
theorem p1956 : CoverBook.AtBlocks record.model prior1956 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1956) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior1956) (dest:=prior500) (by decide +kernel) p500),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior1956) (dest:=prior1068) (by decide +kernel) p1068),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior1956) (dest:=prior1078) (by decide +kernel) p1078),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨246024,2,221388⟩::prior1956) (dest:=prior1084) (by decide +kernel) p1084),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨250888,1,225036⟩::prior1956) (dest:=prior1085) (by decide +kernel) p1085),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨251176,1,225276⟩::prior1956) (dest:=prior1086) (by decide +kernel) p1086),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior1957 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨65536,2,98304⟩]
private def next1957 : List Block := [⟨258,2,195⟩,⟨5122,1,3843⟩,⟨5386,1,4047⟩,⟨5410,1,4083⟩,⟨188418,2,122883⟩,⟨188682,2,123087⟩,⟨188706,2,123123⟩,⟨193546,1,126735⟩,⟨193570,1,126771⟩,⟨193834,1,126975⟩]
theorem p1957 : CoverBook.AtBlocks record.model prior1957 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next1957) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,195⟩::prior1957) (dest:=prior502) (by decide +kernel) p502),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,3843⟩::prior1957) (dest:=prior1070) (by decide +kernel) p1070),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5386,1,4047⟩::prior1957) (dest:=prior1079) (by decide +kernel) p1079),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5410,1,4083⟩::prior1957) (dest:=prior1079) (by decide +kernel) p1079),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188418,2,122883⟩::prior1957) (dest:=prior1092) (by decide +kernel) p1092),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188682,2,123087⟩::prior1957) (dest:=prior1093) (by decide +kernel) p1093),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨188706,2,123123⟩::prior1957) (dest:=prior1093) (by decide +kernel) p1093),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨193546,1,126735⟩::prior1957) (dest:=prior1094) (by decide +kernel) p1094),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨193570,1,126771⟩::prior1957) (dest:=prior1094) (by decide +kernel) p1094),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨193834,1,126975⟩::prior1957) (dest:=prior1095) (by decide +kernel) p1095),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior1958 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨65794,2,98499⟩]
private def next1958 : List Block := [⟨5128,1,3852⟩,⟨188424,2,122892⟩,⟨193576,1,126780⟩]
theorem p1958 : CoverBook.AtBlocks record.model prior1958 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1958) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior1958) (dest:=prior1071) (by decide +kernel) p1071),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188424,2,122892⟩::prior1958) (dest:=prior1096) (by decide +kernel) p1096),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨193576,1,126780⟩::prior1958) (dest:=prior1097) (by decide +kernel) p1097),(by simp)⟩)⟩)⟩)
def prior1959 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨122882,2,188419⟩]
private def next1959 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩,⟨131336,2,164044⟩,⟨136200,1,167692⟩,⟨136488,1,167932⟩]
theorem p1959 : CoverBook.AtBlocks record.model prior1959 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1959) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior1959) (dest:=prior504) (by decide +kernel) p504),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior1959) (dest:=prior1072) (by decide +kernel) p1072),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior1959) (dest:=prior1080) (by decide +kernel) p1080),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction8.act) (prior:=⟨131336,2,164044⟩::prior1959) (dest:=prior1096) (by decide +kernel) p1096),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction16.act) GBAction8.act) (prior:=⟨136200,1,167692⟩::prior1959) (dest:=prior1098) (by decide +kernel) p1098),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction8.act) (prior:=⟨136488,1,167932⟩::prior1959) (dest:=prior1100) (by decide +kernel) p1100),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior1960 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨245760,2,221184⟩]
private def next1960 : List Block := [⟨258,2,195⟩,⟨5122,1,3843⟩,⟨5386,1,4047⟩,⟨5410,1,4083⟩,⟨8194,2,196611⟩,⟨8458,2,196815⟩,⟨8482,2,196851⟩,⟨13322,1,200463⟩,⟨13346,1,200499⟩,⟨13610,1,200703⟩]
theorem p1960 : CoverBook.AtBlocks record.model prior1960 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next1960) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,195⟩::prior1960) (dest:=prior506) (by decide +kernel) p506),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,3843⟩::prior1960) (dest:=prior1074) (by decide +kernel) p1074),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5386,1,4047⟩::prior1960) (dest:=prior1081) (by decide +kernel) p1081),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨5410,1,4083⟩::prior1960) (dest:=prior1081) (by decide +kernel) p1081),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,196611⟩::prior1960) (dest:=prior1083) (by decide +kernel) p1083),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8458,2,196815⟩::prior1960) (dest:=prior1087) (by decide +kernel) p1087),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨8482,2,196851⟩::prior1960) (dest:=prior1087) (by decide +kernel) p1087),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13322,1,200463⟩::prior1960) (dest:=prior1089) (by decide +kernel) p1089),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨13346,1,200499⟩::prior1960) (dest:=prior1089) (by decide +kernel) p1089),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13610,1,200703⟩::prior1960) (dest:=prior1091) (by decide +kernel) p1091),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior1961 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨246018,2,221379⟩]
private def next1961 : List Block := [⟨5128,1,3852⟩,⟨8200,2,196620⟩,⟨13352,1,200508⟩]
theorem p1961 : CoverBook.AtBlocks record.model prior1961 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1961) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior1961) (dest:=prior1075) (by decide +kernel) p1075),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨8200,2,196620⟩::prior1961) (dest:=prior1084) (by decide +kernel) p1084),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨13352,1,200508⟩::prior1961) (dest:=prior1090) (by decide +kernel) p1090),(by simp)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1961
