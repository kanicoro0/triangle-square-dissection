import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L38Data
import PolygonDissection.ExteriorHeavyParts.S2P1L38GroupedN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L38ZEGT57To97
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L38G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior64 : List Block := [⟨264,2,204⟩,⟨704,1,27072⟩,⟨83989,1,99903⟩]
private def next64 : List Block := [⟨172034,2,122883⟩,⟨177186,1,126771⟩]
theorem p64 : CoverBook.AtBlocks record.model prior64 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next64) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨172034,2,122883⟩::prior64) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨177186,1,126771⟩::prior64) (dest:=prior6) (by decide +kernel) p6),(by simp)⟩)⟩)
def prior65 : List Block := [⟨264,2,204⟩,⟨2722,1,16371⟩,⟨24597,1,196671⟩]
theorem p65 : CoverBook.AtBlocks record.model prior65 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t65.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t65 (by exact fun _ h => h))
def prior66 : List Block := [⟨264,2,204⟩,⟨2784,1,28656⟩,⟨24597,1,196671⟩]
theorem p66 : CoverBook.AtBlocks record.model prior66 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t66.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t66 (by exact fun _ h => h))
def prior67 : List Block := [⟨264,2,204⟩,⟨5152,1,3888⟩,⟨26647,1,210492⟩]
theorem p67 : CoverBook.AtBlocks record.model prior67 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t67.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t67 (by exact fun _ h => h))
def prior68 : List Block := [⟨264,2,204⟩,⟨8866,1,211443⟩,⟨116757,1,120383⟩]
theorem p68 : CoverBook.AtBlocks record.model prior68 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t68.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t68 (by exact fun _ h => h))
def prior69 : List Block := [⟨264,2,204⟩,⟨8928,1,223728⟩,⟨116757,1,120383⟩]
private def next69 : List Block := [⟨136194,1,179971⟩]
theorem p69 : CoverBook.AtBlocks record.model prior69 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next69) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨136194,1,179971⟩::prior69) (dest:=prior10) (by decide +kernel) p10),(by simp)⟩)
def prior70 : List Block := [⟨264,2,204⟩,⟨18453,1,1599⟩,⟨230080,1,211392⟩]
theorem p70 : CoverBook.AtBlocks record.model prior70 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t70.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t70 (by exact fun _ h => h))
def prior71 : List Block := [⟨264,2,204⟩,⟨24597,1,196671⟩,⟨33440,1,23024⟩]
theorem p71 : CoverBook.AtBlocks record.model prior71 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t71.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t71 (by exact fun _ h => h))
def prior72 : List Block := [⟨264,2,204⟩,⟨24597,1,196671⟩,⟨199362,1,221123⟩]
private def next72 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p72 : CoverBook.AtBlocks record.model prior72 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next72) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior72) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37920,1,24368⟩::prior72) (dest:=prior12) (by decide +kernel) p12),(by simp)⟩)⟩)
def prior73 : List Block := [⟨264,2,204⟩,⟨24597,1,196671⟩,⟨230018,1,223683⟩]
theorem p73 : CoverBook.AtBlocks record.model prior73 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t73.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t73 (by exact fun _ h => h))
def prior74 : List Block := [⟨264,2,204⟩,⟨24597,1,196671⟩,⟨230080,1,211392⟩]
theorem p74 : CoverBook.AtBlocks record.model prior74 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t74.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t74 (by exact fun _ h => h))
def prior75 : List Block := [⟨264,2,204⟩,⟨24597,1,196671⟩,⟨232098,1,225267⟩]
theorem p75 : CoverBook.AtBlocks record.model prior75 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t75.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t75 (by exact fun _ h => h))
def prior76 : List Block := [⟨264,2,204⟩,⟨24597,1,196671⟩,⟨232130,1,200643⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t76.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t76 (by exact fun _ h => h))
def prior77 : List Block := [⟨264,2,204⟩,⟨24597,1,196671⟩,⟨232160,1,212976⟩]
private def next77 : List Block := [⟨5122,1,16131⟩]
theorem p77 : CoverBook.AtBlocks record.model prior77 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next77) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,16131⟩::prior77) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)
def prior78 : List Block := [⟨264,2,204⟩,⟨26647,1,210492⟩,⟨98976,1,121328⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t78.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t78 (by exact fun _ h => h))
def prior79 : List Block := [⟨264,2,204⟩,⟨26647,1,210492⟩,⟨103456,1,122672⟩]
theorem p79 : CoverBook.AtBlocks record.model prior79 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t79.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t79 (by exact fun _ h => h))
def prior80 : List Block := [⟨264,2,204⟩,⟨26709,1,222783⟩,⟨66178,1,113091⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t80.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t80 (by exact fun _ h => h))
def prior81 : List Block := [⟨264,2,204⟩,⟨26709,1,222783⟩,⟨98976,1,121328⟩]
private def next81 : List Block := [⟨136194,1,179971⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next81) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L38G1x2x4x8.act1 (prior:=⟨136194,1,179971⟩::prior81) (dest:=prior13) (by decide +kernel) p13),(by simp)⟩)
def prior82 : List Block := [⟨264,2,204⟩,⟨26709,1,222783⟩,⟨230018,1,223683⟩]
theorem p82 : CoverBook.AtBlocks record.model prior82 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t82.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t82 (by exact fun _ h => h))
def prior83 : List Block := [⟨264,2,204⟩,⟨33440,1,23024⟩,⟨83989,1,99903⟩]
theorem p83 : CoverBook.AtBlocks record.model prior83 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t83.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t83 (by exact fun _ h => h))
def prior84 : List Block := [⟨264,2,204⟩,⟨51221,1,22079⟩,⟨74434,1,186819⟩]
theorem p84 : CoverBook.AtBlocks record.model prior84 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t84.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t84 (by exact fun _ h => h))
def prior85 : List Block := [⟨264,2,204⟩,⟨51221,1,22079⟩,⟨78914,1,188163⟩]
theorem p85 : CoverBook.AtBlocks record.model prior85 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t85.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t85 (by exact fun _ h => h))
def prior86 : List Block := [⟨264,2,204⟩,⟨51221,1,22079⟩,⟨205506,1,22979⟩]
theorem p86 : CoverBook.AtBlocks record.model prior86 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t86.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t86 (by exact fun _ h => h))
def prior87 : List Block := [⟨264,2,204⟩,⟨51221,1,22079⟩,⟨209986,1,24323⟩]
theorem p87 : CoverBook.AtBlocks record.model prior87 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t87.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t87 (by exact fun _ h => h))
def prior88 : List Block := [⟨264,2,204⟩,⟨57365,1,217151⟩,⟨66178,1,113091⟩]
theorem p88 : CoverBook.AtBlocks record.model prior88 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t88.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t88 (by exact fun _ h => h))
def prior89 : List Block := [⟨264,2,204⟩,⟨57365,1,217151⟩,⟨66240,1,125376⟩]
private def next89 : List Block := [⟨133122,2,177667⟩,⟨136194,1,179971⟩,⟨138274,1,178483⟩]
theorem p89 : CoverBook.AtBlocks record.model prior89 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next89) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨133122,2,177667⟩::prior89) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨136194,1,179971⟩::prior89) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨138274,1,178483⟩::prior89) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)⟩)⟩)
def prior90 : List Block := [⟨264,2,204⟩,⟨57365,1,217151⟩,⟨68258,1,114675⟩]
theorem p90 : CoverBook.AtBlocks record.model prior90 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t90.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t90 (by exact fun _ h => h))
def prior91 : List Block := [⟨264,2,204⟩,⟨57365,1,217151⟩,⟨68320,1,126960⟩]
private def next91 : List Block := [⟨136194,1,179971⟩]
theorem p91 : CoverBook.AtBlocks record.model prior91 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next91) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨136194,1,179971⟩::prior91) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)
def prior92 : List Block := [⟨264,2,204⟩,⟨57365,1,217151⟩,⟨199362,1,221123⟩]
theorem p92 : CoverBook.AtBlocks record.model prior92 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t92.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t92 (by exact fun _ h => h))
def prior93 : List Block := [⟨264,2,204⟩,⟨66178,1,113091⟩,⟨182293,1,185919⟩]
theorem p93 : CoverBook.AtBlocks record.model prior93 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t93.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t93 (by exact fun _ h => h))
def prior94 : List Block := [⟨264,2,204⟩,⟨66240,1,125376⟩,⟨182293,1,185919⟩]
private def next94 : List Block := [⟨8194,2,208899⟩,⟨13346,1,212787⟩]
theorem p94 : CoverBook.AtBlocks record.model prior94 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next94) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,208899⟩::prior94) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13346,1,212787⟩::prior94) (dest:=prior11) (by decide +kernel) p11),(by simp)⟩)⟩)
def prior95 : List Block := [⟨264,2,204⟩,⟨74434,1,186819⟩,⟨149525,1,165439⟩]
theorem p95 : CoverBook.AtBlocks record.model prior95 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L38.ZEGT57To97.t95.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L38.ZEGT57To97.t95 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L38.Grouped.p95
