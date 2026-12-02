import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P24L1Data
import PolygonDissection.ExteriorHeavyParts.S1P24L1GT32To73
import PolygonDissection.ExteriorHeavyParts.S1P24L1GuidedN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.SelfS1P24L1G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L1.Guided
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨1154,1,5763⟩,⟨2089,1,3197⟩,⟨16384,2,40960⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t32.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t32 (by exact fun _ h => h))
def prior33 : List Block := [⟨1154,1,5763⟩,⟨8208,2,49176⟩,⟨18733,1,52731⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t33.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t33 (by exact fun _ h => h))
def prior34 : List Block := [⟨1154,1,5763⟩,⟨8256,2,49248⟩,⟨18733,1,52731⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t34 (by exact fun _ h => h))
def prior35 : List Block := [⟨1168,1,5784⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t35.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t35 (by exact fun _ h => h))
def prior36 : List Block := [⟨1168,1,5784⟩,⟨10543,1,44536⟩,⟨16384,2,40960⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t36.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t36 (by exact fun _ h => h))
def prior37 : List Block := [⟨2089,1,3197⟩,⟨5136,1,7704⟩,⟨8256,2,49248⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t37 (by exact fun _ h => h))
def prior38 : List Block := [⟨2089,1,3197⟩,⟨5136,1,7704⟩,⟨8454,2,41349⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t38.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t38 (by exact fun _ h => h))
def prior39 : List Block := [⟨2089,1,3197⟩,⟨8208,2,49176⟩,⟨17858,1,55139⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t39.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t39 (by exact fun _ h => h))
def prior40 : List Block := [⟨2089,1,3197⟩,⟨8208,2,49176⟩,⟨17860,1,55142⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t40.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t40 (by exact fun _ h => h))
def prior41 : List Block := [⟨2089,1,3197⟩,⟨9110,1,45597⟩,⟨16384,2,40960⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t41.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t41 (by exact fun _ h => h))
def prior42 : List Block := [⟨2089,1,3197⟩,⟨9682,1,46971⟩,⟨16384,2,40960⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t42.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t42 (by exact fun _ h => h))
def prior43 : List Block := [⟨2361,1,28133⟩,⟨8194,2,49155⟩,⟨17028,1,45958⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t43.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t43 (by exact fun _ h => h))
def prior44 : List Block := [⟨2361,1,28133⟩,⟨8194,2,49155⟩,⟨17540,1,46726⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t44.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t44 (by exact fun _ h => h))
def prior45 : List Block := [⟨2361,1,28133⟩,⟨8194,2,49155⟩,⟨21508,1,48646⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t45.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t45 (by exact fun _ h => h))
def prior46 : List Block := [⟨2361,1,28133⟩,⟨8196,2,49158⟩,⟨17026,1,45955⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t46.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t46 (by exact fun _ h => h))
def prior47 : List Block := [⟨2361,1,28133⟩,⟨8196,2,49158⟩,⟨17538,1,46723⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t47.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t47 (by exact fun _ h => h))
def prior48 : List Block := [⟨2361,1,28133⟩,⟨8196,2,49158⟩,⟨21506,1,48643⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t48.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t48 (by exact fun _ h => h))
def prior49 : List Block := [⟨5122,1,7683⟩,⟨8208,2,49176⟩,⟨18733,1,52731⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t49.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t49 (by exact fun _ h => h))
def prior50 : List Block := [⟨5122,1,7683⟩,⟨8256,2,49248⟩,⟨18733,1,52731⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t50.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t50 (by exact fun _ h => h))
def prior51 : List Block := [⟨5136,1,7704⟩,⟨8194,2,49155⟩,⟨18733,1,52731⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t51.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t51 (by exact fun _ h => h))
def prior52 : List Block := [⟨5136,1,7704⟩,⟨8454,2,41349⟩,⟨18473,1,44157⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t52.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t52 (by exact fun _ h => h))
def prior53 : List Block := [⟨258,2,24963⟩,⟨10297,1,52325⟩]
private def next53 : List Block := [⟨704,1,5088⟩,⟨5184,1,7776⟩,⟨17600,1,46816⟩,⟨21056,1,47968⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next53) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior53) (dest:=prior3) (by decide +kernel) p3),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,7776⟩::prior53) (dest:=prior8) (by decide +kernel) p8),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17600,1,46816⟩::prior53) (dest:=prior12) (by decide +kernel) p12),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act1 (prior:=⟨21056,1,47968⟩::prior53) (dest:=prior12) (by decide +kernel) p12),(by simp)⟩)⟩)⟩)⟩)
def prior54 : List Block := [⟨258,2,24963⟩,⟨10345,1,52253⟩]
private def next54 : List Block := [⟨656,1,5016⟩,⟨5136,1,7704⟩,⟨17552,1,46744⟩,⟨21008,1,47896⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next54) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior54) (dest:=prior0) (by decide +kernel) p0),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior54) (dest:=prior6) (by decide +kernel) p6),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17552,1,46744⟩::prior54) (dest:=prior13) (by decide +kernel) p13),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act1 (prior:=⟨21008,1,47896⟩::prior54) (dest:=prior13) (by decide +kernel) p13),(by simp)⟩)⟩)⟩)⟩)
def prior55 : List Block := [⟨258,2,24963⟩,⟨18473,1,44157⟩]
private def next55 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩,⟨1156,1,5766⟩,⟨8852,1,54174⟩,⟨8900,1,54246⟩,⟨9424,1,55032⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next55) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior55) (dest:=prior1) (by decide +kernel) p1),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior55) (dest:=prior4) (by decide +kernel) p4),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1156,1,5766⟩::prior55) (dest:=prior5) (by decide +kernel) p5),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8852,1,54174⟩::prior55) (dest:=prior9) (by decide +kernel) p9),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨8900,1,54246⟩::prior55) (dest:=prior10) (by decide +kernel) p10),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9424,1,55032⟩::prior55) (dest:=prior11) (by decide +kernel) p11),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior56 : List Block := [⟨258,2,24963⟩,⟨26669,1,27771⟩]
private def next56 : List Block := [⟨656,1,5016⟩,⟨5136,1,7704⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 4)) (next:=next56) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior56) (dest:=prior2) (by decide +kernel) p2),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5136,1,7704⟩::prior56) (dest:=prior7) (by decide +kernel) p7),(by simp)⟩)⟩)
def prior57 : List Block := [⟨272,2,24984⟩,⟨2089,1,3197⟩]
private def next57 : List Block := [⟨704,1,5088⟩,⟨5184,1,7776⟩,⟨9410,1,55011⟩,⟨9412,1,55014⟩,⟨12866,1,56163⟩,⟨12868,1,56166⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next57) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior57) (dest:=prior14) (by decide +kernel) p14),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,7776⟩::prior57) (dest:=prior17) (by decide +kernel) p17),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9410,1,55011⟩::prior57) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9412,1,55014⟩::prior57) (dest:=prior19) (by decide +kernel) p19),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act1 (prior:=⟨12866,1,56163⟩::prior57) (dest:=prior18) (by decide +kernel) p18),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act1 (prior:=⟨12868,1,56166⟩::prior57) (dest:=prior19) (by decide +kernel) p19),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior58 : List Block := [⟨272,2,24984⟩,⟨26667,1,27774⟩]
private def next58 : List Block := [⟨704,1,5088⟩,⟨5184,1,7776⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next58) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior58) (dest:=prior15) (by decide +kernel) p15),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,7776⟩::prior58) (dest:=prior20) (by decide +kernel) p20),(by simp)⟩)⟩)
def prior59 : List Block := [⟨272,2,24984⟩,⟨26669,1,27771⟩]
private def next59 : List Block := [⟨704,1,5088⟩,⟨5184,1,7776⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next59) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨704,1,5088⟩::prior59) (dest:=prior16) (by decide +kernel) p16),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨5184,1,7776⟩::prior59) (dest:=prior21) (by decide +kernel) p21),(by simp)⟩)⟩)
def prior60 : List Block := [⟨2089,1,3197⟩,⟨8208,2,49176⟩]
private def next60 : List Block := [⟨704,1,5088⟩,⟨5184,1,7776⟩,⟨17858,1,55139⟩,⟨17860,1,55142⟩,⟨21314,1,56035⟩,⟨21316,1,56038⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next60) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨704,1,5088⟩::prior60) (dest:=prior24) (by decide +kernel) p24),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨5184,1,7776⟩::prior60) (dest:=prior37) (by decide +kernel) p37),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17858,1,55139⟩::prior60) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17860,1,55142⟩::prior60) (dest:=prior40) (by decide +kernel) p40),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act1 (prior:=⟨21314,1,56035⟩::prior60) (dest:=prior39) (by decide +kernel) p39),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act1 (prior:=⟨21316,1,56038⟩::prior60) (dest:=prior40) (by decide +kernel) p40),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)
def prior61 : List Block := [⟨2089,1,3197⟩,⟨16384,2,40960⟩]
private def next61 : List Block := [⟨656,1,5016⟩,⟨704,1,5088⟩,⟨1154,1,5763⟩,⟨1156,1,5766⟩,⟨9110,1,45597⟩,⟨9158,1,45669⟩,⟨9682,1,46971⟩,⟨9684,1,46974⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 7)) (next:=next61) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨656,1,5016⟩::prior61) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨704,1,5088⟩::prior61) (dest:=prior25) (by decide +kernel) p25),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨1154,1,5763⟩::prior61) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨1156,1,5766⟩::prior61) (dest:=prior32) (by decide +kernel) p32),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9110,1,45597⟩::prior61) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨9158,1,45669⟩::prior61) (dest:=prior41) (by decide +kernel) p41),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨9682,1,46971⟩::prior61) (dest:=prior42) (by decide +kernel) p42),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act2 (prior:=⟨9684,1,46974⟩::prior61) (dest:=prior42) (by decide +kernel) p42),(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
def prior62 : List Block := [⟨2089,1,3197⟩,⟨24838,2,389⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS1P24L1.GT32To73.t62.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS1P24L1.GT32To73.t62 (by exact fun _ h => h))
def prior63 : List Block := [⟨2361,1,28133⟩,⟨8194,2,49155⟩]
private def next63 : List Block := [⟨17028,1,45958⟩,⟨17540,1,46726⟩,⟨20996,1,47878⟩,⟨21508,1,48646⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next63) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17028,1,45958⟩::prior63) (dest:=prior43) (by decide +kernel) p43),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨17540,1,46726⟩::prior63) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L1G1x2.act1 (prior:=⟨20996,1,47878⟩::prior63) (dest:=prior44) (by decide +kernel) p44),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21508,1,48646⟩::prior63) (dest:=prior45) (by decide +kernel) p45),(by simp)⟩)⟩)⟩)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L1.Guided
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L1.Guided.p63
