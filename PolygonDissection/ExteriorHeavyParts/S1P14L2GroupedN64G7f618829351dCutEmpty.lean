import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P14L2Data
import PolygonDissection.ExteriorHeavyParts.S1P14L2GroupedN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S1P14L2GroupedN32G54ccfa872435Cut
import PolygonDissection.ExteriorHeavyParts.S1P14L2ZEGT36To81
import PolygonDissection.ExteriorHeavyParts.S1P14L2ZEGT83To84
import PolygonDissection.ExteriorHeavyParts.SelfS1P14L2G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior64 : List Block := [⟨8648,1,51340⟩,⟨17429,1,831⟩]
theorem p64 : CoverBook.AtBlocks record.model prior64 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t64.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t64 (by exact fun _ h => h))
def prior65 : List Block := [⟨12746,1,42127⟩,⟨17429,1,831⟩]
theorem p65 : CoverBook.AtBlocks record.model prior65 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t65.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t65 (by exact fun _ h => h))
def prior66 : List Block := [⟨16661,1,255⟩,⟨43016,1,48652⟩]
theorem p66 : CoverBook.AtBlocks record.model prior66 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t66.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t66 (by exact fun _ h => h))
def prior67 : List Block := [⟨16661,1,255⟩,⟨44042,1,56591⟩]
theorem p67 : CoverBook.AtBlocks record.model prior67 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t67.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t67 (by exact fun _ h => h))
def prior68 : List Block := [⟨16661,1,255⟩,⟨44098,1,7427⟩]
theorem p68 : CoverBook.AtBlocks record.model prior68 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t68.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t68 (by exact fun _ h => h))
def prior69 : List Block := [⟨16661,1,255⟩,⟨44104,1,32012⟩]
theorem p69 : CoverBook.AtBlocks record.model prior69 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t69.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t69 (by exact fun _ h => h))
def prior70 : List Block := [⟨16661,1,255⟩,⟨47144,1,45628⟩]
theorem p70 : CoverBook.AtBlocks record.model prior70 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t70.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t70 (by exact fun _ h => h))
def prior71 : List Block := [⟨16661,1,255⟩,⟨48170,1,53567⟩]
theorem p71 : CoverBook.AtBlocks record.model prior71 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t71.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t71 (by exact fun _ h => h))
def prior72 : List Block := [⟨16661,1,255⟩,⟨48202,1,4367⟩]
theorem p72 : CoverBook.AtBlocks record.model prior72 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t72.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t72 (by exact fun _ h => h))
def prior73 : List Block := [⟨16661,1,255⟩,⟨48232,1,28988⟩]
theorem p73 : CoverBook.AtBlocks record.model prior73 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t73.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t73 (by exact fun _ h => h))
def prior74 : List Block := [⟨17429,1,831⟩,⟨41090,1,51267⟩]
theorem p74 : CoverBook.AtBlocks record.model prior74 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t74.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t74 (by exact fun _ h => h))
def prior75 : List Block := [⟨17429,1,831⟩,⟨41152,1,26688⟩]
private def next75 : List Block := [⟨4362,2,27855⟩,⟨4386,2,27891⟩,⟨4392,2,3324⟩]
theorem p75 : CoverBook.AtBlocks record.model prior75 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next75) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4362,2,27855⟩::prior75) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act2 (prior:=⟨4386,2,27891⟩::prior75) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4392,2,3324⟩::prior75) (dest:=prior35) (by decide +kernel) p35),(by simp)⟩)⟩)⟩)
def prior76 : List Block := [⟨17429,1,831⟩,⟨41384,1,43196⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t76.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t76 (by exact fun _ h => h))
def prior77 : List Block := [⟨17429,1,831⟩,⟨45482,1,50367⟩]
theorem p77 : CoverBook.AtBlocks record.model prior77 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t77.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t77 (by exact fun _ h => h))
def prior78 : List Block := [⟨17429,1,831⟩,⟨45514,1,1167⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t78.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t78 (by exact fun _ h => h))
def prior79 : List Block := [⟨17429,1,831⟩,⟨45544,1,25788⟩]
theorem p79 : CoverBook.AtBlocks record.model prior79 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t79.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t79 (by exact fun _ h => h))
def prior80 : List Block := [⟨17693,1,1011⟩,⟨32768,2,40960⟩]
private def next80 : List Block := [⟨8736,1,6576⟩,⟨12866,1,46467⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 9)) (next:=next80) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L2G1x2.act1 SelfS1P14L2G1x2.act2) (prior:=⟨8736,1,6576⟩::prior80) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨12866,1,46467⟩::prior80) (dest:=prior32) (by decide +kernel) p32),(by simp)⟩)⟩)
def prior81 : List Block := [⟨17693,1,1011⟩,⟨36896,2,44080⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT36To81.t81.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT36To81.t81 (by exact fun _ h => h))
def prior82 : List Block := [⟨20765,1,3315⟩,⟨32768,2,40960⟩]
private def next82 : List Block := [⟨1730,1,45763⟩,⟨3266,1,46403⟩,⟨9410,1,43843⟩,⟨9794,1,47747⟩,⟨11330,1,48387⟩]
theorem p82 : CoverBook.AtBlocks record.model prior82 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next82) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1730,1,45763⟩::prior82) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨3266,1,46403⟩::prior82) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9410,1,43843⟩::prior82) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨9794,1,47747⟩::prior82) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨11330,1,48387⟩::prior82) (dest:=prior29) (by decide +kernel) p29),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior83 : List Block := [⟨20765,1,3315⟩,⟨33824,2,41776⟩]
theorem p83 : CoverBook.AtBlocks record.model prior83 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT83To84.t83.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT83To84.t83 (by exact fun _ h => h))
def prior84 : List Block := [⟨21821,1,4035⟩,⟨32768,2,40960⟩]
theorem p84 : CoverBook.AtBlocks record.model prior84 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P14L2.ZEGT83To84.t84.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P14L2.ZEGT83To84.t84 (by exact fun _ h => h))
def prior85 : List Block := [⟨16661,1,255⟩]
private def next85 : List Block := [⟨10242,1,32259⟩,⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨10304,1,56832⟩,⟨11330,1,48387⟩,⟨14346,1,29199⟩,⟨14370,1,29235⟩,⟨14376,1,4668⟩,⟨14408,1,53772⟩,⟨14432,1,53808⟩,⟨15434,1,45327⟩,⟨15458,1,45363⟩,⟨43016,1,48652⟩,⟨43040,1,48688⟩,⟨44042,1,56591⟩,⟨44066,1,56627⟩,⟨44098,1,7427⟩,⟨44104,1,32012⟩,⟨44128,1,32048⟩,⟨47144,1,45628⟩,⟨48170,1,53567⟩,⟨48202,1,4367⟩,⟨48226,1,4403⟩,⟨48232,1,28988⟩]
theorem p85 : CoverBook.AtBlocks record.model prior85 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next85) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨10242,1,32259⟩::prior85) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨10248,1,7692⟩::prior85) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L2G1x2.act1 SelfS1P14L2G1x2.act2) (prior:=⟨10272,1,7728⟩::prior85) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨10304,1,56832⟩::prior85) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨11330,1,48387⟩::prior85) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨14346,1,29199⟩::prior85) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L2G1x2.act1 SelfS1P14L2G1x2.act2) (prior:=⟨14370,1,29235⟩::prior85) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨14376,1,4668⟩::prior85) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨14408,1,53772⟩::prior85) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L2G1x2.act1 SelfS1P14L2G1x2.act2) (prior:=⟨14432,1,53808⟩::prior85) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨15434,1,45327⟩::prior85) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L2G1x2.act1 SelfS1P14L2G1x2.act2) (prior:=⟨15458,1,45363⟩::prior85) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43016,1,48652⟩::prior85) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act2 (prior:=⟨43040,1,48688⟩::prior85) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨44042,1,56591⟩::prior85) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act2 (prior:=⟨44066,1,56627⟩::prior85) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨44098,1,7427⟩::prior85) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨44104,1,32012⟩::prior85) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act2 (prior:=⟨44128,1,32048⟩::prior85) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨47144,1,45628⟩::prior85) (dest:=prior70) (by decide +kernel) p70),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨48170,1,53567⟩::prior85) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨48202,1,4367⟩::prior85) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act2 (prior:=⟨48226,1,4403⟩::prior85) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨48232,1,28988⟩::prior85) (dest:=prior73) (by decide +kernel) p73),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior86 : List Block := [⟨17429,1,831⟩]
private def next86 : List Block := [⟨8586,1,26767⟩,⟨8610,1,26803⟩,⟨8616,1,2236⟩,⟨8648,1,51340⟩,⟨8672,1,51376⟩,⟨12426,1,25679⟩,⟨12450,1,25715⟩,⟨12456,1,1148⟩,⟨12488,1,50252⟩,⟨12512,1,50288⟩,⟨12746,1,42127⟩,⟨12770,1,42163⟩,⟨41090,1,51267⟩,⟨41152,1,26688⟩,⟨41384,1,43196⟩,⟨45224,1,42108⟩,⟨45482,1,50367⟩,⟨45514,1,1167⟩,⟨45538,1,1203⟩,⟨45544,1,25788⟩]
theorem p86 : CoverBook.AtBlocks record.model prior86 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next86) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8586,1,26767⟩::prior86) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act2 (prior:=⟨8610,1,26803⟩::prior86) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8616,1,2236⟩::prior86) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8648,1,51340⟩::prior86) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act2 (prior:=⟨8672,1,51376⟩::prior86) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨12426,1,25679⟩::prior86) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L2G1x2.act1 SelfS1P14L2G1x2.act2) (prior:=⟨12450,1,25715⟩::prior86) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨12456,1,1148⟩::prior86) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨12488,1,50252⟩::prior86) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L2G1x2.act1 SelfS1P14L2G1x2.act2) (prior:=⟨12512,1,50288⟩::prior86) (dest:=prior64) (by decide +kernel) p64),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨12746,1,42127⟩::prior86) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act2 (prior:=⟨12770,1,42163⟩::prior86) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41090,1,51267⟩::prior86) (dest:=prior74) (by decide +kernel) p74),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41152,1,26688⟩::prior86) (dest:=prior75) (by decide +kernel) p75),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41384,1,43196⟩::prior86) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨45224,1,42108⟩::prior86) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨45482,1,50367⟩::prior86) (dest:=prior77) (by decide +kernel) p77),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨45514,1,1167⟩::prior86) (dest:=prior78) (by decide +kernel) p78),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act2 (prior:=⟨45538,1,1203⟩::prior86) (dest:=prior78) (by decide +kernel) p78),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨45544,1,25788⟩::prior86) (dest:=prior79) (by decide +kernel) p79),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior87 : List Block := [⟨17687,1,25596⟩]
private def next87 : List Block := [⟨4104,2,3084⟩,⟨4128,2,3120⟩]
theorem p87 : CoverBook.AtBlocks record.model prior87 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next87) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨4104,2,3084⟩::prior87) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L2G1x2.act1 SelfS1P14L2G1x2.act2) (prior:=⟨4128,2,3120⟩::prior87) (dest:=prior38) (by decide +kernel) p38),(by simp)⟩)⟩)
def prior88 : List Block := [⟨17693,1,1011⟩]
private def next88 : List Block := [⟨4098,2,27651⟩,⟨4128,2,3120⟩,⟨4160,2,52224⟩,⟨32768,2,40960⟩,⟨36896,2,44080⟩]
theorem p88 : CoverBook.AtBlocks record.model prior88 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next88) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨4098,2,27651⟩::prior88) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L2G1x2.act1 SelfS1P14L2G1x2.act2) (prior:=⟨4128,2,3120⟩::prior88) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨4160,2,52224⟩::prior88) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,40960⟩::prior88) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨36896,2,44080⟩::prior88) (dest:=prior81) (by decide +kernel) p81),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior89 : List Block := [⟨17749,1,50175⟩]
private def next89 : List Block := [⟨4104,2,3084⟩,⟨4128,2,3120⟩]
theorem p89 : CoverBook.AtBlocks record.model prior89 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next89) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act1 (prior:=⟨4104,2,3084⟩::prior89) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P14L2G1x2.act1 SelfS1P14L2G1x2.act2) (prior:=⟨4128,2,3120⟩::prior89) (dest:=prior40) (by decide +kernel) p40),(by simp)⟩)⟩)
def prior90 : List Block := [⟨20759,1,27900⟩]
private def next90 : List Block := [⟨1032,2,780⟩,⟨1056,2,816⟩]
theorem p90 : CoverBook.AtBlocks record.model prior90 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next90) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1032,2,780⟩::prior90) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act2 (prior:=⟨1056,2,816⟩::prior90) (dest:=prior52) (by decide +kernel) p52),(by simp)⟩)⟩)
def prior91 : List Block := [⟨20765,1,3315⟩]
private def next91 : List Block := [⟨1026,2,25347⟩,⟨1056,2,816⟩,⟨1088,2,49920⟩,⟨32768,2,40960⟩,⟨33824,2,41776⟩]
theorem p91 : CoverBook.AtBlocks record.model prior91 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next91) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1026,2,25347⟩::prior91) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act2 (prior:=⟨1056,2,816⟩::prior91) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1088,2,49920⟩::prior91) (dest:=prior57) (by decide +kernel) p57),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,40960⟩::prior91) (dest:=prior82) (by decide +kernel) p82),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33824,2,41776⟩::prior91) (dest:=prior83) (by decide +kernel) p83),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior92 : List Block := [⟨20821,1,52479⟩]
private def next92 : List Block := [⟨1032,2,780⟩,⟨1056,2,816⟩]
theorem p92 : CoverBook.AtBlocks record.model prior92 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next92) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1032,2,780⟩::prior92) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P14L2G1x2.act2 (prior:=⟨1056,2,816⟩::prior92) (dest:=prior54) (by decide +kernel) p54),(by simp)⟩)⟩)
def prior93 : List Block := [⟨21791,1,28656⟩]
private def next93 : List Block := []
theorem p93 : CoverBook.AtBlocks record.model prior93 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next93) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next93] at h)
def prior94 : List Block := [⟨21821,1,4035⟩]
private def next94 : List Block := [⟨32768,2,40960⟩]
theorem p94 : CoverBook.AtBlocks record.model prior94 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next94) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,40960⟩::prior94) (dest:=prior84) (by decide +kernel) p84),(by simp)⟩)
def prior95 : List Block := [⟨21853,1,53235⟩]
private def next95 : List Block := []
theorem p95 : CoverBook.AtBlocks record.model prior95 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next95) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next95] at h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P14L2.Grouped.p95
