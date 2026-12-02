import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotCut1
import PolygonDissection.ExteriorHeavyParts.BPivotCut2
import PolygonDissection.ExteriorHeavyParts.BPivotCut4
import PolygonDissection.ExteriorHeavyParts.BPivotCut5
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN414G7897c8f296bbCut
import PolygonDissection.ExteriorHeavyParts.BPivotN511G34d16ecf6239Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN576Gad9ee3f393adCut
import PolygonDissection.ExteriorHeavyParts.BU640To655
import PolygonDissection.ExteriorHeavyParts.BU656To671
import PolygonDissection.ExteriorHeavyParts.BU672To687
import PolygonDissection.ExteriorHeavyParts.BU720To727
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction4
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1711 : List Block := [⟨16642,2,12483⟩,⟨42152,1,220028⟩,⟨67605,1,99903⟩,⟨135744,1,191872⟩]
private def terminal1711 : RejectedPartition record.model := ⟨HeavyB.U720To727.c727,HeavyB.U720To727.rejects _ (by decide +kernel)⟩
theorem p1711 : CoverBook.AtBlocks record.model prior1711 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1711.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1711 (by exact fun _ h => h))
def prior1712 : List Block := [⟨17538,1,15171⟩,⟨34837,1,22079⟩,⟨65536,2,98304⟩,⟨144232,1,126332⟩]
private def terminal1712 : RejectedPartition record.model := ⟨HeavyB.U640To655.c642,HeavyB.U640To655.rejects _ (by decide +kernel)⟩
theorem p1712 : CoverBook.AtBlocks record.model prior1712 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1712.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1712 (by exact fun _ h => h))
def prior1713 : List Block := [⟨17538,1,15171⟩,⟨43037,1,218675⟩,⟨65856,2,123072⟩,⟨135712,1,167344⟩]
private def terminal1713 : RejectedPartition record.model := ⟨HeavyB.U672To687.c677,HeavyB.U672To687.rejects _ (by decide +kernel)⟩
theorem p1713 : CoverBook.AtBlocks record.model prior1713 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction16.act) GBAction8.act) (dest:=terminal1713.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1713 (by exact fun _ h => h))
def prior1714 : List Block := [⟨17984,1,21120⟩,⟨35095,1,22268⟩,⟨65536,2,98304⟩,⟨143528,1,99452⟩]
private def terminal1714 : RejectedPartition record.model := ⟨HeavyB.U656To671.c660,HeavyB.U656To671.rejects _ (by decide +kernel)⟩
theorem p1714 : CoverBook.AtBlocks record.model prior1714 :=
  FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction4.act) (dest:=terminal1714.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1714 (by exact fun _ h => h))
def prior1715 : List Block := [⟨18186,1,12879⟩,⟨34837,1,22079⟩,⟨65536,2,98304⟩,⟨143584,1,124016⟩]
private def terminal1715 : RejectedPartition record.model := ⟨HeavyB.U640To655.c643,HeavyB.U640To655.rejects _ (by decide +kernel)⟩
theorem p1715 : CoverBook.AtBlocks record.model prior1715 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal1715.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1715 (by exact fun _ h => h))
def prior1716 : List Block := [⟨18453,1,13887⟩,⟨42122,1,219983⟩,⟨65824,2,98544⟩,⟨135744,1,191872⟩]
private def terminal1716 : RejectedPartition record.model := ⟨HeavyB.U640To655.c644,HeavyB.U640To655.rejects _ (by decide +kernel)⟩
theorem p1716 : CoverBook.AtBlocks record.model prior1716 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1716.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1716 (by exact fun _ h => h))
def prior1717 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩]
theorem p1717 : CoverBook.AtBlocks record.model prior1717 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior1719 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨10325,1,222783⟩]
theorem p1719 : CoverBook.AtBlocks record.model prior1719 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut4.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t3 (by exact fun _ h => h))
def prior1720 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨18453,1,13887⟩]
theorem p1720 : CoverBook.AtBlocks record.model prior1720 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut5.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t0 (by exact fun _ h => h))
def prior1722 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨67605,1,99903⟩]
theorem p1722 : CoverBook.AtBlocks record.model prior1722 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut6.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t0 (by exact fun _ h => h))
def prior1723 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨83989,1,112191⟩]
theorem p1723 : CoverBook.AtBlocks record.model prior1723 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut6.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t2 (by exact fun _ h => h))
def prior1724 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨92245,1,185919⟩]
theorem p1724 : CoverBook.AtBlocks record.model prior1724 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut7.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t0 (by exact fun _ h => h))
def prior1725 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨124981,1,189967⟩]
theorem p1725 : CoverBook.AtBlocks record.model prior1725 :=
  FamilyAction.fromSubset GBAction8.act (dest:=HeavyB.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t2 (by exact fun _ h => h))
def prior1726 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨125013,1,165439⟩]
private def next1726 : List Block := [⟨5152,1,3888⟩,⟨136224,1,167728⟩]
theorem p1726 : CoverBook.AtBlocks record.model prior1726 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1726) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior1726) (dest:=prior445) (by decide +kernel) p445),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136224,1,167728⟩::prior1726) (dest:=prior491) (by decide +kernel) p491),(by simp)⟩)⟩)
def prior1728 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨247829,1,222783⟩]
theorem p1728 : CoverBook.AtBlocks record.model prior1728 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut7.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t3 (by exact fun _ h => h))
def prior1731 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩]
private def next1731 : List Block := [⟨5128,1,3852⟩,⟨8200,2,196620⟩,⟨13352,1,200508⟩,⟨70664,1,102156⟩,⟨122888,2,188428⟩,⟨128040,1,192316⟩,⟨136200,1,167692⟩,⟨188424,2,122892⟩,⟨193576,1,126780⟩,⟨250888,1,225036⟩,⟨253960,2,24588⟩,⟨259112,1,28476⟩]
theorem p1731 : CoverBook.AtBlocks record.model prior1731 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1731) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior1731) (dest:=prior499) (by decide +kernel) p499),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior1731) (dest:=prior500) (by decide +kernel) p500),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13352,1,200508⟩::prior1731) (dest:=prior501) (by decide +kernel) p501),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70664,1,102156⟩::prior1731) (dest:=prior503) (by decide +kernel) p503),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨122888,2,188428⟩::prior1731) (dest:=prior504) (by decide +kernel) p504),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨128040,1,192316⟩::prior1731) (dest:=prior505) (by decide +kernel) p505),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136200,1,167692⟩::prior1731) (dest:=prior503) (by decide +kernel) p503),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨188424,2,122892⟩::prior1731) (dest:=prior504) (by decide +kernel) p504),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨193576,1,126780⟩::prior1731) (dest:=prior505) (by decide +kernel) p505),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨250888,1,225036⟩::prior1731) (dest:=prior507) (by decide +kernel) p507),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨253960,2,24588⟩::prior1731) (dest:=prior508) (by decide +kernel) p508),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨259112,1,28476⟩::prior1731) (dest:=prior509) (by decide +kernel) p509),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior1732 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨67605,1,99903⟩]
private def next1732 : List Block := [⟨5128,1,3852⟩,⟨188424,2,122892⟩,⟨193576,1,126780⟩]
theorem p1732 : CoverBook.AtBlocks record.model prior1732 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1732) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior1732) (dest:=prior511) (by decide +kernel) p511),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188424,2,122892⟩::prior1732) (dest:=prior520) (by decide +kernel) p520),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨193576,1,126780⟩::prior1732) (dest:=prior521) (by decide +kernel) p521),(by simp)⟩)⟩)⟩)
def prior1734 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨8872,1,199164⟩]
theorem p1734 : CoverBook.AtBlocks record.model prior1734 :=
  FamilyAction.fromSubset GBAction8.act (dest:=HeavyB.Cut1.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t0 (by exact fun _ h => h))
def prior1735 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨8904,1,223692⟩]
theorem p1735 : CoverBook.AtBlocks record.model prior1735 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut1.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t1 (by exact fun _ h => h))
def prior1736 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨17032,1,14796⟩]
theorem p1736 : CoverBook.AtBlocks record.model prior1736 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut1.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t2 (by exact fun _ h => h))
def prior1737 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨25256,1,211452⟩]
theorem p1737 : CoverBook.AtBlocks record.model prior1737 :=
  FamilyAction.fromSubset GBAction8.act (dest:=HeavyB.Cut1.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut1.t3 (by exact fun _ h => h))
def prior1738 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨66184,1,100812⟩]
theorem p1738 : CoverBook.AtBlocks record.model prior1738 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut2.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t0 (by exact fun _ h => h))
def prior1739 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨66240,1,125376⟩]
private def next1739 : List Block := [⟨5128,1,3852⟩,⟨24584,2,208908⟩,⟨29736,1,212796⟩,⟨40968,2,217100⟩,⟨46120,1,220988⟩,⟨152584,1,179980⟩,⟨168968,1,188172⟩,⟨188424,2,122892⟩,⟨193576,1,126780⟩]
theorem p1739 : CoverBook.AtBlocks record.model prior1739 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1739) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior1739) (dest:=prior526) (by decide +kernel) p526),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨24584,2,208908⟩::prior1739) (dest:=prior570) (by decide +kernel) p570),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨29736,1,212796⟩::prior1739) (dest:=prior576) (by decide +kernel) p576),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨40968,2,217100⟩::prior1739) (dest:=prior570) (by decide +kernel) p570),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨46120,1,220988⟩::prior1739) (dest:=prior576) (by decide +kernel) p576),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨152584,1,179980⟩::prior1739) (dest:=prior587) (by decide +kernel) p587),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨168968,1,188172⟩::prior1739) (dest:=prior587) (by decide +kernel) p587),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨188424,2,122892⟩::prior1739) (dest:=prior588) (by decide +kernel) p588),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨193576,1,126780⟩::prior1739) (dest:=prior589) (by decide +kernel) p589),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior1740 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨82568,1,113100⟩]
theorem p1740 : CoverBook.AtBlocks record.model prior1740 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut2.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t1 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1740
