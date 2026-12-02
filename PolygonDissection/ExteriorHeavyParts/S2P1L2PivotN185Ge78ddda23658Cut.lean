import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.GS2P1L2Action1
import PolygonDissection.ExteriorHeavyParts.GS2P1L2Action2
import PolygonDissection.ExteriorHeavyParts.S2P1L2Data
import PolygonDissection.ExteriorHeavyParts.S2P1L2PivotN15Gfe4eec3f0660
import PolygonDissection.ExteriorHeavyParts.S2P1L2PivotN99G7e9177972888Cut
import PolygonDissection.ExteriorHeavyParts.S2P1L2T186To231
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior185 : List Block := [⟨930,1,112947⟩,⟨8256,2,221184⟩,⟨18453,1,1599⟩]
private def next185 : List Block := [⟨37896,1,188172⟩]
theorem p185 : CoverBook.AtBlocks record.model prior185 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next185) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37896,1,188172⟩::prior185) (dest:=prior96) (by decide +kernel) p96),(by simp)⟩)
def prior186 : List Block := [⟨992,1,125232⟩,⟨8194,2,208899⟩,⟨18453,1,1599⟩]
theorem p186 : CoverBook.AtBlocks record.model prior186 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t186.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t186 (by exact fun _ h => h))
def prior187 : List Block := [⟨1154,1,15171⟩,⟨2056,2,22028⟩,⟨24597,1,196671⟩]
theorem p187 : CoverBook.AtBlocks record.model prior187 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t187.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t187 (by exact fun _ h => h))
def prior188 : List Block := [⟨1154,1,15171⟩,⟨2112,2,26112⟩,⟨24597,1,196671⟩]
theorem p188 : CoverBook.AtBlocks record.model prior188 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t188.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t188 (by exact fun _ h => h))
def prior189 : List Block := [⟨1154,1,15171⟩,⟨24597,1,196671⟩,⟨35144,2,210636⟩]
theorem p189 : CoverBook.AtBlocks record.model prior189 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t189.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t189 (by exact fun _ h => h))
def prior192 : List Block := [⟨1184,1,2928⟩,⟨24597,1,196671⟩,⟨35082,2,222927⟩]
theorem p192 : CoverBook.AtBlocks record.model prior192 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t192.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t192 (by exact fun _ h => h))
def prior198 : List Block := [⟨2050,2,13827⟩,⟨24597,1,196671⟩,⟨33736,1,211212⟩]
private def next198 : List Block := [⟨5152,1,3888⟩]
theorem p198 : CoverBook.AtBlocks record.model prior198 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next198) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior198) (dest:=prior109) (by decide +kernel) p109),(by simp)⟩)
def prior199 : List Block := [⟨2050,2,13827⟩,⟨24597,1,196671⟩,⟨34216,1,220092⟩]
theorem p199 : CoverBook.AtBlocks record.model prior199 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t199 (by exact fun _ h => h))
def prior200 : List Block := [⟨2050,2,13827⟩,⟨24597,1,196671⟩,⟨38216,1,212940⟩]
private def next200 : List Block := [⟨672,1,2544⟩]
theorem p200 : CoverBook.AtBlocks record.model prior200 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next200) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior200) (dest:=prior56) (by decide +kernel) p56),(by simp)⟩)
def prior202 : List Block := [⟨2080,2,1584⟩,⟨5122,1,16131⟩,⟨24597,1,196671⟩]
theorem p202 : CoverBook.AtBlocks record.model prior202 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L2.T186To231.t202.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L2.T186To231.t202 (by exact fun _ h => h))
def prior207 : List Block := [⟨2080,2,1584⟩,⟨24597,1,196671⟩,⟨33674,1,223503⟩]
private def next207 : List Block := [⟨5184,1,28416⟩]
theorem p207 : CoverBook.AtBlocks record.model prior207 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next207) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior207) (dest:=prior115) (by decide +kernel) p115),(by simp)⟩)
def prior208 : List Block := [⟨2080,2,1584⟩,⟨24597,1,196671⟩,⟨33730,1,219395⟩]
private def next208 : List Block := [⟨5128,1,24332⟩]
theorem p208 : CoverBook.AtBlocks record.model prior208 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next208) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨5128,1,24332⟩::prior208) (dest:=prior113) (by decide +kernel) p113),(by simp)⟩)
def prior209 : List Block := [⟨2080,2,1584⟩,⟨24597,1,196671⟩,⟨38154,1,225231⟩]
private def next209 : List Block := [⟨704,1,27072⟩]
theorem p209 : CoverBook.AtBlocks record.model prior209 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next209) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior209) (dest:=prior85) (by decide +kernel) p85),(by simp)⟩)
def prior210 : List Block := [⟨2080,2,1584⟩,⟨24597,1,196671⟩,⟨38210,1,221123⟩]
private def next210 : List Block := [⟨648,1,22988⟩]
theorem p210 : CoverBook.AtBlocks record.model prior210 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next210) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P1L2Action2.act (prior:=⟨648,1,22988⟩::prior210) (dest:=prior44) (by decide +kernel) p44),(by simp)⟩)
def prior215 : List Block := [⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨33674,1,223503⟩]
private def next215 : List Block := [⟨5152,1,3888⟩]
theorem p215 : CoverBook.AtBlocks record.model prior215 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next215) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior215) (dest:=prior117) (by decide +kernel) p117),(by simp)⟩)
def prior216 : List Block := [⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨34210,1,211891⟩]
private def next216 : List Block := [⟨4616,1,23948⟩]
theorem p216 : CoverBook.AtBlocks record.model prior216 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next216) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P1L2Action1.act GS2P1L2Action2.act) (prior:=⟨4616,1,23948⟩::prior216) (dest:=prior99) (by decide +kernel) p99),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L2.Pivots.p216
