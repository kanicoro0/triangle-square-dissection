import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L158Data
import PolygonDissection.ExteriorHeavyParts.S2P1L158GroupedN0G02631793446bCutLocal
import PolygonDissection.ExteriorHeavyParts.S2P1L158ZEGT126To174
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L158G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior128 : List Block := [⟨1154,1,2883⟩,⟨24597,1,196671⟩,⟨231752,2,198348⟩]
theorem p128 : CoverBook.AtBlocks record.model prior128 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t128 (fun _ h => h)
def prior129 : List Block := [⟨1154,1,2883⟩,⟨35112,2,112380⟩,⟨90133,1,217151⟩]
theorem p129 : CoverBook.AtBlocks record.model prior129 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t129 (fun _ h => h)
def prior130 : List Block := [⟨1154,1,2883⟩,⟨40968,2,208908⟩,⟨215381,1,210687⟩]
theorem p130 : CoverBook.AtBlocks record.model prior130 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t130 (fun _ h => h)
def prior131 : List Block := [⟨1154,1,2883⟩,⟨51485,1,112371⟩,⟨196608,2,184320⟩]
private def next131 : List Block := [⟨4640,1,3504⟩,⟨12896,1,224688⟩]
theorem p131 : CoverBook.AtBlocks record.model prior131 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next131) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act2 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior131) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨12896,1,224688⟩::prior131) (dest:=prior16) (by decide +kernel) p16),(by simp)⟩)⟩)
def prior132 : List Block := [⟨1154,1,2883⟩,⟨51485,1,112371⟩,⟨204864,2,110592⟩]
private def next132 : List Block := [⟨4640,1,3504⟩]
theorem p132 : CoverBook.AtBlocks record.model prior132 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next132) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act2 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior132) (dest:=prior13) (by decide +kernel) p13),(by simp)⟩)
def prior133 : List Block := [⟨1154,1,2883⟩,⟨57365,1,208959⟩,⟨198984,2,210636⟩]
theorem p133 : CoverBook.AtBlocks record.model prior133 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t133 (fun _ h => h)
def prior134 : List Block := [⟨1154,1,2883⟩,⟨59741,1,186099⟩,⟨196608,2,184320⟩]
private def next134 : List Block := [⟨4640,1,3504⟩]
theorem p134 : CoverBook.AtBlocks record.model prior134 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next134) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act2 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨4640,1,3504⟩::prior134) (dest:=prior14) (by decide +kernel) p14),(by simp)⟩)
def prior135 : List Block := [⟨1154,1,2883⟩,⟨125277,1,165619⟩,⟨131072,2,163840⟩]
theorem p135 : CoverBook.AtBlocks record.model prior135 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t135 (fun _ h => h)
def prior136 : List Block := [⟨1216,1,27456⟩,⟨8194,2,196611⟩,⟨248093,1,222963⟩]
theorem p136 : CoverBook.AtBlocks record.model prior136 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t136 (fun _ h => h)
def prior137 : List Block := [⟨1216,1,27456⟩,⟨18711,1,100092⟩,⟨237576,2,122892⟩]
theorem p137 : CoverBook.AtBlocks record.model prior137 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t137 (fun _ h => h)
def prior138 : List Block := [⟨1216,1,27456⟩,⟨24597,1,196671⟩,⟨34818,2,13827⟩]
theorem p138 : CoverBook.AtBlocks record.model prior138 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t138 (fun _ h => h)
def prior139 : List Block := [⟨1216,1,27456⟩,⟨33026,2,110787⟩,⟨215061,1,185919⟩]
theorem p139 : CoverBook.AtBlocks record.model prior139 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t139 (fun _ h => h)
def prior140 : List Block := [⟨1216,1,27456⟩,⟨49429,1,110847⟩,⟨198658,2,185859⟩]
theorem p140 : CoverBook.AtBlocks record.model prior140 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t140 (fun _ h => h)
def prior141 : List Block := [⟨1216,1,27456⟩,⟨51221,1,13887⟩,⟨131072,2,163840⟩]
theorem p141 : CoverBook.AtBlocks record.model prior141 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t141 (fun _ h => h)
def prior142 : List Block := [⟨1802,1,98895⟩,⟨26677,1,198159⟩,⟨32768,2,12288⟩]
theorem p142 : CoverBook.AtBlocks record.model prior142 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t142 (fun _ h => h)
def prior143 : List Block := [⟨1802,1,98895⟩,⟨32768,2,12288⟩,⟨149525,1,165439⟩]
theorem p143 : CoverBook.AtBlocks record.model prior143 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t143 (fun _ h => h)
def prior144 : List Block := [⟨2050,2,1539⟩,⟨5128,1,3852⟩,⟨49429,1,110847⟩]
theorem p144 : CoverBook.AtBlocks record.model prior144 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t144 (fun _ h => h)
def prior145 : List Block := [⟨2050,2,1539⟩,⟨13384,1,225036⟩,⟨49429,1,110847⟩]
private def next145 : List Block := [⟨672,1,2544⟩,⟨197280,1,186864⟩]
theorem p145 : CoverBook.AtBlocks record.model prior145 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next145) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior145) (dest:=prior0) (by decide +kernel) p0),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨197280,1,186864⟩::prior145) (dest:=prior26) (by decide +kernel) p26),(by simp)⟩)⟩)
def prior146 : List Block := [⟨2050,2,1539⟩,⟨16661,1,98559⟩,⟨33416,1,14796⟩]
theorem p146 : CoverBook.AtBlocks record.model prior146 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t146 (fun _ h => h)
def prior147 : List Block := [⟨2050,2,1539⟩,⟨16661,1,98559⟩,⟨172744,1,121292⟩]
theorem p147 : CoverBook.AtBlocks record.model prior147 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t147 (fun _ h => h)
def prior148 : List Block := [⟨2050,2,1539⟩,⟨16661,1,98559⟩,⟨238248,1,125436⟩]
private def next148 : List Block := [⟨5184,1,28416⟩]
theorem p148 : CoverBook.AtBlocks record.model prior148 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next148) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior148) (dest:=prior22) (by decide +kernel) p22),(by simp)⟩)
def prior149 : List Block := [⟨2050,2,1539⟩,⟨16661,1,98559⟩,⟨238280,1,100812⟩]
theorem p149 : CoverBook.AtBlocks record.model prior149 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t149 (fun _ h => h)
def prior150 : List Block := [⟨2050,2,1539⟩,⟨24597,1,196671⟩,⟨33416,1,14796⟩]
theorem p150 : CoverBook.AtBlocks record.model prior150 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t150 (fun _ h => h)
def prior151 : List Block := [⟨2050,2,1539⟩,⟨24597,1,196671⟩,⟨164808,1,219404⟩]
private def next151 : List Block := [⟨5152,1,3888⟩,⟨70688,1,24368⟩]
theorem p151 : CoverBook.AtBlocks record.model prior151 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next151) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior151) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L158G1x2x4x8.act1 SelfS2P1L158G1x2x4x8.act4) SelfS2P1L158G1x2x4x8.act8) (prior:=⟨70688,1,24368⟩::prior151) (dest:=prior27) (by decide +kernel) p27),(by simp)⟩)⟩)
def prior152 : List Block := [⟨2050,2,1539⟩,⟨24597,1,196671⟩,⟨230312,1,223548⟩]
private def next152 : List Block := [⟨5184,1,28416⟩]
theorem p152 : CoverBook.AtBlocks record.model prior152 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next152) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,28416⟩::prior152) (dest:=prior23) (by decide +kernel) p23),(by simp)⟩)
def prior153 : List Block := [⟨2050,2,1539⟩,⟨24597,1,196671⟩,⟨230344,1,198924⟩]
private def next153 : List Block := [⟨5152,1,3888⟩]
theorem p153 : CoverBook.AtBlocks record.model prior153 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next153) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior153) (dest:=prior18) (by decide +kernel) p18),(by simp)⟩)
def prior154 : List Block := [⟨2050,2,1539⟩,⟨33704,1,112956⟩,⟨90133,1,217151⟩]
private def next154 : List Block := [⟨136256,1,192256⟩]
theorem p154 : CoverBook.AtBlocks record.model prior154 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next154) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨136256,1,192256⟩::prior154) (dest:=prior28) (by decide +kernel) p28),(by simp)⟩)
def prior155 : List Block := [⟨2050,2,1539⟩,⟨46120,1,212796⟩,⟨82197,1,119039⟩]
theorem p155 : CoverBook.AtBlocks record.model prior155 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t155 (fun _ h => h)
def prior156 : List Block := [⟨2050,2,1539⟩,⟨49429,1,110847⟩,⟨136256,1,192256⟩]
private def next156 : List Block := [⟨648,1,2508⟩,⟨672,1,2544⟩,⟨74408,1,219644⟩]
theorem p156 : CoverBook.AtBlocks record.model prior156 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next156) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act8 SelfS2P1L158G1x2x4x8.act4) (prior:=⟨648,1,2508⟩::prior156) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior156) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act1 (prior:=⟨74408,1,219644⟩::prior156) (dest:=prior30) (by decide +kernel) p30),(by simp)⟩)⟩)⟩)
def prior157 : List Block := [⟨2050,2,1539⟩,⟨49429,1,110847⟩,⟨201736,1,188172⟩]
private def next157 : List Block := [⟨672,1,2544⟩,⟨8928,1,223728⟩]
theorem p157 : CoverBook.AtBlocks record.model prior157 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next157) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act8 (prior:=⟨672,1,2544⟩::prior157) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨8928,1,223728⟩::prior157) (dest:=prior25) (by decide +kernel) p25),(by simp)⟩)⟩)
def prior158 : List Block := [⟨2050,2,1539⟩,⟨49429,1,110847⟩,⟨209992,1,114444⟩]
theorem p158 : CoverBook.AtBlocks record.model prior158 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t158 (fun _ h => h)
def prior159 : List Block := [⟨2050,2,1539⟩,⟨57365,1,208959⟩,⟨131776,1,190912⟩]
private def next159 : List Block := [⟨5128,1,3852⟩,⟨5152,1,3888⟩,⟨70952,1,122876⟩]
theorem p159 : CoverBook.AtBlocks record.model prior159 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next159) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5128,1,3852⟩::prior159) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior159) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act1 (prior:=⟨70952,1,122876⟩::prior159) (dest:=prior29) (by decide +kernel) p29),(by simp)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.Grouped.p159
