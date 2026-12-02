import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P24L3Data
import PolygonDissection.ExteriorHeavyParts.S1P24L3PivotN19G60a0d2080e15Cut
import PolygonDissection.ExteriorHeavyParts.S1P24L3PivotN71Ge53a18dec970Cut
import PolygonDissection.ExteriorHeavyParts.S1P24L3T155To177
import PolygonDissection.ExteriorHeavyParts.S1P24L3T178To214
import PolygonDissection.ExteriorHeavyParts.SelfS1P24L3G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior174 : List Block := [⟨2089,1,27773⟩,⟨9424,1,55032⟩,⟨16642,2,41347⟩]
theorem p174 : CoverBook.AtBlocks record.model prior174 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T155To177.t174.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T155To177.t174 (by exact fun _ h => h))
def prior175 : List Block := [⟨2089,1,27773⟩,⟨13332,1,56862⟩,⟨16642,2,41347⟩]
private def next175 : List Block := [⟨704,1,5088⟩]
theorem p175 : CoverBook.AtBlocks record.model prior175 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next175) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨704,1,5088⟩::prior175) (dest:=prior67) (by decide +kernel) p67),(by simp)⟩)
def prior176 : List Block := [⟨2361,1,28133⟩,⟨8194,2,49155⟩,⟨17028,1,45958⟩]
theorem p176 : CoverBook.AtBlocks record.model prior176 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T155To177.t176.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T155To177.t176 (by exact fun _ h => h))
def prior177 : List Block := [⟨2361,1,28133⟩,⟨8194,2,49155⟩,⟨17540,1,46726⟩]
theorem p177 : CoverBook.AtBlocks record.model prior177 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T155To177.t177.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T155To177.t177 (by exact fun _ h => h))
def prior178 : List Block := [⟨2361,1,28133⟩,⟨8194,2,49155⟩,⟨21508,1,48646⟩]
theorem p178 : CoverBook.AtBlocks record.model prior178 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T178To214.t178.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T178To214.t178 (by exact fun _ h => h))
def prior179 : List Block := [⟨2361,1,28133⟩,⟨8196,2,49158⟩,⟨17026,1,45955⟩]
theorem p179 : CoverBook.AtBlocks record.model prior179 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T178To214.t179.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T178To214.t179 (by exact fun _ h => h))
def prior180 : List Block := [⟨2361,1,28133⟩,⟨8196,2,49158⟩,⟨17538,1,46723⟩]
theorem p180 : CoverBook.AtBlocks record.model prior180 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T178To214.t180.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T178To214.t180 (by exact fun _ h => h))
def prior181 : List Block := [⟨2361,1,28133⟩,⟨8196,2,49158⟩,⟨21506,1,48643⟩]
theorem p181 : CoverBook.AtBlocks record.model prior181 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T178To214.t181.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T178To214.t181 (by exact fun _ h => h))
def prior182 : List Block := [⟨5122,1,7683⟩,⟨8208,2,49176⟩,⟨18733,1,52731⟩]
private def next182 : List Block := [⟨704,1,5088⟩]
theorem p182 : CoverBook.AtBlocks record.model prior182 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next182) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨704,1,5088⟩::prior182) (dest:=prior75) (by decide +kernel) p75),(by simp)⟩)
def prior183 : List Block := [⟨5122,1,7683⟩,⟨8256,2,49248⟩,⟨18733,1,52731⟩]
private def next183 : List Block := [⟨656,1,5016⟩]
theorem p183 : CoverBook.AtBlocks record.model prior183 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next183) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior183) (dest:=prior71) (by decide +kernel) p71),(by simp)⟩)
def prior184 : List Block := [⟨5122,1,7683⟩,⟨10285,1,44155⟩,⟨16656,2,41368⟩]
private def next184 : List Block := [⟨704,1,5088⟩]
theorem p184 : CoverBook.AtBlocks record.model prior184 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next184) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L3G1x2.act2 (prior:=⟨704,1,5088⟩::prior184) (dest:=prior77) (by decide +kernel) p77),(by simp)⟩)
def prior185 : List Block := [⟨5122,1,7683⟩,⟨10285,1,44155⟩,⟨16704,2,41440⟩]
private def next185 : List Block := [⟨656,1,5016⟩]
theorem p185 : CoverBook.AtBlocks record.model prior185 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next185) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior185) (dest:=prior73) (by decide +kernel) p73),(by simp)⟩)
def prior188 : List Block := [⟨5136,1,7704⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
theorem p188 : CoverBook.AtBlocks record.model prior188 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T178To214.t188.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T178To214.t188 (by exact fun _ h => h))
def prior189 : List Block := [⟨5136,1,7704⟩,⟨10283,1,44158⟩,⟨16644,2,41350⟩]
theorem p189 : CoverBook.AtBlocks record.model prior189 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T178To214.t189.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T178To214.t189 (by exact fun _ h => h))
def prior190 : List Block := [⟨5136,1,7704⟩,⟨10543,1,44536⟩,⟨16384,2,40960⟩]
theorem p190 : CoverBook.AtBlocks record.model prior190 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L3.T178To214.t190.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L3.T178To214.t190 (by exact fun _ h => h))
def prior191 : List Block := [⟨258,2,387⟩,⟨10285,1,44155⟩]
private def next191 : List Block := [⟨656,1,5016⟩,⟨5136,1,7704⟩,⟨17040,1,45976⟩,⟨21520,1,48664⟩]
theorem p191 : CoverBook.AtBlocks record.model prior191 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next191) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior191) (dest:=prior112) (by decide +kernel) p112),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior191) (dest:=prior114) (by decide +kernel) p114),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17040,1,45976⟩::prior191) (dest:=prior116) (by decide +kernel) p116),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21520,1,48664⟩::prior191) (dest:=prior117) (by decide +kernel) p117),(by simp)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L3.Pivots.p191
