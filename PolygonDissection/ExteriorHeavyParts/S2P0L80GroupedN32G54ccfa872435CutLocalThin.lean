import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L80Data
import PolygonDissection.ExteriorHeavyParts.S2P0L80GroupedN0G02631793446bCutLocal
import PolygonDissection.ExteriorHeavyParts.S2P0L80ZEGT32To75
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L80G16
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L80G1x2x4x8
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L80.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨906,1,2319⟩,⟨125013,1,165439⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t32 (fun _ h => h)
def prior33 : List Block := [⟨906,1,2319⟩,⟨223317,1,22079⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t33 (fun _ h => h)
def prior34 : List Block := [⟨8194,2,24579⟩,⟨117077,1,190207⟩]
private def next34 : List Block := [⟨131072,2,163840⟩,⟨131720,1,166348⟩,⟨131744,1,166384⟩,⟨132232,1,166732⟩,⟨132256,1,166768⟩,⟨135688,1,167308⟩,⟨135712,1,167344⟩,⟨136200,1,167692⟩,⟨136224,1,167728⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next34) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act1 (prior:=⟨131072,2,163840⟩::prior34) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act1 (prior:=⟨131720,1,166348⟩::prior34) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act1 SelfS2P0L80G1x2x4x8.act8) SelfS2P0L80G16.act16) (prior:=⟨131744,1,166384⟩::prior34) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act1 (prior:=⟨132232,1,166732⟩::prior34) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act1 SelfS2P0L80G1x2x4x8.act8) SelfS2P0L80G16.act16) (prior:=⟨132256,1,166768⟩::prior34) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G1x2x4x8.act1 SelfS2P0L80G1x2x4x8.act2) (prior:=⟨135688,1,167308⟩::prior34) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act1 SelfS2P0L80G1x2x4x8.act2) SelfS2P0L80G1x2x4x8.act8) SelfS2P0L80G16.act16) (prior:=⟨135712,1,167344⟩::prior34) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G1x2x4x8.act1 SelfS2P0L80G1x2x4x8.act4) (prior:=⟨136200,1,167692⟩::prior34) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act1 SelfS2P0L80G1x2x4x8.act4) SelfS2P0L80G1x2x4x8.act8) SelfS2P0L80G16.act16) (prior:=⟨136224,1,167728⟩::prior34) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior35 : List Block := [⟨8194,2,24579⟩,⟨248149,1,26367⟩]
private def next35 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next35) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨648,1,2508⟩::prior35) (dest:=prior0) (by decide +kernel) p0),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨1160,1,2892⟩::prior35) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act2 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨4616,1,3468⟩::prior35) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act4 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨5128,1,3852⟩::prior35) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)⟩)⟩)⟩)
def prior36 : List Block := [⟨10581,1,26367⟩,⟨65536,2,98304⟩]
private def next36 : List Block := [⟨180226,2,122883⟩,⟨180232,2,122892⟩,⟨180256,2,122928⟩,⟨180874,1,125391⟩,⟨180898,1,125427⟩,⟨180904,1,125436⟩,⟨181386,1,125775⟩,⟨181410,1,125811⟩,⟨181416,1,125820⟩,⟨184842,1,126351⟩,⟨184866,1,126387⟩,⟨184872,1,126396⟩,⟨185354,1,126735⟩,⟨185378,1,126771⟩,⟨185384,1,126780⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 14)) (next:=next36) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨180226,2,122883⟩::prior36) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G16.act16) (prior:=⟨180232,2,122892⟩::prior36) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act8 (prior:=⟨180256,2,122928⟩::prior36) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨180874,1,125391⟩::prior36) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G16.act16 (prior:=⟨180898,1,125427⟩::prior36) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act8 (prior:=⟨180904,1,125436⟩::prior36) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨181386,1,125775⟩::prior36) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G16.act16 (prior:=⟨181410,1,125811⟩::prior36) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act8 (prior:=⟨181416,1,125820⟩::prior36) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act2 (prior:=⟨184842,1,126351⟩::prior36) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G1x2x4x8.act2 SelfS2P0L80G16.act16) (prior:=⟨184866,1,126387⟩::prior36) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G1x2x4x8.act2 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨184872,1,126396⟩::prior36) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act4 (prior:=⟨185354,1,126735⟩::prior36) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G1x2x4x8.act4 SelfS2P0L80G16.act16) (prior:=⟨185378,1,126771⟩::prior36) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G1x2x4x8.act4 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨185384,1,126780⟩::prior36) (dest:=prior20) (by decide +kernel) p20),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior37 : List Block := [⟨10581,1,26367⟩,⟨114690,2,188419⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t37 (fun _ h => h)
def prior38 : List Block := [⟨10581,1,26367⟩,⟨245762,2,24579⟩]
private def next38 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next38) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨648,1,2508⟩::prior38) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨1160,1,2892⟩::prior38) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act2 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨4616,1,3468⟩::prior38) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act4 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨5128,1,3852⟩::prior38) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)⟩)⟩)⟩)
def prior39 : List Block := [⟨16386,2,208899⟩,⟨76117,1,124671⟩]
private def next39 : List Block := [⟨163840,2,184320⟩,⟨164488,1,186828⟩,⟨164512,1,186864⟩,⟨165000,1,187212⟩,⟨165024,1,187248⟩,⟨168456,1,187788⟩,⟨168480,1,187824⟩,⟨168968,1,188172⟩,⟨168992,1,188208⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next39) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨163840,2,184320⟩::prior39) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨164488,1,186828⟩::prior39) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G1x2x4x8.act8 SelfS2P0L80G16.act16) (prior:=⟨164512,1,186864⟩::prior39) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨165000,1,187212⟩::prior39) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G1x2x4x8.act8 SelfS2P0L80G16.act16) (prior:=⟨165024,1,187248⟩::prior39) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act2 (prior:=⟨168456,1,187788⟩::prior39) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act2 SelfS2P0L80G1x2x4x8.act8) SelfS2P0L80G16.act16) (prior:=⟨168480,1,187824⟩::prior39) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act4 (prior:=⟨168968,1,188172⟩::prior39) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act4 SelfS2P0L80G1x2x4x8.act8) SelfS2P0L80G16.act16) (prior:=⟨168992,1,188208⟩::prior39) (dest:=prior23) (by decide +kernel) p23),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior40 : List Block := [⟨16386,2,208899⟩,⟨239957,1,210687⟩]
private def next40 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next40) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨648,1,2508⟩::prior40) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨1160,1,2892⟩::prior40) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act2 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨4616,1,3468⟩::prior40) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act4 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨5128,1,3852⟩::prior40) (dest:=prior2) (by decide +kernel) p2),(by simp)⟩)⟩)⟩)⟩)
def prior41 : List Block := [⟨18773,1,210687⟩,⟨73730,2,122883⟩]
private def next41 : List Block := [⟨163840,2,184320⟩,⟨164488,1,186828⟩,⟨164512,1,186864⟩,⟨165000,1,187212⟩,⟨165024,1,187248⟩,⟨168456,1,187788⟩,⟨168480,1,187824⟩,⟨168968,1,188172⟩,⟨168992,1,188208⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next41) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨163840,2,184320⟩::prior41) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨164488,1,186828⟩::prior41) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G1x2x4x8.act8 SelfS2P0L80G16.act16) (prior:=⟨164512,1,186864⟩::prior41) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨165000,1,187212⟩::prior41) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G1x2x4x8.act8 SelfS2P0L80G16.act16) (prior:=⟨165024,1,187248⟩::prior41) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act2 (prior:=⟨168456,1,187788⟩::prior41) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act2 SelfS2P0L80G1x2x4x8.act8) SelfS2P0L80G16.act16) (prior:=⟨168480,1,187824⟩::prior41) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act4 (prior:=⟨168968,1,188172⟩::prior41) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act4 SelfS2P0L80G1x2x4x8.act8) SelfS2P0L80G16.act16) (prior:=⟨168992,1,188208⟩::prior41) (dest:=prior26) (by decide +kernel) p26),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior42 : List Block := [⟨18773,1,210687⟩,⟨98304,2,118784⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t42 (fun _ h => h)
def prior43 : List Block := [⟨18773,1,210687⟩,⟨237570,2,208899⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t43 (fun _ h => h)
def prior44 : List Block := [⟨32768,2,20480⟩,⟨92503,1,186108⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t44 (fun _ h => h)
def prior45 : List Block := [⟨32768,2,20480⟩,⟨223575,1,22268⟩]
private def next45 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next45) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨648,1,2508⟩::prior45) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨1160,1,2892⟩::prior45) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act2 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨4616,1,3468⟩::prior45) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act4 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨5128,1,3852⟩::prior45) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)⟩)⟩)⟩)
def prior46 : List Block := [⟨33410,1,22979⟩,⟨92245,1,185919⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t46 (fun _ h => h)
def prior47 : List Block := [⟨33410,1,22979⟩,⟨223317,1,22079⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t47 (fun _ h => h)
def prior48 : List Block := [⟨33674,1,22799⟩,⟨92245,1,185919⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t48 (fun _ h => h)
def prior49 : List Block := [⟨33674,1,22799⟩,⟨223317,1,22079⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t49 (fun _ h => h)
def prior50 : List Block := [⟨65536,2,98304⟩,⟨158039,1,120572⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t50 (fun _ h => h)
def prior51 : List Block := [⟨65536,2,98304⟩,⟨182613,1,124671⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t51 (fun _ h => h)
def prior52 : List Block := [⟨65536,2,98304⟩,⟨190807,1,100092⟩]
private def next52 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next52) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨648,1,2508⟩::prior52) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨1160,1,2892⟩::prior52) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act2 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨4616,1,3468⟩::prior52) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act4 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨5128,1,3852⟩::prior52) (dest:=prior4) (by decide +kernel) p4),(by simp)⟩)⟩)⟩)⟩)
def prior53 : List Block := [⟨66178,1,100803⟩,⟨157781,1,120383⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t53 (fun _ h => h)
def prior54 : List Block := [⟨66178,1,100803⟩,⟨190549,1,99903⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t54 (fun _ h => h)
def prior55 : List Block := [⟨66442,1,100623⟩,⟨157781,1,120383⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t55 (fun _ h => h)
def prior56 : List Block := [⟨66442,1,100623⟩,⟨190549,1,99903⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t56 (fun _ h => h)
def prior57 : List Block := [⟨73730,2,122883⟩,⟨182613,1,124671⟩]
private def next57 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next57) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨648,1,2508⟩::prior57) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨1160,1,2892⟩::prior57) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act2 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨4616,1,3468⟩::prior57) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act4 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨5128,1,3852⟩::prior57) (dest:=prior5) (by decide +kernel) p5),(by simp)⟩)⟩)⟩)⟩)
def prior58 : List Block := [⟨76117,1,124671⟩,⟨163840,2,184320⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t58 (fun _ h => h)
def prior59 : List Block := [⟨76117,1,124671⟩,⟨180226,2,122883⟩]
private def next59 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next59) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨648,1,2508⟩::prior59) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨1160,1,2892⟩::prior59) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act2 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨4616,1,3468⟩::prior59) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act4 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨5128,1,3852⟩::prior59) (dest:=prior6) (by decide +kernel) p6),(by simp)⟩)⟩)⟩)⟩)
def prior60 : List Block := [⟨90453,1,184575⟩,⟨168962,1,188163⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t60 (fun _ h => h)
def prior61 : List Block := [⟨90453,1,184575⟩,⟨171018,1,186639⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 :=
  CoverBook.atBlocks_of_partition HeavyS2P0L80.ZEGT32To75.t61 (fun _ h => h)
def prior62 : List Block := [⟨92503,1,186108⟩,⟨163840,2,184320⟩]
private def next62 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next62) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨648,1,2508⟩::prior62) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨1160,1,2892⟩::prior62) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act2 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨4616,1,3468⟩::prior62) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act4 SelfS2P0L80G16.act16) SelfS2P0L80G1x2x4x8.act8) (prior:=⟨5128,1,3852⟩::prior62) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)⟩)⟩)⟩)
def prior63 : List Block := [⟨10581,1,26367⟩]
private def next63 : List Block := [⟨65536,2,98304⟩,⟨114690,2,188419⟩,⟨114696,2,188428⟩,⟨114720,2,188464⟩,⟨131072,2,163840⟩,⟨180226,2,122883⟩,⟨180232,2,122892⟩,⟨180256,2,122928⟩,⟨245762,2,24579⟩,⟨245768,2,24588⟩,⟨245792,2,24624⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next63) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨65536,2,98304⟩::prior63) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨114690,2,188419⟩::prior63) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G16.act16) (prior:=⟨114696,2,188428⟩::prior63) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act8 (prior:=⟨114720,2,188464⟩::prior63) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act1 (prior:=⟨131072,2,163840⟩::prior63) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act1 (prior:=⟨180226,2,122883⟩::prior63) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L80G1x2x4x8.act1 SelfS2P0L80G16.act16) SelfS2P0L80G16.act16) (prior:=⟨180232,2,122892⟩::prior63) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G1x2x4x8.act1 SelfS2P0L80G1x2x4x8.act8) (prior:=⟨180256,2,122928⟩::prior63) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨245762,2,24579⟩::prior63) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L80G16.act16 SelfS2P0L80G16.act16) (prior:=⟨245768,2,24588⟩::prior63) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L80G1x2x4x8.act8 (prior:=⟨245792,2,24624⟩::prior63) (dest:=prior38) (by decide +kernel) p38),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L80.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L80.Grouped.p63
