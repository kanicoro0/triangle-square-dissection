import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L1Data
import PolygonDissection.ExteriorHeavyParts.S2P2L1EGT38To88
import PolygonDissection.ExteriorHeavyParts.S2P2L1EvenN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S2P2L1EvenN32G54ccfa872435Cut
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L1G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior64 : List Block := [⟨2389,1,124671⟩,⟨8194,2,208899⟩,⟨17032,1,186828⟩]
theorem p64 : CoverBook.AtBlocks record.model prior64 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t64.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t64 (by exact fun _ h => h))
def prior65 : List Block := [⟨2389,1,124671⟩,⟨8194,2,208899⟩,⟨17544,1,187212⟩]
theorem p65 : CoverBook.AtBlocks record.model prior65 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t65.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t65 (by exact fun _ h => h))
def prior66 : List Block := [⟨2389,1,124671⟩,⟨8194,2,208899⟩,⟨21512,1,188172⟩]
theorem p66 : CoverBook.AtBlocks record.model prior66 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t66.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t66 (by exact fun _ h => h))
def prior67 : List Block := [⟨5122,1,16131⟩,⟨8520,2,176332⟩,⟨18453,1,165439⟩]
theorem p67 : CoverBook.AtBlocks record.model prior67 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t67.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t67 (by exact fun _ h => h))
def prior68 : List Block := [⟨5122,1,16131⟩,⟨10589,1,177907⟩,⟨16384,2,163840⟩]
theorem p68 : CoverBook.AtBlocks record.model prior68 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t68.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t68 (by exact fun _ h => h))
def prior69 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩]
private def next69 : List Block := [⟨672,1,2544⟩,⟨8872,1,219644⟩,⟨8928,1,223728⟩,⟨17032,1,186828⟩,⟨17088,1,190912⟩,⟨25288,1,113100⟩]
theorem p69 : CoverBook.AtBlocks record.model prior69 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next69) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior69) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8872,1,219644⟩::prior69) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8928,1,223728⟩::prior69) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17032,1,186828⟩::prior69) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17088,1,190912⟩::prior69) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨25288,1,113100⟩::prior69) (dest:=prior13) (by decide +kernel) p13),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior70 : List Block := [⟨258,2,110787⟩,⟨10269,1,218675⟩]
private def next70 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨17568,1,166768⟩,⟨21024,1,167344⟩]
theorem p70 : CoverBook.AtBlocks record.model prior70 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next70) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior70) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior70) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17568,1,166768⟩::prior70) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act1 (prior:=⟨21024,1,167344⟩::prior70) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)⟩)⟩)⟩)
def prior71 : List Block := [⟨258,2,110787⟩,⟨10325,1,222783⟩]
private def next71 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨17568,1,166768⟩,⟨21024,1,167344⟩]
theorem p71 : CoverBook.AtBlocks record.model prior71 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next71) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior71) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior71) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17568,1,166768⟩::prior71) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act1 (prior:=⟨21024,1,167344⟩::prior71) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)⟩)⟩)⟩)
def prior72 : List Block := [⟨288,2,98544⟩,⟨2069,1,1599⟩]
private def next72 : List Block := [⟨642,1,14787⟩,⟨648,1,22988⟩,⟨704,1,27072⟩,⟨25226,1,125391⟩,⟨25282,1,121283⟩,⟨25288,1,113100⟩]
theorem p72 : CoverBook.AtBlocks record.model prior72 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next72) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior72) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨648,1,22988⟩::prior72) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior72) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨25226,1,125391⟩::prior72) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨25282,1,121283⟩::prior72) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨25288,1,113100⟩::prior72) (dest:=prior21) (by decide +kernel) p21),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior73 : List Block := [⟨320,2,123072⟩,⟨2069,1,1599⟩]
private def next73 : List Block := [⟨672,1,2544⟩,⟨8866,1,211443⟩,⟨8872,1,219644⟩,⟨17026,1,178627⟩,⟨17032,1,186828⟩,⟨25226,1,125391⟩]
theorem p73 : CoverBook.AtBlocks record.model prior73 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next73) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior73) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8866,1,211443⟩::prior73) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨8872,1,219644⟩::prior73) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17026,1,178627⟩::prior73) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨17032,1,186828⟩::prior73) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨25226,1,125391⟩::prior73) (dest:=prior26) (by decide +kernel) p26),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior74 : List Block := [⟨320,2,123072⟩,⟨10263,1,210492⟩]
private def next74 : List Block := [⟨1160,1,23372⟩,⟨4616,1,23948⟩,⟨17032,1,186828⟩,⟨21512,1,188172⟩]
theorem p74 : CoverBook.AtBlocks record.model prior74 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next74) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨1160,1,23372⟩::prior74) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L1G1x2.act1 SelfS2P2L1G1x2.act2) (prior:=⟨4616,1,23948⟩::prior74) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17032,1,186828⟩::prior74) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21512,1,188172⟩::prior74) (dest:=prior28) (by decide +kernel) p28),(by simp)⟩)⟩)⟩)⟩)
def prior75 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩]
private def next75 : List Block := [⟨672,1,2544⟩,⟨936,1,121148⟩,⟨992,1,125232⟩,⟨17032,1,186828⟩,⟨17088,1,190912⟩,⟨17352,1,211212⟩]
theorem p75 : CoverBook.AtBlocks record.model prior75 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next75) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior75) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨936,1,121148⟩::prior75) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨992,1,125232⟩::prior75) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17032,1,186828⟩::prior75) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17088,1,190912⟩::prior75) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17352,1,211212⟩::prior75) (dest:=prior50) (by decide +kernel) p50),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior76 : List Block := [⟨2069,1,1599⟩,⟨8224,2,196656⟩]
private def next76 : List Block := [⟨642,1,14787⟩,⟨648,1,22988⟩,⟨704,1,27072⟩,⟨17290,1,223503⟩,⟨17346,1,219395⟩,⟨17352,1,211212⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next76) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior76) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨648,1,22988⟩::prior76) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior76) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17290,1,223503⟩::prior76) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17346,1,219395⟩::prior76) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨17352,1,211212⟩::prior76) (dest:=prior52) (by decide +kernel) p52),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior77 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩]
private def next77 : List Block := [⟨672,1,2544⟩,⟨930,1,112947⟩,⟨936,1,121148⟩,⟨17026,1,178627⟩,⟨17032,1,186828⟩,⟨17290,1,223503⟩]
theorem p77 : CoverBook.AtBlocks record.model prior77 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next77) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior77) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨930,1,112947⟩::prior77) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨936,1,121148⟩::prior77) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17026,1,178627⟩::prior77) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨17032,1,186828⟩::prior77) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17290,1,223503⟩::prior77) (dest:=prior54) (by decide +kernel) p54),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior78 : List Block := [⟨2069,1,1599⟩,⟨8458,2,188623⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t78.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t78 (by exact fun _ h => h))
def prior79 : List Block := [⟨2069,1,1599⟩,⟨8514,2,184515⟩]
private def next79 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨17056,1,166384⟩,⟨21536,1,167728⟩]
theorem p79 : CoverBook.AtBlocks record.model prior79 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next79) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior79) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior79) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17056,1,166384⟩::prior79) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21536,1,167728⟩::prior79) (dest:=prior56) (by decide +kernel) p56),(by simp)⟩)⟩)⟩)⟩)
def prior80 : List Block := [⟨2069,1,1599⟩,⟨16384,2,163840⟩]
private def next80 : List Block := [⟨642,1,14787⟩,⟨648,1,22988⟩,⟨672,1,2544⟩,⟨704,1,27072⟩,⟨9130,1,190783⟩,⟨9162,1,166159⟩,⟨9186,1,186675⟩,⟨9192,1,178492⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next80) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior80) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨648,1,22988⟩::prior80) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior80) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior80) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9130,1,190783⟩::prior80) (dest:=prior57) (by decide +kernel) p57),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9162,1,166159⟩::prior80) (dest:=prior58) (by decide +kernel) p58),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9186,1,186675⟩::prior80) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨9192,1,178492⟩::prior80) (dest:=prior59) (by decide +kernel) p59),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior81 : List Block := [⟨2069,1,1599⟩,⟨24842,2,24783⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t81.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t81 (by exact fun _ h => h))
def prior82 : List Block := [⟨2069,1,1599⟩,⟨24898,2,20675⟩]
private def next82 : List Block := [⟨648,1,22988⟩,⟨5128,1,24332⟩]
theorem p82 : CoverBook.AtBlocks record.model prior82 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next82) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨648,1,22988⟩::prior82) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨5128,1,24332⟩::prior82) (dest:=prior46) (by decide +kernel) p46),(by simp)⟩)⟩)
def prior83 : List Block := [⟨2327,1,112380⟩,⟨8200,2,217100⟩]
private def next83 : List Block := [⟨672,1,2544⟩,⟨1184,1,2928⟩,⟨4640,1,3504⟩,⟨5152,1,3888⟩]
theorem p83 : CoverBook.AtBlocks record.model prior83 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next83) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior83) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1184,1,2928⟩::prior83) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act1 (prior:=⟨4640,1,3504⟩::prior83) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior83) (dest:=prior60) (by decide +kernel) p60),(by simp)⟩)⟩)⟩)⟩)
def prior84 : List Block := [⟨2327,1,112380⟩,⟨8256,2,221184⟩]
private def next84 : List Block := [⟨17032,1,186828⟩,⟨17544,1,187212⟩,⟨21000,1,187788⟩,⟨21512,1,188172⟩]
theorem p84 : CoverBook.AtBlocks record.model prior84 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next84) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17032,1,186828⟩::prior84) (dest:=prior61) (by decide +kernel) p61),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17544,1,187212⟩::prior84) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act1 (prior:=⟨21000,1,187788⟩::prior84) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21512,1,188172⟩::prior84) (dest:=prior63) (by decide +kernel) p63),(by simp)⟩)⟩)⟩)⟩)
def prior85 : List Block := [⟨2389,1,124671⟩,⟨8194,2,208899⟩]
private def next85 : List Block := [⟨17032,1,186828⟩,⟨17544,1,187212⟩,⟨21000,1,187788⟩,⟨21512,1,188172⟩]
theorem p85 : CoverBook.AtBlocks record.model prior85 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next85) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17032,1,186828⟩::prior85) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17544,1,187212⟩::prior85) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act1 (prior:=⟨21000,1,187788⟩::prior85) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21512,1,188172⟩::prior85) (dest:=prior66) (by decide +kernel) p66),(by simp)⟩)⟩)⟩)⟩)
def prior86 : List Block := [⟨8458,2,188623⟩,⟨18453,1,165439⟩]
theorem p86 : CoverBook.AtBlocks record.model prior86 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t86.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t86 (by exact fun _ h => h))
def prior87 : List Block := [⟨8514,2,184515⟩,⟨18453,1,165439⟩]
private def next87 : List Block := [⟨648,1,22988⟩,⟨5128,1,24332⟩]
theorem p87 : CoverBook.AtBlocks record.model prior87 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next87) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨648,1,22988⟩::prior87) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨5128,1,24332⟩::prior87) (dest:=prior67) (by decide +kernel) p67),(by simp)⟩)⟩)
def prior88 : List Block := [⟨10527,1,190192⟩,⟨16384,2,163840⟩]
theorem p88 : CoverBook.AtBlocks record.model prior88 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t88.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t88 (by exact fun _ h => h))
def prior89 : List Block := [⟨10583,1,186108⟩,⟨16384,2,163840⟩]
private def next89 : List Block := [⟨648,1,22988⟩,⟨1160,1,23372⟩,⟨4616,1,23948⟩,⟨5128,1,24332⟩]
theorem p89 : CoverBook.AtBlocks record.model prior89 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next89) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨648,1,22988⟩::prior89) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨1160,1,23372⟩::prior89) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L1G1x2.act1 SelfS2P2L1G1x2.act2) (prior:=⟨4616,1,23948⟩::prior89) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨5128,1,24332⟩::prior89) (dest:=prior68) (by decide +kernel) p68),(by simp)⟩)⟩)⟩)⟩)
def prior90 : List Block := [⟨258,2,110787⟩]
private def next90 : List Block := [⟨2069,1,1599⟩,⟨10269,1,218675⟩,⟨10325,1,222783⟩]
theorem p90 : CoverBook.AtBlocks record.model prior90 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next90) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2069,1,1599⟩::prior90) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10269,1,218675⟩::prior90) (dest:=prior70) (by decide +kernel) p70),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10325,1,222783⟩::prior90) (dest:=prior71) (by decide +kernel) p71),(by simp)⟩)⟩)⟩)
def prior91 : List Block := [⟨288,2,98544⟩]
private def next91 : List Block := [⟨2069,1,1599⟩]
theorem p91 : CoverBook.AtBlocks record.model prior91 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next91) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2069,1,1599⟩::prior91) (dest:=prior72) (by decide +kernel) p72),(by simp)⟩)
def prior92 : List Block := [⟨320,2,123072⟩]
private def next92 : List Block := [⟨2069,1,1599⟩,⟨10263,1,210492⟩,⟨10269,1,218675⟩]
theorem p92 : CoverBook.AtBlocks record.model prior92 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next92) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2069,1,1599⟩::prior92) (dest:=prior73) (by decide +kernel) p73),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10263,1,210492⟩::prior92) (dest:=prior74) (by decide +kernel) p74),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨10269,1,218675⟩::prior92) (dest:=prior74) (by decide +kernel) p74),(by simp)⟩)⟩)⟩)
def prior93 : List Block := [⟨8194,2,208899⟩]
private def next93 : List Block := [⟨2069,1,1599⟩,⟨2333,1,120563⟩,⟨2389,1,124671⟩]
theorem p93 : CoverBook.AtBlocks record.model prior93 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next93) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2069,1,1599⟩::prior93) (dest:=prior75) (by decide +kernel) p75),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨2333,1,120563⟩::prior93) (dest:=prior83) (by decide +kernel) p83),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2389,1,124671⟩::prior93) (dest:=prior85) (by decide +kernel) p85),(by simp)⟩)⟩)⟩)
def prior94 : List Block := [⟨8224,2,196656⟩]
private def next94 : List Block := [⟨2069,1,1599⟩]
theorem p94 : CoverBook.AtBlocks record.model prior94 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next94) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2069,1,1599⟩::prior94) (dest:=prior76) (by decide +kernel) p76),(by simp)⟩)
def prior95 : List Block := [⟨8256,2,221184⟩]
private def next95 : List Block := [⟨2069,1,1599⟩,⟨2327,1,112380⟩,⟨2333,1,120563⟩]
theorem p95 : CoverBook.AtBlocks record.model prior95 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 0)) (next:=next95) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2069,1,1599⟩::prior95) (dest:=prior77) (by decide +kernel) p77),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2327,1,112380⟩::prior95) (dest:=prior84) (by decide +kernel) p84),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨2333,1,120563⟩::prior95) (dest:=prior84) (by decide +kernel) p84),(by simp)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.Even.p95
