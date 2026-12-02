import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut2
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN414G7897c8f296bbCut
import PolygonDissection.ExteriorHeavyParts.BPivotN511G34d16ecf6239Cut
import PolygonDissection.ExteriorHeavyParts.BPivotN576Gad9ee3f393adCut
import PolygonDissection.ExteriorHeavyParts.BPivotN621G8f7193aedc4fCut
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1741 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨90824,1,186828⟩]
theorem p1741 : CoverBook.AtBlocks record.model prior1741 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut2.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t2 (by exact fun _ h => h))
def prior1742 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨123560,1,190972⟩]
theorem p1742 : CoverBook.AtBlocks record.model prior1742 :=
  FamilyAction.fromSubset GBAction8.act (dest:=HeavyB.Cut2.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut2.t3 (by exact fun _ h => h))
def prior1743 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨123592,1,166348⟩]
private def next1743 : List Block := [⟨5152,1,3888⟩,⟨136224,1,167728⟩]
theorem p1743 : CoverBook.AtBlocks record.model prior1743 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1743) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1743) (dest:=prior529) (by decide +kernel) p529),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction8.act) GBAction16.act) (prior:=⟨136224,1,167728⟩::prior1743) (dest:=prior591) (by decide +kernel) p591),(by simp)⟩)⟩)
def prior1744 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨213696,1,219584⟩]
private def next1744 : List Block := [⟨5128,1,3852⟩,⟨8200,2,196620⟩,⟨13352,1,200508⟩,⟨37896,1,24332⟩,⟨40968,2,217100⟩,⟨46120,1,220988⟩]
theorem p1744 : CoverBook.AtBlocks record.model prior1744 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1744) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior1744) (dest:=prior530) (by decide +kernel) p530),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior1744) (dest:=prior539) (by decide +kernel) p539),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13352,1,200508⟩::prior1744) (dest:=prior552) (by decide +kernel) p552),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨37896,1,24332⟩::prior1744) (dest:=prior568) (by decide +kernel) p568),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨40968,2,217100⟩::prior1744) (dest:=prior572) (by decide +kernel) p572),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨46120,1,220988⟩::prior1744) (dest:=prior577) (by decide +kernel) p577),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior1745 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨221896,1,22988⟩]
private def next1745 : List Block := [⟨5152,1,3888⟩,⟨37920,1,24368⟩]
theorem p1745 : CoverBook.AtBlocks record.model prior1745 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1745) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1745) (dest:=prior531) (by decide +kernel) p531),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction2.act GBAction8.act) GBAction16.act) (prior:=⟨37920,1,24368⟩::prior1745) (dest:=prior569) (by decide +kernel) p569),(by simp)⟩)⟩)
def prior1746 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨246408,1,223692⟩]
theorem p1746 : CoverBook.AtBlocks record.model prior1746 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut3.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t0 (by exact fun _ h => h))
def prior1747 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨246464,1,199104⟩]
private def next1747 : List Block := [⟨5128,1,3852⟩,⟨8200,2,196620⟩,⟨13352,1,200508⟩]
theorem p1747 : CoverBook.AtBlocks record.model prior1747 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1747) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior1747) (dest:=prior533) (by decide +kernel) p533),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior1747) (dest:=prior541) (by decide +kernel) p541),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13352,1,200508⟩::prior1747) (dest:=prior553) (by decide +kernel) p553),(by simp)⟩)⟩)⟩)
def prior1748 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨254632,1,27132⟩]
private def next1748 : List Block := [⟨5184,1,28416⟩]
theorem p1748 : CoverBook.AtBlocks record.model prior1748 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1748) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior1748) (dest:=prior537) (by decide +kernel) p537),(by simp)⟩)
def prior1749 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨254664,1,2508⟩]
private def next1749 : List Block := [⟨5152,1,3888⟩]
theorem p1749 : CoverBook.AtBlocks record.model prior1749 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1749) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1749) (dest:=prior534) (by decide +kernel) p534),(by simp)⟩)
def prior1751 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨10325,1,222783⟩]
private def next1751 : List Block := [⟨672,1,2544⟩,⟨82592,1,113136⟩,⟨98976,1,121328⟩,⟨148128,1,178672⟩,⟨164512,1,186864⟩,⟨246432,1,223728⟩]
theorem p1751 : CoverBook.AtBlocks record.model prior1751 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1751) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨672,1,2544⟩::prior1751) (dest:=prior440) (by decide +kernel) p440),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨82592,1,113136⟩::prior1751) (dest:=prior603) (by decide +kernel) p603),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction2.act (prior:=⟨98976,1,121328⟩::prior1751) (dest:=prior603) (by decide +kernel) p603),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨148128,1,178672⟩::prior1751) (dest:=prior603) (by decide +kernel) p603),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (prior:=⟨164512,1,186864⟩::prior1751) (dest:=prior603) (by decide +kernel) p603),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨246432,1,223728⟩::prior1751) (dest:=prior604) (by decide +kernel) p604),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior1753 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨92245,1,185919⟩]
theorem p1753 : CoverBook.AtBlocks record.model prior1753 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut7.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t1 (by exact fun _ h => h))
def prior1754 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨124981,1,189967⟩]
private def next1754 : List Block := [⟨704,1,27072⟩,⟨131776,1,190912⟩]
theorem p1754 : CoverBook.AtBlocks record.model prior1754 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1754) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,27072⟩::prior1754) (dest:=prior512) (by decide +kernel) p512),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131776,1,190912⟩::prior1754) (dest:=prior617) (by decide +kernel) p617),(by simp)⟩)⟩)
def prior1755 : List Block := [⟨258,2,195⟩,⟨5128,1,3852⟩,⟨125013,1,165439⟩]
private def next1755 : List Block := [⟨672,1,2544⟩,⟨131744,1,166384⟩]
theorem p1755 : CoverBook.AtBlocks record.model prior1755 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1755) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨672,1,2544⟩::prior1755) (dest:=prior445) (by decide +kernel) p445),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨131744,1,166384⟩::prior1755) (dest:=prior615) (by decide +kernel) p615),(by simp)⟩)⟩)
def prior1759 : List Block := [⟨258,2,195⟩,⟨8872,1,199164⟩,⟨18453,1,13887⟩]
private def next1759 : List Block := [⟨234560,1,212736⟩]
theorem p1759 : CoverBook.AtBlocks record.model prior1759 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1759) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨234560,1,212736⟩::prior1759) (dest:=prior629) (by decide +kernel) p629),(by simp)⟩)
def prior1761 : List Block := [⟨258,2,195⟩,⟨8904,1,223692⟩,⟨83989,1,112191⟩]
private def next1761 : List Block := [⟨5152,1,3888⟩,⟨168992,1,188208⟩]
theorem p1761 : CoverBook.AtBlocks record.model prior1761 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1761) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1761) (dest:=prior599) (by decide +kernel) p599),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168992,1,188208⟩::prior1761) (dest:=prior631) (by decide +kernel) p631),(by simp)⟩)⟩)
def prior1767 : List Block := [⟨258,2,195⟩,⟨10325,1,222783⟩,⟨82568,1,113100⟩]
private def next1767 : List Block := [⟨5152,1,3888⟩,⟨168992,1,188208⟩]
theorem p1767 : CoverBook.AtBlocks record.model prior1767 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1767) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1767) (dest:=prior603) (by decide +kernel) p603),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨168992,1,188208⟩::prior1767) (dest:=prior636) (by decide +kernel) p636),(by simp)⟩)⟩)
def prior1768 : List Block := [⟨258,2,195⟩,⟨10325,1,222783⟩,⟨87048,1,114444⟩]
private def next1768 : List Block := [⟨672,1,2544⟩,⟨164512,1,186864⟩]
theorem p1768 : CoverBook.AtBlocks record.model prior1768 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1768) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨672,1,2544⟩::prior1768) (dest:=prior461) (by decide +kernel) p461),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction2.act) GBAction8.act) GBAction16.act) (prior:=⟨164512,1,186864⟩::prior1768) (dest:=prior636) (by decide +kernel) p636),(by simp)⟩)⟩)
def prior1769 : List Block := [⟨258,2,195⟩,⟨10325,1,222783⟩,⟨246408,1,223692⟩]
private def next1769 : List Block := [⟨5152,1,3888⟩]
theorem p1769 : CoverBook.AtBlocks record.model prior1769 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1769) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1769) (dest:=prior604) (by decide +kernel) p604),(by simp)⟩)
def prior1770 : List Block := [⟨258,2,195⟩,⟨10325,1,222783⟩,⟨250888,1,225036⟩]
private def next1770 : List Block := [⟨672,1,2544⟩]
theorem p1770 : CoverBook.AtBlocks record.model prior1770 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1770) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨672,1,2544⟩::prior1770) (dest:=prior463) (by decide +kernel) p463),(by simp)⟩)
def prior1771 : List Block := [⟨258,2,195⟩,⟨17032,1,14796⟩,⟨67605,1,99903⟩]
private def next1771 : List Block := [⟨5152,1,3888⟩,⟨177248,1,114480⟩]
theorem p1771 : CoverBook.AtBlocks record.model prior1771 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1771) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1771) (dest:=prior605) (by decide +kernel) p605),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨177248,1,114480⟩::prior1771) (dest:=prior643) (by decide +kernel) p643),(by simp)⟩)⟩)
def prior1772 : List Block := [⟨258,2,195⟩,⟨17032,1,14796⟩,⟨108629,1,177727⟩]
private def next1772 : List Block := [⟨5152,1,3888⟩,⟨136224,1,167728⟩]
theorem p1772 : CoverBook.AtBlocks record.model prior1772 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1772) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1772) (dest:=prior606) (by decide +kernel) p606),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GBAction1.act (prior:=⟨136224,1,167728⟩::prior1772) (dest:=prior644) (by decide +kernel) p644),(by simp)⟩)⟩)
def prior1774 : List Block := [⟨258,2,195⟩,⟨18453,1,13887⟩,⟨66184,1,100812⟩]
private def next1774 : List Block := [⟨5152,1,3888⟩,⟨177248,1,114480⟩]
theorem p1774 : CoverBook.AtBlocks record.model prior1774 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1774) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1774) (dest:=prior608) (by decide +kernel) p608),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨177248,1,114480⟩::prior1774) (dest:=prior647) (by decide +kernel) p647),(by simp)⟩)⟩)
def prior1775 : List Block := [⟨258,2,195⟩,⟨18453,1,13887⟩,⟨107208,1,178636⟩]
private def next1775 : List Block := [⟨5152,1,3888⟩,⟨136224,1,167728⟩]
theorem p1775 : CoverBook.AtBlocks record.model prior1775 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1775) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior1775) (dest:=prior609) (by decide +kernel) p609),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp GBAction1.act GBAction8.act) GBAction16.act) (prior:=⟨136224,1,167728⟩::prior1775) (dest:=prior648) (by decide +kernel) p648),(by simp)⟩)⟩)
def prior1776 : List Block := [⟨258,2,195⟩,⟨18453,1,13887⟩,⟨230080,1,211392⟩]
private def next1776 : List Block := [⟨5128,1,3852⟩,⟨8200,2,196620⟩,⟨13352,1,200508⟩]
theorem p1776 : CoverBook.AtBlocks record.model prior1776 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next1776) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior1776) (dest:=prior610) (by decide +kernel) p610),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8200,2,196620⟩::prior1776) (dest:=prior627) (by decide +kernel) p627),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13352,1,200508⟩::prior1776) (dest:=prior637) (by decide +kernel) p637),(by simp)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p1776
