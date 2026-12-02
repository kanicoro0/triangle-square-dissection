import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P1L158Data
import PolygonDissection.ExteriorHeavyParts.S2P1L158GroupedN0G02631793446bCutLocal
import PolygonDissection.ExteriorHeavyParts.S2P1L158GroupedN32G54ccfa872435CutLocal
import PolygonDissection.ExteriorHeavyParts.S2P1L158ZEGT126To174
import PolygonDissection.ExteriorHeavyParts.S2P1L158ZEGT175To206
import PolygonDissection.ExteriorHeavyParts.SelfS2P1L158G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior160 : List Block := [⟨2050,2,1539⟩,⟨57365,1,208959⟩,⟨197256,1,186828⟩]
private def next160 : List Block := [⟨5152,1,3888⟩,⟨5472,1,126960⟩]
theorem p160 : CoverBook.AtBlocks record.model prior160 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next160) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior160) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨5472,1,126960⟩::prior160) (dest:=prior24) (by decide +kernel) p24),(by simp)⟩)⟩)
def prior161 : List Block := [⟨2050,2,1539⟩,⟨57365,1,208959⟩,⟨197576,1,211212⟩]
private def next161 : List Block := [⟨5152,1,3888⟩]
theorem p161 : CoverBook.AtBlocks record.model prior161 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next161) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior161) (dest:=prior21) (by decide +kernel) p21),(by simp)⟩)
def prior162 : List Block := [⟨2112,2,26112⟩,⟨5122,1,3843⟩,⟨16661,1,98559⟩]
theorem p162 : CoverBook.AtBlocks record.model prior162 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t162 (fun _ h => h)
def prior163 : List Block := [⟨2112,2,26112⟩,⟨16661,1,98559⟩,⟨42122,1,211791⟩]
theorem p163 : CoverBook.AtBlocks record.model prior163 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t163 (fun _ h => h)
def prior164 : List Block := [⟨2112,2,26112⟩,⟨16661,1,98559⟩,⟨164994,1,179011⟩]
private def next164 : List Block := [⟨78376,1,220604⟩]
theorem p164 : CoverBook.AtBlocks record.model prior164 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next164) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp (FamilyAction.comp SelfS2P1L158G1x2x4x8.act1 SelfS2P1L158G1x2x4x8.act2) SelfS2P1L158G1x2x4x8.act4) (prior:=⟨78376,1,220604⟩::prior164) (dest:=prior32) (by decide +kernel) p32),(by simp)⟩)
def prior165 : List Block := [⟨2112,2,26112⟩,⟨16661,1,98559⟩,⟨242698,1,126735⟩]
theorem p165 : CoverBook.AtBlocks record.model prior165 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t165 (fun _ h => h)
def prior166 : List Block := [⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨33922,1,15171⟩]
theorem p166 : CoverBook.AtBlocks record.model prior166 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t166 (fun _ h => h)
def prior167 : List Block := [⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨165258,1,211855⟩]
theorem p167 : CoverBook.AtBlocks record.model prior167 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t167 (fun _ h => h)
def prior168 : List Block := [⟨2112,2,26112⟩,⟨24597,1,196671⟩,⟨230282,1,223503⟩]
private def next168 : List Block := [⟨5152,1,3888⟩]
theorem p168 : CoverBook.AtBlocks record.model prior168 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next168) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P1L158G1x2x4x8.act4 (prior:=⟨5152,1,3888⟩::prior168) (dest:=prior31) (by decide +kernel) p31),(by simp)⟩)
def prior169 : List Block := [⟨2314,2,100047⟩,⟨5152,1,3888⟩,⟨253973,1,122943⟩]
theorem p169 : CoverBook.AtBlocks record.model prior169 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t169 (fun _ h => h)
def prior170 : List Block := [⟨2370,2,124611⟩,⟨57365,1,208959⟩,⟨197256,1,186828⟩]
private def next170 : List Block := [⟨5152,1,3888⟩]
theorem p170 : CoverBook.AtBlocks record.model prior170 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next170) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P1L158G1x2x4x8.act4 SelfS2P1L158G1x2x4x8.act8) (prior:=⟨5152,1,3888⟩::prior170) (dest:=prior33) (by decide +kernel) p33),(by simp)⟩)
def prior171 : List Block := [⟨2370,2,124611⟩,⟨57365,1,208959⟩,⟨197768,1,187212⟩]
theorem p171 : CoverBook.AtBlocks record.model prior171 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t171 (fun _ h => h)
def prior172 : List Block := [⟨2698,1,4047⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
theorem p172 : CoverBook.AtBlocks record.model prior172 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t172 (fun _ h => h)
def prior173 : List Block := [⟨3594,1,1167⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩]
theorem p173 : CoverBook.AtBlocks record.model prior173 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t173 (fun _ h => h)
def prior174 : List Block := [⟨5122,1,3843⟩,⟨8256,2,221184⟩,⟨49429,1,110847⟩]
theorem p174 : CoverBook.AtBlocks record.model prior174 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT126To174.t174 (fun _ h => h)
def prior175 : List Block := [⟨5122,1,3843⟩,⟨10312,2,222732⟩,⟨49429,1,110847⟩]
theorem p175 : CoverBook.AtBlocks record.model prior175 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t175 (fun _ h => h)
def prior176 : List Block := [⟨5122,1,3843⟩,⟨16661,1,98559⟩,⟨237576,2,122892⟩]
theorem p176 : CoverBook.AtBlocks record.model prior176 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t176 (fun _ h => h)
def prior177 : List Block := [⟨5122,1,3843⟩,⟨18453,1,1599⟩,⟨131776,1,190912⟩]
theorem p177 : CoverBook.AtBlocks record.model prior177 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t177 (fun _ h => h)
def prior178 : List Block := [⟨5122,1,3843⟩,⟨24597,1,196671⟩,⟨229640,2,221388⟩]
theorem p178 : CoverBook.AtBlocks record.model prior178 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t178 (fun _ h => h)
def prior179 : List Block := [⟨5122,1,3843⟩,⟨24597,1,196671⟩,⟨231720,2,222972⟩]
theorem p179 : CoverBook.AtBlocks record.model prior179 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t179 (fun _ h => h)
def prior180 : List Block := [⟨5122,1,3843⟩,⟨33032,2,110796⟩,⟨90133,1,217151⟩]
theorem p180 : CoverBook.AtBlocks record.model prior180 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t180 (fun _ h => h)
def prior181 : List Block := [⟨5122,1,3843⟩,⟨33032,2,110796⟩,⟨92213,1,218639⟩]
theorem p181 : CoverBook.AtBlocks record.model prior181 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t181 (fun _ h => h)
def prior182 : List Block := [⟨5122,1,3843⟩,⟨35112,2,112380⟩,⟨90133,1,217151⟩]
theorem p182 : CoverBook.AtBlocks record.model prior182 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t182 (fun _ h => h)
def prior183 : List Block := [⟨5122,1,3843⟩,⟨40968,2,208908⟩,⟨82197,1,119039⟩]
theorem p183 : CoverBook.AtBlocks record.model prior183 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t183 (fun _ h => h)
def prior184 : List Block := [⟨5122,1,3843⟩,⟨43048,2,210492⟩,⟨82197,1,119039⟩]
theorem p184 : CoverBook.AtBlocks record.model prior184 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t184 (fun _ h => h)
def prior185 : List Block := [⟨5122,1,3843⟩,⟨49429,1,110847⟩,⟨133184,2,189952⟩]
theorem p185 : CoverBook.AtBlocks record.model prior185 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t185 (fun _ h => h)
def prior186 : List Block := [⟨5122,1,3843⟩,⟨49429,1,110847⟩,⟨196608,2,184320⟩]
theorem p186 : CoverBook.AtBlocks record.model prior186 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t186 (fun _ h => h)
def prior187 : List Block := [⟨5122,1,3843⟩,⟨49429,1,110847⟩,⟨198664,2,185868⟩]
theorem p187 : CoverBook.AtBlocks record.model prior187 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t187 (fun _ h => h)
def prior188 : List Block := [⟨5122,1,3843⟩,⟨49429,1,110847⟩,⟨204864,2,110592⟩]
theorem p188 : CoverBook.AtBlocks record.model prior188 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t188 (fun _ h => h)
def prior189 : List Block := [⟨5122,1,3843⟩,⟨57365,1,208959⟩,⟨133184,2,189952⟩]
theorem p189 : CoverBook.AtBlocks record.model prior189 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t189 (fun _ h => h)
def prior190 : List Block := [⟨5184,1,28416⟩,⟨8194,2,196611⟩,⟨248093,1,222963⟩]
theorem p190 : CoverBook.AtBlocks record.model prior190 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t190 (fun _ h => h)
def prior191 : List Block := [⟨5184,1,28416⟩,⟨16661,1,98559⟩,⟨237570,2,122883⟩]
theorem p191 : CoverBook.AtBlocks record.model prior191 :=
  CoverBook.atBlocks_of_partition HeavyS2P1L158.ZEGT175To206.t191 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P1L158.Grouped.p191
