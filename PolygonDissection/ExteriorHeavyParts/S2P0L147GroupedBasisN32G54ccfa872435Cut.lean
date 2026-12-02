import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L147Data
import PolygonDissection.ExteriorHeavyParts.S2P0L147GroupedBasisN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S2P0L147HZEGT0To31
import PolygonDissection.ExteriorHeavyParts.S2P0L147HZEGT32To56
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L147G16
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L147G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.GroupedBasis
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨8194,2,24579⟩,⟨117077,1,190207⟩,⟨132232,1,166732⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t23.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t23 (by exact fun _ h => h))
def prior33 : List Block := [⟨10581,1,26367⟩,⟨114690,2,188419⟩,⟨131072,2,163840⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t24.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t24 (by exact fun _ h => h))
def prior34 : List Block := [⟨10581,1,26367⟩,⟨115338,1,190927⟩,⟨131072,2,163840⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t25.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t25 (by exact fun _ h => h))
def prior35 : List Block := [⟨10581,1,26367⟩,⟨115850,1,191311⟩,⟨131072,2,163840⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t26.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t26 (by exact fun _ h => h))
def prior36 : List Block := [⟨24917,1,221439⟩,⟨32768,2,110592⟩,⟨201730,1,188163⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t28.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t28 (by exact fun _ h => h))
def prior37 : List Block := [⟨24917,1,221439⟩,⟨32768,2,110592⟩,⟨203786,1,186639⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t29.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t29 (by exact fun _ h => h))
def prior38 : List Block := [⟨24917,1,221439⟩,⟨33410,1,113091⟩,⟨198664,2,185868⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT32To56.t40.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT32To56.t40 (by exact fun _ h => h))
def prior39 : List Block := [⟨24917,1,221439⟩,⟨34818,2,112131⟩,⟨66696,1,23372⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t30.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t30 (by exact fun _ h => h))
def prior40 : List Block := [⟨24917,1,221439⟩,⟨34818,2,112131⟩,⟨201736,1,188172⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t31.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t31 (by exact fun _ h => h))
def prior41 : List Block := [⟨24917,1,221439⟩,⟨37890,1,114435⟩,⟨196608,2,184320⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 :=
  FamilyAction.fromSubset SelfS2P0L147G1x2x4x8.act4 (dest:=HeavyS2P0L147.HZEGT32To56.t39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT32To56.t39 (by exact fun _ h => h))
def prior42 : List Block := [⟨24917,1,221439⟩,⟨39946,1,112911⟩,⟨196608,2,184320⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT32To56.t45.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT32To56.t45 (by exact fun _ h => h))
def prior43 : List Block := [⟨26967,1,222972⟩,⟨32768,2,110592⟩,⟨196608,2,184320⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT32To56.t33.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT32To56.t33 (by exact fun _ h => h))
def prior44 : List Block := [⟨26967,1,222972⟩,⟨32768,2,110592⟩,⟨197256,1,186828⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT32To56.t34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT32To56.t34 (by exact fun _ h => h))
def prior45 : List Block := [⟨26967,1,222972⟩,⟨32768,2,110592⟩,⟨197768,1,187212⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT32To56.t35.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT32To56.t35 (by exact fun _ h => h))
def prior46 : List Block := [⟨26967,1,222972⟩,⟨33416,1,113100⟩,⟨196608,2,184320⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G16.act16 SelfS2P0L147G16.act16) (dest:=HeavyS2P0L147.HZEGT32To56.t39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT32To56.t39 (by exact fun _ h => h))
def prior47 : List Block := [⟨26967,1,222972⟩,⟨33928,1,113484⟩,⟨196608,2,184320⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT32To56.t44.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT32To56.t44 (by exact fun _ h => h))
def prior48 : List Block := [⟨32768,2,110592⟩,⟨81922,2,217091⟩,⟨141653,1,190207⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  FamilyAction.fromSubset SelfS2P0L147G1x2x4x8.act1 (dest:=HeavyS2P0L147.HZEGT32To56.t37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT32To56.t37 (by exact fun _ h => h))
def prior49 : List Block := [⟨33410,1,113091⟩,⟨81928,2,217100⟩,⟨141653,1,190207⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT32To56.t38.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT32To56.t38 (by exact fun _ h => h))
def prior50 : List Block := [⟨33922,1,113475⟩,⟨81928,2,217100⟩,⟨141653,1,190207⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT32To56.t43.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT32To56.t43 (by exact fun _ h => h))
def prior51 : List Block := [⟨258,2,195⟩,⟨26709,1,222783⟩]
private def next51 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨33416,1,113100⟩,⟨33440,1,113136⟩,⟨197256,1,186828⟩,⟨197280,1,186864⟩,⟨230024,1,223692⟩,⟨230048,1,223728⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next51) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior51) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G1x2x4x8.act8 SelfS2P0L147G16.act16) (prior:=⟨672,1,2544⟩::prior51) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,113100⟩::prior51) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G1x2x4x8.act8 SelfS2P0L147G16.act16) (prior:=⟨33440,1,113136⟩::prior51) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨197256,1,186828⟩::prior51) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G1x2x4x8.act8 SelfS2P0L147G16.act16) (prior:=⟨197280,1,186864⟩::prior51) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨230024,1,223692⟩::prior51) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G1x2x4x8.act8 SelfS2P0L147G16.act16) (prior:=⟨230048,1,223728⟩::prior51) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior52 : List Block := [⟨642,1,2499⟩,⟨59477,1,185919⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t4.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t4 (by exact fun _ h => h))
def prior53 : List Block := [⟨642,1,2499⟩,⟨125013,1,165439⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t6.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t6 (by exact fun _ h => h))
def prior54 : List Block := [⟨642,1,2499⟩,⟨223317,1,112191⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t8.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t8 (by exact fun _ h => h))
def prior55 : List Block := [⟨906,1,2319⟩,⟨59477,1,185919⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t12.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t12 (by exact fun _ h => h))
def prior56 : List Block := [⟨906,1,2319⟩,⟨125013,1,165439⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t13.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t13 (by exact fun _ h => h))
def prior57 : List Block := [⟨906,1,2319⟩,⟨223317,1,112191⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t14.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t14 (by exact fun _ h => h))
def prior58 : List Block := [⟨8194,2,24579⟩,⟨18773,1,198399⟩]
private def next58 : List Block := [⟨229376,2,221184⟩,⟨230024,1,223692⟩,⟨230048,1,223728⟩,⟨230536,1,224076⟩,⟨230560,1,224112⟩,⟨233992,1,224652⟩,⟨234016,1,224688⟩,⟨234504,1,225036⟩,⟨234528,1,225072⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next58) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨229376,2,221184⟩::prior58) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨230024,1,223692⟩::prior58) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G1x2x4x8.act8 SelfS2P0L147G16.act16) (prior:=⟨230048,1,223728⟩::prior58) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨230536,1,224076⟩::prior58) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G1x2x4x8.act8 SelfS2P0L147G16.act16) (prior:=⟨230560,1,224112⟩::prior58) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L147G1x2x4x8.act2 (prior:=⟨233992,1,224652⟩::prior58) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L147G1x2x4x8.act2 SelfS2P0L147G1x2x4x8.act8) SelfS2P0L147G16.act16) (prior:=⟨234016,1,224688⟩::prior58) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L147G1x2x4x8.act4 (prior:=⟨234504,1,225036⟩::prior58) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L147G1x2x4x8.act4 SelfS2P0L147G1x2x4x8.act8) SelfS2P0L147G16.act16) (prior:=⟨234528,1,225072⟩::prior58) (dest:=prior28) (by decide +kernel) p28),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior59 : List Block := [⟨8194,2,24579⟩,⟨117077,1,190207⟩]
private def next59 : List Block := [⟨131072,2,163840⟩,⟨131720,1,166348⟩,⟨131744,1,166384⟩,⟨132232,1,166732⟩,⟨132256,1,166768⟩,⟨135688,1,167308⟩,⟨135712,1,167344⟩,⟨136200,1,167692⟩,⟨136224,1,167728⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 17)) (next:=next59) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨131072,2,163840⟩::prior59) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨131720,1,166348⟩::prior59) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G1x2x4x8.act8 SelfS2P0L147G16.act16) (prior:=⟨131744,1,166384⟩::prior59) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨132232,1,166732⟩::prior59) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G1x2x4x8.act8 SelfS2P0L147G16.act16) (prior:=⟨132256,1,166768⟩::prior59) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L147G1x2x4x8.act2 (prior:=⟨135688,1,167308⟩::prior59) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L147G1x2x4x8.act2 SelfS2P0L147G1x2x4x8.act8) SelfS2P0L147G16.act16) (prior:=⟨135712,1,167344⟩::prior59) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L147G1x2x4x8.act4 (prior:=⟨136200,1,167692⟩::prior59) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L147G1x2x4x8.act4 SelfS2P0L147G1x2x4x8.act8) SelfS2P0L147G16.act16) (prior:=⟨136224,1,167728⟩::prior59) (dest:=prior31) (by decide +kernel) p31),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior60 : List Block := [⟨8194,2,24579⟩,⟨248149,1,26367⟩]
private def next60 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next60) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G16.act16 SelfS2P0L147G1x2x4x8.act8) (prior:=⟨648,1,2508⟩::prior60) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G16.act16 SelfS2P0L147G1x2x4x8.act8) (prior:=⟨1160,1,2892⟩::prior60) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L147G1x2x4x8.act2 SelfS2P0L147G16.act16) SelfS2P0L147G1x2x4x8.act8) (prior:=⟨4616,1,3468⟩::prior60) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L147G1x2x4x8.act4 SelfS2P0L147G16.act16) SelfS2P0L147G1x2x4x8.act8) (prior:=⟨5128,1,3852⟩::prior60) (dest:=prior8) (by decide +kernel) p8),(by simp)⟩)⟩)⟩)⟩)
def prior61 : List Block := [⟨10581,1,26367⟩,⟨114690,2,188419⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t24.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t24 (by exact fun _ h => h))
def prior62 : List Block := [⟨10581,1,26367⟩,⟨131072,2,163840⟩]
private def next62 : List Block := [⟨114690,2,188419⟩,⟨114696,2,188428⟩,⟨114720,2,188464⟩,⟨115338,1,190927⟩,⟨115362,1,190963⟩,⟨115368,1,190972⟩,⟨115850,1,191311⟩,⟨115874,1,191347⟩,⟨115880,1,191356⟩,⟨119306,1,191887⟩,⟨119330,1,191923⟩,⟨119336,1,191932⟩,⟨119818,1,192271⟩,⟨119842,1,192307⟩,⟨119848,1,192316⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 14)) (next:=next62) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨114690,2,188419⟩::prior62) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G16.act16 SelfS2P0L147G16.act16) (prior:=⟨114696,2,188428⟩::prior62) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L147G1x2x4x8.act8 (prior:=⟨114720,2,188464⟩::prior62) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨115338,1,190927⟩::prior62) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L147G16.act16 (prior:=⟨115362,1,190963⟩::prior62) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L147G1x2x4x8.act8 (prior:=⟨115368,1,190972⟩::prior62) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨115850,1,191311⟩::prior62) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L147G16.act16 (prior:=⟨115874,1,191347⟩::prior62) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L147G1x2x4x8.act8 (prior:=⟨115880,1,191356⟩::prior62) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L147G1x2x4x8.act2 (prior:=⟨119306,1,191887⟩::prior62) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G1x2x4x8.act2 SelfS2P0L147G16.act16) (prior:=⟨119330,1,191923⟩::prior62) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G1x2x4x8.act2 SelfS2P0L147G1x2x4x8.act8) (prior:=⟨119336,1,191932⟩::prior62) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L147G1x2x4x8.act4 (prior:=⟨119818,1,192271⟩::prior62) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G1x2x4x8.act4 SelfS2P0L147G16.act16) (prior:=⟨119842,1,192307⟩::prior62) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G1x2x4x8.act4 SelfS2P0L147G1x2x4x8.act8) (prior:=⟨119848,1,192316⟩::prior62) (dest:=prior34) (by decide +kernel) p34),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior63 : List Block := [⟨10581,1,26367⟩,⟨229376,2,221184⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t27.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t27 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.GroupedBasis
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.GroupedBasis.p63
