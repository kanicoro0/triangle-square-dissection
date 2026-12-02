import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P4L12Data
import PolygonDissection.ExteriorHeavyParts.S1P4L12GroupedN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S1P4L12ZEGT1To33
import PolygonDissection.ExteriorHeavyParts.S1P4L12ZEGT34To77
import PolygonDissection.ExteriorHeavyParts.SelfS1P4L12G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L12.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨14346,1,4623⟩,⟨16661,1,255⟩,⟨32768,2,24576⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT1To33.t32.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT1To33.t32 (by exact fun _ h => h))
def prior33 : List Block := [⟨14346,1,4623⟩,⟨33056,2,24816⟩,⟨82453,1,41407⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT1To33.t33.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT1To33.t33 (by exact fun _ h => h))
def prior34 : List Block := [⟨16661,1,255⟩,⟨32768,2,24576⟩,⟨74434,1,27075⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t34 (by exact fun _ h => h))
def prior35 : List Block := [⟨16661,1,255⟩,⟨32768,2,24576⟩,⟨78914,1,30467⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t35.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t35 (by exact fun _ h => h))
def prior36 : List Block := [⟨16661,1,255⟩,⟨34498,1,45763⟩,⟨69640,2,44044⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t36.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t36 (by exact fun _ h => h))
def prior37 : List Block := [⟨16661,1,255⟩,⟨35466,1,30671⟩,⟨69664,2,44080⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t37 (by exact fun _ h => h))
def prior38 : List Block := [⟨16661,1,255⟩,⟨36866,2,27651⟩,⟨74760,1,47884⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t38.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t38 (by exact fun _ h => h))
def prior39 : List Block := [⟨20759,1,3324⟩,⟨32768,2,24576⟩,⟨67272,1,29388⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t39 (by exact fun _ h => h))
def prior40 : List Block := [⟨20759,1,3324⟩,⟨32768,2,24576⟩,⟨73920,1,26688⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t40.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t40 (by exact fun _ h => h))
def prior41 : List Block := [⟨20759,1,3324⟩,⟨32768,2,24576⟩,⟨75336,1,31372⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t41.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t41 (by exact fun _ h => h))
def prior42 : List Block := [⟨20821,1,52479⟩,⟨33282,2,24963⟩,⟨66696,1,45900⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t42.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t42 (by exact fun _ h => h))
def prior43 : List Block := [⟨258,2,195⟩,⟨53269,1,27711⟩]
private def next43 : List Block := [⟨2760,1,55244⟩,⟨2784,1,55280⟩,⟨67272,1,29388⟩,⟨67296,1,29424⟩,⟨68264,1,47100⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next43) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2760,1,55244⟩::prior43) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act4 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨2784,1,55280⟩::prior43) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act1 (prior:=⟨67272,1,29388⟩::prior43) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act4) SelfS1P4L12G1x2x4x8.act8) (prior:=⟨67296,1,29424⟩::prior43) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act1 (prior:=⟨68264,1,47100⟩::prior43) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior44 : List Block := [⟨320,2,49344⟩,⟨49685,1,25023⟩]
private def next44 : List Block := [⟨10242,1,7683⟩,⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨14346,1,4623⟩,⟨14370,1,4659⟩,⟨14376,1,4668⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next44) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10242,1,7683⟩::prior44) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act8 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨10248,1,7692⟩::prior44) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act4 (prior:=⟨10272,1,7728⟩::prior44) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨14346,1,4623⟩::prior44) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act8 (prior:=⟨14370,1,4659⟩::prior44) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act4 (prior:=⟨14376,1,4668⟩::prior44) (dest:=prior5) (by decide +kernel) p5),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior45 : List Block := [⟨320,2,49344⟩,⟨53783,1,28092⟩]
private def next45 : List Block := [⟨66696,1,45900⟩,⟨66720,1,45936⟩,⟨67720,1,46668⟩,⟨67744,1,46704⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next45) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act8) SelfS1P4L12G1x2x4x8.act4) (prior:=⟨66696,1,45900⟩::prior45) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨66720,1,45936⟩::prior45) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act8) SelfS1P4L12G1x2x4x8.act4) (prior:=⟨67720,1,46668⟩::prior45) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨67744,1,46704⟩::prior45) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)⟩)⟩)⟩)
def prior46 : List Block := [⟨1154,1,4931⟩,⟨20501,1,3135⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t46.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t46 (by exact fun _ h => h))
def prior47 : List Block := [⟨1216,1,54080⟩,⟨20501,1,3135⟩]
private def next47 : List Block := [⟨33026,2,24771⟩,⟨33032,2,24780⟩,⟨33056,2,24816⟩,⟨33282,2,24963⟩,⟨33288,2,24972⟩,⟨33312,2,25008⟩,⟨65794,2,41155⟩,⟨65800,2,41164⟩,⟨65824,2,41200⟩,⟨66050,2,41347⟩,⟨66056,2,41356⟩,⟨66080,2,41392⟩,⟨99082,2,49487⟩,⟨99106,2,49523⟩,⟨99112,2,49532⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next47) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33026,2,24771⟩::prior47) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act8 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨33032,2,24780⟩::prior47) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act4 (prior:=⟨33056,2,24816⟩::prior47) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act2 (prior:=⟨33282,2,24963⟩::prior47) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P4L12G1x2x4x8.act2 SelfS1P4L12G1x2x4x8.act8) SelfS1P4L12G1x2x4x8.act8) (prior:=⟨33288,2,24972⟩::prior47) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act2 SelfS1P4L12G1x2x4x8.act4) (prior:=⟨33312,2,25008⟩::prior47) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act1 (prior:=⟨65794,2,41155⟩::prior47) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act8) SelfS1P4L12G1x2x4x8.act8) (prior:=⟨65800,2,41164⟩::prior47) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act4) (prior:=⟨65824,2,41200⟩::prior47) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act2) (prior:=⟨66050,2,41347⟩::prior47) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act2) SelfS1P4L12G1x2x4x8.act8) SelfS1P4L12G1x2x4x8.act8) (prior:=⟨66056,2,41356⟩::prior47) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act2) SelfS1P4L12G1x2x4x8.act4) (prior:=⟨66080,2,41392⟩::prior47) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨99082,2,49487⟩::prior47) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act8 (prior:=⟨99106,2,49523⟩::prior47) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act4 (prior:=⟨99112,2,49532⟩::prior47) (dest:=prior11) (by decide +kernel) p11),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior48 : List Block := [⟨4098,2,3075⟩,⟨16661,1,255⟩]
private def next48 : List Block := [⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨10304,1,56832⟩,⟨43016,1,32268⟩,⟨43040,1,32304⟩,⟨75784,1,48652⟩,⟨75808,1,48688⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next48) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior48) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act4 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨10272,1,7728⟩::prior48) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10304,1,56832⟩::prior48) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43016,1,32268⟩::prior48) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act4 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨43040,1,32304⟩::prior48) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act1 (prior:=⟨75784,1,48652⟩::prior48) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act4) SelfS1P4L12G1x2x4x8.act8) (prior:=⟨75808,1,48688⟩::prior48) (dest:=prior22) (by decide +kernel) p22),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior49 : List Block := [⟨4098,2,3075⟩,⟨49429,1,24831⟩]
private def next49 : List Block := [⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨10824,1,57228⟩,⟨10848,1,57264⟩,⟨76328,1,49084⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next49) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior49) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act4 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨10272,1,7728⟩::prior49) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act2 (prior:=⟨10824,1,57228⟩::prior49) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P4L12G1x2x4x8.act2 SelfS1P4L12G1x2x4x8.act4) SelfS1P4L12G1x2x4x8.act8) (prior:=⟨10848,1,57264⟩::prior49) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act2) (prior:=⟨76328,1,49084⟩::prior49) (dest:=prior23) (by decide +kernel) p23),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior50 : List Block := [⟨4160,2,52224⟩,⟨16661,1,255⟩]
private def next50 : List Block := [⟨10242,1,7683⟩,⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨41986,1,31491⟩,⟨41992,1,31500⟩,⟨42016,1,31536⟩,⟨74754,1,47875⟩,⟨74760,1,47884⟩,⟨74784,1,47920⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 13)) (next:=next50) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10242,1,7683⟩::prior50) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act8 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨10248,1,7692⟩::prior50) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act4 (prior:=⟨10272,1,7728⟩::prior50) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41986,1,31491⟩::prior50) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act8 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨41992,1,31500⟩::prior50) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act4 (prior:=⟨42016,1,31536⟩::prior50) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act1 (prior:=⟨74754,1,47875⟩::prior50) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act8) SelfS1P4L12G1x2x4x8.act8) (prior:=⟨74760,1,47884⟩::prior50) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act4) (prior:=⟨74784,1,47920⟩::prior50) (dest:=prior25) (by decide +kernel) p25),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior51 : List Block := [⟨4418,2,52419⟩,⟨49685,1,25023⟩]
private def next51 : List Block := [⟨2184,1,5708⟩,⟨2208,1,5744⟩,⟨10248,1,7692⟩,⟨10272,1,7728⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 11)) (next:=next51) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act8 SelfS1P4L12G1x2x4x8.act4) (prior:=⟨2184,1,5708⟩::prior51) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act8 (prior:=⟨2208,1,5744⟩::prior51) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10248,1,7692⟩::prior51) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act4 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨10272,1,7728⟩::prior51) (dest:=prior26) (by decide +kernel) p26),(by simp)⟩)⟩)⟩)⟩)
def prior52 : List Block := [⟨10242,1,7683⟩,⟨50005,1,41343⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t52.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t52 (by exact fun _ h => h))
def prior53 : List Block := [⟨10242,1,7683⟩,⟨115485,1,49523⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t53.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t53 (by exact fun _ h => h))
def prior54 : List Block := [⟨10242,1,7683⟩,⟨115541,1,383⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t54.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t54 (by exact fun _ h => h))
def prior55 : List Block := [⟨10304,1,56832⟩,⟨115479,1,49532⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t55.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t55 (by exact fun _ h => h))
def prior56 : List Block := [⟨14346,1,4623⟩,⟨50005,1,41343⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t56.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t56 (by exact fun _ h => h))
def prior57 : List Block := [⟨14346,1,4623⟩,⟨115509,1,49487⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t57.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t57 (by exact fun _ h => h))
def prior58 : List Block := [⟨14346,1,4623⟩,⟨115541,1,383⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t58.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t58 (by exact fun _ h => h))
def prior59 : List Block := [⟨14402,1,53763⟩,⟨115485,1,49523⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t59.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t59 (by exact fun _ h => h))
def prior60 : List Block := [⟨16661,1,255⟩,⟨32768,2,24576⟩]
private def next60 : List Block := [⟨9218,1,6915⟩,⟨9224,1,6924⟩,⟨9248,1,6960⟩,⟨10242,1,7683⟩,⟨10248,1,7692⟩,⟨10272,1,7728⟩,⟨12970,1,1535⟩,⟨14346,1,4623⟩,⟨14370,1,4659⟩,⟨14376,1,4668⟩,⟨74434,1,27075⟩,⟨74440,1,27084⟩,⟨74464,1,27120⟩,⟨78914,1,30467⟩,⟨78920,1,30476⟩,⟨78944,1,30512⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 13)) (next:=next60) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act2 (prior:=⟨9218,1,6915⟩::prior60) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P4L12G1x2x4x8.act2 SelfS1P4L12G1x2x4x8.act8) SelfS1P4L12G1x2x4x8.act8) (prior:=⟨9224,1,6924⟩::prior60) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act2 SelfS1P4L12G1x2x4x8.act4) (prior:=⟨9248,1,6960⟩::prior60) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10242,1,7683⟩::prior60) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act8 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨10248,1,7692⟩::prior60) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act4 (prior:=⟨10272,1,7728⟩::prior60) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act2 (prior:=⟨12970,1,1535⟩::prior60) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨14346,1,4623⟩::prior60) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act8 (prior:=⟨14370,1,4659⟩::prior60) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act4 (prior:=⟨14376,1,4668⟩::prior60) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨74434,1,27075⟩::prior60) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act8 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨74440,1,27084⟩::prior60) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act4 (prior:=⟨74464,1,27120⟩::prior60) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨78914,1,30467⟩::prior60) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act8 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨78920,1,30476⟩::prior60) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P4L12G1x2x4x8.act4 (prior:=⟨78944,1,30512⟩::prior60) (dest:=prior35) (by decide +kernel) p35),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior61 : List Block := [⟨16661,1,255⟩,⟨36866,2,27651⟩]
private def next61 : List Block := [⟨67272,1,29388⟩,⟨67296,1,29424⟩,⟨68264,1,47100⟩,⟨74760,1,47884⟩,⟨74784,1,47920⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 16)) (next:=next61) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act8) SelfS1P4L12G1x2x4x8.act4) (prior:=⟨67272,1,29388⟩::prior61) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨67296,1,29424⟩::prior61) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act1 SelfS1P4L12G1x2x4x8.act4) (prior:=⟨68264,1,47100⟩::prior61) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨74760,1,47884⟩::prior61) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P4L12G1x2x4x8.act4 SelfS1P4L12G1x2x4x8.act8) (prior:=⟨74784,1,47920⟩::prior61) (dest:=prior38) (by decide +kernel) p38),(by simp)⟩)⟩)⟩)⟩)⟩)
def prior62 : List Block := [⟨20501,1,3135⟩,⟨33922,1,29507⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t62.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t62 (by exact fun _ h => h))
def prior63 : List Block := [⟨20501,1,3135⟩,⟨34242,1,45955⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P4L12.ZEGT34To77.t63.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P4L12.ZEGT34To77.t63 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L12.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P4L12.Grouped.p63
