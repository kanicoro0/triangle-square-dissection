import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.BPivotN1097Gd55ede9753e2Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1230G300575cc1db5
import PolygonDissection.ExteriorHeavyParts.BPivotN1315Gb20170071d68Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN1526Ge3d4957b602dCut
import PolygonDissection.ExteriorHeavyParts.BPivotN1560G3177caeef6c2Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN649Gb9a653d04a8bCut
import PolygonDissection.ExteriorHeavyParts.BPivotN865G81e83b40c4e6Cut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior2192 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨24608,2,208944⟩]
theorem p2192 : CoverBook.AtBlocks record.model prior2192 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior2193 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨90176,2,184320⟩]
theorem p2193 : CoverBook.AtBlocks record.model prior2193 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior2194 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨122912,2,188464⟩]
theorem p2194 : CoverBook.AtBlocks record.model prior2194 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior2195 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨122944,2,163840⟩]
theorem p2195 : CoverBook.AtBlocks record.model prior2195 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior2196 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨221248,2,20480⟩]
theorem p2196 : CoverBook.AtBlocks record.model prior2196 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior2197 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨253984,2,24624⟩]
theorem p2197 : CoverBook.AtBlocks record.model prior2197 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior2198 : List Block := [⟨2327,1,1788⟩,⟨5128,1,3852⟩,⟨254016,2,0⟩]
theorem p2198 : CoverBook.AtBlocks record.model prior2198 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut3.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t2 (by exact fun _ h => h))
def prior2199 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨17056,1,14832⟩]
private def next2199 : List Block := [⟨234560,1,212736⟩]
theorem p2199 : CoverBook.AtBlocks record.model prior2199 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2199) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234560,1,212736⟩::prior2199) (dest:=prior1570) (by decide +kernel) p1570),(by simp)⟩)
def prior2200 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨17568,1,15216⟩]
private def next2200 : List Block := [⟨234048,1,212352⟩]
theorem p2200 : CoverBook.AtBlocks record.model prior2200 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2200) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234048,1,212352⟩::prior2200) (dest:=prior1571) (by decide +kernel) p1571),(by simp)⟩)
def prior2201 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨21536,1,16176⟩]
private def next2201 : List Block := [⟨230080,1,211392⟩]
theorem p2201 : CoverBook.AtBlocks record.model prior2201 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2201) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨230080,1,211392⟩::prior2201) (dest:=prior1574) (by decide +kernel) p1574),(by simp)⟩)
def prior2202 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨50720,1,25264⟩]
private def next2202 : List Block := [⟨200896,1,222272⟩]
theorem p2202 : CoverBook.AtBlocks record.model prior2202 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2202) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨200896,1,222272⟩::prior2202) (dest:=prior1575) (by decide +kernel) p1575),(by simp)⟩)
def prior2203 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨198176,1,197296⟩]
private def next2203 : List Block := [⟨20672,1,21568⟩,⟨37056,1,13376⟩,⟨53440,1,1088⟩]
theorem p2203 : CoverBook.AtBlocks record.model prior2203 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2203) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨20672,1,21568⟩::prior2203) (dest:=prior1572) (by decide +kernel) p1572),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction4.act) (prior:=⟨37056,1,13376⟩::prior2203) (dest:=prior1572) (by decide +kernel) p1572),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨53440,1,1088⟩::prior2203) (dest:=prior1576) (by decide +kernel) p1576),(by simp)⟩)⟩)⟩)
def prior2204 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨214560,1,209584⟩]
private def next2204 : List Block := [⟨37056,1,13376⟩]
theorem p2204 : CoverBook.AtBlocks record.model prior2204 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2204) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction2.act GBAction4.act) (prior:=⟨37056,1,13376⟩::prior2204) (dest:=prior1573) (by decide +kernel) p1573),(by simp)⟩)
def prior2205 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨246432,1,223728⟩]
private def next2205 : List Block := [⟨5184,1,28416⟩]
theorem p2205 : CoverBook.AtBlocks record.model prior2205 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2205) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior2205) (dest:=prior1562) (by decide +kernel) p1562),(by simp)⟩)
def prior2206 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨246944,1,224112⟩]
private def next2206 : List Block := [⟨4672,1,28032⟩]
theorem p2206 : CoverBook.AtBlocks record.model prior2206 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2206) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction4.act (prior:=⟨4672,1,28032⟩::prior2206) (dest:=prior1316) (by decide +kernel) p1316),(by simp)⟩)
def prior2207 : List Block := [⟨2327,1,1788⟩,⟨8200,2,196620⟩,⟨250912,1,225072⟩]
private def next2207 : List Block := [⟨704,1,27072⟩]
theorem p2207 : CoverBook.AtBlocks record.model prior2207 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next2207) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior2207) (dest:=prior1107) (by decide +kernel) p1107),(by simp)⟩)
def prior2208 : List Block := [⟨2327,1,1788⟩,⟨8256,2,221184⟩,⟨50696,1,25228⟩]
private def next2208 : List Block := [⟨200864,1,197744⟩]
theorem p2208 : CoverBook.AtBlocks record.model prior2208 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2208) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨200864,1,197744⟩::prior2208) (dest:=prior1577) (by decide +kernel) p1577),(by simp)⟩)
def prior2209 : List Block := [⟨2327,1,1788⟩,⟨8256,2,221184⟩,⟨82568,1,113100⟩]
private def next2209 : List Block := [⟨5152,1,3888⟩,⟨168992,1,188208⟩]
theorem p2209 : CoverBook.AtBlocks record.model prior2209 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2209) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2209) (dest:=prior1540) (by decide +kernel) p1540),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168992,1,188208⟩::prior2209) (dest:=prior1578) (by decide +kernel) p1578),(by simp)⟩)⟩)
def prior2210 : List Block := [⟨2327,1,1788⟩,⟨8256,2,221184⟩,⟨83080,1,113484⟩]
private def next2210 : List Block := [⟨4640,1,3504⟩,⟨168480,1,187824⟩]
theorem p2210 : CoverBook.AtBlocks record.model prior2210 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2210) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2210) (dest:=prior1233) (by decide +kernel) p1233),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168480,1,187824⟩::prior2210) (dest:=prior1579) (by decide +kernel) p1579),(by simp)⟩)⟩)
def prior2211 : List Block := [⟨2327,1,1788⟩,⟨8256,2,221184⟩,⟨87048,1,114444⟩]
private def next2211 : List Block := [⟨672,1,2544⟩,⟨164512,1,186864⟩]
theorem p2211 : CoverBook.AtBlocks record.model prior2211 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2211) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2211) (dest:=prior864) (by decide +kernel) p864),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction8.act) GBAction16.act) (prior:=⟨164512,1,186864⟩::prior2211) (dest:=prior1578) (by decide +kernel) p1578),(by simp)⟩)⟩)
def prior2212 : List Block := [⟨2327,1,1788⟩,⟨8256,2,221184⟩,⟨198152,1,197260⟩]
private def next2212 : List Block := [⟨53408,1,25712⟩]
theorem p2212 : CoverBook.AtBlocks record.model prior2212 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2212) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction4.act GBAction8.act) GBAction16.act) (prior:=⟨53408,1,25712⟩::prior2212) (dest:=prior1577) (by decide +kernel) p1577),(by simp)⟩)
def prior2213 : List Block := [⟨2327,1,1788⟩,⟨8256,2,221184⟩,⟨246408,1,223692⟩]
private def next2213 : List Block := [⟨5152,1,3888⟩]
theorem p2213 : CoverBook.AtBlocks record.model prior2213 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2213) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior2213) (dest:=prior1541) (by decide +kernel) p1541),(by simp)⟩)
def prior2214 : List Block := [⟨2327,1,1788⟩,⟨8256,2,221184⟩,⟨246920,1,224076⟩]
private def next2214 : List Block := [⟨4640,1,3504⟩]
theorem p2214 : CoverBook.AtBlocks record.model prior2214 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2214) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction4.act GBAction16.act) (prior:=⟨4640,1,3504⟩::prior2214) (dest:=prior1234) (by decide +kernel) p1234),(by simp)⟩)
def prior2215 : List Block := [⟨2327,1,1788⟩,⟨8256,2,221184⟩,⟨250888,1,225036⟩]
private def next2215 : List Block := [⟨672,1,2544⟩]
theorem p2215 : CoverBook.AtBlocks record.model prior2215 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next2215) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction16.act (prior:=⟨672,1,2544⟩::prior2215) (dest:=prior865) (by decide +kernel) p865),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p2215
