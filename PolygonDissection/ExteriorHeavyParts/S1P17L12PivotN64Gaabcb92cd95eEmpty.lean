import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action1
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action2
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action4
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action8
import PolygonDissection.ExteriorHeavyParts.S1P17L12Data
import PolygonDissection.ExteriorHeavyParts.S1P17L12PivotN32Gbe704243427a
import PolygonDissection.ExteriorHeavyParts.S1P17L12PivotN48G4b40fe019136
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior64 : List Block := [⟨4362,2,3279⟩,⟨17429,1,25407⟩,⟨34976,1,46704⟩]
private def next64 : List Block := [⟨8768,1,55680⟩]
theorem p64 : CoverBook.AtBlocks record.model prior64 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next64) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action2.act (prior:=⟨8768,1,55680⟩::prior64) (dest:=prior32) (by decide +kernel) p32),(by simp)⟩)
def prior65 : List Block := [⟨258,2,195⟩,⟨704,1,53696⟩]
private def next65 : List Block := [⟨17429,1,25407⟩,⟨21533,1,28467⟩,⟨21557,1,28431⟩,⟨33813,1,41791⟩,⟨37917,1,44851⟩,⟨37941,1,44815⟩]
theorem p65 : CoverBook.AtBlocks record.model prior65 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next65) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17429,1,25407⟩::prior65) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21533,1,28467⟩::prior65) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action4.act GS1P17L12Action8.act) (prior:=⟨21557,1,28431⟩::prior65) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨33813,1,41791⟩::prior65) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨37917,1,44851⟩::prior65) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action4.act) GS1P17L12Action8.act) (prior:=⟨37941,1,44815⟩::prior65) (dest:=prior36) (by decide +kernel) p36),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior66 : List Block := [⟨258,2,195⟩,⟨4160,2,52224⟩]
private def next66 : List Block := []
theorem p66 : CoverBook.AtBlocks record.model prior66 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 14)) (next:=next66) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next66] at h)
def prior67 : List Block := [⟨258,2,195⟩,⟨4808,1,56780⟩]
private def next67 : List Block := [⟨17429,1,25407⟩,⟨33813,1,41791⟩]
theorem p67 : CoverBook.AtBlocks record.model prior67 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next67) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17429,1,25407⟩::prior67) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨33813,1,41791⟩::prior67) (dest:=prior37) (by decide +kernel) p37),(by simp)⟩)⟩)
def prior68 : List Block := [⟨258,2,195⟩,⟨5205,1,53055⟩]
private def next68 : List Block := [⟨17032,1,29132⟩,⟨26632,1,32268⟩,⟨33416,1,45516⟩,⟨43016,1,48652⟩]
theorem p68 : CoverBook.AtBlocks record.model prior68 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next68) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17032,1,29132⟩::prior68) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨26632,1,32268⟩::prior68) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨33416,1,45516⟩::prior68) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨43016,1,48652⟩::prior68) (dest:=prior39) (by decide +kernel) p39),(by simp)⟩)⟩)⟩)⟩)
def prior69 : List Block := [⟨258,2,195⟩,⟨10304,1,56832⟩]
private def next69 : List Block := [⟨17429,1,25407⟩,⟨21533,1,28467⟩,⟨21557,1,28431⟩,⟨33813,1,41791⟩,⟨37917,1,44851⟩,⟨37941,1,44815⟩]
theorem p69 : CoverBook.AtBlocks record.model prior69 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next69) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17429,1,25407⟩::prior69) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21533,1,28467⟩::prior69) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action4.act GS1P17L12Action8.act) (prior:=⟨21557,1,28431⟩::prior69) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨33813,1,41791⟩::prior69) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨37917,1,44851⟩::prior69) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action4.act) GS1P17L12Action8.act) (prior:=⟨37941,1,44815⟩::prior69) (dest:=prior41) (by decide +kernel) p41),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior70 : List Block := [⟨258,2,195⟩,⟨14408,1,53772⟩]
private def next70 : List Block := [⟨17429,1,25407⟩,⟨33813,1,41791⟩]
theorem p70 : CoverBook.AtBlocks record.model prior70 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next70) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17429,1,25407⟩::prior70) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨33813,1,41791⟩::prior70) (dest:=prior42) (by decide +kernel) p42),(by simp)⟩)⟩)
def prior71 : List Block := [⟨320,2,49344⟩,⟨1045,1,831⟩]
private def next71 : List Block := [⟨28810,1,25679⟩,⟨28834,1,25715⟩,⟨28840,1,25724⟩,⟨45194,1,42063⟩,⟨45218,1,42099⟩,⟨45224,1,42108⟩]
theorem p71 : CoverBook.AtBlocks record.model prior71 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next71) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨28810,1,25679⟩::prior71) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action8.act (prior:=⟨28834,1,25715⟩::prior71) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action4.act (prior:=⟨28840,1,25724⟩::prior71) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨45194,1,42063⟩::prior71) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action8.act) (prior:=⟨45218,1,42099⟩::prior71) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action4.act) (prior:=⟨45224,1,42108⟩::prior71) (dest:=prior43) (by decide +kernel) p43),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior72 : List Block := [⟨320,2,49344⟩,⟨5143,1,3900⟩]
private def next72 : List Block := [⟨18568,1,30284⟩,⟨25096,1,31116⟩,⟨34952,1,46668⟩,⟨41480,1,47500⟩]
theorem p72 : CoverBook.AtBlocks record.model prior72 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next72) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18568,1,30284⟩::prior72) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨25096,1,31116⟩::prior72) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨34952,1,46668⟩::prior72) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨41480,1,47500⟩::prior72) (dest:=prior45) (by decide +kernel) p45),(by simp)⟩)⟩)⟩)⟩)
def prior73 : List Block := [⟨1045,1,831⟩,⟨4362,2,3279⟩]
private def next73 : List Block := [⟨2592,1,1968⟩,⟨18976,1,26544⟩,⟨35360,1,42928⟩,⟨57504,1,51312⟩]
theorem p73 : CoverBook.AtBlocks record.model prior73 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next73) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action4.act (prior:=⟨2592,1,1968⟩::prior73) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨18976,1,26544⟩::prior73) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action1.act (prior:=⟨35360,1,42928⟩::prior73) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57504,1,51312⟩::prior73) (dest:=prior51) (by decide +kernel) p51),(by simp)⟩)⟩)⟩)⟩)
def prior74 : List Block := [⟨1045,1,831⟩,⟨4418,2,52419⟩]
private def next74 : List Block := [⟨2568,1,1932⟩,⟨57480,1,51276⟩]
theorem p74 : CoverBook.AtBlocks record.model prior74 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next74) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action8.act GS1P17L12Action4.act) (prior:=⟨2568,1,1932⟩::prior74) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57480,1,51276⟩::prior74) (dest:=prior52) (by decide +kernel) p52),(by simp)⟩)⟩)
def prior75 : List Block := [⟨1045,1,831⟩,⟨16384,2,24576⟩]
private def next75 : List Block := [⟨35650,1,26435⟩,⟨35656,1,26444⟩,⟨35680,1,26480⟩,⟨39490,1,27523⟩,⟨39496,1,27532⟩,⟨39520,1,27568⟩,⟨41152,1,26688⟩,⟨45514,1,25743⟩,⟨45538,1,25779⟩,⟨45544,1,25788⟩]
theorem p75 : CoverBook.AtBlocks record.model prior75 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next75) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨35650,1,26435⟩::prior75) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action8.act GS1P17L12Action8.act) (prior:=⟨35656,1,26444⟩::prior75) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action4.act (prior:=⟨35680,1,26480⟩::prior75) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action2.act (prior:=⟨39490,1,27523⟩::prior75) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS1P17L12Action2.act GS1P17L12Action8.act) GS1P17L12Action8.act) (prior:=⟨39496,1,27532⟩::prior75) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action2.act GS1P17L12Action4.act) (prior:=⟨39520,1,27568⟩::prior75) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41152,1,26688⟩::prior75) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨45514,1,25743⟩::prior75) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action8.act (prior:=⟨45538,1,25779⟩::prior75) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action4.act (prior:=⟨45544,1,25788⟩::prior75) (dest:=prior56) (by decide +kernel) p56),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior76 : List Block := [⟨1045,1,831⟩,⟨16642,2,24771⟩]
private def next76 : List Block := [⟨2624,1,51072⟩,⟨12488,1,50252⟩,⟨12512,1,50288⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next76) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2624,1,51072⟩::prior76) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS1P17L12Action2.act GS1P17L12Action8.act) GS1P17L12Action4.act) (prior:=⟨12488,1,50252⟩::prior76) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action2.act GS1P17L12Action8.act) (prior:=⟨12512,1,50288⟩::prior76) (dest:=prior53) (by decide +kernel) p53),(by simp)⟩)⟩)⟩)
def prior77 : List Block := [⟨1045,1,831⟩,⟨20746,2,27855⟩]
private def next77 : List Block := [⟨2592,1,1968⟩]
theorem p77 : CoverBook.AtBlocks record.model prior77 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next77) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action4.act (prior:=⟨2592,1,1968⟩::prior77) (dest:=prior48) (by decide +kernel) p48),(by simp)⟩)
def prior78 : List Block := [⟨1303,1,1020⟩,⟨16384,2,24576⟩]
private def next78 : List Block := [⟨39112,1,31308⟩,⟨39136,1,31344⟩,⟨45640,1,30092⟩,⟨45664,1,30128⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next78) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨39112,1,31308⟩::prior78) (dest:=prior57) (by decide +kernel) p57),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action4.act GS1P17L12Action8.act) (prior:=⟨39136,1,31344⟩::prior78) (dest:=prior57) (by decide +kernel) p57),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨45640,1,30092⟩::prior78) (dest:=prior58) (by decide +kernel) p58),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action4.act GS1P17L12Action8.act) (prior:=⟨45664,1,30128⟩::prior78) (dest:=prior58) (by decide +kernel) p58),(by simp)⟩)⟩)⟩)⟩)
def prior79 : List Block := [⟨1303,1,1020⟩,⟨20488,2,27660⟩]
private def next79 : List Block := [⟨34976,1,46704⟩,⟨41504,1,47536⟩]
theorem p79 : CoverBook.AtBlocks record.model prior79 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next79) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action4.act) GS1P17L12Action8.act) (prior:=⟨34976,1,46704⟩::prior79) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41504,1,47536⟩::prior79) (dest:=prior60) (by decide +kernel) p60),(by simp)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots.p79
