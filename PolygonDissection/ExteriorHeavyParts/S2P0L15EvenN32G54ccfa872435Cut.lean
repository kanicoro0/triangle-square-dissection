import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P0L15Data
import PolygonDissection.ExteriorHeavyParts.S2P0L15EGT50To64
import PolygonDissection.ExteriorHeavyParts.S2P0L15EGT6To49
import PolygonDissection.ExteriorHeavyParts.S2P0L15EvenN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.SelfS2P0L15G1x2x4
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L15.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨906,1,14607⟩,⟨125013,1,13887⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT6To49.t32.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT6To49.t32 (by exact fun _ h => h))
def prior33 : List Block := [⟨5122,1,3843⟩,⟨24917,1,184575⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT6To49.t33.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT6To49.t33 (by exact fun _ h => h))
def prior34 : List Block := [⟨5122,1,3843⟩,⟨57685,1,164095⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT6To49.t34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT6To49.t34 (by exact fun _ h => h))
def prior35 : List Block := [⟨5122,1,3843⟩,⟨90453,1,20735⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT6To49.t35.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT6To49.t35 (by exact fun _ h => h))
def prior36 : List Block := [⟨5122,1,3843⟩,⟨123221,1,255⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT6To49.t36.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT6To49.t36 (by exact fun _ h => h))
def prior37 : List Block := [⟨7178,1,2319⟩,⟨24917,1,184575⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT6To49.t37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT6To49.t37 (by exact fun _ h => h))
def prior38 : List Block := [⟨7178,1,2319⟩,⟨57685,1,164095⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT6To49.t38.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT6To49.t38 (by exact fun _ h => h))
def prior39 : List Block := [⟨7178,1,2319⟩,⟨90453,1,20735⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT6To49.t39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT6To49.t39 (by exact fun _ h => h))
def prior40 : List Block := [⟨7178,1,2319⟩,⟨123221,1,255⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT6To49.t40.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT6To49.t40 (by exact fun _ h => h))
def prior41 : List Block := [⟨8194,2,122883⟩,⟨18773,1,210687⟩]
private def next41 : List Block := [⟨98304,2,184320⟩,⟨98952,1,186828⟩,⟨98976,1,186864⟩,⟨99464,1,187212⟩,⟨99488,1,187248⟩,⟨102920,1,187788⟩,⟨102944,1,187824⟩,⟨103432,1,188172⟩,⟨103456,1,188208⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next41) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨98304,2,184320⟩::prior41) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨98952,1,186828⟩::prior41) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act2 SelfS2P0L15G1x2x4.act4) (prior:=⟨98976,1,186864⟩::prior41) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨99464,1,187212⟩::prior41) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act2 SelfS2P0L15G1x2x4.act4) (prior:=⟨99488,1,187248⟩::prior41) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L15G1x2x4.act1 (prior:=⟨102920,1,187788⟩::prior41) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L15G1x2x4.act1 SelfS2P0L15G1x2x4.act2) SelfS2P0L15G1x2x4.act4) (prior:=⟨102944,1,187824⟩::prior41) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨103432,1,188172⟩::prior41) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act2 SelfS2P0L15G1x2x4.act4) (prior:=⟨103456,1,188208⟩::prior41) (dest:=prior24) (by decide +kernel) p24),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior42 : List Block := [⟨8194,2,122883⟩,⟨117077,1,124671⟩]
private def next42 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next42) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act4 SelfS2P0L15G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior42) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L15G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior42) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act4 SelfS2P0L15G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior42) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L15G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior42) (dest:=prior14) (by decide +kernel) p14),(by simp)⟩)⟩)⟩)⟩)
def prior43 : List Block := [⟨16386,2,196611⟩,⟨76117,1,218879⟩]
private def next43 : List Block := [⟨32768,2,20480⟩,⟨33416,1,22988⟩,⟨33440,1,23024⟩,⟨33928,1,23372⟩,⟨33952,1,23408⟩,⟨37384,1,23948⟩,⟨37408,1,23984⟩,⟨37896,1,24332⟩,⟨37920,1,24368⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 15)) (next:=next43) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,20480⟩::prior43) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33416,1,22988⟩::prior43) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act2 SelfS2P0L15G1x2x4.act4) (prior:=⟨33440,1,23024⟩::prior43) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33928,1,23372⟩::prior43) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act2 SelfS2P0L15G1x2x4.act4) (prior:=⟨33952,1,23408⟩::prior43) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L15G1x2x4.act1 (prior:=⟨37384,1,23948⟩::prior43) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P0L15G1x2x4.act1 SelfS2P0L15G1x2x4.act2) SelfS2P0L15G1x2x4.act4) (prior:=⟨37408,1,23984⟩::prior43) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37896,1,24332⟩::prior43) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act2 SelfS2P0L15G1x2x4.act4) (prior:=⟨37920,1,24368⟩::prior43) (dest:=prior28) (by decide +kernel) p28),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior44 : List Block := [⟨16386,2,196611⟩,⟨108885,1,198399⟩]
private def next44 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next44) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act4 SelfS2P0L15G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior44) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L15G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior44) (dest:=prior7) (by decide +kernel) p7),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act4 SelfS2P0L15G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior44) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L15G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior44) (dest:=prior15) (by decide +kernel) p15),(by simp)⟩)⟩)⟩)⟩)
def prior45 : List Block := [⟨18773,1,210687⟩,⟨98304,2,184320⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT6To49.t45.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT6To49.t45 (by exact fun _ h => h))
def prior46 : List Block := [⟨18773,1,210687⟩,⟨106498,2,208899⟩]
private def next46 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next46) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act4 SelfS2P0L15G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior46) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L15G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior46) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act4 SelfS2P0L15G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior46) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L15G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior46) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)⟩)⟩)⟩)
def prior47 : List Block := [⟨24917,1,184575⟩,⟨37890,1,24323⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT6To49.t47.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT6To49.t47 (by exact fun _ h => h))
def prior48 : List Block := [⟨24917,1,184575⟩,⟨39946,1,22799⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT6To49.t48.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT6To49.t48 (by exact fun _ h => h))
def prior49 : List Block := [⟨24917,1,184575⟩,⟨70658,1,167683⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT6To49.t49.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT6To49.t49 (by exact fun _ h => h))
def prior50 : List Block := [⟨24917,1,184575⟩,⟨72714,1,166159⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT50To64.t50.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT50To64.t50 (by exact fun _ h => h))
def prior51 : List Block := [⟨24917,1,184575⟩,⟨103426,1,188163⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT50To64.t51.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT50To64.t51 (by exact fun _ h => h))
def prior52 : List Block := [⟨24917,1,184575⟩,⟨105482,1,186639⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT50To64.t52.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT50To64.t52 (by exact fun _ h => h))
def prior53 : List Block := [⟨26967,1,186108⟩,⟨32768,2,20480⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT50To64.t53.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT50To64.t53 (by exact fun _ h => h))
def prior54 : List Block := [⟨26967,1,186108⟩,⟨65536,2,163840⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT50To64.t54.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT50To64.t54 (by exact fun _ h => h))
def prior55 : List Block := [⟨26967,1,186108⟩,⟨98304,2,184320⟩]
private def next55 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next55) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act4 SelfS2P0L15G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior55) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L15G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior55) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act4 SelfS2P0L15G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior55) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L15G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior55) (dest:=prior17) (by decide +kernel) p17),(by simp)⟩)⟩)⟩)⟩)
def prior56 : List Block := [⟨32768,2,20480⟩,⟨76117,1,218879⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT50To64.t56.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT50To64.t56 (by exact fun _ h => h))
def prior57 : List Block := [⟨32768,2,20480⟩,⟨92503,1,22268⟩]
private def next57 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next57) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act4 SelfS2P0L15G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior57) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L15G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior57) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act4 SelfS2P0L15G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior57) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L15G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior57) (dest:=prior18) (by decide +kernel) p18),(by simp)⟩)⟩)⟩)⟩)
def prior58 : List Block := [⟨37890,1,24323⟩,⟨90453,1,20735⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT50To64.t58.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT50To64.t58 (by exact fun _ h => h))
def prior59 : List Block := [⟨39946,1,22799⟩,⟨90453,1,20735⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT50To64.t59.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT50To64.t59 (by exact fun _ h => h))
def prior60 : List Block := [⟨49154,2,217091⟩,⟨76117,1,218879⟩]
private def next60 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨1160,1,2892⟩,⟨1184,1,2928⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next60) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act4 SelfS2P0L15G1x2x4.act2) (prior:=⟨648,1,2508⟩::prior60) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L15G1x2x4.act4 (prior:=⟨672,1,2544⟩::prior60) (dest:=prior11) (by decide +kernel) p11),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P0L15G1x2x4.act4 SelfS2P0L15G1x2x4.act2) (prior:=⟨1160,1,2892⟩::prior60) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P0L15G1x2x4.act4 (prior:=⟨1184,1,2928⟩::prior60) (dest:=prior19) (by decide +kernel) p19),(by simp)⟩)⟩)⟩)⟩)
def prior61 : List Block := [⟨57685,1,164095⟩,⟨70658,1,167683⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT50To64.t61.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT50To64.t61 (by exact fun _ h => h))
def prior62 : List Block := [⟨57685,1,164095⟩,⟨72714,1,166159⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT50To64.t62.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT50To64.t62 (by exact fun _ h => h))
def prior63 : List Block := [⟨59477,1,177727⟩,⟨66178,1,166339⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P0L15.EGT50To64.t63.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P0L15.EGT50To64.t63 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L15.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P0L15.Even.p63
