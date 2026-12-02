import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action1
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action2
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action4
import PolygonDissection.ExteriorHeavyParts.GS1P17L12Action8
import PolygonDissection.ExteriorHeavyParts.S1P17L12Data
import PolygonDissection.ExteriorHeavyParts.S1P17L12PivotN0Gbe2af200787b
import PolygonDissection.ExteriorHeavyParts.S1P17L12PivotN16Gd9e8e6b40ac3
import PolygonDissection.ExteriorHeavyParts.S1P17L12PivotN32Gbe704243427a
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior48 : List Block := [⟨1045,1,831⟩,⟨2562,1,1923⟩,⟨20776,2,27900⟩]
private def next48 : List Block := [⟨41152,1,26688⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next48) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41152,1,26688⟩::prior48) (dest:=prior20) (by decide +kernel) p20),(by simp)⟩)
def prior49 : List Block := [⟨1045,1,831⟩,⟨2624,1,51072⟩,⟨16642,2,24771⟩]
private def next49 : List Block := [⟨45224,1,42108⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next49) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨45224,1,42108⟩::prior49) (dest:=prior22) (by decide +kernel) p22),(by simp)⟩)
def prior50 : List Block := [⟨1045,1,831⟩,⟨4362,2,3279⟩,⟨18976,1,26544⟩]
private def next50 : List Block := [⟨41152,1,26688⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next50) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41152,1,26688⟩::prior50) (dest:=prior24) (by decide +kernel) p24),(by simp)⟩)
def prior51 : List Block := [⟨1045,1,831⟩,⟨4362,2,3279⟩,⟨57504,1,51312⟩]
private def next51 : List Block := [⟨2624,1,51072⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next51) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2624,1,51072⟩::prior51) (dest:=prior21) (by decide +kernel) p21),(by simp)⟩)
def prior52 : List Block := [⟨1045,1,831⟩,⟨4418,2,52419⟩,⟨57480,1,51276⟩]
private def next52 : List Block := [⟨2592,1,1968⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next52) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action8.act (prior:=⟨2592,1,1968⟩::prior52) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)
def prior53 : List Block := [⟨1045,1,831⟩,⟨8642,1,51331⟩,⟨20488,2,27660⟩]
private def next53 : List Block := [⟨35360,1,42928⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next53) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action4.act) GS1P17L12Action8.act) (prior:=⟨35360,1,42928⟩::prior53) (dest:=prior27) (by decide +kernel) p27),(by simp)⟩)
def prior54 : List Block := [⟨1045,1,831⟩,⟨16384,2,24576⟩,⟨35650,1,26435⟩]
private def next54 : List Block := [⟨12456,1,1148⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next54) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action2.act GS1P17L12Action4.act) (prior:=⟨12456,1,1148⟩::prior54) (dest:=prior26) (by decide +kernel) p26),(by simp)⟩)
def prior55 : List Block := [⟨1045,1,831⟩,⟨16384,2,24576⟩,⟨41152,1,26688⟩]
private def next55 : List Block := [⟨2562,1,1923⟩,⟨4362,2,3279⟩,⟨4386,2,3315⟩,⟨6954,1,2943⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next55) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2562,1,1923⟩::prior55) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4362,2,3279⟩::prior55) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action8.act (prior:=⟨4386,2,3315⟩::prior55) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨6954,1,2943⟩::prior55) (dest:=prior25) (by decide +kernel) p25),(by simp)⟩)⟩)⟩)⟩)
def prior56 : List Block := [⟨1045,1,831⟩,⟨16384,2,24576⟩,⟨45514,1,25743⟩]
private def next56 : List Block := [⟨2592,1,1968⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next56) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GS1P17L12Action4.act (prior:=⟨2592,1,1968⟩::prior56) (dest:=prior19) (by decide +kernel) p19),(by simp)⟩)
def prior57 : List Block := [⟨1303,1,1020⟩,⟨16384,2,24576⟩,⟨39112,1,31308⟩]
private def next57 : List Block := [⟨8736,1,6576⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next57) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action4.act GS1P17L12Action8.act) (prior:=⟨8736,1,6576⟩::prior57) (dest:=prior30) (by decide +kernel) p30),(by simp)⟩)
def prior58 : List Block := [⟨1303,1,1020⟩,⟨16384,2,24576⟩,⟨45640,1,30092⟩]
private def next58 : List Block := [⟨2208,1,5744⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next58) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action4.act GS1P17L12Action8.act) (prior:=⟨2208,1,5744⟩::prior58) (dest:=prior28) (by decide +kernel) p28),(by simp)⟩)
def prior59 : List Block := [⟨1303,1,1020⟩,⟨18568,1,30284⟩,⟨36896,2,44080⟩]
private def next59 : List Block := [⟨8768,1,55680⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next59) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8768,1,55680⟩::prior59) (dest:=prior31) (by decide +kernel) p31),(by simp)⟩)
def prior60 : List Block := [⟨1303,1,1020⟩,⟨20488,2,27660⟩,⟨41504,1,47536⟩]
private def next60 : List Block := [⟨2240,1,54848⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next60) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2240,1,54848⟩::prior60) (dest:=prior29) (by decide +kernel) p29),(by simp)⟩)
def prior61 : List Block := [⟨2562,1,1923⟩,⟨4392,2,3324⟩,⟨17429,1,25407⟩]
private def next61 : List Block := [⟨41152,1,26688⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next61) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41152,1,26688⟩::prior61) (dest:=prior33) (by decide +kernel) p33),(by simp)⟩)
def prior62 : List Block := [⟨2562,1,1923⟩,⟨5437,1,4035⟩,⟨16384,2,24576⟩]
private def next62 : List Block := [⟨41152,1,26688⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next62) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41152,1,26688⟩::prior62) (dest:=prior34) (by decide +kernel) p34),(by simp)⟩)
def prior63 : List Block := [⟨4362,2,3279⟩,⟨17056,1,29168⟩,⟨33813,1,41791⟩]
private def next63 : List Block := [⟨10304,1,56832⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next63) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GS1P17L12Action1.act GS1P17L12Action2.act) (prior:=⟨10304,1,56832⟩::prior63) (dest:=prior14) (by decide +kernel) p14),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P17L12.Pivots.p63
