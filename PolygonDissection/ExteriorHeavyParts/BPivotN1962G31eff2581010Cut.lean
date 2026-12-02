import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotN1071Gc456a6f80f3eCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1097Gd55ede9753e2Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1168Gd75d1a1b2bf9Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN414G7897c8f296bbCut
import PolygonDissection.ExteriorHeavyParts.BPivotN511G34d16ecf6239Cut
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1962 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨253954,2,24579⟩]
private def next1962 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p1962 : CoverBook.AtBlocks record.model prior1962 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1962) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior1962) (dest:=prior508) (by decide +kernel) p508),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior1962) (dest:=prior1076) (by decide +kernel) p1076),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior1962) (dest:=prior1082) (by decide +kernel) p1082),(by simp)⟩)⟩)⟩)
def prior1963 : List Block := [⟨704,1,27072⟩,⟨2327,1,1788⟩,⟨65536,2,98304⟩]
private def next1963 : List Block := [⟨5128,1,3852⟩,⟨188424,2,122892⟩,⟨193576,1,126780⟩]
theorem p1963 : CoverBook.AtBlocks record.model prior1963 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1963) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior1963) (dest:=prior1102) (by decide +kernel) p1102),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188424,2,122892⟩::prior1963) (dest:=prior1109) (by decide +kernel) p1109),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨193576,1,126780⟩::prior1963) (dest:=prior1110) (by decide +kernel) p1110),(by simp)⟩)⟩)⟩)
def prior1964 : List Block := [⟨704,1,27072⟩,⟨2327,1,1788⟩,⟨245760,2,221184⟩]
private def next1964 : List Block := [⟨5128,1,3852⟩,⟨8200,2,196620⟩,⟨13352,1,200508⟩]
theorem p1964 : CoverBook.AtBlocks record.model prior1964 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1964) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior1964) (dest:=prior1104) (by decide +kernel) p1104),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior1964) (dest:=prior1106) (by decide +kernel) p1106),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13352,1,200508⟩::prior1964) (dest:=prior1108) (by decide +kernel) p1108),(by simp)⟩)⟩)⟩)
def prior1966 : List Block := [⟨704,1,27072⟩,⟨10263,1,198204⟩,⟨245760,2,221184⟩]
private def next1966 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p1966 : CoverBook.AtBlocks record.model prior1966 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1966) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior1966) (dest:=prior516) (by decide +kernel) p516),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior1966) (dest:=prior1115) (by decide +kernel) p1115),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior1966) (dest:=prior1125) (by decide +kernel) p1125),(by simp)⟩)⟩)⟩)
def prior1967 : List Block := [⟨704,1,27072⟩,⟨65536,2,98304⟩,⟨190487,1,124476⟩]
private def next1967 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p1967 : CoverBook.AtBlocks record.model prior1967 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1967) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior1967) (dest:=prior519) (by decide +kernel) p519),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior1967) (dest:=prior1118) (by decide +kernel) p1118),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior1967) (dest:=prior1126) (by decide +kernel) p1126),(by simp)⟩)⟩)⟩)
def prior1968 : List Block := [⟨704,1,27072⟩,⟨67605,1,99903⟩,⟨188418,2,122883⟩]
private def next1968 : List Block := [⟨264,2,204⟩,⟨5128,1,3852⟩,⟨5416,1,4092⟩]
theorem p1968 : CoverBook.AtBlocks record.model prior1968 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1968) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨264,2,204⟩::prior1968) (dest:=prior520) (by decide +kernel) p520),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (prior:=⟨5128,1,3852⟩::prior1968) (dest:=prior1121) (by decide +kernel) p1121),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction8.act (prior:=⟨5416,1,4092⟩::prior1968) (dest:=prior1127) (by decide +kernel) p1127),(by simp)⟩)⟩)⟩)
def prior1969 : List Block := [⟨906,1,2319⟩,⟨2069,1,1599⟩,⟨8224,2,196656⟩]
theorem p1969 : CoverBook.AtBlocks record.model prior1969 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t1 (by exact fun _ h => h))
def prior1970 : List Block := [⟨906,1,2319⟩,⟨2069,1,1599⟩,⟨8256,2,221184⟩]
theorem p1970 : CoverBook.AtBlocks record.model prior1970 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t1 (by exact fun _ h => h))
def prior1971 : List Block := [⟨906,1,2319⟩,⟨2069,1,1599⟩,⟨16384,2,12288⟩]
theorem p1971 : CoverBook.AtBlocks record.model prior1971 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t1 (by exact fun _ h => h))
def prior1972 : List Block := [⟨906,1,2319⟩,⟨2069,1,1599⟩,⟨24608,2,208944⟩]
theorem p1972 : CoverBook.AtBlocks record.model prior1972 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t1 (by exact fun _ h => h))
def prior1973 : List Block := [⟨906,1,2319⟩,⟨2069,1,1599⟩,⟨65536,2,98304⟩]
theorem p1973 : CoverBook.AtBlocks record.model prior1973 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t1 (by exact fun _ h => h))
def prior1974 : List Block := [⟨906,1,2319⟩,⟨2069,1,1599⟩,⟨81920,2,110592⟩]
theorem p1974 : CoverBook.AtBlocks record.model prior1974 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t1 (by exact fun _ h => h))
def prior1975 : List Block := [⟨906,1,2319⟩,⟨2069,1,1599⟩,⟨90176,2,184320⟩]
theorem p1975 : CoverBook.AtBlocks record.model prior1975 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t1 (by exact fun _ h => h))
def prior1976 : List Block := [⟨906,1,2319⟩,⟨2069,1,1599⟩,⟨122912,2,188464⟩]
theorem p1976 : CoverBook.AtBlocks record.model prior1976 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t1 (by exact fun _ h => h))
def prior1977 : List Block := [⟨906,1,2319⟩,⟨2069,1,1599⟩,⟨122944,2,163840⟩]
theorem p1977 : CoverBook.AtBlocks record.model prior1977 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t1 (by exact fun _ h => h))
def prior1978 : List Block := [⟨906,1,2319⟩,⟨2069,1,1599⟩,⟨221248,2,20480⟩]
theorem p1978 : CoverBook.AtBlocks record.model prior1978 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t1 (by exact fun _ h => h))
def prior1979 : List Block := [⟨906,1,2319⟩,⟨2069,1,1599⟩,⟨245760,2,221184⟩]
theorem p1979 : CoverBook.AtBlocks record.model prior1979 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t1 (by exact fun _ h => h))
def prior1980 : List Block := [⟨906,1,2319⟩,⟨2069,1,1599⟩,⟨253984,2,24624⟩]
theorem p1980 : CoverBook.AtBlocks record.model prior1980 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t1 (by exact fun _ h => h))
def prior1981 : List Block := [⟨906,1,2319⟩,⟨2069,1,1599⟩,⟨254016,2,0⟩]
theorem p1981 : CoverBook.AtBlocks record.model prior1981 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t1 (by exact fun _ h => h))
def prior1982 : List Block := [⟨906,1,2319⟩,⟨8224,2,196656⟩,⟨18453,1,13887⟩]
private def next1982 : List Block := [⟨234560,1,212736⟩]
theorem p1982 : CoverBook.AtBlocks record.model prior1982 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1982) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234560,1,212736⟩::prior1982) (dest:=prior1187) (by decide +kernel) p1187),(by simp)⟩)
def prior1984 : List Block := [⟨906,1,2319⟩,⟨8256,2,221184⟩,⟨83989,1,112191⟩]
private def next1984 : List Block := [⟨5152,1,3888⟩,⟨168992,1,188208⟩]
theorem p1984 : CoverBook.AtBlocks record.model prior1984 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1984) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior1984) (dest:=prior1166) (by decide +kernel) p1166),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168992,1,188208⟩::prior1984) (dest:=prior1188) (by decide +kernel) p1188),(by simp)⟩)⟩)
def prior1986 : List Block := [⟨906,1,2319⟩,⟨10293,1,198159⟩,⟨16384,2,12288⟩]
private def next1986 : List Block := [⟨234560,1,212736⟩]
theorem p1986 : CoverBook.AtBlocks record.model prior1986 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1986) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234560,1,212736⟩::prior1986) (dest:=prior1189) (by decide +kernel) p1189),(by simp)⟩)
def prior1987 : List Block := [⟨906,1,2319⟩,⟨10293,1,198159⟩,⟨245760,2,221184⟩]
private def next1987 : List Block := [⟨5184,1,28416⟩]
theorem p1987 : CoverBook.AtBlocks record.model prior1987 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1987) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior1987) (dest:=prior1184) (by decide +kernel) p1184),(by simp)⟩)
def prior1988 : List Block := [⟨906,1,2319⟩,⟨10325,1,222783⟩,⟨81920,2,110592⟩]
private def next1988 : List Block := [⟨5152,1,3888⟩,⟨168992,1,188208⟩]
theorem p1988 : CoverBook.AtBlocks record.model prior1988 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1988) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior1988) (dest:=prior1168) (by decide +kernel) p1168),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168992,1,188208⟩::prior1988) (dest:=prior1190) (by decide +kernel) p1190),(by simp)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1988
