import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P15L2Data
import PolygonDissection.ExteriorHeavyParts.S1P15L2GT36To68
import PolygonDissection.ExteriorHeavyParts.S1P15L2GuidedN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S1P15L2GuidedN32G54ccfa872435Cut
import PolygonDissection.ExteriorHeavyParts.SelfS1P15L2G1
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior64 : List Block := [⟨4381,1,3315⟩,⟨16384,2,40960⟩]
private def next64 : List Block := [⟨1730,1,45763⟩,⟨3266,1,46403⟩,⟨9410,1,43843⟩,⟨9794,1,47747⟩,⟨11330,1,48387⟩]
theorem p64 : CoverBook.AtBlocks record.model prior64 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next64) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1730,1,45763⟩::prior64) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨3266,1,46403⟩::prior64) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9410,1,43843⟩::prior64) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9794,1,47747⟩::prior64) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨11330,1,48387⟩::prior64) (dest:=prior37) (by decide +kernel) p37),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior65 : List Block := [⟨4381,1,3315⟩,⟨17440,2,41776⟩]
theorem p65 : CoverBook.AtBlocks record.model prior65 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t65.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t65 (by exact fun _ h => h))
def prior66 : List Block := [⟨5149,1,3891⟩,⟨16384,2,40960⟩]
private def next66 : List Block := [⟨2208,1,5744⟩,⟨2498,1,46723⟩]
theorem p66 : CoverBook.AtBlocks record.model prior66 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next66) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨2208,1,5744⟩::prior66) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2498,1,46723⟩::prior66) (dest:=prior33) (by decide +kernel) p33),(by simp)⟩)⟩)
def prior67 : List Block := [⟨5149,1,3891⟩,⟨16672,2,41200⟩]
theorem p67 : CoverBook.AtBlocks record.model prior67 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t67.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t67 (by exact fun _ h => h))
def prior68 : List Block := [⟨5437,1,4035⟩,⟨16384,2,40960⟩]
theorem p68 : CoverBook.AtBlocks record.model prior68 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P15L2.GT36To68.t68.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P15L2.GT36To68.t68 (by exact fun _ h => h))
def prior69 : List Block := [⟨258,2,24771⟩]
private def next69 : List Block := [⟨4117,1,3135⟩,⟨5149,1,3891⟩,⟨5173,1,3855⟩]
theorem p69 : CoverBook.AtBlocks record.model prior69 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next69) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior69) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5149,1,3891⟩::prior69) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨5173,1,3855⟩::prior69) (dest:=prior39) (by decide +kernel) p39),(by simp)⟩)⟩)⟩)
def prior70 : List Block := [⟨264,2,204⟩]
private def next70 : List Block := [⟨4117,1,3135⟩,⟨5143,1,28476⟩,⟨5173,1,3855⟩,⟨5205,1,53055⟩,⟨20501,1,44095⟩,⟨21557,1,44815⟩]
theorem p70 : CoverBook.AtBlocks record.model prior70 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next70) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior70) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5143,1,28476⟩::prior70) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5173,1,3855⟩::prior70) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5205,1,53055⟩::prior70) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨20501,1,44095⟩::prior70) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21557,1,44815⟩::prior70) (dest:=prior45) (by decide +kernel) p45),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior71 : List Block := [⟨320,2,49344⟩]
private def next71 : List Block := [⟨4117,1,3135⟩,⟨5149,1,3891⟩,⟨5173,1,3855⟩]
theorem p71 : CoverBook.AtBlocks record.model prior71 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next71) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior71) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5149,1,3891⟩::prior71) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨5173,1,3855⟩::prior71) (dest:=prior47) (by decide +kernel) p47),(by simp)⟩)⟩)⟩)
def prior72 : List Block := [⟨1026,2,25347⟩]
private def next72 : List Block := [⟨4117,1,3135⟩,⟨4381,1,3315⟩,⟨4405,1,3279⟩]
theorem p72 : CoverBook.AtBlocks record.model prior72 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next72) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior72) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4381,1,3315⟩::prior72) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨4405,1,3279⟩::prior72) (dest:=prior49) (by decide +kernel) p49),(by simp)⟩)⟩)⟩)
def prior73 : List Block := [⟨1032,2,780⟩]
private def next73 : List Block := [⟨8610,1,26803⟩,⟨8672,1,51376⟩,⟨24706,1,51267⟩,⟨24768,1,26688⟩]
theorem p73 : CoverBook.AtBlocks record.model prior73 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next73) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8610,1,26803⟩::prior73) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8672,1,51376⟩::prior73) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨24706,1,51267⟩::prior73) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨24768,1,26688⟩::prior73) (dest:=prior53) (by decide +kernel) p53),(by simp)⟩)⟩)⟩)⟩)
def prior74 : List Block := [⟨1088,2,49920⟩]
private def next74 : List Block := [⟨4117,1,3135⟩,⟨4381,1,3315⟩,⟨4405,1,3279⟩]
theorem p74 : CoverBook.AtBlocks record.model prior74 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next74) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior74) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4381,1,3315⟩::prior74) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨4405,1,3279⟩::prior74) (dest:=prior55) (by decide +kernel) p55),(by simp)⟩)⟩)⟩)
def prior75 : List Block := [⟨1290,2,25551⟩]
private def next75 : List Block := [⟨4117,1,3135⟩]
theorem p75 : CoverBook.AtBlocks record.model prior75 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next75) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior75) (dest:=prior56) (by decide +kernel) p56),(by simp)⟩)
def prior76 : List Block := [⟨1320,2,1020⟩]
private def next76 : List Block := [⟨2178,1,30275⟩,⟨8706,1,31107⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next76) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2178,1,30275⟩::prior76) (dest:=prior57) (by decide +kernel) p57),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8706,1,31107⟩::prior76) (dest:=prior58) (by decide +kernel) p58),(by simp)⟩)⟩)
def prior77 : List Block := [⟨1352,2,50124⟩]
private def next77 : List Block := [⟨4117,1,3135⟩]
theorem p77 : CoverBook.AtBlocks record.model prior77 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next77) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior77) (dest:=prior59) (by decide +kernel) p59),(by simp)⟩)
def prior78 : List Block := [⟨16384,2,40960⟩]
private def next78 : List Block := [⟨4117,1,3135⟩,⟨4381,1,3315⟩,⟨4405,1,3279⟩,⟨5149,1,3891⟩,⟨5173,1,3855⟩,⟨5437,1,4035⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next78) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior78) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4381,1,3315⟩::prior78) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨4405,1,3279⟩::prior78) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5149,1,3891⟩::prior78) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨5173,1,3855⟩::prior78) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5437,1,4035⟩::prior78) (dest:=prior68) (by decide +kernel) p68),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior79 : List Block := [⟨16648,2,41164⟩]
private def next79 : List Block := [⟨4117,1,3135⟩,⟨5173,1,3855⟩]
theorem p79 : CoverBook.AtBlocks record.model prior79 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next79) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior79) (dest:=prior61) (by decide +kernel) p61),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨5173,1,3855⟩::prior79) (dest:=prior67) (by decide +kernel) p67),(by simp)⟩)⟩)
def prior80 : List Block := [⟨17416,2,41740⟩]
private def next80 : List Block := [⟨4117,1,3135⟩,⟨4405,1,3279⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next80) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior80) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨4405,1,3279⟩::prior80) (dest:=prior65) (by decide +kernel) p65),(by simp)⟩)⟩)
def prior81 : List Block := [⟨17704,2,41980⟩]
private def next81 : List Block := [⟨4117,1,3135⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next81) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4117,1,3135⟩::prior81) (dest:=prior63) (by decide +kernel) p63),(by simp)⟩)
def prior82 : List Block := []
private def next82 : List Block := [⟨258,2,24771⟩,⟨264,2,204⟩,⟨288,2,240⟩,⟨320,2,49344⟩,⟨1026,2,25347⟩,⟨1032,2,780⟩,⟨1056,2,816⟩,⟨1088,2,49920⟩,⟨1290,2,25551⟩,⟨1314,2,25587⟩,⟨1320,2,1020⟩,⟨1352,2,50124⟩,⟨1376,2,50160⟩,⟨16384,2,40960⟩,⟨16648,2,41164⟩,⟨16672,2,41200⟩,⟨17416,2,41740⟩,⟨17440,2,41776⟩,⟨17704,2,41980⟩]
theorem p82 : CoverBook.AtBlocks record.model prior82 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next82) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,24771⟩::prior82) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨264,2,204⟩::prior82) (dest:=prior70) (by decide +kernel) p70),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨288,2,240⟩::prior82) (dest:=prior70) (by decide +kernel) p70),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨320,2,49344⟩::prior82) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1026,2,25347⟩::prior82) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1032,2,780⟩::prior82) (dest:=prior73) (by decide +kernel) p73),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨1056,2,816⟩::prior82) (dest:=prior73) (by decide +kernel) p73),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1088,2,49920⟩::prior82) (dest:=prior74) (by decide +kernel) p74),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1290,2,25551⟩::prior82) (dest:=prior75) (by decide +kernel) p75),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨1314,2,25587⟩::prior82) (dest:=prior75) (by decide +kernel) p75),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1320,2,1020⟩::prior82) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1352,2,50124⟩::prior82) (dest:=prior77) (by decide +kernel) p77),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨1376,2,50160⟩::prior82) (dest:=prior77) (by decide +kernel) p77),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16384,2,40960⟩::prior82) (dest:=prior78) (by decide +kernel) p78),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨16648,2,41164⟩::prior82) (dest:=prior79) (by decide +kernel) p79),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨16672,2,41200⟩::prior82) (dest:=prior79) (by decide +kernel) p79),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17416,2,41740⟩::prior82) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P15L2G1.act1 (prior:=⟨17440,2,41776⟩::prior82) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17704,2,41980⟩::prior82) (dest:=prior81) (by decide +kernel) p81),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.Guided
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P15L2.Guided.p82
