import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L147Data
import PolygonDissection.ExteriorHeavyParts.S2P0L147HZEGL251To253
import PolygonDissection.ExteriorHeavyParts.S2P0L147HZEGT0To31
import PolygonDissection.ExteriorHeavyParts.S2P0L147HZEGT32To56
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L147G16
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L147G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.GroupedBasis
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨26709,1,222783⟩,⟨33440,1,113136⟩]
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L147G1x2x4x8.act4 SelfS2P0L147G16.act16) SelfS2P0L147G16.act16) (dest:=HeavyS2P0L147.HZEGT0To31.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t2 (by exact fun _ h => h))
def prior1 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨26709,1,222783⟩,⟨197280,1,186864⟩]
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L147G1x2x4x8.act4 SelfS2P0L147G16.act16) SelfS2P0L147G16.act16) (dest:=HeavyS2P0L147.HZEGT0To31.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t2 (by exact fun _ h => h))
def prior2 : List Block := [⟨258,2,195⟩,⟨26709,1,222783⟩,⟨33416,1,113100⟩,⟨201760,1,188208⟩]
private def terminal2 : RejectedPartition record.model := ⟨HeavyS2P0L147.HZEGL251To253.c253,HeavyS2P0L147.HZEGL251To253.rejects _ (by decide +kernel)⟩
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  FamilyAction.fromSubset SelfS2P0L147G1x2x4x8.act4 (dest:=terminal2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2 (by exact fun _ h => h))
def prior3 : List Block := [⟨258,2,195⟩,⟨26709,1,222783⟩,⟨37896,1,114444⟩,⟨197280,1,186864⟩]
private def terminal3 : RejectedPartition record.model := ⟨HeavyS2P0L147.HZEGL251To253.c251,HeavyS2P0L147.HZEGL251To253.rejects _ (by decide +kernel)⟩
theorem p3 : CoverBook.AtBlocks record.model prior3 :=
  FamilyAction.fromSubset SelfS2P0L147G1x2x4x8.act4 (dest:=terminal3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal3 (by exact fun _ h => h))
def prior4 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨26709,1,222783⟩]
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G16.act16 SelfS2P0L147G16.act16) (dest:=HeavyS2P0L147.HZEGT0To31.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t3 (by exact fun _ h => h))
def prior5 : List Block := [⟨258,2,195⟩,⟨26709,1,222783⟩,⟨33416,1,113100⟩]
private def next5 : List Block := [⟨5152,1,3888⟩,⟨201760,1,188208⟩]
theorem p5 : CoverBook.AtBlocks record.model prior5 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next5) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G1x2x4x8.act8 SelfS2P0L147G16.act16) (prior:=⟨5152,1,3888⟩::prior5) (dest:=prior0) (by decide +kernel) p0),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨201760,1,188208⟩::prior5) (dest:=prior2) (by decide +kernel) p2),(by simp)⟩)⟩)
def prior6 : List Block := [⟨258,2,195⟩,⟨26709,1,222783⟩,⟨197256,1,186828⟩]
private def next6 : List Block := [⟨5152,1,3888⟩,⟨37920,1,114480⟩]
theorem p6 : CoverBook.AtBlocks record.model prior6 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next6) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G1x2x4x8.act8 SelfS2P0L147G16.act16) (prior:=⟨5152,1,3888⟩::prior6) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G1x2x4x8.act8 SelfS2P0L147G16.act16) (prior:=⟨37920,1,114480⟩::prior6) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)⟩)
def prior7 : List Block := [⟨258,2,195⟩,⟨26709,1,222783⟩,⟨230024,1,223692⟩]
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t0 (by exact fun _ h => h))
def prior8 : List Block := [⟨642,1,2499⟩,⟨8200,2,24588⟩,⟨248149,1,26367⟩]
theorem p8 : CoverBook.AtBlocks record.model prior8 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t10.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t10 (by exact fun _ h => h))
def prior9 : List Block := [⟨642,1,2499⟩,⟨10581,1,26367⟩,⟨245768,2,24588⟩]
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t1 (by exact fun _ h => h))
def prior10 : List Block := [⟨642,1,2499⟩,⟨24917,1,221439⟩,⟨198664,2,185868⟩]
theorem p10 : CoverBook.AtBlocks record.model prior10 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t2 (by exact fun _ h => h))
def prior11 : List Block := [⟨642,1,2499⟩,⟨24917,1,221439⟩,⟨231432,2,222732⟩]
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t2 (by exact fun _ h => h))
def prior12 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨32768,2,110592⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t3 (by exact fun _ h => h))
def prior13 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨33032,2,110796⟩]
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t3 (by exact fun _ h => h))
def prior14 : List Block := [⟨642,1,2499⟩,⟨26709,1,222783⟩,⟨196608,2,184320⟩]
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t3 (by exact fun _ h => h))
def prior15 : List Block := [⟨642,1,2499⟩,⟨32768,2,110592⟩,⟨223581,1,112371⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t9.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t9 (by exact fun _ h => h))
def prior16 : List Block := [⟨642,1,2499⟩,⟨65536,2,20480⟩,⟨190813,1,22259⟩]
theorem p16 : CoverBook.AtBlocks record.model prior16 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G16.act16 SelfS2P0L147G16.act16) (dest:=HeavyS2P0L147.HZEGT32To56.t53.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT32To56.t53 (by exact fun _ h => h))
def prior17 : List Block := [⟨642,1,2499⟩,⟨81928,2,217100⟩,⟨174421,1,218879⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t7.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t7 (by exact fun _ h => h))
def prior18 : List Block := [⟨642,1,2499⟩,⟨84309,1,218879⟩,⟨172040,2,217100⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t5.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t5 (by exact fun _ h => h))
def prior19 : List Block := [⟨906,1,2319⟩,⟨26709,1,222783⟩,⟨32768,2,110592⟩]
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t11.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t11 (by exact fun _ h => h))
def prior20 : List Block := [⟨906,1,2319⟩,⟨26709,1,222783⟩,⟨196608,2,184320⟩]
theorem p20 : CoverBook.AtBlocks record.model prior20 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t11.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t11 (by exact fun _ h => h))
def prior21 : List Block := [⟨1154,1,2883⟩,⟨8200,2,24588⟩,⟨248149,1,26367⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t15.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t15 (by exact fun _ h => h))
def prior22 : List Block := [⟨1154,1,2883⟩,⟨10581,1,26367⟩,⟨245768,2,24588⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t16.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t16 (by exact fun _ h => h))
def prior23 : List Block := [⟨1154,1,2883⟩,⟨32768,2,110592⟩,⟨223581,1,112371⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t17.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t17 (by exact fun _ h => h))
def prior24 : List Block := [⟨1154,1,2883⟩,⟨65536,2,20480⟩,⟨190813,1,22259⟩]
theorem p24 : CoverBook.AtBlocks record.model prior24 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L147G16.act16 SelfS2P0L147G16.act16) (dest:=HeavyS2P0L147.HZEGT32To56.t53.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT32To56.t53 (by exact fun _ h => h))
def prior25 : List Block := [⟨1154,1,2883⟩,⟨81928,2,217100⟩,⟨174421,1,218879⟩]
theorem p25 : CoverBook.AtBlocks record.model prior25 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t18.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t18 (by exact fun _ h => h))
def prior26 : List Block := [⟨1154,1,2883⟩,⟨84309,1,218879⟩,⟨172040,2,217100⟩]
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t19.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t19 (by exact fun _ h => h))
def prior27 : List Block := [⟨8194,2,24579⟩,⟨18773,1,198399⟩,⟨229376,2,221184⟩]
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  FamilyAction.fromSubset SelfS2P0L147G1x2x4x8.act1 (dest:=HeavyS2P0L147.HZEGT0To31.t27.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t27 (by exact fun _ h => h))
def prior28 : List Block := [⟨8194,2,24579⟩,⟨18773,1,198399⟩,⟨230024,1,223692⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t20.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t20 (by exact fun _ h => h))
def prior29 : List Block := [⟨8194,2,24579⟩,⟨18773,1,198399⟩,⟨230536,1,224076⟩]
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t21.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t21 (by exact fun _ h => h))
def prior30 : List Block := [⟨8194,2,24579⟩,⟨117077,1,190207⟩,⟨131072,2,163840⟩]
theorem p30 : CoverBook.AtBlocks record.model prior30 :=
  FamilyAction.fromSubset SelfS2P0L147G1x2x4x8.act1 (dest:=HeavyS2P0L147.HZEGT32To56.t52.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT32To56.t52 (by exact fun _ h => h))
def prior31 : List Block := [⟨8194,2,24579⟩,⟨117077,1,190207⟩,⟨131720,1,166348⟩]
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L147.HZEGT0To31.t22.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L147.HZEGT0To31.t22 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.GroupedBasis
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L147.GroupedBasis.p31
