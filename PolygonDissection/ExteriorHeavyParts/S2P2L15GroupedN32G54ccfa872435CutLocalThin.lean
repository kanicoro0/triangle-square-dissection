import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L15Data
import PolygonDissection.ExteriorHeavyParts.S2P2L15GroupedN0G02631793446bCutLocal
import PolygonDissection.ExteriorHeavyParts.S2P2L15ZEGT0To51
import PolygonDissection.ExteriorHeavyParts.S2P2L15ZEGT52To84
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L15G1x2
import PolygonDissection.ExteriorPriorSubset
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩,⟨25256,1,219644⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t32 (fun _ h => h)
def prior33 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩,⟨33472,1,190912⟩]
private def next33 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨29736,1,220988⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next33) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨5128,1,3852⟩::prior33) (dest:=prior0) (by decide +kernel) p0),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L15G1x2.act2 (prior:=⟨5152,1,3888⟩::prior33) (dest:=prior0) (by decide +kernel) p0),(List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨29736,1,220988⟩::prior33) (dest:=prior2) (by decide +kernel) p2),(by simp)⟩)⟩)⟩)
def prior34 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩,⟨49800,1,186828⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t34 (fun _ h => h)
def prior35 : List Block := [⟨258,2,110787⟩,⟨2069,1,1599⟩,⟨58056,1,113100⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t35 (fun _ h => h)
def prior36 : List Block := [⟨258,2,110787⟩,⟨5128,1,3852⟩,⟨26677,1,218639⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t36 (fun _ h => h)
def prior37 : List Block := [⟨258,2,110787⟩,⟨8904,1,223692⟩,⟨51221,1,185919⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t37 (fun _ h => h)
def prior38 : List Block := [⟨258,2,110787⟩,⟨9384,1,199548⟩,⟨51221,1,185919⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t38 (fun _ h => h)
def prior39 : List Block := [⟨258,2,110787⟩,⟨10325,1,222783⟩,⟨17544,1,23372⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t39 (fun _ h => h)
def prior40 : List Block := [⟨258,2,110787⟩,⟨10325,1,222783⟩,⟨33928,1,166732⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t40 (fun _ h => h)
def prior41 : List Block := [⟨258,2,110787⟩,⟨10325,1,222783⟩,⟨49800,1,186828⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t41 (fun _ h => h)
def prior42 : List Block := [⟨258,2,110787⟩,⟨26653,1,218675⟩,⟨33952,1,166768⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t42 (fun _ h => h)
def prior43 : List Block := [⟨264,2,98508⟩,⟨642,1,14787⟩,⟨2069,1,1599⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t43 (fun _ h => h)
def prior44 : List Block := [⟨264,2,98508⟩,⟨642,1,14787⟩,⟨59477,1,112191⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t44 (fun _ h => h)
def prior45 : List Block := [⟨264,2,98508⟩,⟨672,1,2544⟩,⟨2069,1,1599⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t45 (fun _ h => h)
def prior46 : List Block := [⟨264,2,98508⟩,⟨672,1,2544⟩,⟨59415,1,124476⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t46 (fun _ h => h)
def prior47 : List Block := [⟨264,2,98508⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t47 (fun _ h => h)
def prior48 : List Block := [⟨264,2,98508⟩,⟨2069,1,1599⟩,⟨17056,1,23024⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t48 (fun _ h => h)
def prior49 : List Block := [⟨264,2,98508⟩,⟨2069,1,1599⟩,⟨41666,1,121283⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t49 (fun _ h => h)
def prior50 : List Block := [⟨264,2,98508⟩,⟨2069,1,1599⟩,⟨58018,1,125427⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t50 (fun _ h => h)
def prior51 : List Block := [⟨264,2,98508⟩,⟨2069,1,1599⟩,⟨58050,1,100803⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT0To51.t51 (fun _ h => h)
def prior52 : List Block := [⟨264,2,98508⟩,⟨2069,1,1599⟩,⟨58080,1,113136⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT52To84.t52 (fun _ h => h)
def prior53 : List Block := [⟨264,2,98508⟩,⟨5122,1,16131⟩,⟨59477,1,112191⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT52To84.t53 (fun _ h => h)
def prior54 : List Block := [⟨264,2,98508⟩,⟨5152,1,3888⟩,⟨59415,1,124476⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT52To84.t54 (fun _ h => h)
def prior55 : List Block := [⟨264,2,98508⟩,⟨9378,1,211827⟩,⟨18453,1,22079⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT52To84.t55 (fun _ h => h)
def prior56 : List Block := [⟨264,2,98508⟩,⟨18453,1,22079⟩,⟨33922,1,179011⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT52To84.t56 (fun _ h => h)
def prior57 : List Block := [⟨264,2,98508⟩,⟨18453,1,22079⟩,⟨41666,1,121283⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT52To84.t57 (fun _ h => h)
def prior58 : List Block := [⟨264,2,98508⟩,⟨18453,1,22079⟩,⟨46146,1,122627⟩]
private def next58 : List Block := [⟨672,1,2544⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next58) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(CoverBook.of_subset (prior:=⟨672,1,2544⟩::prior58) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)
def prior59 : List Block := [⟨320,2,123072⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT52To84.t59 (fun _ h => h)
def prior60 : List Block := [⟨320,2,123072⟩,⟨648,1,2508⟩,⟨10263,1,210492⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT52To84.t60 (fun _ h => h)
def prior61 : List Block := [⟨320,2,123072⟩,⟨648,1,2508⟩,⟨51221,1,185919⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT52To84.t61 (fun _ h => h)
def prior62 : List Block := [⟨320,2,123072⟩,⟨648,1,2508⟩,⟨59415,1,124476⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT52To84.t62 (fun _ h => h)
def prior63 : List Block := [⟨320,2,123072⟩,⟨1154,1,15171⟩,⟨26653,1,218675⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L15.ZEGT52To84.t63 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L15.Grouped.p63
