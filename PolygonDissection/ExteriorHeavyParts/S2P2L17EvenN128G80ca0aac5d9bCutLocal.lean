import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L17Data
import PolygonDissection.ExteriorHeavyParts.S2P2L17EGT128To148
import PolygonDissection.ExteriorHeavyParts.S2P2L17EGT149To178
import PolygonDissection.ExteriorHeavyParts.S2P2L17EvenN0G02631793446bCutLocal
import PolygonDissection.ExteriorHeavyParts.S2P2L17EvenN32G54ccfa872435CutLocal
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L17G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior128 : List Block := [⟨8194,2,208899⟩,⟨18717,1,120563⟩,⟨33984,1,191296⟩]
theorem p128 : CoverBook.AtBlocks record.model prior128 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t128 (fun _ h => h)
def prior129 : List Block := [⟨8194,2,208899⟩,⟨18717,1,120563⟩,⟨37952,1,192256⟩]
theorem p129 : CoverBook.AtBlocks record.model prior129 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t129 (fun _ h => h)
def prior130 : List Block := [⟨8256,2,221184⟩,⟨18453,1,120383⟩,⟨33410,1,178627⟩]
theorem p130 : CoverBook.AtBlocks record.model prior130 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t130 (fun _ h => h)
def prior131 : List Block := [⟨8256,2,221184⟩,⟨18453,1,120383⟩,⟨33674,1,178447⟩]
theorem p131 : CoverBook.AtBlocks record.model prior131 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t131 (fun _ h => h)
def prior132 : List Block := [⟨8256,2,221184⟩,⟨18717,1,120563⟩,⟨33410,1,178627⟩]
theorem p132 : CoverBook.AtBlocks record.model prior132 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t132 (fun _ h => h)
def prior133 : List Block := [⟨8256,2,221184⟩,⟨18717,1,120563⟩,⟨33922,1,179011⟩]
private def next133 : List Block := [⟨4640,1,3504⟩]
theorem p133 : CoverBook.AtBlocks record.model prior133 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next133) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L17G1x2.act1 SelfS2P2L17G1x2.act2) (prior:=⟨4640,1,3504⟩::prior133) (dest:=prior19) (by decide +kernel) p19),(by simp)⟩)
def prior134 : List Block := [⟨8256,2,221184⟩,⟨18717,1,120563⟩,⟨37890,1,179971⟩]
theorem p134 : CoverBook.AtBlocks record.model prior134 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t134 (fun _ h => h)
def prior135 : List Block := [⟨8458,2,209103⟩,⟨18453,1,120383⟩,⟨33952,1,166768⟩]
theorem p135 : CoverBook.AtBlocks record.model prior135 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t135 (fun _ h => h)
def prior136 : List Block := [⟨8520,2,221388⟩,⟨18453,1,120383⟩,⟨33952,1,166768⟩]
theorem p136 : CoverBook.AtBlocks record.model prior136 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t136 (fun _ h => h)
def prior137 : List Block := [⟨8842,1,211407⟩,⟨18453,1,120383⟩,⟨33088,2,188608⟩]
theorem p137 : CoverBook.AtBlocks record.model prior137 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t137 (fun _ h => h)
def prior138 : List Block := [⟨8904,1,223692⟩,⟨18453,1,120383⟩,⟨33026,2,176323⟩]
theorem p138 : CoverBook.AtBlocks record.model prior138 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t138 (fun _ h => h)
def prior139 : List Block := [⟨9384,1,199548⟩,⟨18453,1,120383⟩,⟨33026,2,176323⟩]
theorem p139 : CoverBook.AtBlocks record.model prior139 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t139 (fun _ h => h)
def prior140 : List Block := [⟨9384,1,199548⟩,⟨18453,1,120383⟩,⟨33088,2,188608⟩]
theorem p140 : CoverBook.AtBlocks record.model prior140 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t140 (fun _ h => h)
def prior141 : List Block := [⟨258,2,12483⟩,⟨2069,1,99903⟩]
private def next141 : List Block := [⟨9416,1,224076⟩,⟨9440,1,224112⟩,⟨12872,1,224652⟩,⟨12896,1,224688⟩,⟨33984,1,191296⟩,⟨37440,1,191872⟩,⟨57408,2,110592⟩,⟨58056,1,113100⟩,⟨58080,1,113136⟩,⟨62536,1,114444⟩,⟨62560,1,114480⟩]
theorem p141 : CoverBook.AtBlocks record.model prior141 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next141) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9416,1,224076⟩::prior141) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨9440,1,224112⟩::prior141) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act1 (prior:=⟨12872,1,224652⟩::prior141) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L17G1x2.act1 SelfS2P2L17G1x2.act2) (prior:=⟨12896,1,224688⟩::prior141) (dest:=prior20) (by decide +kernel) p20),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33984,1,191296⟩::prior141) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act1 (prior:=⟨37440,1,191872⟩::prior141) (dest:=prior21) (by decide +kernel) p21),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57408,2,110592⟩::prior141) (dest:=prior22) (by decide +kernel) p22),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨58056,1,113100⟩::prior141) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨58080,1,113136⟩::prior141) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨62536,1,114444⟩::prior141) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨62560,1,114480⟩::prior141) (dest:=prior24) (by decide +kernel) p24),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior142 : List Block := [⟨264,2,204⟩,⟨2069,1,99903⟩]
private def next142 : List Block := [⟨672,1,2544⟩,⟨5152,1,3888⟩,⟨17056,1,23024⟩,⟨21536,1,24368⟩,⟨58018,1,125427⟩,⟨58080,1,113136⟩,⟨62498,1,126771⟩,⟨62560,1,114480⟩]
theorem p142 : CoverBook.AtBlocks record.model prior142 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next142) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior142) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5152,1,3888⟩::prior142) (dest:=prior27) (by decide +kernel) p27),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17056,1,23024⟩::prior142) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21536,1,24368⟩::prior142) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨58018,1,125427⟩::prior142) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨58080,1,113136⟩::prior142) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨62498,1,126771⟩::prior142) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨62560,1,114480⟩::prior142) (dest:=prior33) (by decide +kernel) p33),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior143 : List Block := [⟨264,2,204⟩,⟨18453,1,120383⟩]
private def next143 : List Block := [⟨672,1,2544⟩,⟨8866,1,211443⟩,⟨8928,1,223728⟩,⟨33410,1,178627⟩,⟨33472,1,190912⟩,⟨41666,1,121283⟩]
theorem p143 : CoverBook.AtBlocks record.model prior143 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next143) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨672,1,2544⟩::prior143) (dest:=prior26) (by decide +kernel) p26),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8866,1,211443⟩::prior143) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8928,1,223728⟩::prior143) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33410,1,178627⟩::prior143) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33472,1,190912⟩::prior143) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41666,1,121283⟩::prior143) (dest:=prior38) (by decide +kernel) p38),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior144 : List Block := [⟨320,2,24768⟩,⟨2069,1,99903⟩]
private def next144 : List Block := [⟨9354,1,211791⟩,⟨9378,1,211827⟩,⟨12810,1,212367⟩,⟨12834,1,212403⟩,⟨25768,1,220028⟩,⟨29224,1,220604⟩,⟨57346,2,122883⟩,⟨57994,1,125391⟩,⟨58018,1,125427⟩,⟨62474,1,126735⟩,⟨62498,1,126771⟩]
theorem p144 : CoverBook.AtBlocks record.model prior144 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 13)) (next:=next144) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9354,1,211791⟩::prior144) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨9378,1,211827⟩::prior144) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act1 (prior:=⟨12810,1,212367⟩::prior144) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L17G1x2.act1 SelfS2P2L17G1x2.act2) (prior:=⟨12834,1,212403⟩::prior144) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨25768,1,220028⟩::prior144) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act1 (prior:=⟨29224,1,220604⟩::prior144) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57346,2,122883⟩::prior144) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨57994,1,125391⟩::prior144) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨58018,1,125427⟩::prior144) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨62474,1,126735⟩::prior144) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L17G1x2.act2 (prior:=⟨62498,1,126771⟩::prior144) (dest:=prior43) (by decide +kernel) p43),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior145 : List Block := [⟨642,1,14787⟩,⟨26709,1,177727⟩]
theorem p145 : CoverBook.AtBlocks record.model prior145 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t145 (fun _ h => h)
def prior146 : List Block := [⟨642,1,14787⟩,⟨59477,1,13887⟩]
theorem p146 : CoverBook.AtBlocks record.model prior146 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t146 (fun _ h => h)
def prior147 : List Block := [⟨648,1,2508⟩,⟨26647,1,190012⟩]
theorem p147 : CoverBook.AtBlocks record.model prior147 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t147 (fun _ h => h)
def prior148 : List Block := [⟨648,1,2508⟩,⟨26709,1,177727⟩]
theorem p148 : CoverBook.AtBlocks record.model prior148 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT128To148.t148 (fun _ h => h)
def prior149 : List Block := [⟨648,1,2508⟩,⟨59415,1,26172⟩]
theorem p149 : CoverBook.AtBlocks record.model prior149 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT149To178.t149 (fun _ h => h)
def prior150 : List Block := [⟨648,1,2508⟩,⟨59477,1,13887⟩]
theorem p150 : CoverBook.AtBlocks record.model prior150 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT149To178.t150 (fun _ h => h)
def prior151 : List Block := [⟨704,1,27072⟩,⟨26647,1,190012⟩]
theorem p151 : CoverBook.AtBlocks record.model prior151 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT149To178.t151 (fun _ h => h)
def prior152 : List Block := [⟨704,1,27072⟩,⟨59415,1,26172⟩]
theorem p152 : CoverBook.AtBlocks record.model prior152 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT149To178.t152 (fun _ h => h)
def prior153 : List Block := [⟨906,1,14607⟩,⟨26709,1,177727⟩]
theorem p153 : CoverBook.AtBlocks record.model prior153 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT149To178.t153 (fun _ h => h)
def prior154 : List Block := [⟨906,1,14607⟩,⟨59477,1,13887⟩]
theorem p154 : CoverBook.AtBlocks record.model prior154 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT149To178.t154 (fun _ h => h)
def prior155 : List Block := [⟨936,1,2364⟩,⟨26647,1,190012⟩]
theorem p155 : CoverBook.AtBlocks record.model prior155 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT149To178.t155 (fun _ h => h)
def prior156 : List Block := [⟨936,1,2364⟩,⟨26709,1,177727⟩]
theorem p156 : CoverBook.AtBlocks record.model prior156 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT149To178.t156 (fun _ h => h)
def prior157 : List Block := [⟨936,1,2364⟩,⟨59415,1,26172⟩]
theorem p157 : CoverBook.AtBlocks record.model prior157 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT149To178.t157 (fun _ h => h)
def prior158 : List Block := [⟨936,1,2364⟩,⟨59477,1,13887⟩]
theorem p158 : CoverBook.AtBlocks record.model prior158 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT149To178.t158 (fun _ h => h)
def prior159 : List Block := [⟨968,1,26892⟩,⟨26647,1,190012⟩]
theorem p159 : CoverBook.AtBlocks record.model prior159 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L17.EGT149To178.t159 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L17.Even.p159
