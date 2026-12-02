import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.GS2P0L183Action1
import PolygonDissection.ExteriorHeavyParts.GS2P0L183Action16
import PolygonDissection.ExteriorHeavyParts.GS2P0L183Action2
import PolygonDissection.ExteriorHeavyParts.GS2P0L183Action4
import PolygonDissection.ExteriorHeavyParts.GS2P0L183Action8
import PolygonDissection.ExteriorHeavyParts.S2P0L183Data
import PolygonDissection.ExteriorHeavyParts.S2P0L183PivotN7Ge7a82adaa2a1Cut
import PolygonDissection.ExteriorHeavyParts.S2P0L183T28To85
import PolygonDissection.ExteriorHeavyParts.S2P0L183T92To93
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior76 : List Block := [⟨258,2,195⟩,⟨59477,1,50751⟩]
private def next76 : List Block := [⟨648,1,2508⟩,⟨5128,1,3852⟩,⟨66184,1,51660⟩,⟨70664,1,53004⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next76) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior76) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior76) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L183Action1.act (prior:=⟨66184,1,51660⟩::prior76) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L183Action1.act (prior:=⟨70664,1,53004⟩::prior76) (dest:=prior47) (by decide +kernel) p47),(by simp)⟩)⟩)⟩)⟩)
def prior78 : List Block := [⟨8194,2,12291⟩,⟨51541,1,63231⟩]
private def next78 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩,⟨66184,1,51660⟩,⟨66696,1,52044⟩,⟨70152,1,52620⟩,⟨70664,1,53004⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next78) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L183Action16.act GS2P0L183Action8.act) (prior:=⟨648,1,2508⟩::prior78) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L183Action16.act GS2P0L183Action8.act) (prior:=⟨1160,1,2892⟩::prior78) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L183Action2.act GS2P0L183Action16.act) GS2P0L183Action8.act) (prior:=⟨4616,1,3468⟩::prior78) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L183Action4.act GS2P0L183Action16.act) GS2P0L183Action8.act) (prior:=⟨5128,1,3852⟩::prior78) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66184,1,51660⟩::prior78) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66696,1,52044⟩::prior78) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L183Action2.act (prior:=⟨70152,1,52620⟩::prior78) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L183Action4.act (prior:=⟨70664,1,53004⟩::prior78) (dest:=prior68) (by decide +kernel) p68),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior80 : List Block := [⟨10581,1,14079⟩,⟨49154,2,61443⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t80.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t80 (by exact fun _ h => h))
def prior81 : List Block := [⟨10581,1,14079⟩,⟨65536,2,49152⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t81.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t81 (by exact fun _ h => h))
def prior82 : List Block := [⟨10581,1,14079⟩,⟨114690,2,12291⟩]
theorem p82 : CoverBook.AtBlocks record.model prior82 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t82.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t82 (by exact fun _ h => h))
def prior83 : List Block := [⟨32768,2,36864⟩,⟨76117,1,63231⟩]
theorem p83 : CoverBook.AtBlocks record.model prior83 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t83.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t83 (by exact fun _ h => h))
def prior84 : List Block := [⟨32768,2,36864⟩,⟨90453,1,37119⟩]
theorem p84 : CoverBook.AtBlocks record.model prior84 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t84.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t84 (by exact fun _ h => h))
def prior85 : List Block := [⟨32768,2,36864⟩,⟨92503,1,38652⟩]
theorem p85 : CoverBook.AtBlocks record.model prior85 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T28To85.t85.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T28To85.t85 (by exact fun _ h => h))
def prior86 : List Block := [⟨33026,2,37059⟩,⟨92245,1,38463⟩]
private def next86 : List Block := [⟨648,1,2508⟩,⟨5128,1,3852⟩]
theorem p86 : CoverBook.AtBlocks record.model prior86 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next86) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L183Action16.act GS2P0L183Action8.act) (prior:=⟨648,1,2508⟩::prior86) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L183Action4.act GS2P0L183Action16.act) GS2P0L183Action8.act) (prior:=⟨5128,1,3852⟩::prior86) (dest:=prior57) (by decide +kernel) p57),(by simp)⟩)⟩)
def prior87 : List Block := [⟨49154,2,61443⟩,⟨76117,1,63231⟩]
private def next87 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p87 : CoverBook.AtBlocks record.model prior87 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next87) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L183Action16.act GS2P0L183Action8.act) (prior:=⟨648,1,2508⟩::prior87) (dest:=prior58) (by decide +kernel) p58),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L183Action16.act GS2P0L183Action8.act) (prior:=⟨1160,1,2892⟩::prior87) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L183Action2.act GS2P0L183Action16.act) GS2P0L183Action8.act) (prior:=⟨4616,1,3468⟩::prior87) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L183Action4.act GS2P0L183Action16.act) GS2P0L183Action8.act) (prior:=⟨5128,1,3852⟩::prior87) (dest:=prior58) (by decide +kernel) p58),(by simp)⟩)⟩)⟩)⟩)
def prior88 : List Block := [⟨10581,1,14079⟩]
private def next88 : List Block := [⟨49154,2,61443⟩,⟨49160,2,61452⟩,⟨49184,2,61488⟩,⟨65536,2,49152⟩,⟨114690,2,12291⟩,⟨114696,2,12300⟩,⟨114720,2,12336⟩]
theorem p88 : CoverBook.AtBlocks record.model prior88 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next88) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨49154,2,61443⟩::prior88) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L183Action16.act GS2P0L183Action16.act) (prior:=⟨49160,2,61452⟩::prior88) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L183Action8.act (prior:=⟨49184,2,61488⟩::prior88) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨65536,2,49152⟩::prior88) (dest:=prior81) (by decide +kernel) p81),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨114690,2,12291⟩::prior88) (dest:=prior82) (by decide +kernel) p82),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L183Action16.act GS2P0L183Action16.act) (prior:=⟨114696,2,12300⟩::prior88) (dest:=prior82) (by decide +kernel) p82),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L183Action8.act (prior:=⟨114720,2,12336⟩::prior88) (dest:=prior82) (by decide +kernel) p82),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior89 : List Block := [⟨51541,1,63231⟩]
private def next89 : List Block := [⟨8194,2,12291⟩,⟨8200,2,12300⟩,⟨8224,2,12336⟩,⟨65536,2,49152⟩,⟨73730,2,61443⟩,⟨73736,2,61452⟩,⟨73760,2,61488⟩]
theorem p89 : CoverBook.AtBlocks record.model prior89 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next89) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,12291⟩::prior89) (dest:=prior78) (by decide +kernel) p78),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L183Action16.act GS2P0L183Action16.act) (prior:=⟨8200,2,12300⟩::prior89) (dest:=prior78) (by decide +kernel) p78),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L183Action8.act (prior:=⟨8224,2,12336⟩::prior89) (dest:=prior78) (by decide +kernel) p78),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L183Action1.act (prior:=⟨65536,2,49152⟩::prior89) (dest:=prior83) (by decide +kernel) p83),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L183Action1.act (prior:=⟨73730,2,61443⟩::prior89) (dest:=prior87) (by decide +kernel) p87),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L183Action1.act GS2P0L183Action16.act) GS2P0L183Action16.act) (prior:=⟨73736,2,61452⟩::prior89) (dest:=prior87) (by decide +kernel) p87),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L183Action1.act GS2P0L183Action8.act) (prior:=⟨73760,2,61488⟩::prior89) (dest:=prior87) (by decide +kernel) p87),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior90 : List Block := [⟨57685,1,49407⟩]
private def next90 : List Block := [⟨2050,2,1539⟩,⟨2056,2,1548⟩,⟨2080,2,1584⟩,⟨65536,2,49152⟩,⟨67586,2,50691⟩,⟨67592,2,50700⟩,⟨67616,2,50736⟩]
theorem p90 : CoverBook.AtBlocks record.model prior90 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next90) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L183Action4.act (prior:=⟨2050,2,1539⟩::prior90) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L183Action4.act GS2P0L183Action16.act) GS2P0L183Action16.act) (prior:=⟨2056,2,1548⟩::prior90) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L183Action4.act GS2P0L183Action8.act) (prior:=⟨2080,2,1584⟩::prior90) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L183Action1.act (prior:=⟨65536,2,49152⟩::prior90) (dest:=prior84) (by decide +kernel) p84),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L183Action1.act GS2P0L183Action4.act) (prior:=⟨67586,2,50691⟩::prior90) (dest:=prior86) (by decide +kernel) p86),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GS2P0L183Action1.act GS2P0L183Action4.act) GS2P0L183Action16.act) GS2P0L183Action16.act) (prior:=⟨67592,2,50700⟩::prior90) (dest:=prior86) (by decide +kernel) p86),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L183Action1.act GS2P0L183Action4.act) GS2P0L183Action8.act) (prior:=⟨67616,2,50736⟩::prior90) (dest:=prior86) (by decide +kernel) p86),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior91 : List Block := [⟨59735,1,50940⟩]
private def next91 : List Block := [⟨65536,2,49152⟩]
theorem p91 : CoverBook.AtBlocks record.model prior91 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next91) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L183Action1.act (prior:=⟨65536,2,49152⟩::prior91) (dest:=prior85) (by decide +kernel) p85),(by simp)⟩)
def prior92 : List Block := [⟨108885,1,26367⟩]
theorem p92 : CoverBook.AtBlocks record.model prior92 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T92To93.t92.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T92To93.t92 (by exact fun _ h => h))
def prior93 : List Block := [⟨123221,1,255⟩]
theorem p93 : CoverBook.AtBlocks record.model prior93 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L183.T92To93.t93.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L183.T92To93.t93 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L183.Pivots.p93
