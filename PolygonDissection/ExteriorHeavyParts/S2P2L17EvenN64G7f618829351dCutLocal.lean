import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L17Data
import PolygonDissection.ExteriorHeavyParts.S2P2L17EGT54To94
import PolygonDissection.ExteriorHeavyParts.S2P2L17EGT95To127
import PolygonDissection.ExteriorHeavyParts.S2P2L17EvenN0G02631793446bCutLocal
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior64 : List Block := [⟨648,1,2508⟩,⟨18453,1,120383⟩,⟨33026,2,176323⟩]
theorem p64 : CoverBook.AtBlocks record.model prior64 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t64 (fun _ h => h)
def prior65 : List Block := [⟨648,1,2508⟩,⟨18453,1,120383⟩,⟨33088,2,188608⟩]
theorem p65 : CoverBook.AtBlocks record.model prior65 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t65 (fun _ h => h)
def prior66 : List Block := [⟨648,1,2508⟩,⟨18453,1,120383⟩,⟨41282,2,118979⟩]
theorem p66 : CoverBook.AtBlocks record.model prior66 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t66 (fun _ h => h)
def prior67 : List Block := [⟨648,1,2508⟩,⟨26967,1,165628⟩,⟨32768,2,163840⟩]
theorem p67 : CoverBook.AtBlocks record.model prior67 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t67 (fun _ h => h)
def prior68 : List Block := [⟨704,1,27072⟩,⟨2069,1,99903⟩,⟨57346,2,122883⟩]
theorem p68 : CoverBook.AtBlocks record.model prior68 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t68 (fun _ h => h)
def prior69 : List Block := [⟨704,1,27072⟩,⟨2333,1,100083⟩,⟨57346,2,122883⟩]
theorem p69 : CoverBook.AtBlocks record.model prior69 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t69 (fun _ h => h)
def prior70 : List Block := [⟨936,1,2364⟩,⟨2069,1,99903⟩,⟨16384,2,20480⟩]
theorem p70 : CoverBook.AtBlocks record.model prior70 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t70 (fun _ h => h)
def prior71 : List Block := [⟨936,1,2364⟩,⟨2069,1,99903⟩,⟨57346,2,122883⟩]
theorem p71 : CoverBook.AtBlocks record.model prior71 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t71 (fun _ h => h)
def prior72 : List Block := [⟨936,1,2364⟩,⟨8194,2,208899⟩,⟨18453,1,120383⟩]
theorem p72 : CoverBook.AtBlocks record.model prior72 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t72 (fun _ h => h)
def prior73 : List Block := [⟨936,1,2364⟩,⟨8256,2,221184⟩,⟨18453,1,120383⟩]
theorem p73 : CoverBook.AtBlocks record.model prior73 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t73 (fun _ h => h)
def prior74 : List Block := [⟨968,1,26892⟩,⟨2069,1,99903⟩,⟨57346,2,122883⟩]
theorem p74 : CoverBook.AtBlocks record.model prior74 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t74 (fun _ h => h)
def prior75 : List Block := [⟨1154,1,15171⟩,⟨8200,2,196620⟩,⟨51541,1,210687⟩]
theorem p75 : CoverBook.AtBlocks record.model prior75 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t75 (fun _ h => h)
def prior76 : List Block := [⟨1154,1,15171⟩,⟨18453,1,120383⟩,⟨33088,2,188608⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t76 (fun _ h => h)
def prior77 : List Block := [⟨1154,1,15171⟩,⟨26973,1,177907⟩,⟨32768,2,163840⟩]
theorem p77 : CoverBook.AtBlocks record.model prior77 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t77 (fun _ h => h)
def prior78 : List Block := [⟨1160,1,2892⟩,⟨2327,1,112380⟩,⟨8256,2,221184⟩]
private def next78 : List Block := [⟨4640,1,3504⟩,⟨53792,1,187824⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next78) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior78) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨53792,1,187824⟩::prior78) (dest:=prior10) (by decide +kernel) p10),(by simp)⟩)⟩)
def prior79 : List Block := [⟨1160,1,2892⟩,⟨2327,1,112380⟩,⟨24608,2,217136⟩]
private def next79 : List Block := [⟨37440,1,191872⟩]
theorem p79 : CoverBook.AtBlocks record.model prior79 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next79) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37440,1,191872⟩::prior79) (dest:=prior12) (by decide +kernel) p12),(by simp)⟩)
def prior80 : List Block := [⟨1160,1,2892⟩,⟨2327,1,112380⟩,⟨49152,2,184320⟩]
private def next80 : List Block := [⟨4640,1,3504⟩,⟨12896,1,224688⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next80) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior80) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨12896,1,224688⟩::prior80) (dest:=prior11) (by decide +kernel) p11),(by simp)⟩)⟩)
def prior81 : List Block := [⟨1160,1,2892⟩,⟨2327,1,112380⟩,⟨57408,2,110592⟩]
private def next81 : List Block := [⟨4640,1,3504⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next81) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior81) (dest:=prior9) (by decide +kernel) p9),(by simp)⟩)
def prior82 : List Block := [⟨1160,1,2892⟩,⟨2389,1,124671⟩,⟨57346,2,122883⟩]
private def next82 : List Block := [⟨4640,1,3504⟩]
theorem p82 : CoverBook.AtBlocks record.model prior82 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next82) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior82) (dest:=prior13) (by decide +kernel) p13),(by simp)⟩)
def prior83 : List Block := [⟨1160,1,2892⟩,⟨8194,2,208899⟩,⟨51541,1,210687⟩]
private def next83 : List Block := [⟨4640,1,3504⟩]
theorem p83 : CoverBook.AtBlocks record.model prior83 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next83) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior83) (dest:=prior15) (by decide +kernel) p15),(by simp)⟩)
def prior84 : List Block := [⟨1160,1,2892⟩,⟨8224,2,196656⟩,⟨51479,1,222972⟩]
private def next84 : List Block := [⟨4672,1,28032⟩]
theorem p84 : CoverBook.AtBlocks record.model prior84 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next84) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4672,1,28032⟩::prior84) (dest:=prior18) (by decide +kernel) p18),(by simp)⟩)
def prior85 : List Block := [⟨1160,1,2892⟩,⟨8256,2,221184⟩,⟨51479,1,222972⟩]
private def next85 : List Block := [⟨4640,1,3504⟩]
theorem p85 : CoverBook.AtBlocks record.model prior85 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next85) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior85) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)
def prior86 : List Block := [⟨1160,1,2892⟩,⟨10583,1,186108⟩,⟨49152,2,184320⟩]
private def next86 : List Block := [⟨4640,1,3504⟩]
theorem p86 : CoverBook.AtBlocks record.model prior86 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next86) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨4640,1,3504⟩::prior86) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)
def prior87 : List Block := [⟨1160,1,2892⟩,⟨26967,1,165628⟩,⟨32768,2,163840⟩]
theorem p87 : CoverBook.AtBlocks record.model prior87 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t87 (fun _ h => h)
def prior88 : List Block := [⟨1216,1,27456⟩,⟨2333,1,100083⟩,⟨57346,2,122883⟩]
theorem p88 : CoverBook.AtBlocks record.model prior88 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t88 (fun _ h => h)
def prior89 : List Block := [⟨1216,1,27456⟩,⟨18453,1,120383⟩,⟨33026,2,176323⟩]
theorem p89 : CoverBook.AtBlocks record.model prior89 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t89 (fun _ h => h)
def prior90 : List Block := [⟨2069,1,99903⟩,⟨5122,1,16131⟩,⟨57672,2,110796⟩]
theorem p90 : CoverBook.AtBlocks record.model prior90 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t90 (fun _ h => h)
def prior91 : List Block := [⟨2069,1,99903⟩,⟨9354,1,211791⟩,⟨16672,2,20720⟩]
theorem p91 : CoverBook.AtBlocks record.model prior91 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t91 (fun _ h => h)
def prior92 : List Block := [⟨2069,1,99903⟩,⟨9384,1,199548⟩,⟨16384,2,20480⟩]
theorem p92 : CoverBook.AtBlocks record.model prior92 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t92 (fun _ h => h)
def prior93 : List Block := [⟨2069,1,99903⟩,⟨9674,1,220047⟩,⟨16384,2,20480⟩]
theorem p93 : CoverBook.AtBlocks record.model prior93 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t93 (fun _ h => h)
def prior94 : List Block := [⟨2069,1,99903⟩,⟨9794,1,217731⟩,⟨16384,2,20480⟩]
theorem p94 : CoverBook.AtBlocks record.model prior94 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT54To94.t94 (fun _ h => h)
def prior95 : List Block := [⟨2069,1,99903⟩,⟨16384,2,20480⟩,⟨33928,1,166732⟩]
theorem p95 : CoverBook.AtBlocks record.model prior95 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT95To127.t95 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.Even.p95
