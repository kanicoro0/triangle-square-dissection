import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L26Data
import PolygonDissection.ExteriorHeavyParts.S2P1L26EGT43To86
import PolygonDissection.ExteriorHeavyParts.S2P1L26EvenN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.S2P1L26EvenN32G54ccfa872435Cut
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L26G1x2x4
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior64 : List Block := [⟨258,2,110787⟩,⟨57365,1,217151⟩]
private def next64 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨2760,1,192460⟩,⟨2784,1,192496⟩]
theorem p64 : CoverBook.AtBlocks record.model prior64 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next64) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior64) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior64) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2760,1,192460⟩::prior64) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨2784,1,192496⟩::prior64) (dest:=prior12) (by decide +kernel) p12),(by simp)⟩)⟩)⟩)⟩)
def prior65 : List Block := [⟨320,2,123072⟩,⟨51221,1,185919⟩]
private def next65 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1154,1,15171⟩,⟨8842,1,211407⟩,⟨8866,1,211443⟩,⟨9384,1,199548⟩]
theorem p65 : CoverBook.AtBlocks record.model prior65 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next65) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior65) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior65) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior65) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8842,1,211407⟩::prior65) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨8866,1,211443⟩::prior65) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9384,1,199548⟩::prior65) (dest:=prior20) (by decide +kernel) p20),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior66 : List Block := [⟨320,2,123072⟩,⟨57365,1,217151⟩]
private def next66 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨2698,1,180175⟩,⟨2722,1,180211⟩]
theorem p66 : CoverBook.AtBlocks record.model prior66 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next66) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior66) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior66) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2698,1,180175⟩::prior66) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨2722,1,180211⟩::prior66) (dest:=prior18) (by decide +kernel) p18),(by simp)⟩)⟩)⟩)⟩)
def prior67 : List Block := [⟨642,1,14787⟩,⟨59477,1,112191⟩]
theorem p67 : CoverBook.AtBlocks record.model prior67 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L26.EGT43To86.t67.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L26.EGT43To86.t67 (by exact fun _ h => h))
def prior68 : List Block := [⟨648,1,2508⟩,⟨59415,1,124476⟩]
theorem p68 : CoverBook.AtBlocks record.model prior68 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L26.EGT43To86.t68.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L26.EGT43To86.t68 (by exact fun _ h => h))
def prior69 : List Block := [⟨648,1,2508⟩,⟨59477,1,112191⟩]
theorem p69 : CoverBook.AtBlocks record.model prior69 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L26.EGT43To86.t69.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L26.EGT43To86.t69 (by exact fun _ h => h))
def prior70 : List Block := [⟨704,1,27072⟩,⟨59415,1,124476⟩]
theorem p70 : CoverBook.AtBlocks record.model prior70 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L26.EGT43To86.t70.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L26.EGT43To86.t70 (by exact fun _ h => h))
def prior71 : List Block := [⟨906,1,112911⟩,⟨59477,1,112191⟩]
theorem p71 : CoverBook.AtBlocks record.model prior71 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L26.EGT43To86.t71.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L26.EGT43To86.t71 (by exact fun _ h => h))
def prior72 : List Block := [⟨936,1,100668⟩,⟨59415,1,124476⟩]
private def next72 : List Block := []
theorem p72 : CoverBook.AtBlocks record.model prior72 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next72) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next72] at h)
def prior73 : List Block := [⟨936,1,100668⟩,⟨59477,1,112191⟩]
private def next73 : List Block := []
theorem p73 : CoverBook.AtBlocks record.model prior73 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next73) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next73] at h)
def prior74 : List Block := [⟨968,1,125196⟩,⟨59415,1,124476⟩]
theorem p74 : CoverBook.AtBlocks record.model prior74 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L26.EGT43To86.t74.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L26.EGT43To86.t74 (by exact fun _ h => h))
def prior75 : List Block := [⟨2370,2,218819⟩,⟨24597,1,196671⟩]
private def next75 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩,⟨33416,1,22988⟩,⟨33928,1,23372⟩,⟨37384,1,23948⟩,⟨37896,1,24332⟩]
theorem p75 : CoverBook.AtBlocks record.model prior75 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next75) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior75) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior75) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act1 (prior:=⟨4616,1,3468⟩::prior75) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5128,1,3852⟩::prior75) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,22988⟩::prior75) (dest:=prior55) (by decide +kernel) p55),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33928,1,23372⟩::prior75) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act1 (prior:=⟨37384,1,23948⟩::prior75) (dest:=prior56) (by decide +kernel) p56),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨37896,1,24332⟩::prior75) (dest:=prior55) (by decide +kernel) p55),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior76 : List Block := [⟨2370,2,218819⟩,⟨57365,1,217151⟩]
private def next76 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p76 : CoverBook.AtBlocks record.model prior76 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next76) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior76) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior76) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act1 (prior:=⟨4616,1,3468⟩::prior76) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5128,1,3852⟩::prior76) (dest:=prior26) (by decide +kernel) p26),(by simp)⟩)⟩)⟩)⟩)
def prior77 : List Block := [⟨8194,2,208899⟩,⟨49429,1,119039⟩]
private def next77 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨7240,1,190732⟩,⟨7264,1,190768⟩]
theorem p77 : CoverBook.AtBlocks record.model prior77 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next77) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5128,1,3852⟩::prior77) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L26G1x2x4.act2 SelfS2P1L26G1x2x4.act4) (prior:=⟨5152,1,3888⟩::prior77) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨7240,1,190732⟩::prior77) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L26G1x2x4.act2 SelfS2P1L26G1x2x4.act4) (prior:=⟨7264,1,190768⟩::prior77) (dest:=prior42) (by decide +kernel) p42),(by simp)⟩)⟩)⟩)⟩)
def prior78 : List Block := [⟨8194,2,208899⟩,⟨51541,1,210687⟩]
private def next78 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p78 : CoverBook.AtBlocks record.model prior78 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next78) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior78) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior78) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act1 (prior:=⟨4616,1,3468⟩::prior78) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5128,1,3852⟩::prior78) (dest:=prior28) (by decide +kernel) p28),(by simp)⟩)⟩)⟩)⟩)
def prior79 : List Block := [⟨8200,2,196620⟩,⟨51479,1,222972⟩]
private def next79 : List Block := [⟨672,1,2544⟩,⟨1184,1,2928⟩,⟨4640,1,3504⟩,⟨5152,1,3888⟩]
theorem p79 : CoverBook.AtBlocks record.model prior79 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next79) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior79) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior79) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L26G1x2x4.act1 SelfS2P1L26G1x2x4.act4) (prior:=⟨4640,1,3504⟩::prior79) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L26G1x2x4.act2 SelfS2P1L26G1x2x4.act4) (prior:=⟨5152,1,3888⟩::prior79) (dest:=prior29) (by decide +kernel) p29),(by simp)⟩)⟩)⟩)⟩)
def prior80 : List Block := [⟨8200,2,196620⟩,⟨51541,1,210687⟩]
private def next80 : List Block := [⟨642,1,14787⟩,⟨1154,1,15171⟩,⟨4610,1,15747⟩,⟨5122,1,16131⟩]
theorem p80 : CoverBook.AtBlocks record.model prior80 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next80) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior80) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior80) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act1 (prior:=⟨4610,1,15747⟩::prior80) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5122,1,16131⟩::prior80) (dest:=prior21) (by decide +kernel) p21),(by simp)⟩)⟩)⟩)⟩)
def prior81 : List Block := [⟨8256,2,221184⟩,⟨49429,1,119039⟩]
private def next81 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨7178,1,178447⟩,⟨7202,1,178483⟩]
theorem p81 : CoverBook.AtBlocks record.model prior81 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next81) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5128,1,3852⟩::prior81) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L26G1x2x4.act2 SelfS2P1L26G1x2x4.act4) (prior:=⟨5152,1,3888⟩::prior81) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨7178,1,178447⟩::prior81) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L26G1x2x4.act2 SelfS2P1L26G1x2x4.act4) (prior:=⟨7202,1,178483⟩::prior81) (dest:=prior41) (by decide +kernel) p41),(by simp)⟩)⟩)⟩)⟩)
def prior82 : List Block := [⟨8256,2,221184⟩,⟨51479,1,222972⟩]
private def next82 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p82 : CoverBook.AtBlocks record.model prior82 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next82) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior82) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior82) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act1 (prior:=⟨4616,1,3468⟩::prior82) (dest:=prior49) (by decide +kernel) p49),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5128,1,3852⟩::prior82) (dest:=prior31) (by decide +kernel) p31),(by simp)⟩)⟩)⟩)⟩)
def prior83 : List Block := [⟨8514,2,184515⟩,⟨18453,1,165439⟩]
private def next83 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨33416,1,22988⟩,⟨33440,1,23024⟩]
theorem p83 : CoverBook.AtBlocks record.model prior83 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next83) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior83) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior83) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,22988⟩::prior83) (dest:=prior59) (by decide +kernel) p59),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨33440,1,23024⟩::prior83) (dest:=prior59) (by decide +kernel) p59),(by simp)⟩)⟩)⟩)⟩)
def prior84 : List Block := [⟨8514,2,184515⟩,⟨51221,1,185919⟩]
private def next84 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p84 : CoverBook.AtBlocks record.model prior84 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next84) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior84) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior84) (dest:=prior33) (by decide +kernel) p33),(by simp)⟩)⟩)
def prior85 : List Block := [⟨16661,1,98559⟩,⟨32768,2,20480⟩]
private def next85 : List Block := [⟨648,1,2508⟩,⟨3624,1,165052⟩,⟨5128,1,3852⟩,⟨6312,1,164476⟩,⟨9384,1,199548⟩,⟨10954,1,122831⟩,⟨12840,1,200124⟩,⟨15434,1,121103⟩]
theorem p85 : CoverBook.AtBlocks record.model prior85 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next85) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior85) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L26G1x2x4.act1 SelfS2P1L26G1x2x4.act2) (prior:=⟨3624,1,165052⟩::prior85) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5128,1,3852⟩::prior85) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨6312,1,164476⟩::prior85) (dest:=prior54) (by decide +kernel) p54),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9384,1,199548⟩::prior85) (dest:=prior61) (by decide +kernel) p61),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10954,1,122831⟩::prior85) (dest:=prior62) (by decide +kernel) p62),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act1 (prior:=⟨12840,1,200124⟩::prior85) (dest:=prior61) (by decide +kernel) p61),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨15434,1,121103⟩::prior85) (dest:=prior60) (by decide +kernel) p60),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior86 : List Block := [⟨16661,1,98559⟩,⟨43018,2,124431⟩]
theorem p86 : CoverBook.AtBlocks record.model prior86 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P1L26.EGT43To86.t86.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P1L26.EGT43To86.t86 (by exact fun _ h => h))
def prior87 : List Block := [⟨16661,1,98559⟩,⟨43074,2,99843⟩]
private def next87 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩]
theorem p87 : CoverBook.AtBlocks record.model prior87 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next87) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior87) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior87) (dest:=prior35) (by decide +kernel) p35),(by simp)⟩)⟩)
def prior88 : List Block := [⟨16661,1,98559⟩,⟨43080,2,112140⟩]
private def next88 : List Block := [⟨642,1,14787⟩,⟨5122,1,16131⟩]
theorem p88 : CoverBook.AtBlocks record.model prior88 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next88) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior88) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5122,1,16131⟩::prior88) (dest:=prior23) (by decide +kernel) p23),(by simp)⟩)⟩)
def prior89 : List Block := [⟨24597,1,196671⟩,⟨32768,2,20480⟩]
private def next89 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨3018,1,220943⟩,⟨3530,1,220559⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩,⟨6986,1,219983⟩,⟨7498,1,219599⟩]
theorem p89 : CoverBook.AtBlocks record.model prior89 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next89) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior89) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior89) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨3018,1,220943⟩::prior89) (dest:=prior57) (by decide +kernel) p57),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨3530,1,220559⟩::prior89) (dest:=prior58) (by decide +kernel) p58),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act1 (prior:=⟨4616,1,3468⟩::prior89) (dest:=prior50) (by decide +kernel) p50),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5128,1,3852⟩::prior89) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act1 (prior:=⟨6986,1,219983⟩::prior89) (dest:=prior58) (by decide +kernel) p58),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨7498,1,219599⟩::prior89) (dest:=prior57) (by decide +kernel) p57),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior90 : List Block := [⟨24597,1,196671⟩,⟨35082,2,222927⟩]
private def next90 : List Block := [⟨672,1,2544⟩,⟨1184,1,2928⟩,⟨4640,1,3504⟩,⟨5152,1,3888⟩]
theorem p90 : CoverBook.AtBlocks record.model prior90 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next90) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior90) (dest:=prior38) (by decide +kernel) p38),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior90) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L26G1x2x4.act1 SelfS2P1L26G1x2x4.act4) (prior:=⟨4640,1,3504⟩::prior90) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L26G1x2x4.act2 SelfS2P1L26G1x2x4.act4) (prior:=⟨5152,1,3888⟩::prior90) (dest:=prior38) (by decide +kernel) p38),(by simp)⟩)⟩)⟩)⟩)
def prior91 : List Block := [⟨24597,1,196671⟩,⟨35138,2,198339⟩]
private def next91 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p91 : CoverBook.AtBlocks record.model prior91 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next91) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior91) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior91) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act1 (prior:=⟨4616,1,3468⟩::prior91) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5128,1,3852⟩::prior91) (dest:=prior39) (by decide +kernel) p39),(by simp)⟩)⟩)⟩)⟩)
def prior92 : List Block := [⟨24597,1,196671⟩,⟨35144,2,210636⟩]
private def next92 : List Block := [⟨642,1,14787⟩,⟨1154,1,15171⟩,⟨4610,1,15747⟩,⟨5122,1,16131⟩]
theorem p92 : CoverBook.AtBlocks record.model prior92 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next92) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,14787⟩::prior92) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,15171⟩::prior92) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act1 (prior:=⟨4610,1,15747⟩::prior92) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5122,1,16131⟩::prior92) (dest:=prior24) (by decide +kernel) p24),(by simp)⟩)⟩)⟩)⟩)
def prior93 : List Block := [⟨26967,1,22268⟩,⟨32768,2,20480⟩]
private def next93 : List Block := [⟨648,1,2508⟩,⟨1160,1,2892⟩,⟨4616,1,3468⟩,⟨5128,1,3852⟩]
theorem p93 : CoverBook.AtBlocks record.model prior93 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next93) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨648,1,2508⟩::prior93) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1160,1,2892⟩::prior93) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act1 (prior:=⟨4616,1,3468⟩::prior93) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨5128,1,3852⟩::prior93) (dest:=prior40) (by decide +kernel) p40),(by simp)⟩)⟩)⟩)⟩)
def prior94 : List Block := [⟨16661,1,98559⟩]
private def next94 : List Block := [⟨10306,2,120323⟩,⟨32768,2,20480⟩,⟨43018,2,124431⟩,⟨43042,2,124467⟩,⟨43074,2,99843⟩,⟨43080,2,112140⟩,⟨43104,2,112176⟩]
theorem p94 : CoverBook.AtBlocks record.model prior94 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next94) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act2 (prior:=⟨10306,2,120323⟩::prior94) (dest:=prior83) (by decide +kernel) p83),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,20480⟩::prior94) (dest:=prior85) (by decide +kernel) p85),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43018,2,124431⟩::prior94) (dest:=prior86) (by decide +kernel) p86),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨43042,2,124467⟩::prior94) (dest:=prior86) (by decide +kernel) p86),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43074,2,99843⟩::prior94) (dest:=prior87) (by decide +kernel) p87),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43080,2,112140⟩::prior94) (dest:=prior88) (by decide +kernel) p88),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨43104,2,112176⟩::prior94) (dest:=prior88) (by decide +kernel) p88),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior95 : List Block := [⟨24597,1,196671⟩]
private def next95 : List Block := [⟨2370,2,218819⟩,⟨32768,2,20480⟩,⟨35082,2,222927⟩,⟨35106,2,222963⟩,⟨35138,2,198339⟩,⟨35144,2,210636⟩,⟨35168,2,210672⟩]
theorem p95 : CoverBook.AtBlocks record.model prior95 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next95) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2370,2,218819⟩::prior95) (dest:=prior75) (by decide +kernel) p75),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,20480⟩::prior95) (dest:=prior89) (by decide +kernel) p89),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨35082,2,222927⟩::prior95) (dest:=prior90) (by decide +kernel) p90),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨35106,2,222963⟩::prior95) (dest:=prior90) (by decide +kernel) p90),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨35138,2,198339⟩::prior95) (dest:=prior91) (by decide +kernel) p91),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨35144,2,210636⟩::prior95) (dest:=prior92) (by decide +kernel) p92),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L26G1x2x4.act4 (prior:=⟨35168,2,210672⟩::prior95) (dest:=prior92) (by decide +kernel) p92),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L26.Even.p95
