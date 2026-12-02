import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.GS2P0L12Action1
import PolygonDissection.ExteriorHeavyParts.GS2P0L12Action2
import PolygonDissection.ExteriorHeavyParts.GS2P0L12Action4
import PolygonDissection.ExteriorHeavyParts.GS2P0L12Action8
import PolygonDissection.ExteriorHeavyParts.S2P0L12Data
import PolygonDissection.ExteriorHeavyParts.S2P0L12PivotN41G22cf6e3e5f1eCut
import PolygonDissection.ExteriorHeavyParts.S2P0L12PivotN56Gbcfc41598b70Cut
import PolygonDissection.ExteriorHeavyParts.S2P0L12PivotN7Gfa6c8639c917Cut
import PolygonDissection.ExteriorHeavyParts.S2P0L12T54To82
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior70 : List Block := [⟨8194,2,24579⟩,⟨51541,1,190207⟩,⟨70664,1,167692⟩]
private def next70 : List Block := [⟨672,1,2544⟩]
theorem p70 : CoverBook.AtBlocks record.model prior70 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next70) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L12Action8.act (prior:=⟨672,1,2544⟩::prior70) (dest:=prior21) (by decide +kernel) p21),(by simp)⟩)
def prior76 : List Block := [⟨258,2,12483⟩,⟨59477,1,177727⟩]
private def next76 : List Block := [⟨648,1,2508⟩,⟨5128,1,3852⟩,⟨66184,1,166348⟩,⟨70664,1,167692⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next76) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior76) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior76) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66184,1,166348⟩::prior76) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70664,1,167692⟩::prior76) (dest:=prior44) (by decide +kernel) p44),(by simp)⟩)⟩)⟩)⟩)
def prior77 : List Block := [⟨258,2,12483⟩,⟨125013,1,13887⟩]
private def next77 : List Block := [⟨648,1,2508⟩,⟨5128,1,3852⟩]
theorem p77 : CoverBook.AtBlocks record.model prior77 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next77) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior77) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior77) (dest:=prior42) (by decide +kernel) p42),(by simp)⟩)⟩)
def prior78 : List Block := [⟨8194,2,24579⟩,⟨51541,1,190207⟩]
private def next78 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩,⟨66184,1,166348⟩,⟨66696,1,166732⟩,⟨70152,1,167308⟩,⟨70664,1,167692⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next78) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action8.act GS2P0L12Action4.act) (prior:=⟨648,1,2508⟩::prior78) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action8.act GS2P0L12Action4.act) (prior:=⟨1160,1,2892⟩::prior78) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L12Action1.act GS2P0L12Action8.act) GS2P0L12Action4.act) (prior:=⟨4616,1,3468⟩::prior78) (dest:=prior60) (by decide +kernel) p60),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L12Action2.act GS2P0L12Action8.act) GS2P0L12Action4.act) (prior:=⟨5128,1,3852⟩::prior78) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66184,1,166348⟩::prior78) (dest:=prior68) (by decide +kernel) p68),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨66696,1,166732⟩::prior78) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L12Action1.act (prior:=⟨70152,1,167308⟩::prior78) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70664,1,167692⟩::prior78) (dest:=prior70) (by decide +kernel) p70),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior79 : List Block := [⟨8194,2,24579⟩,⟨117077,1,26367⟩]
private def next79 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p79 : CoverBook.AtBlocks record.model prior79 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next79) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action8.act GS2P0L12Action4.act) (prior:=⟨648,1,2508⟩::prior79) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action8.act GS2P0L12Action4.act) (prior:=⟨1160,1,2892⟩::prior79) (dest:=prior61) (by decide +kernel) p61),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L12Action1.act GS2P0L12Action8.act) GS2P0L12Action4.act) (prior:=⟨4616,1,3468⟩::prior79) (dest:=prior61) (by decide +kernel) p61),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L12Action2.act GS2P0L12Action8.act) GS2P0L12Action4.act) (prior:=⟨5128,1,3852⟩::prior79) (dest:=prior48) (by decide +kernel) p48),(by simp)⟩)⟩)⟩)⟩)
def prior80 : List Block := [⟨26967,1,186108⟩,⟨32768,2,20480⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T54To82.t80.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T54To82.t80 (by exact fun _ h => h))
def prior81 : List Block := [⟨26967,1,186108⟩,⟨98304,2,184320⟩]
private def next81 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next81) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action8.act GS2P0L12Action4.act) (prior:=⟨648,1,2508⟩::prior81) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action8.act GS2P0L12Action4.act) (prior:=⟨1160,1,2892⟩::prior81) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L12Action1.act GS2P0L12Action8.act) GS2P0L12Action4.act) (prior:=⟨4616,1,3468⟩::prior81) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L12Action2.act GS2P0L12Action8.act) GS2P0L12Action4.act) (prior:=⟨5128,1,3852⟩::prior81) (dest:=prior51) (by decide +kernel) p51),(by simp)⟩)⟩)⟩)⟩)
def prior82 : List Block := [⟨32768,2,20480⟩,⟨76117,1,218879⟩]
theorem p82 : CoverBook.AtBlocks record.model prior82 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L12.T54To82.t82.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L12.T54To82.t82 (by exact fun _ h => h))
def prior83 : List Block := [⟨32768,2,20480⟩,⟨90453,1,119039⟩]
private def next83 : List Block := [⟨642,1,2499⟩,⟨648,1,2508⟩,⟨672,1,2544⟩,⟨2698,1,102351⟩,⟨2722,1,102387⟩,⟨2728,1,102396⟩]
theorem p83 : CoverBook.AtBlocks record.model prior83 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next83) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,2499⟩::prior83) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action8.act GS2P0L12Action8.act) (prior:=⟨648,1,2508⟩::prior83) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L12Action4.act (prior:=⟨672,1,2544⟩::prior83) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2698,1,102351⟩::prior83) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L12Action8.act (prior:=⟨2722,1,102387⟩::prior83) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS2P0L12Action4.act (prior:=⟨2728,1,102396⟩::prior83) (dest:=prior67) (by decide +kernel) p67),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior84 : List Block := [⟨32768,2,20480⟩,⟨92503,1,22268⟩]
private def next84 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p84 : CoverBook.AtBlocks record.model prior84 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next84) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action8.act GS2P0L12Action4.act) (prior:=⟨648,1,2508⟩::prior84) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action8.act GS2P0L12Action4.act) (prior:=⟨1160,1,2892⟩::prior84) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L12Action1.act GS2P0L12Action8.act) GS2P0L12Action4.act) (prior:=⟨4616,1,3468⟩::prior84) (dest:=prior65) (by decide +kernel) p65),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L12Action2.act GS2P0L12Action8.act) GS2P0L12Action4.act) (prior:=⟨5128,1,3852⟩::prior84) (dest:=prior59) (by decide +kernel) p59),(by simp)⟩)⟩)⟩)⟩)
def prior85 : List Block := [⟨34818,2,120323⟩,⟨90453,1,119039⟩]
private def next85 : List Block := [⟨648,1,2508⟩,⟨5128,1,3852⟩]
theorem p85 : CoverBook.AtBlocks record.model prior85 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next85) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action8.act GS2P0L12Action4.act) (prior:=⟨648,1,2508⟩::prior85) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L12Action2.act GS2P0L12Action8.act) GS2P0L12Action4.act) (prior:=⟨5128,1,3852⟩::prior85) (dest:=prior58) (by decide +kernel) p58),(by simp)⟩)⟩)
def prior86 : List Block := [⟨49154,2,217091⟩,⟨76117,1,218879⟩]
private def next86 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p86 : CoverBook.AtBlocks record.model prior86 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next86) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action8.act GS2P0L12Action4.act) (prior:=⟨648,1,2508⟩::prior86) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS2P0L12Action8.act GS2P0L12Action4.act) (prior:=⟨1160,1,2892⟩::prior86) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L12Action1.act GS2P0L12Action8.act) GS2P0L12Action4.act) (prior:=⟨4616,1,3468⟩::prior86) (dest:=prior66) (by decide +kernel) p66),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS2P0L12Action2.act GS2P0L12Action8.act) GS2P0L12Action4.act) (prior:=⟨5128,1,3852⟩::prior86) (dest:=prior57) (by decide +kernel) p57),(by simp)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L12.Pivots.p86
