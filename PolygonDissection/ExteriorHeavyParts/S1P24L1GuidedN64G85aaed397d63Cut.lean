import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P24L1Data
import PolygonDissection.ExteriorHeavyParts.S1P24L1GT32To73
import PolygonDissection.ExteriorHeavyParts.S1P24L1GuidedN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S1P24L1GuidedN32G54ccfa872435Cut
import PolygonDissection.ExteriorHeavyParts.SelfS1P24L1G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L1.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior64 : List Block := [⟨2361,1,28133⟩,⟨8196,2,49158⟩]
private def next64 : List Block := [⟨17026,1,45955⟩,⟨17538,1,46723⟩,⟨20994,1,47875⟩,⟨21506,1,48643⟩]
theorem p64 : CoverBook.AtBlocks record.model prior64 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next64) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17026,1,45955⟩::prior64) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17538,1,46723⟩::prior64) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act1 (prior:=⟨20994,1,47875⟩::prior64) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21506,1,48643⟩::prior64) (dest:=prior48) (by decide +kernel) p48),(by simp)⟩)⟩)⟩)⟩)
def prior65 : List Block := [⟨5136,1,7704⟩,⟨8454,2,41349⟩]
private def next65 : List Block := [⟨2089,1,3197⟩,⟨18473,1,44157⟩]
theorem p65 : CoverBook.AtBlocks record.model prior65 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next65) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2089,1,3197⟩::prior65) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18473,1,44157⟩::prior65) (dest:=prior52) (by decide +kernel) p52),(by simp)⟩)⟩)
def prior66 : List Block := [⟨8194,2,49155⟩,⟨18473,1,44157⟩]
private def next66 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩,⟨916,1,29214⟩,⟨964,1,29286⟩]
theorem p66 : CoverBook.AtBlocks record.model prior66 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next66) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior66) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨704,1,5088⟩::prior66) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨916,1,29214⟩::prior66) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨964,1,29286⟩::prior66) (dest:=prior30) (by decide +kernel) p30),(by simp)⟩)⟩)⟩)⟩)
def prior67 : List Block := [⟨8194,2,49155⟩,⟨18733,1,52731⟩]
private def next67 : List Block := [⟨656,1,5016⟩,⟨1168,1,5784⟩,⟨4624,1,6936⟩,⟨5136,1,7704⟩]
theorem p67 : CoverBook.AtBlocks record.model prior67 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next67) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior67) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1168,1,5784⟩::prior67) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act1 (prior:=⟨4624,1,6936⟩::prior67) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior67) (dest:=prior51) (by decide +kernel) p51),(by simp)⟩)⟩)⟩)⟩)
def prior68 : List Block := [⟨8208,2,49176⟩,⟨18731,1,52734⟩]
private def next68 : List Block := [⟨644,1,4998⟩,⟨1156,1,5766⟩,⟨4612,1,6918⟩,⟨5124,1,7686⟩]
theorem p68 : CoverBook.AtBlocks record.model prior68 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next68) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨644,1,4998⟩::prior68) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨1156,1,5766⟩::prior68) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P24L1G1x2.act1 SelfS1P24L1G1x2.act2) (prior:=⟨4612,1,6918⟩::prior68) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨5124,1,7686⟩::prior68) (dest:=prior50) (by decide +kernel) p50),(by simp)⟩)⟩)⟩)⟩)
def prior69 : List Block := [⟨8208,2,49176⟩,⟨18733,1,52731⟩]
private def next69 : List Block := [⟨642,1,4995⟩,⟨1154,1,5763⟩,⟨4610,1,6915⟩,⟨5122,1,7683⟩]
theorem p69 : CoverBook.AtBlocks record.model prior69 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next69) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,4995⟩::prior69) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,5763⟩::prior69) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act1 (prior:=⟨4610,1,6915⟩::prior69) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,7683⟩::prior69) (dest:=prior49) (by decide +kernel) p49),(by simp)⟩)⟩)⟩)⟩)
def prior70 : List Block := [⟨8454,2,41349⟩,⟨21520,1,48664⟩]
theorem p70 : CoverBook.AtBlocks record.model prior70 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t70.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t70 (by exact fun _ h => h))
def prior71 : List Block := [⟨10543,1,44536⟩,⟨16384,2,40960⟩]
private def next71 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩,⟨1168,1,5784⟩,⟨1216,1,5856⟩]
theorem p71 : CoverBook.AtBlocks record.model prior71 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next71) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior71) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨704,1,5088⟩::prior71) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1168,1,5784⟩::prior71) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨1216,1,5856⟩::prior71) (dest:=prior36) (by decide +kernel) p36),(by simp)⟩)⟩)⟩)⟩)
def prior72 : List Block := [⟨10555,1,44518⟩,⟨16384,2,40960⟩]
theorem p72 : CoverBook.AtBlocks record.model prior72 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t72.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t72 (by exact fun _ h => h))
def prior73 : List Block := [⟨10557,1,44515⟩,⟨16384,2,40960⟩]
theorem p73 : CoverBook.AtBlocks record.model prior73 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t73.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t73 (by exact fun _ h => h))
def prior74 : List Block := [⟨258,2,24963⟩]
private def next74 : List Block := [⟨10297,1,52325⟩,⟨10345,1,52253⟩,⟨18473,1,44157⟩,⟨26669,1,27771⟩]
theorem p74 : CoverBook.AtBlocks record.model prior74 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next74) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10297,1,52325⟩::prior74) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10345,1,52253⟩::prior74) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18473,1,44157⟩::prior74) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26669,1,27771⟩::prior74) (dest:=prior56) (by decide +kernel) p56),(by simp)⟩)⟩)⟩)⟩)
def prior75 : List Block := [⟨272,2,24984⟩]
private def next75 : List Block := [⟨2089,1,3197⟩,⟨26667,1,27774⟩,⟨26669,1,27771⟩]
theorem p75 : CoverBook.AtBlocks record.model prior75 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next75) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2089,1,3197⟩::prior75) (dest:=prior57) (by decide +kernel) p57),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26667,1,27774⟩::prior75) (dest:=prior58) (by decide +kernel) p58),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26669,1,27771⟩::prior75) (dest:=prior59) (by decide +kernel) p59),(by simp)⟩)⟩)⟩)
def prior76 : List Block := [⟨8194,2,49155⟩]
private def next76 : List Block := [⟨2361,1,28133⟩,⟨2409,1,28061⟩,⟨18473,1,44157⟩,⟨18733,1,52731⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next76) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2361,1,28133⟩::prior76) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨2409,1,28061⟩::prior76) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18473,1,44157⟩::prior76) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18733,1,52731⟩::prior76) (dest:=prior67) (by decide +kernel) p67),(by simp)⟩)⟩)⟩)⟩)
def prior77 : List Block := [⟨8208,2,49176⟩]
private def next77 : List Block := [⟨2089,1,3197⟩,⟨18731,1,52734⟩,⟨18733,1,52731⟩]
theorem p77 : CoverBook.AtBlocks record.model prior77 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next77) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2089,1,3197⟩::prior77) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18731,1,52734⟩::prior77) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18733,1,52731⟩::prior77) (dest:=prior69) (by decide +kernel) p69),(by simp)⟩)⟩)⟩)
def prior78 : List Block := [⟨8454,2,41349⟩]
private def next78 : List Block := [⟨5136,1,7704⟩,⟨5184,1,7776⟩,⟨21520,1,48664⟩,⟨21568,1,48736⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next78) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior78) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨5184,1,7776⟩::prior78) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21520,1,48664⟩::prior78) (dest:=prior70) (by decide +kernel) p70),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨21568,1,48736⟩::prior78) (dest:=prior70) (by decide +kernel) p70),(by simp)⟩)⟩)⟩)⟩)
def prior79 : List Block := [⟨16384,2,40960⟩]
private def next79 : List Block := [⟨2089,1,3197⟩,⟨10543,1,44536⟩,⟨10555,1,44518⟩,⟨10557,1,44515⟩,⟨10603,1,44446⟩,⟨10605,1,44443⟩]
theorem p79 : CoverBook.AtBlocks record.model prior79 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next79) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2089,1,3197⟩::prior79) (dest:=prior61) (by decide +kernel) p61),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10543,1,44536⟩::prior79) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10555,1,44518⟩::prior79) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10557,1,44515⟩::prior79) (dest:=prior73) (by decide +kernel) p73),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨10603,1,44446⟩::prior79) (dest:=prior73) (by decide +kernel) p73),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨10605,1,44443⟩::prior79) (dest:=prior72) (by decide +kernel) p72),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior80 : List Block := [⟨24838,2,389⟩]
private def next80 : List Block := [⟨2089,1,3197⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next80) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2089,1,3197⟩::prior80) (dest:=prior62) (by decide +kernel) p62),(by simp)⟩)
def prior81 : List Block := []
private def next81 : List Block := [⟨258,2,24963⟩,⟨260,2,24966⟩,⟨272,2,24984⟩,⟨320,2,25056⟩,⟨8194,2,49155⟩,⟨8196,2,49158⟩,⟨8208,2,49176⟩,⟨8256,2,49248⟩,⟨8454,2,41349⟩,⟨16384,2,40960⟩,⟨24838,2,389⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next81) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,24963⟩::prior81) (dest:=prior74) (by decide +kernel) p74),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨260,2,24966⟩::prior81) (dest:=prior74) (by decide +kernel) p74),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨272,2,24984⟩::prior81) (dest:=prior75) (by decide +kernel) p75),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨320,2,25056⟩::prior81) (dest:=prior75) (by decide +kernel) p75),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,49155⟩::prior81) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨8196,2,49158⟩::prior81) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8208,2,49176⟩::prior81) (dest:=prior77) (by decide +kernel) p77),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨8256,2,49248⟩::prior81) (dest:=prior77) (by decide +kernel) p77),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8454,2,41349⟩::prior81) (dest:=prior78) (by decide +kernel) p78),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16384,2,40960⟩::prior81) (dest:=prior79) (by decide +kernel) p79),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨24838,2,389⟩::prior81) (dest:=prior80) (by decide +kernel) p80),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L1.Guided
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L1.Guided.p81
