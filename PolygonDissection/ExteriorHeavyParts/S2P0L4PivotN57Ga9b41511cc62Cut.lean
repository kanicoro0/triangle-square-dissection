import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L4Data
import PolygonDissection.ExteriorHeavyParts.S2P0L4PivotN39G30b2e2773643Cut
import PolygonDissection.ExteriorHeavyParts.S2P0L4PivotN6Gec742ba54b67Cut
import PolygonDissection.ExteriorHeavyParts.S2P0L4T57To73
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L4G1x2x4
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior57 : List Block := [⟨5122,1,3843⟩,⟨8200,2,24588⟩,⟨51541,1,26367⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T57To73.t57.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T57To73.t57 (by exact fun _ h => h))
def prior58 : List Block := [⟨5122,1,3843⟩,⟨16392,2,217100⟩,⟨43349,1,218879⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T57To73.t58.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T57To73.t58 (by exact fun _ h => h))
def prior59 : List Block := [⟨5122,1,3843⟩,⟨18773,1,190207⟩,⟨40968,2,188428⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T57To73.t59.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T57To73.t59 (by exact fun _ h => h))
def prior60 : List Block := [⟨5122,1,3843⟩,⟨26709,1,177727⟩,⟨33032,2,176332⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T57To73.t60.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T57To73.t60 (by exact fun _ h => h))
def prior61 : List Block := [⟨5122,1,3843⟩,⟨26973,1,165619⟩,⟨32768,2,163840⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T57To73.t61.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T57To73.t61 (by exact fun _ h => h))
def prior62 : List Block := [⟨8194,2,24579⟩,⟨18773,1,190207⟩,⟨33416,1,166348⟩]
private def next62 : List Block := [⟨5152,1,3888⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next62) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act4 (prior:=⟨5152,1,3888⟩::prior62) (dest:=prior31) (by decide +kernel) p31),(by simp)⟩)
def prior63 : List Block := [⟨8194,2,24579⟩,⟨18773,1,190207⟩,⟨33928,1,166732⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T57To73.t63.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T57To73.t63 (by exact fun _ h => h))
def prior64 : List Block := [⟨8194,2,24579⟩,⟨18773,1,190207⟩,⟨37896,1,167692⟩]
private def next64 : List Block := [⟨672,1,2544⟩]
theorem p64 : CoverBook.AtBlocks record.model prior64 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next64) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior64) (dest:=prior19) (by decide +kernel) p19),(by simp)⟩)
def prior67 : List Block := [⟨258,2,12483⟩,⟨26709,1,177727⟩]
private def next67 : List Block := [⟨648,1,2508⟩,⟨5128,1,3852⟩,⟨33416,1,166348⟩,⟨37896,1,167692⟩]
theorem p67 : CoverBook.AtBlocks record.model prior67 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next67) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior67) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior67) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,166348⟩::prior67) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37896,1,167692⟩::prior67) (dest:=prior38) (by decide +kernel) p38),(by simp)⟩)⟩)⟩)⟩)
def prior68 : List Block := [⟨258,2,12483⟩,⟨59477,1,13887⟩]
private def next68 : List Block := [⟨648,1,2508⟩,⟨5128,1,3852⟩]
theorem p68 : CoverBook.AtBlocks record.model prior68 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next68) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior68) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior68) (dest:=prior36) (by decide +kernel) p36),(by simp)⟩)⟩)
def prior69 : List Block := [⟨2050,2,99843⟩,⟨57685,1,98559⟩]
private def next69 : List Block := [⟨648,1,2508⟩,⟨5128,1,3852⟩]
theorem p69 : CoverBook.AtBlocks record.model prior69 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next69) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior69) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior69) (dest:=prior55) (by decide +kernel) p55),(by simp)⟩)⟩)
def prior70 : List Block := [⟨8194,2,24579⟩,⟨18773,1,190207⟩]
private def next70 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩,⟨33416,1,166348⟩,⟨33928,1,166732⟩,⟨37384,1,167308⟩,⟨37896,1,167692⟩]
theorem p70 : CoverBook.AtBlocks record.model prior70 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next70) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior70) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior70) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L4G1x2x4.act1 SelfS2P0L4G1x2x4.act4) SelfS2P0L4G1x2x4.act2) (prior:=⟨4616,1,3468⟩::prior70) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨5128,1,3852⟩::prior70) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,166348⟩::prior70) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33928,1,166732⟩::prior70) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L4G1x2x4.act1 (prior:=⟨37384,1,167308⟩::prior70) (dest:=prior63) (by decide +kernel) p63),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37896,1,167692⟩::prior70) (dest:=prior64) (by decide +kernel) p64),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior71 : List Block := [⟨8194,2,24579⟩,⟨51541,1,26367⟩]
private def next71 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p71 : CoverBook.AtBlocks record.model prior71 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next71) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior71) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior71) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L4G1x2x4.act1 SelfS2P0L4G1x2x4.act4) SelfS2P0L4G1x2x4.act2) (prior:=⟨4616,1,3468⟩::prior71) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨5128,1,3852⟩::prior71) (dest:=prior57) (by decide +kernel) p57),(by simp)⟩)⟩)⟩)⟩)
def prior72 : List Block := [⟨16386,2,217091⟩,⟨43349,1,218879⟩]
private def next72 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p72 : CoverBook.AtBlocks record.model prior72 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next72) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior72) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior72) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L4G1x2x4.act1 SelfS2P0L4G1x2x4.act4) SelfS2P0L4G1x2x4.act2) (prior:=⟨4616,1,3468⟩::prior72) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨5128,1,3852⟩::prior72) (dest:=prior58) (by decide +kernel) p58),(by simp)⟩)⟩)⟩)⟩)
def prior73 : List Block := [⟨18773,1,190207⟩,⟨32768,2,163840⟩]
theorem p73 : CoverBook.AtBlocks record.model prior73 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L4.T57To73.t73.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L4.T57To73.t73 (by exact fun _ h => h))
def prior74 : List Block := [⟨18773,1,190207⟩,⟨40962,2,188419⟩]
private def next74 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p74 : CoverBook.AtBlocks record.model prior74 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next74) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior74) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior74) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L4G1x2x4.act1 SelfS2P0L4G1x2x4.act4) SelfS2P0L4G1x2x4.act2) (prior:=⟨4616,1,3468⟩::prior74) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L4G1x2x4.act4 SelfS2P0L4G1x2x4.act2) (prior:=⟨5128,1,3852⟩::prior74) (dest:=prior59) (by decide +kernel) p59),(by simp)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L4.Pivots.p74
