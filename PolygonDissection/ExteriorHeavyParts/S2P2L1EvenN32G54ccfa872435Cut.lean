import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L1Data
import PolygonDissection.ExteriorHeavyParts.S2P2L1EGT0To37
import PolygonDissection.ExteriorHeavyParts.S2P2L1EGT38To88
import PolygonDissection.ExteriorHeavyParts.S2P2L1EvenN0G02631793446bCut
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L1G1x2
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior32 : List Block := [⟨642,1,14787⟩,⟨8520,2,176332⟩,⟨18453,1,165439⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT0To37.t32.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT0To37.t32 (by exact fun _ h => h))
def prior33 : List Block := [⟨642,1,14787⟩,⟨10589,1,177907⟩,⟨16384,2,163840⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT0To37.t33.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT0To37.t33 (by exact fun _ h => h))
def prior34 : List Block := [⟨672,1,2544⟩,⟨2069,1,1599⟩,⟨8194,2,208899⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT0To37.t34.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT0To37.t34 (by exact fun _ h => h))
def prior35 : List Block := [⟨672,1,2544⟩,⟨2069,1,1599⟩,⟨8256,2,221184⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT0To37.t35.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT0To37.t35 (by exact fun _ h => h))
def prior36 : List Block := [⟨672,1,2544⟩,⟨2069,1,1599⟩,⟨8514,2,184515⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT0To37.t36.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT0To37.t36 (by exact fun _ h => h))
def prior37 : List Block := [⟨672,1,2544⟩,⟨2069,1,1599⟩,⟨16384,2,163840⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT0To37.t37.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT0To37.t37 (by exact fun _ h => h))
def prior38 : List Block := [⟨672,1,2544⟩,⟨2327,1,112380⟩,⟨8200,2,217100⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t38.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t38 (by exact fun _ h => h))
def prior39 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8224,2,196656⟩]
private def next39 : List Block := [⟨21770,1,225231⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next39) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21770,1,225231⟩::prior39) (dest:=prior2) (by decide +kernel) p2),(by simp)⟩)
def prior40 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨16384,2,163840⟩]
theorem p40 : CoverBook.AtBlocks record.model prior40 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t40.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t40 (by exact fun _ h => h))
def prior41 : List Block := [⟨930,1,112947⟩,⟨2069,1,1599⟩,⟨8200,2,217100⟩]
theorem p41 : CoverBook.AtBlocks record.model prior41 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t41.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t41 (by exact fun _ h => h))
def prior42 : List Block := [⟨930,1,112947⟩,⟨2069,1,1599⟩,⟨8256,2,221184⟩]
theorem p42 : CoverBook.AtBlocks record.model prior42 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t42.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t42 (by exact fun _ h => h))
def prior43 : List Block := [⟨992,1,125232⟩,⟨2069,1,1599⟩,⟨8194,2,208899⟩]
theorem p43 : CoverBook.AtBlocks record.model prior43 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t43.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t43 (by exact fun _ h => h))
def prior44 : List Block := [⟨1154,1,15171⟩,⟨10589,1,177907⟩,⟨16384,2,163840⟩]
theorem p44 : CoverBook.AtBlocks record.model prior44 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t44.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t44 (by exact fun _ h => h))
def prior45 : List Block := [⟨1184,1,2928⟩,⟨2327,1,112380⟩,⟨8200,2,217100⟩]
private def next45 : List Block := [⟨21056,1,191872⟩]
theorem p45 : CoverBook.AtBlocks record.model prior45 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next45) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨21056,1,191872⟩::prior45) (dest:=prior3) (by decide +kernel) p3),(by simp)⟩)
def prior46 : List Block := [⟨2069,1,1599⟩,⟨5122,1,16131⟩,⟨24904,2,12492⟩]
theorem p46 : CoverBook.AtBlocks record.model prior46 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t46.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t46 (by exact fun _ h => h))
def prior47 : List Block := [⟨2069,1,1599⟩,⟨5152,1,3888⟩,⟨8514,2,184515⟩]
theorem p47 : CoverBook.AtBlocks record.model prior47 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t47.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t47 (by exact fun _ h => h))
def prior48 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨17032,1,186828⟩]
theorem p48 : CoverBook.AtBlocks record.model prior48 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t48.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t48 (by exact fun _ h => h))
def prior49 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨17088,1,190912⟩]
private def next49 : List Block := [⟨264,2,118988⟩,⟨5416,1,122876⟩]
theorem p49 : CoverBook.AtBlocks record.model prior49 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 3)) (next:=next49) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨264,2,118988⟩::prior49) (dest:=prior0) (by decide +kernel) p0),(List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act2 (prior:=⟨5416,1,122876⟩::prior49) (dest:=prior5) (by decide +kernel) p5),(by simp)⟩)⟩)
def prior50 : List Block := [⟨2069,1,1599⟩,⟨8194,2,208899⟩,⟨17352,1,211212⟩]
theorem p50 : CoverBook.AtBlocks record.model prior50 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t50.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t50 (by exact fun _ h => h))
def prior51 : List Block := [⟨2069,1,1599⟩,⟨8224,2,196656⟩,⟨17290,1,223503⟩]
theorem p51 : CoverBook.AtBlocks record.model prior51 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t51.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t51 (by exact fun _ h => h))
def prior52 : List Block := [⟨2069,1,1599⟩,⟨8224,2,196656⟩,⟨17346,1,219395⟩]
theorem p52 : CoverBook.AtBlocks record.model prior52 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t52.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t52 (by exact fun _ h => h))
def prior53 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨17026,1,178627⟩]
theorem p53 : CoverBook.AtBlocks record.model prior53 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t53.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t53 (by exact fun _ h => h))
def prior54 : List Block := [⟨2069,1,1599⟩,⟨8256,2,221184⟩,⟨17290,1,223503⟩]
theorem p54 : CoverBook.AtBlocks record.model prior54 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t54.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t54 (by exact fun _ h => h))
def prior55 : List Block := [⟨2069,1,1599⟩,⟨8514,2,184515⟩,⟨17056,1,166384⟩]
theorem p55 : CoverBook.AtBlocks record.model prior55 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t55.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t55 (by exact fun _ h => h))
def prior56 : List Block := [⟨2069,1,1599⟩,⟨8514,2,184515⟩,⟨21536,1,167728⟩]
theorem p56 : CoverBook.AtBlocks record.model prior56 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t56.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t56 (by exact fun _ h => h))
def prior57 : List Block := [⟨2069,1,1599⟩,⟨9130,1,190783⟩,⟨16384,2,163840⟩]
theorem p57 : CoverBook.AtBlocks record.model prior57 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t57.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t57 (by exact fun _ h => h))
def prior58 : List Block := [⟨2069,1,1599⟩,⟨9162,1,166159⟩,⟨16384,2,163840⟩]
theorem p58 : CoverBook.AtBlocks record.model prior58 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t58.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t58 (by exact fun _ h => h))
def prior59 : List Block := [⟨2069,1,1599⟩,⟨9186,1,186675⟩,⟨16384,2,163840⟩]
theorem p59 : CoverBook.AtBlocks record.model prior59 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t59.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t59 (by exact fun _ h => h))
def prior60 : List Block := [⟨2327,1,112380⟩,⟨5152,1,3888⟩,⟨8200,2,217100⟩]
theorem p60 : CoverBook.AtBlocks record.model prior60 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t60.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t60 (by exact fun _ h => h))
def prior61 : List Block := [⟨2327,1,112380⟩,⟨8256,2,221184⟩,⟨17032,1,186828⟩]
theorem p61 : CoverBook.AtBlocks record.model prior61 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t61.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t61 (by exact fun _ h => h))
def prior62 : List Block := [⟨2327,1,112380⟩,⟨8256,2,221184⟩,⟨17544,1,187212⟩]
private def next62 : List Block := [⟨4640,1,3504⟩]
theorem p62 : CoverBook.AtBlocks record.model prior62 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next62) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS2P2L1G1x2.act1 (prior:=⟨4640,1,3504⟩::prior62) (dest:=prior4) (by decide +kernel) p4),(by simp)⟩)
def prior63 : List Block := [⟨2327,1,112380⟩,⟨8256,2,221184⟩,⟨21512,1,188172⟩]
theorem p63 : CoverBook.AtBlocks record.model prior63 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyS2P2L1.EGT38To88.t63.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyS2P2L1.EGT38To88.t63 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L1.Even.p63
