import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L28Data
import PolygonDissection.ExteriorHeavyParts.S2P1L28GroupedBasisN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT128To159
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT192To220
import PolygonDissection.ExteriorHeavyParts.S2P1L28HZEGT64To95
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior128 : List Block := [⟨1154,1,15171⟩,⟨59741,1,177907⟩,⟨65536,2,163840⟩]
theorem p128 : CoverBook.AtBlocks record.model prior128 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t220.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t220 (by exact fun _ h => h))
def prior129 : List Block := [⟨1160,1,2892⟩,⟨2338,2,112371⟩,⟨57365,1,217151⟩]
theorem p129 : CoverBook.AtBlocks record.model prior129 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t65.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t65 (by exact fun _ h => h))
def prior130 : List Block := [⟨1160,1,2892⟩,⟨8194,2,208899⟩,⟨117077,1,210687⟩]
private def next130 : List Block := [⟨4640,1,3504⟩]
theorem p130 : CoverBook.AtBlocks record.model prior130 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next130) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior130) (dest:=prior9) (by decide +kernel) p9),(by simp)⟩)
def prior131 : List Block := [⟨1160,1,2892⟩,⟨8224,2,196656⟩,⟨117015,1,222972⟩]
private def next131 : List Block := [⟨4672,1,28032⟩]
theorem p131 : CoverBook.AtBlocks record.model prior131 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next131) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4672,1,28032⟩::prior131) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)
def prior132 : List Block := [⟨1160,1,2892⟩,⟨8256,2,221184⟩,⟨18711,1,112380⟩]
private def next132 : List Block := [⟨4640,1,3504⟩,⟨102944,1,187824⟩]
theorem p132 : CoverBook.AtBlocks record.model prior132 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next132) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior132) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨102944,1,187824⟩::prior132) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)⟩)
def prior133 : List Block := [⟨1160,1,2892⟩,⟨8256,2,221184⟩,⟨117015,1,222972⟩]
private def next133 : List Block := [⟨4640,1,3504⟩]
theorem p133 : CoverBook.AtBlocks record.model prior133 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next133) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior133) (dest:=prior11) (by decide +kernel) p11),(by simp)⟩)
def prior134 : List Block := [⟨1160,1,2892⟩,⟨18711,1,112380⟩,⟨40992,2,217136⟩]
private def next134 : List Block := [⟨70208,1,191872⟩]
theorem p134 : CoverBook.AtBlocks record.model prior134 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next134) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨70208,1,191872⟩::prior134) (dest:=prior20) (by decide +kernel) p20),(by simp)⟩)
def prior135 : List Block := [⟨1160,1,2892⟩,⟨18711,1,112380⟩,⟨98304,2,184320⟩]
private def next135 : List Block := [⟨4640,1,3504⟩,⟨12896,1,224688⟩]
theorem p135 : CoverBook.AtBlocks record.model prior135 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next135) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior135) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨12896,1,224688⟩::prior135) (dest:=prior19) (by decide +kernel) p19),(by simp)⟩)⟩)
def prior136 : List Block := [⟨1160,1,2892⟩,⟨18711,1,112380⟩,⟨106560,2,110592⟩]
private def next136 : List Block := [⟨4640,1,3504⟩]
theorem p136 : CoverBook.AtBlocks record.model prior136 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next136) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior136) (dest:=prior13) (by decide +kernel) p13),(by simp)⟩)
def prior137 : List Block := [⟨1160,1,2892⟩,⟨18773,1,124671⟩,⟨106498,2,122883⟩]
private def next137 : List Block := [⟨4640,1,3504⟩]
theorem p137 : CoverBook.AtBlocks record.model prior137 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next137) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior137) (dest:=prior14) (by decide +kernel) p14),(by simp)⟩)
def prior138 : List Block := [⟨1160,1,2892⟩,⟨24597,1,196671⟩,⟨32768,2,20480⟩]
theorem p138 : CoverBook.AtBlocks record.model prior138 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior139 : List Block := [⟨1160,1,2892⟩,⟨24597,1,196671⟩,⟨67906,2,218819⟩]
theorem p139 : CoverBook.AtBlocks record.model prior139 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t64.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t64 (by exact fun _ h => h))
def prior140 : List Block := [⟨1160,1,2892⟩,⟨24597,1,196671⟩,⟨100642,2,222963⟩]
theorem p140 : CoverBook.AtBlocks record.model prior140 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t64.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t64 (by exact fun _ h => h))
def prior141 : List Block := [⟨1160,1,2892⟩,⟨24597,1,196671⟩,⟨100674,2,198339⟩]
theorem p141 : CoverBook.AtBlocks record.model prior141 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t64.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t64 (by exact fun _ h => h))
def prior142 : List Block := [⟨1160,1,2892⟩,⟨26967,1,186108⟩,⟨98304,2,184320⟩]
private def next142 : List Block := [⟨4640,1,3504⟩]
theorem p142 : CoverBook.AtBlocks record.model prior142 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next142) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior142) (dest:=prior15) (by decide +kernel) p15),(by simp)⟩)
def prior143 : List Block := [⟨1160,1,2892⟩,⟨57365,1,217151⟩,⟨67906,2,218819⟩]
theorem p143 : CoverBook.AtBlocks record.model prior143 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t65.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t65 (by exact fun _ h => h))
def prior144 : List Block := [⟨1160,1,2892⟩,⟨59735,1,165628⟩,⟨65536,2,163840⟩]
theorem p144 : CoverBook.AtBlocks record.model prior144 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t220.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t220 (by exact fun _ h => h))
def prior145 : List Block := [⟨1216,1,27456⟩,⟨2050,2,13827⟩,⟨24597,1,196671⟩]
theorem p145 : CoverBook.AtBlocks record.model prior145 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t66.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t66 (by exact fun _ h => h))
def prior146 : List Block := [⟨1216,1,27456⟩,⟨18717,1,100083⟩,⟨106498,2,122883⟩]
theorem p146 : CoverBook.AtBlocks record.model prior146 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t68.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t68 (by exact fun _ h => h))
def prior147 : List Block := [⟨1216,1,27456⟩,⟨49429,1,119039⟩,⟨67586,2,177667⟩]
theorem p147 : CoverBook.AtBlocks record.model prior147 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t67.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t67 (by exact fun _ h => h))
def prior148 : List Block := [⟨1216,1,27456⟩,⟨51221,1,22079⟩,⟨65536,2,163840⟩]
theorem p148 : CoverBook.AtBlocks record.model prior148 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t220.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t220 (by exact fun _ h => h))
def prior149 : List Block := [⟨1474,1,121731⟩,⟨32768,2,20480⟩,⟨83989,1,165439⟩]
theorem p149 : CoverBook.AtBlocks record.model prior149 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior150 : List Block := [⟨1832,1,98940⟩,⟨32768,2,20480⟩,⟨83989,1,165439⟩]
theorem p150 : CoverBook.AtBlocks record.model prior150 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t199.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t199 (by exact fun _ h => h))
def prior151 : List Block := [⟨2050,2,13827⟩,⟨9416,1,224076⟩,⟨16661,1,98559⟩]
theorem p151 : CoverBook.AtBlocks record.model prior151 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t69.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t69 (by exact fun _ h => h))
def prior152 : List Block := [⟨2050,2,13827⟩,⟨16661,1,98559⟩,⟨66752,1,191296⟩]
theorem p152 : CoverBook.AtBlocks record.model prior152 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT128To159.t153.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t153 (by exact fun _ h => h))
def prior153 : List Block := [⟨2050,2,13827⟩,⟨16661,1,98559⟩,⟨106560,2,110592⟩]
theorem p153 : CoverBook.AtBlocks record.model prior153 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT128To159.t154.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t154 (by exact fun _ h => h))
def prior154 : List Block := [⟨2050,2,13827⟩,⟨16661,1,98559⟩,⟨107208,1,113100⟩]
theorem p154 : CoverBook.AtBlocks record.model prior154 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT128To159.t155.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT128To159.t155 (by exact fun _ h => h))
def prior155 : List Block := [⟨2050,2,13827⟩,⟨16661,1,98559⟩,⟨111688,1,114444⟩]
theorem p155 : CoverBook.AtBlocks record.model prior155 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t70.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t70 (by exact fun _ h => h))
def prior156 : List Block := [⟨2050,2,13827⟩,⟨24597,1,196671⟩,⟨67016,1,224140⟩]
theorem p156 : CoverBook.AtBlocks record.model prior156 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t71.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t71 (by exact fun _ h => h))
def prior157 : List Block := [⟨2050,2,13827⟩,⟨24597,1,196671⟩,⟨98624,2,209088⟩]
theorem p157 : CoverBook.AtBlocks record.model prior157 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT192To220.t192.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT192To220.t192 (by exact fun _ h => h))
def prior158 : List Block := [⟨2050,2,13827⟩,⟨24597,1,196671⟩,⟨99272,1,211212⟩]
theorem p158 : CoverBook.AtBlocks record.model prior158 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t72.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t72 (by exact fun _ h => h))
def prior159 : List Block := [⟨2050,2,13827⟩,⟨24597,1,196671⟩,⟨103752,1,212940⟩]
theorem p159 : CoverBook.AtBlocks record.model prior159 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L28.HZEGT64To95.t73.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L28.HZEGT64To95.t73 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L28.GroupedBasis.p159
