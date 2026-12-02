import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P22L12Data
import PolygonDissection.ExteriorHeavyParts.S1P22L12TernaryN0G02631793446bCutLocal
import PolygonDissection.ExteriorHeavyParts.S1P22L12TernaryN32G54ccfa872435CutLocal
import PolygonDissection.ExteriorHeavyParts.S1P22L12YZEGT64To116
import PolygonDissection.ExteriorHeavyParts.SelfS1P22L12G1x2x4x8
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.Ternary
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior64 : List Block := [⟨8850,1,54171⟩,⟨33028,2,24966⟩,⟨84009,1,44157⟩]
theorem p64 : CoverBook.AtBlocks record.model prior64 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t64 (fun _ h => h)
def prior65 : List Block := [⟨8852,1,54174⟩,⟨33026,2,24963⟩,⟨84009,1,44157⟩]
theorem p65 : CoverBook.AtBlocks record.model prior65 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t65 (fun _ h => h)
def prior66 : List Block := [⟨9364,1,54942⟩,⟨16681,1,509⟩,⟨34880,2,27744⟩]
theorem p66 : CoverBook.AtBlocks record.model prior66 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t66 (fun _ h => h)
def prior67 : List Block := [⟨9424,1,55032⟩,⟨33026,2,24963⟩,⟨84009,1,44157⟩]
theorem p67 : CoverBook.AtBlocks record.model prior67 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t67 (fun _ h => h)
def prior68 : List Block := [⟨16681,1,509⟩,⟨33922,1,30339⟩,⟨67600,2,44056⟩]
theorem p68 : CoverBook.AtBlocks record.model prior68 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t68 (fun _ h => h)
def prior69 : List Block := [⟨16681,1,509⟩,⟨34832,2,27672⟩,⟨74374,1,29573⟩]
theorem p69 : CoverBook.AtBlocks record.model prior69 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t69 (fun _ h => h)
def prior70 : List Block := [⟨16681,1,509⟩,⟨34832,2,27672⟩,⟨78854,1,32261⟩]
theorem p70 : CoverBook.AtBlocks record.model prior70 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t70 (fun _ h => h)
def prior71 : List Block := [⟨24617,1,49277⟩,⟨33026,2,24963⟩,⟨66180,1,45958⟩]
theorem p71 : CoverBook.AtBlocks record.model prior71 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t71 (fun _ h => h)
def prior72 : List Block := [⟨24617,1,49277⟩,⟨33026,2,24963⟩,⟨68244,1,49054⟩]
theorem p72 : CoverBook.AtBlocks record.model prior72 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t72 (fun _ h => h)
def prior73 : List Block := [⟨24617,1,49277⟩,⟨33026,2,24963⟩,⟨68292,1,49126⟩]
theorem p73 : CoverBook.AtBlocks record.model prior73 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t73 (fun _ h => h)
def prior74 : List Block := [⟨24889,1,49637⟩,⟨33984,1,30432⟩,⟨67586,2,44035⟩]
theorem p74 : CoverBook.AtBlocks record.model prior74 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t74 (fun _ h => h)
def prior75 : List Block := [⟨24889,1,49637⟩,⟨33984,1,30432⟩,⟨67588,2,44038⟩]
theorem p75 : CoverBook.AtBlocks record.model prior75 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t75 (fun _ h => h)
def prior76 : List Block := [⟨272,2,408⟩,⟨18473,1,3197⟩]
private def next76 : List Block := [⟨704,1,5088⟩,⟨33472,1,29664⟩,⟨41606,1,45957⟩,⟨66240,1,46048⟩,⟨74374,1,29573⟩,⟨107142,1,4997⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next76) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨704,1,5088⟩::prior76) (dest:=prior0) (by decide +kernel) p0),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33472,1,29664⟩::prior76) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨41606,1,45957⟩::prior76) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66240,1,46048⟩::prior76) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨74374,1,29573⟩::prior76) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨107142,1,4997⟩::prior76) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior77 : List Block := [⟨272,2,408⟩,⟨24617,1,49277⟩]
private def next77 : List Block := [⟨704,1,5088⟩,⟨33410,1,29571⟩,⟨33412,1,29574⟩,⟨35522,1,32739⟩,⟨35524,1,32742⟩,⟨66178,1,45955⟩,⟨66180,1,45958⟩,⟨68290,1,49123⟩,⟨68292,1,49126⟩,⟨100998,1,57221⟩]
theorem p77 : CoverBook.AtBlocks record.model prior77 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next77) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨704,1,5088⟩::prior77) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33410,1,29571⟩::prior77) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33412,1,29574⟩::prior77) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨35522,1,32739⟩::prior77) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨35524,1,32742⟩::prior77) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66178,1,45955⟩::prior77) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66180,1,45958⟩::prior77) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨68290,1,49123⟩::prior77) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨68292,1,49126⟩::prior77) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨100998,1,57221⟩::prior77) (dest:=prior12) (by decide +kernel) p12),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior78 : List Block := [⟨272,2,408⟩,⟨26729,1,52253⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t78 (fun _ h => h)
def prior79 : List Block := [⟨272,2,408⟩,⟨51241,1,27773⟩]
private def next79 : List Block := [⟨704,1,5088⟩,⟨8898,1,54243⟩,⟨8900,1,54246⟩,⟨66178,1,45955⟩,⟨66180,1,45958⟩,⟨74374,1,29573⟩]
theorem p79 : CoverBook.AtBlocks record.model prior79 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next79) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨704,1,5088⟩::prior79) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8898,1,54243⟩::prior79) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨8900,1,54246⟩::prior79) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66178,1,45955⟩::prior79) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66180,1,45958⟩::prior79) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨74374,1,29573⟩::prior79) (dest:=prior15) (by decide +kernel) p15),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior80 : List Block := [⟨642,1,4995⟩,⟨59437,1,44155⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t80 (fun _ h => h)
def prior81 : List Block := [⟨642,1,4995⟩,⟨124973,1,3195⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t81 (fun _ h => h)
def prior82 : List Block := [⟨656,1,5016⟩,⟨59435,1,44158⟩]
theorem p82 : CoverBook.AtBlocks record.model prior82 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t82 (fun _ h => h)
def prior83 : List Block := [⟨656,1,5016⟩,⟨59437,1,44155⟩]
theorem p83 : CoverBook.AtBlocks record.model prior83 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t83 (fun _ h => h)
def prior84 : List Block := [⟨656,1,5016⟩,⟨124971,1,3198⟩]
theorem p84 : CoverBook.AtBlocks record.model prior84 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t84 (fun _ h => h)
def prior85 : List Block := [⟨656,1,5016⟩,⟨124973,1,3195⟩]
theorem p85 : CoverBook.AtBlocks record.model prior85 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t85 (fun _ h => h)
def prior86 : List Block := [⟨914,1,4635⟩,⟨59437,1,44155⟩]
theorem p86 : CoverBook.AtBlocks record.model prior86 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t86 (fun _ h => h)
def prior87 : List Block := [⟨914,1,4635⟩,⟨124973,1,3195⟩]
theorem p87 : CoverBook.AtBlocks record.model prior87 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t87 (fun _ h => h)
def prior88 : List Block := [⟨916,1,4638⟩,⟨59435,1,44158⟩]
theorem p88 : CoverBook.AtBlocks record.model prior88 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t88 (fun _ h => h)
def prior89 : List Block := [⟨916,1,4638⟩,⟨124971,1,3198⟩]
theorem p89 : CoverBook.AtBlocks record.model prior89 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t89 (fun _ h => h)
def prior90 : List Block := [⟨976,1,4728⟩,⟨59435,1,44158⟩]
theorem p90 : CoverBook.AtBlocks record.model prior90 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t90 (fun _ h => h)
def prior91 : List Block := [⟨976,1,4728⟩,⟨124971,1,3198⟩]
theorem p91 : CoverBook.AtBlocks record.model prior91 :=
  CoverBook.atBlocks_of_partition HeavyS1P22L12.YZEGT64To116.t91 (fun _ h => h)
def prior92 : List Block := [⟨2384,2,3576⟩,⟨24617,1,49277⟩]
private def next92 : List Block := [⟨33410,1,29571⟩,⟨33922,1,30339⟩,⟨37378,1,31491⟩,⟨37890,1,32259⟩,⟨66178,1,45955⟩,⟨66690,1,46723⟩,⟨70146,1,47875⟩,⟨70658,1,48643⟩]
theorem p92 : CoverBook.AtBlocks record.model prior92 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next92) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33410,1,29571⟩::prior92) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨33922,1,30339⟩::prior92) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act2 (prior:=⟨37378,1,31491⟩::prior92) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act4 (prior:=⟨37890,1,32259⟩::prior92) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66178,1,45955⟩::prior92) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66690,1,46723⟩::prior92) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act1 SelfS1P22L12G1x2x4x8.act2) (prior:=⟨70146,1,47875⟩::prior92) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act1 SelfS1P22L12G1x2x4x8.act4) (prior:=⟨70658,1,48643⟩::prior92) (dest:=prior46) (by decide +kernel) p46),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior93 : List Block := [⟨8194,2,49155⟩,⟨49449,1,25085⟩]
private def next93 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩,⟨2768,1,8184⟩,⟨66180,1,45958⟩,⟨68244,1,49054⟩,⟨68292,1,49126⟩]
theorem p93 : CoverBook.AtBlocks record.model prior93 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next93) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨656,1,5016⟩::prior93) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act8 (prior:=⟨704,1,5088⟩::prior93) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨2768,1,8184⟩::prior93) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66180,1,45958⟩::prior93) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨68244,1,49054⟩::prior93) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨68292,1,49126⟩::prior93) (dest:=prior56) (by decide +kernel) p56),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior94 : List Block := [⟨8194,2,49155⟩,⟨51513,1,28133⟩]
private def next94 : List Block := [⟨66180,1,45958⟩,⟨66692,1,46726⟩,⟨70148,1,47878⟩,⟨70660,1,48646⟩]
theorem p94 : CoverBook.AtBlocks record.model prior94 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next94) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66180,1,45958⟩::prior94) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66692,1,46726⟩::prior94) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act1 SelfS1P22L12G1x2x4x8.act2) (prior:=⟨70148,1,47878⟩::prior94) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act1 SelfS1P22L12G1x2x4x8.act4) (prior:=⟨70660,1,48646⟩::prior94) (dest:=prior51) (by decide +kernel) p51),(by simp)⟩)⟩)⟩)⟩)
def prior95 : List Block := [⟨8194,2,49155⟩,⟨51561,1,28061⟩]
private def next95 : List Block := [⟨66180,1,45958⟩,⟨66692,1,46726⟩,⟨70148,1,47878⟩,⟨70660,1,48646⟩]
theorem p95 : CoverBook.AtBlocks record.model prior95 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next95) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66180,1,45958⟩::prior95) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L12G1x2x4x8.act1 (prior:=⟨66692,1,46726⟩::prior95) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act1 SelfS1P22L12G1x2x4x8.act2) (prior:=⟨70148,1,47878⟩::prior95) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L12G1x2x4x8.act1 SelfS1P22L12G1x2x4x8.act4) (prior:=⟨70660,1,48646⟩::prior95) (dest:=prior52) (by decide +kernel) p52),(by simp)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.Ternary
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L12.Ternary.p95
