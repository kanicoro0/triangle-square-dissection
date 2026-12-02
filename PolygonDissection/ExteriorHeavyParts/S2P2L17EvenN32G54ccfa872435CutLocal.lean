import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L17Data
import PolygonDissection.ExteriorHeavyParts.S2P2L17EGT1To53
import PolygonDissection.ExteriorHeavyParts.S2P2L17EGT54To94
import PolygonDissection.ExteriorHeavyParts.S2P2L17EvenN0G02631793446bCutLocal
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L17G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨264,2,204⟩,⟨2069,1,99903⟩,⟨62498,1,126771⟩]
private def next32 : List Block := [⟨704,1,27072⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next32) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior32) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior33 : List Block := [⟨264,2,204⟩,⟨2069,1,99903⟩,⟨62560,1,114480⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t33 (fun _ h => h)
def prior34 : List Block := [⟨264,2,204⟩,⟨8866,1,211443⟩,⟨18453,1,120383⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t34 (fun _ h => h)
def prior35 : List Block := [⟨264,2,204⟩,⟨8928,1,223728⟩,⟨18453,1,120383⟩]
private def next35 : List Block := [⟨37890,1,179971⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next35) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37890,1,179971⟩::prior35) (dest:=prior2) (by decide +kernel) p2),(by simp)⟩)
def prior36 : List Block := [⟨264,2,204⟩,⟨18453,1,120383⟩,⟨33410,1,178627⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t36 (fun _ h => h)
def prior37 : List Block := [⟨264,2,204⟩,⟨18453,1,120383⟩,⟨33472,1,190912⟩]
private def next37 : List Block := [⟨8194,2,208899⟩,⟨13346,1,212787⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next37) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,208899⟩::prior37) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13346,1,212787⟩::prior37) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)⟩)
def prior38 : List Block := [⟨264,2,204⟩,⟨18453,1,120383⟩,⟨41666,1,121283⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t38 (fun _ h => h)
def prior39 : List Block := [⟨320,2,24768⟩,⟨2069,1,99903⟩,⟨9354,1,211791⟩]
private def next39 : List Block := [⟨53792,1,187824⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next39) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨53792,1,187824⟩::prior39) (dest:=prior6) (by decide +kernel) p6),(by simp)⟩)
def prior40 : List Block := [⟨320,2,24768⟩,⟨2069,1,99903⟩,⟨25768,1,220028⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t40 (fun _ h => h)
def prior41 : List Block := [⟨320,2,24768⟩,⟨2069,1,99903⟩,⟨57346,2,122883⟩]
private def next41 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next41) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior41) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨672,1,2544⟩::prior41) (dest:=prior4) (by decide +kernel) p4),(by simp)⟩)⟩)
def prior42 : List Block := [⟨320,2,24768⟩,⟨2069,1,99903⟩,⟨57994,1,125391⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t42 (fun _ h => h)
def prior43 : List Block := [⟨320,2,24768⟩,⟨2069,1,99903⟩,⟨62474,1,126735⟩]
private def next43 : List Block := [⟨672,1,2544⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next43) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨672,1,2544⟩::prior43) (dest:=prior5) (by decide +kernel) p5),(by simp)⟩)
def prior44 : List Block := [⟨642,1,14787⟩,⟨2069,1,99903⟩,⟨57672,2,110796⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t44 (fun _ h => h)
def prior45 : List Block := [⟨642,1,14787⟩,⟨8200,2,196620⟩,⟨51541,1,210687⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t45 (fun _ h => h)
def prior46 : List Block := [⟨642,1,14787⟩,⟨26973,1,177907⟩,⟨32768,2,163840⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t46 (fun _ h => h)
def prior47 : List Block := [⟨648,1,2508⟩,⟨2069,1,99903⟩,⟨16384,2,20480⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t47 (fun _ h => h)
def prior48 : List Block := [⟨648,1,2508⟩,⟨2069,1,99903⟩,⟨41282,2,118979⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t48 (fun _ h => h)
def prior49 : List Block := [⟨648,1,2508⟩,⟨2069,1,99903⟩,⟨57346,2,122883⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t49 (fun _ h => h)
def prior50 : List Block := [⟨648,1,2508⟩,⟨2069,1,99903⟩,⟨57666,2,98499⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t50 (fun _ h => h)
def prior51 : List Block := [⟨648,1,2508⟩,⟨2327,1,112380⟩,⟨8256,2,221184⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t51 (fun _ h => h)
def prior52 : List Block := [⟨648,1,2508⟩,⟨2327,1,112380⟩,⟨24608,2,217136⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t52 (fun _ h => h)
def prior53 : List Block := [⟨648,1,2508⟩,⟨2327,1,112380⟩,⟨49152,2,184320⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT1To53.t53 (fun _ h => h)
def prior54 : List Block := [⟨648,1,2508⟩,⟨2327,1,112380⟩,⟨57408,2,110592⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t54 (fun _ h => h)
def prior55 : List Block := [⟨648,1,2508⟩,⟨2389,1,124671⟩,⟨57346,2,122883⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t55 (fun _ h => h)
def prior56 : List Block := [⟨648,1,2508⟩,⟨8194,2,208899⟩,⟨18453,1,120383⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t56 (fun _ h => h)
def prior57 : List Block := [⟨648,1,2508⟩,⟨8194,2,208899⟩,⟨51541,1,210687⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t57 (fun _ h => h)
def prior58 : List Block := [⟨648,1,2508⟩,⟨8224,2,196656⟩,⟨51479,1,222972⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t58 (fun _ h => h)
def prior59 : List Block := [⟨648,1,2508⟩,⟨8256,2,221184⟩,⟨18453,1,120383⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t59 (fun _ h => h)
def prior60 : List Block := [⟨648,1,2508⟩,⟨8256,2,221184⟩,⟨51479,1,222972⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t60 (fun _ h => h)
def prior61 : List Block := [⟨648,1,2508⟩,⟨8482,2,209139⟩,⟨18453,1,120383⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t61 (fun _ h => h)
def prior62 : List Block := [⟨648,1,2508⟩,⟨8544,2,221424⟩,⟨18453,1,120383⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t62 (fun _ h => h)
def prior63 : List Block := [⟨648,1,2508⟩,⟨10583,1,186108⟩,⟨49152,2,184320⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t63 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.Even.p63
