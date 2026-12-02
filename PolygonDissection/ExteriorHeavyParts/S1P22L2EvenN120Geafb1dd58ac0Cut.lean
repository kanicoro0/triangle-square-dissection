import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P22L2Data
import PolygonDissection.ExteriorHeavyParts.S1P22L2EGT149To149
import PolygonDissection.ExteriorHeavyParts.S1P22L2EGT82To148
import PolygonDissection.ExteriorHeavyParts.S1P22L2EvenN0G05b3cfb5ffbdCut
import PolygonDissection.ExteriorHeavyParts.S1P22L2EvenN40G23121442aad3Cut
import PolygonDissection.ExteriorHeavyParts.S1P22L2EvenN80G43e6cda7a2d4CutEmpty
import PolygonDissection.ExteriorHeavyParts.SelfS1P22L2G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior120 : List Block := [⟨7188,1,4638⟩,⟨57643,1,510⟩]
theorem p120 : CoverBook.AtBlocks record.model prior120 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t120.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t120 (by exact fun _ h => h))
def prior121 : List Block := [⟨7248,1,4728⟩,⟨24875,1,41470⟩]
theorem p121 : CoverBook.AtBlocks record.model prior121 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t121.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t121 (by exact fun _ h => h))
def prior122 : List Block := [⟨7248,1,4728⟩,⟨57643,1,510⟩]
theorem p122 : CoverBook.AtBlocks record.model prior122 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t122.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t122 (by exact fun _ h => h))
def prior123 : List Block := [⟨8194,2,49155⟩,⟨16681,1,25085⟩]
private def next123 : List Block := [⟨5136,1,7704⟩,⟨5184,1,7776⟩,⟨7248,1,4728⟩,⟨37892,1,48646⟩,⟨39956,1,45598⟩,⟨40004,1,45670⟩]
theorem p123 : CoverBook.AtBlocks record.model prior123 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next123) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior123) (dest:=prior67) (by decide +kernel) p67),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨5184,1,7776⟩::prior123) (dest:=prior69) (by decide +kernel) p69),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7248,1,4728⟩::prior123) (dest:=prior75) (by decide +kernel) p75),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37892,1,48646⟩::prior123) (dest:=prior76) (by decide +kernel) p76),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨39956,1,45598⟩::prior123) (dest:=prior77) (by decide +kernel) p77),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨40004,1,45670⟩::prior123) (dest:=prior78) (by decide +kernel) p78),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior124 : List Block := [⟨8194,2,49155⟩,⟨18745,1,28133⟩]
private def next124 : List Block := [⟨33412,1,45958⟩,⟨33924,1,46726⟩,⟨37380,1,47878⟩,⟨37892,1,48646⟩]
theorem p124 : CoverBook.AtBlocks record.model prior124 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next124) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33412,1,45958⟩::prior124) (dest:=prior79) (by decide +kernel) p79),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33924,1,46726⟩::prior124) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act1 (prior:=⟨37380,1,47878⟩::prior124) (dest:=prior80) (by decide +kernel) p80),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37892,1,48646⟩::prior124) (dest:=prior81) (by decide +kernel) p81),(by simp)⟩)⟩)⟩)⟩)
def prior125 : List Block := [⟨8194,2,49155⟩,⟨18793,1,28061⟩]
private def next125 : List Block := [⟨33412,1,45958⟩,⟨33924,1,46726⟩,⟨37380,1,47878⟩,⟨37892,1,48646⟩]
theorem p125 : CoverBook.AtBlocks record.model prior125 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next125) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33412,1,45958⟩::prior125) (dest:=prior82) (by decide +kernel) p82),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33924,1,46726⟩::prior125) (dest:=prior83) (by decide +kernel) p83),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act1 (prior:=⟨37380,1,47878⟩::prior125) (dest:=prior83) (by decide +kernel) p83),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37892,1,48646⟩::prior125) (dest:=prior84) (by decide +kernel) p84),(by simp)⟩)⟩)⟩)⟩)
def prior126 : List Block := [⟨8194,2,49155⟩,⟨51241,1,44157⟩]
private def next126 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩,⟨916,1,29214⟩,⟨964,1,29286⟩]
theorem p126 : CoverBook.AtBlocks record.model prior126 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next126) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior126) (dest:=prior28) (by decide +kernel) p28),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨704,1,5088⟩::prior126) (dest:=prior30) (by decide +kernel) p30),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨916,1,29214⟩::prior126) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨964,1,29286⟩::prior126) (dest:=prior39) (by decide +kernel) p39),(by simp)⟩)⟩)⟩)⟩)
def prior127 : List Block := [⟨8194,2,49155⟩,⟨51501,1,52731⟩]
private def next127 : List Block := [⟨656,1,5016⟩,⟨1168,1,5784⟩,⟨4624,1,6936⟩,⟨5136,1,7704⟩]
theorem p127 : CoverBook.AtBlocks record.model prior127 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next127) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior127) (dest:=prior29) (by decide +kernel) p29),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1168,1,5784⟩::prior127) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act1 (prior:=⟨4624,1,6936⟩::prior127) (dest:=prior51) (by decide +kernel) p51),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior127) (dest:=prior68) (by decide +kernel) p68),(by simp)⟩)⟩)⟩)⟩)
def prior128 : List Block := [⟨8208,2,49176⟩,⟨18473,1,3197⟩]
private def next128 : List Block := [⟨704,1,5088⟩,⟨5184,1,7776⟩,⟨34242,1,55139⟩,⟨34244,1,55142⟩,⟨37698,1,56035⟩,⟨37700,1,56038⟩]
theorem p128 : CoverBook.AtBlocks record.model prior128 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next128) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨704,1,5088⟩::prior128) (dest:=prior31) (by decide +kernel) p31),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨5184,1,7776⟩::prior128) (dest:=prior70) (by decide +kernel) p70),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34242,1,55139⟩::prior128) (dest:=prior85) (by decide +kernel) p85),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34244,1,55142⟩::prior128) (dest:=prior86) (by decide +kernel) p86),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act1 (prior:=⟨37698,1,56035⟩::prior128) (dest:=prior85) (by decide +kernel) p85),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act1 (prior:=⟨37700,1,56038⟩::prior128) (dest:=prior86) (by decide +kernel) p86),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior129 : List Block := [⟨8208,2,49176⟩,⟨51499,1,52734⟩]
private def next129 : List Block := [⟨644,1,4998⟩,⟨1156,1,5766⟩,⟨4612,1,6918⟩,⟨5124,1,7686⟩]
theorem p129 : CoverBook.AtBlocks record.model prior129 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next129) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨644,1,4998⟩::prior129) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨1156,1,5766⟩::prior129) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L2G1x2.act1 SelfS1P22L2G1x2.act2) (prior:=⟨4612,1,6918⟩::prior129) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨5124,1,7686⟩::prior129) (dest:=prior66) (by decide +kernel) p66),(by simp)⟩)⟩)⟩)⟩)
def prior130 : List Block := [⟨8208,2,49176⟩,⟨51501,1,52731⟩]
private def next130 : List Block := [⟨642,1,4995⟩,⟨1154,1,5763⟩,⟨4610,1,6915⟩,⟨5122,1,7683⟩]
theorem p130 : CoverBook.AtBlocks record.model prior130 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next130) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨642,1,4995⟩::prior130) (dest:=prior23) (by decide +kernel) p23),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,5763⟩::prior130) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act1 (prior:=⟨4610,1,6915⟩::prior130) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5122,1,7683⟩::prior130) (dest:=prior65) (by decide +kernel) p65),(by simp)⟩)⟩)⟩)⟩)
def prior131 : List Block := [⟨8454,2,41349⟩,⟨18473,1,3197⟩]
theorem p131 : CoverBook.AtBlocks record.model prior131 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t131.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t131 (by exact fun _ h => h))
def prior132 : List Block := [⟨8454,2,41349⟩,⟨51241,1,44157⟩]
private def next132 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩]
theorem p132 : CoverBook.AtBlocks record.model prior132 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next132) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior132) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨704,1,5088⟩::prior132) (dest:=prior32) (by decide +kernel) p32),(by simp)⟩)⟩)
def prior133 : List Block := [⟨10258,2,52251⟩,⟨16681,1,25085⟩]
private def next133 : List Block := [⟨1156,1,5766⟩,⟨4612,1,6918⟩,⟨33412,1,45958⟩,⟨37892,1,48646⟩]
theorem p133 : CoverBook.AtBlocks record.model prior133 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next133) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨1156,1,5766⟩::prior133) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp SelfS1P22L2G1x2.act1 SelfS1P22L2G1x2.act2) (prior:=⟨4612,1,6918⟩::prior133) (dest:=prior46) (by decide +kernel) p46),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33412,1,45958⟩::prior133) (dest:=prior90) (by decide +kernel) p90),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37892,1,48646⟩::prior133) (dest:=prior91) (by decide +kernel) p91),(by simp)⟩)⟩)⟩)⟩)
def prior134 : List Block := [⟨10260,2,52254⟩,⟨16681,1,25085⟩]
private def next134 : List Block := [⟨1154,1,5763⟩,⟨4610,1,6915⟩,⟨33410,1,45955⟩,⟨37890,1,48643⟩]
theorem p134 : CoverBook.AtBlocks record.model prior134 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next134) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,5763⟩::prior134) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act1 (prior:=⟨4610,1,6915⟩::prior134) (dest:=prior45) (by decide +kernel) p45),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨33410,1,45955⟩::prior134) (dest:=prior92) (by decide +kernel) p92),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37890,1,48643⟩::prior134) (dest:=prior93) (by decide +kernel) p93),(by simp)⟩)⟩)⟩)⟩)
def prior135 : List Block := [⟨16681,1,25085⟩,⟨34818,2,44035⟩]
private def next135 : List Block := [⟨1156,1,5766⟩,⟨5136,1,7704⟩,⟨5184,1,7776⟩,⟨9424,1,55032⟩,⟨13332,1,56862⟩,⟨13380,1,56934⟩]
theorem p135 : CoverBook.AtBlocks record.model prior135 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next135) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨1156,1,5766⟩::prior135) (dest:=prior47) (by decide +kernel) p47),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior135) (dest:=prior71) (by decide +kernel) p71),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨5184,1,7776⟩::prior135) (dest:=prior72) (by decide +kernel) p72),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9424,1,55032⟩::prior135) (dest:=prior88) (by decide +kernel) p88),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨13332,1,56862⟩::prior135) (dest:=prior95) (by decide +kernel) p95),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨13380,1,56934⟩::prior135) (dest:=prior94) (by decide +kernel) p94),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior136 : List Block := [⟨16681,1,25085⟩,⟨43014,2,27653⟩]
private def next136 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩]
theorem p136 : CoverBook.AtBlocks record.model prior136 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next136) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior136) (dest:=prior33) (by decide +kernel) p33),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨704,1,5088⟩::prior136) (dest:=prior33) (by decide +kernel) p33),(by simp)⟩)⟩)
def prior137 : List Block := [⟨18473,1,3197⟩,⟨32768,2,40960⟩]
private def next137 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩,⟨1154,1,5763⟩,⟨1156,1,5766⟩,⟨9110,1,45597⟩,⟨9158,1,45669⟩,⟨9682,1,46971⟩,⟨9684,1,46974⟩]
theorem p137 : CoverBook.AtBlocks record.model prior137 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next137) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior137) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨704,1,5088⟩::prior137) (dest:=prior34) (by decide +kernel) p34),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,5763⟩::prior137) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨1156,1,5766⟩::prior137) (dest:=prior48) (by decide +kernel) p48),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9110,1,45597⟩::prior137) (dest:=prior87) (by decide +kernel) p87),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨9158,1,45669⟩::prior137) (dest:=prior87) (by decide +kernel) p87),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9682,1,46971⟩::prior137) (dest:=prior89) (by decide +kernel) p89),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨9684,1,46974⟩::prior137) (dest:=prior89) (by decide +kernel) p89),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior138 : List Block := [⟨18473,1,3197⟩,⟨41222,2,389⟩]
theorem p138 : CoverBook.AtBlocks record.model prior138 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t138.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t138 (by exact fun _ h => h))
def prior139 : List Block := [⟨24617,1,49277⟩,⟨34818,2,44035⟩]
private def next139 : List Block := [⟨656,1,5016⟩,⟨916,1,29214⟩,⟨5136,1,7704⟩,⟨5396,1,32670⟩]
theorem p139 : CoverBook.AtBlocks record.model prior139 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next139) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior139) (dest:=prior35) (by decide +kernel) p35),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨916,1,29214⟩::prior139) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior139) (dest:=prior73) (by decide +kernel) p73),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5396,1,32670⟩::prior139) (dest:=prior74) (by decide +kernel) p74),(by simp)⟩)⟩)⟩)⟩)
def prior140 : List Block := [⟨24617,1,49277⟩,⟨35078,2,52613⟩]
private def next140 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩,⟨1168,1,5784⟩,⟨1216,1,5856⟩]
theorem p140 : CoverBook.AtBlocks record.model prior140 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next140) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior140) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨704,1,5088⟩::prior140) (dest:=prior36) (by decide +kernel) p36),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1168,1,5784⟩::prior140) (dest:=prior52) (by decide +kernel) p52),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨1216,1,5856⟩::prior140) (dest:=prior52) (by decide +kernel) p52),(by simp)⟩)⟩)⟩)⟩)
def prior141 : List Block := [⟨24875,1,41470⟩,⟨37892,1,48646⟩]
theorem p141 : CoverBook.AtBlocks record.model prior141 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t141.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t141 (by exact fun _ h => h))
def prior142 : List Block := [⟨24875,1,41470⟩,⟨37904,1,48664⟩]
theorem p142 : CoverBook.AtBlocks record.model prior142 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t142.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t142 (by exact fun _ h => h))
def prior143 : List Block := [⟨24875,1,41470⟩,⟨37952,1,48736⟩]
theorem p143 : CoverBook.AtBlocks record.model prior143 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t143.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t143 (by exact fun _ h => h))
def prior144 : List Block := [⟨24875,1,41470⟩,⟨39956,1,45598⟩]
theorem p144 : CoverBook.AtBlocks record.model prior144 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t144.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t144 (by exact fun _ h => h))
def prior145 : List Block := [⟨24875,1,41470⟩,⟨40004,1,45670⟩]
theorem p145 : CoverBook.AtBlocks record.model prior145 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t145.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t145 (by exact fun _ h => h))
def prior146 : List Block := [⟨24875,1,41470⟩,⟨40016,1,45688⟩]
theorem p146 : CoverBook.AtBlocks record.model prior146 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t146.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t146 (by exact fun _ h => h))
def prior147 : List Block := [⟨26927,1,44536⟩,⟨32768,2,40960⟩]
private def next147 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩,⟨1168,1,5784⟩,⟨1216,1,5856⟩]
theorem p147 : CoverBook.AtBlocks record.model prior147 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next147) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior147) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨704,1,5088⟩::prior147) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1168,1,5784⟩::prior147) (dest:=prior53) (by decide +kernel) p53),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨1216,1,5856⟩::prior147) (dest:=prior53) (by decide +kernel) p53),(by simp)⟩)⟩)⟩)⟩)
def prior148 : List Block := [⟨26939,1,44518⟩,⟨32768,2,40960⟩]
theorem p148 : CoverBook.AtBlocks record.model prior148 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT82To148.t148.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT82To148.t148 (by exact fun _ h => h))
def prior149 : List Block := [⟨26941,1,44515⟩,⟨32768,2,40960⟩]
theorem p149 : CoverBook.AtBlocks record.model prior149 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P22L2.EGT149To149.t149.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P22L2.EGT149To149.t149 (by exact fun _ h => h))
def prior150 : List Block := [⟨16681,1,25085⟩]
private def next150 : List Block := [⟨2064,2,3096⟩,⟨2112,2,3168⟩,⟨8194,2,49155⟩,⟨8196,2,49158⟩,⟨10258,2,52251⟩,⟨10260,2,52254⟩,⟨10306,2,52323⟩,⟨10308,2,52326⟩,⟨34818,2,44035⟩,⟨34820,2,44038⟩,⟨43014,2,27653⟩]
theorem p150 : CoverBook.AtBlocks record.model prior150 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next150) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2064,2,3096⟩::prior150) (dest:=prior107) (by decide +kernel) p107),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨2112,2,3168⟩::prior150) (dest:=prior107) (by decide +kernel) p107),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,49155⟩::prior150) (dest:=prior123) (by decide +kernel) p123),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨8196,2,49158⟩::prior150) (dest:=prior123) (by decide +kernel) p123),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10258,2,52251⟩::prior150) (dest:=prior133) (by decide +kernel) p133),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨10260,2,52254⟩::prior150) (dest:=prior134) (by decide +kernel) p134),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨10306,2,52323⟩::prior150) (dest:=prior134) (by decide +kernel) p134),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨10308,2,52326⟩::prior150) (dest:=prior133) (by decide +kernel) p133),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34818,2,44035⟩::prior150) (dest:=prior135) (by decide +kernel) p135),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨34820,2,44038⟩::prior150) (dest:=prior135) (by decide +kernel) p135),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨43014,2,27653⟩::prior150) (dest:=prior136) (by decide +kernel) p136),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior151 : List Block := [⟨18473,1,3197⟩]
private def next151 : List Block := [⟨272,2,24984⟩,⟨320,2,25056⟩,⟨8208,2,49176⟩,⟨8256,2,49248⟩,⟨8454,2,41349⟩,⟨32768,2,40960⟩,⟨41222,2,389⟩]
theorem p151 : CoverBook.AtBlocks record.model prior151 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next151) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨272,2,24984⟩::prior151) (dest:=prior100) (by decide +kernel) p100),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨320,2,25056⟩::prior151) (dest:=prior100) (by decide +kernel) p100),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8208,2,49176⟩::prior151) (dest:=prior128) (by decide +kernel) p128),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨8256,2,49248⟩::prior151) (dest:=prior128) (by decide +kernel) p128),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8454,2,41349⟩::prior151) (dest:=prior131) (by decide +kernel) p131),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,40960⟩::prior151) (dest:=prior137) (by decide +kernel) p137),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨41222,2,389⟩::prior151) (dest:=prior138) (by decide +kernel) p138),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior152 : List Block := [⟨18745,1,28133⟩]
private def next152 : List Block := [⟨8194,2,49155⟩,⟨8196,2,49158⟩]
theorem p152 : CoverBook.AtBlocks record.model prior152 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next152) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,49155⟩::prior152) (dest:=prior124) (by decide +kernel) p124),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨8196,2,49158⟩::prior152) (dest:=prior125) (by decide +kernel) p125),(by simp)⟩)⟩)
def prior153 : List Block := [⟨24617,1,49277⟩]
private def next153 : List Block := [⟨258,2,24963⟩,⟨260,2,24966⟩,⟨2064,2,3096⟩,⟨2112,2,3168⟩,⟨2322,2,28059⟩,⟨2324,2,28062⟩,⟨2370,2,28131⟩,⟨2372,2,28134⟩,⟨34818,2,44035⟩,⟨34820,2,44038⟩,⟨35078,2,52613⟩]
theorem p153 : CoverBook.AtBlocks record.model prior153 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next153) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,24963⟩::prior153) (dest:=prior96) (by decide +kernel) p96),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨260,2,24966⟩::prior153) (dest:=prior96) (by decide +kernel) p96),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2064,2,3096⟩::prior153) (dest:=prior108) (by decide +kernel) p108),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨2112,2,3168⟩::prior153) (dest:=prior108) (by decide +kernel) p108),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2322,2,28059⟩::prior153) (dest:=prior109) (by decide +kernel) p109),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨2324,2,28062⟩::prior153) (dest:=prior110) (by decide +kernel) p110),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨2370,2,28131⟩::prior153) (dest:=prior110) (by decide +kernel) p110),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨2372,2,28134⟩::prior153) (dest:=prior109) (by decide +kernel) p109),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨34818,2,44035⟩::prior153) (dest:=prior139) (by decide +kernel) p139),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨34820,2,44038⟩::prior153) (dest:=prior139) (by decide +kernel) p139),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨35078,2,52613⟩::prior153) (dest:=prior140) (by decide +kernel) p140),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior154 : List Block := [⟨24875,1,41470⟩]
private def next154 : List Block := [⟨5124,1,7686⟩,⟨5136,1,7704⟩,⟨5184,1,7776⟩,⟨7188,1,4638⟩,⟨7236,1,4710⟩,⟨7248,1,4728⟩,⟨37892,1,48646⟩,⟨37904,1,48664⟩,⟨37952,1,48736⟩,⟨39956,1,45598⟩,⟨40004,1,45670⟩,⟨40016,1,45688⟩]
theorem p154 : CoverBook.AtBlocks record.model prior154 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 10)) (next:=next154) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨5124,1,7686⟩::prior154) (dest:=prior111) (by decide +kernel) p111),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior154) (dest:=prior113) (by decide +kernel) p113),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨5184,1,7776⟩::prior154) (dest:=prior114) (by decide +kernel) p114),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7188,1,4638⟩::prior154) (dest:=prior119) (by decide +kernel) p119),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨7236,1,4710⟩::prior154) (dest:=prior117) (by decide +kernel) p117),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨7248,1,4728⟩::prior154) (dest:=prior121) (by decide +kernel) p121),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37892,1,48646⟩::prior154) (dest:=prior141) (by decide +kernel) p141),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37904,1,48664⟩::prior154) (dest:=prior142) (by decide +kernel) p142),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨37952,1,48736⟩::prior154) (dest:=prior143) (by decide +kernel) p143),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨39956,1,45598⟩::prior154) (dest:=prior144) (by decide +kernel) p144),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨40004,1,45670⟩::prior154) (dest:=prior145) (by decide +kernel) p145),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨40016,1,45688⟩::prior154) (dest:=prior146) (by decide +kernel) p146),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior155 : List Block := [⟨26681,1,52325⟩]
private def next155 : List Block := [⟨258,2,24963⟩,⟨260,2,24966⟩]
theorem p155 : CoverBook.AtBlocks record.model prior155 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next155) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,24963⟩::prior155) (dest:=prior97) (by decide +kernel) p97),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨260,2,24966⟩::prior155) (dest:=prior98) (by decide +kernel) p98),(by simp)⟩)⟩)
def prior156 : List Block := [⟨26927,1,44536⟩]
private def next156 : List Block := [⟨32768,2,40960⟩]
theorem p156 : CoverBook.AtBlocks record.model prior156 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next156) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,40960⟩::prior156) (dest:=prior147) (by decide +kernel) p147),(by simp)⟩)
def prior157 : List Block := [⟨26939,1,44518⟩]
private def next157 : List Block := [⟨32768,2,40960⟩]
theorem p157 : CoverBook.AtBlocks record.model prior157 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next157) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,40960⟩::prior157) (dest:=prior148) (by decide +kernel) p148),(by simp)⟩)
def prior158 : List Block := [⟨26941,1,44515⟩]
private def next158 : List Block := [⟨32768,2,40960⟩]
theorem p158 : CoverBook.AtBlocks record.model prior158 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next158) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨32768,2,40960⟩::prior158) (dest:=prior149) (by decide +kernel) p149),(by simp)⟩)
def prior159 : List Block := [⟨51241,1,44157⟩]
private def next159 : List Block := [⟨258,2,24963⟩,⟨260,2,24966⟩,⟨8194,2,49155⟩,⟨8196,2,49158⟩,⟨8454,2,41349⟩]
theorem p159 : CoverBook.AtBlocks record.model prior159 := by
  apply CoverBook.atBlocks_of_remainder (p:=CoverBook.Pivot.positive) (next:=next159) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨258,2,24963⟩::prior159) (dest:=prior99) (by decide +kernel) p99),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨260,2,24966⟩::prior159) (dest:=prior99) (by decide +kernel) p99),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8194,2,49155⟩::prior159) (dest:=prior126) (by decide +kernel) p126),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P22L2G1x2.act2 (prior:=⟨8196,2,49158⟩::prior159) (dest:=prior126) (by decide +kernel) p126),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8454,2,41349⟩::prior159) (dest:=prior132) (by decide +kernel) p132),(by simp)⟩)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P22L2.Even.p159
