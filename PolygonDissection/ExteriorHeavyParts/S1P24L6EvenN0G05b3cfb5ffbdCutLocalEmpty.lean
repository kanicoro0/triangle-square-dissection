import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S1P24L6Data
import PolygonDissection.ExteriorHeavyParts.S1P24L6EGL205To207
import PolygonDissection.ExteriorHeavyParts.S1P24L6EGT2To44
import PolygonDissection.ExteriorHeavyParts.SelfS1P24L6G1x2x4
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.Even
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨272,2,408⟩,⟨13378,1,56931⟩,⟨17028,1,29574⟩,⟨34857,1,44157⟩]
private def terminal0 : RejectedPartition record.model := ⟨HeavyS1P24L6.EGL205To207.c207,HeavyS1P24L6.EGL205To207.rejects _ (by decide +kernel)⟩
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset SelfS1P24L6G1x2x4.act1 (dest:=terminal0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal0 (by exact fun _ h => h))
def prior1 : List Block := [⟨272,2,408⟩,⟨13380,1,56934⟩,⟨17026,1,29571⟩,⟨34857,1,44157⟩]
private def terminal1 : RejectedPartition record.model := ⟨HeavyS1P24L6.EGL205To207.c205,HeavyS1P24L6.EGL205To207.rejects _ (by decide +kernel)⟩
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS1P24L6G1x2x4.act1 SelfS1P24L6G1x2x4.act4) (dest:=terminal1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1 (by exact fun _ h => h))
def prior2 : List Block := [⟨258,2,387⟩,⟨656,1,5016⟩,⟨26669,1,44155⟩]
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t2 (fun _ h => h)
def prior3 : List Block := [⟨258,2,387⟩,⟨704,1,5088⟩,⟨26669,1,44155⟩]
theorem p3 : CoverBook.AtBlocks record.model prior3 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t3 (fun _ h => h)
def prior4 : List Block := [⟨258,2,387⟩,⟨17040,1,29592⟩,⟨43053,1,27771⟩]
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t4 (fun _ h => h)
def prior5 : List Block := [⟨258,2,387⟩,⟨17088,1,29664⟩,⟨43053,1,27771⟩]
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t5 (fun _ h => h)
def prior6 : List Block := [⟨272,2,408⟩,⟨642,1,4995⟩,⟨26669,1,44155⟩]
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t6 (fun _ h => h)
def prior7 : List Block := [⟨272,2,408⟩,⟨644,1,4998⟩,⟨26667,1,44158⟩]
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t7 (fun _ h => h)
def prior8 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨2089,1,3197⟩]
theorem p8 : CoverBook.AtBlocks record.model prior8 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t8 (fun _ h => h)
def prior9 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨18473,1,27773⟩]
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t9 (fun _ h => h)
def prior10 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨26667,1,44158⟩]
theorem p10 : CoverBook.AtBlocks record.model prior10 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t10 (fun _ h => h)
def prior11 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨26669,1,44155⟩]
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t11 (fun _ h => h)
def prior12 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨59435,1,3198⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t12 (fun _ h => h)
def prior13 : List Block := [⟨272,2,408⟩,⟨704,1,5088⟩,⟨59437,1,3195⟩]
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t13 (fun _ h => h)
def prior14 : List Block := [⟨272,2,408⟩,⟨2089,1,3197⟩,⟨8256,2,49248⟩]
private def next14 : List Block := []
theorem p14 : CoverBook.AtBlocks record.model prior14 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next14) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (by intro c h; simp [next14] at h)
def prior15 : List Block := [⟨272,2,408⟩,⟨2089,1,3197⟩,⟨17088,1,29664⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t15 (fun _ h => h)
def prior16 : List Block := [⟨272,2,408⟩,⟨2089,1,3197⟩,⟨25222,1,45957⟩]
theorem p16 : CoverBook.AtBlocks record.model prior16 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t16 (fun _ h => h)
def prior17 : List Block := [⟨272,2,408⟩,⟨2089,1,3197⟩,⟨57990,1,4997⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t17 (fun _ h => h)
def prior18 : List Block := [⟨272,2,408⟩,⟨5184,1,7776⟩,⟨18473,1,27773⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t18 (fun _ h => h)
def prior19 : List Block := [⟨272,2,408⟩,⟨5184,1,7776⟩,⟨59435,1,3198⟩]
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t19 (fun _ h => h)
def prior20 : List Block := [⟨272,2,408⟩,⟨5184,1,7776⟩,⟨59437,1,3195⟩]
theorem p20 : CoverBook.AtBlocks record.model prior20 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t20 (fun _ h => h)
def prior21 : List Block := [⟨272,2,408⟩,⟨8898,1,54243⟩,⟨18473,1,27773⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t21 (fun _ h => h)
def prior22 : List Block := [⟨272,2,408⟩,⟨8900,1,54246⟩,⟨18473,1,27773⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t22 (fun _ h => h)
def prior23 : List Block := [⟨272,2,408⟩,⟨13378,1,56931⟩,⟨18473,1,27773⟩]
private def next23 : List Block := [⟨33412,1,45958⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 2)) (next:=next23) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L6G1x2x4.act1 (prior:=⟨33412,1,45958⟩::prior23) (dest:=prior0) (by decide +kernel) p0),(by simp)⟩)
def prior24 : List Block := [⟨272,2,408⟩,⟨13380,1,56934⟩,⟨18473,1,27773⟩]
private def next24 : List Block := [⟨33410,1,45955⟩]
theorem p24 : CoverBook.AtBlocks record.model prior24 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 1)) (next:=next24) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset SelfS1P24L6G1x2x4.act1 (prior:=⟨33410,1,45955⟩::prior24) (dest:=prior1) (by decide +kernel) p1),(by simp)⟩)
def prior25 : List Block := [⟨272,2,408⟩,⟨17026,1,29571⟩,⟨43053,1,27771⟩]
theorem p25 : CoverBook.AtBlocks record.model prior25 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t25 (fun _ h => h)
def prior26 : List Block := [⟨272,2,408⟩,⟨17028,1,29574⟩,⟨43051,1,27774⟩]
theorem p26 : CoverBook.AtBlocks record.model prior26 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t26 (fun _ h => h)
def prior27 : List Block := [⟨272,2,408⟩,⟨17088,1,29664⟩,⟨43051,1,27774⟩]
theorem p27 : CoverBook.AtBlocks record.model prior27 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t27 (fun _ h => h)
def prior28 : List Block := [⟨272,2,408⟩,⟨17088,1,29664⟩,⟨43053,1,27771⟩]
theorem p28 : CoverBook.AtBlocks record.model prior28 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t28 (fun _ h => h)
def prior29 : List Block := [⟨642,1,4995⟩,⟨8208,2,49176⟩,⟨51501,1,52731⟩]
theorem p29 : CoverBook.AtBlocks record.model prior29 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t29 (fun _ h => h)
def prior30 : List Block := [⟨642,1,4995⟩,⟨8256,2,49248⟩,⟨51501,1,52731⟩]
theorem p30 : CoverBook.AtBlocks record.model prior30 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t30 (fun _ h => h)
def prior31 : List Block := [⟨642,1,4995⟩,⟨16384,2,24576⟩,⟨43053,1,27771⟩]
theorem p31 : CoverBook.AtBlocks record.model prior31 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t31 (fun _ h => h)
def prior32 : List Block := [⟨656,1,5016⟩,⟨2089,1,3197⟩,⟨8256,2,49248⟩]
theorem p32 : CoverBook.AtBlocks record.model prior32 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t32 (fun _ h => h)
def prior33 : List Block := [⟨656,1,5016⟩,⟨2089,1,3197⟩,⟨16384,2,24576⟩]
theorem p33 : CoverBook.AtBlocks record.model prior33 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t33 (fun _ h => h)
def prior34 : List Block := [⟨656,1,5016⟩,⟨2089,1,3197⟩,⟨16704,2,25056⟩]
theorem p34 : CoverBook.AtBlocks record.model prior34 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t34 (fun _ h => h)
def prior35 : List Block := [⟨656,1,5016⟩,⟨8194,2,49155⟩,⟨18473,1,27773⟩]
theorem p35 : CoverBook.AtBlocks record.model prior35 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t35 (fun _ h => h)
def prior36 : List Block := [⟨656,1,5016⟩,⟨8194,2,49155⟩,⟨51501,1,52731⟩]
theorem p36 : CoverBook.AtBlocks record.model prior36 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t36 (fun _ h => h)
def prior37 : List Block := [⟨656,1,5016⟩,⟨8196,2,49158⟩,⟨18473,1,27773⟩]
theorem p37 : CoverBook.AtBlocks record.model prior37 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t37 (fun _ h => h)
def prior38 : List Block := [⟨656,1,5016⟩,⟨8514,2,49635⟩,⟨18473,1,27773⟩]
theorem p38 : CoverBook.AtBlocks record.model prior38 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t38 (fun _ h => h)
def prior39 : List Block := [⟨656,1,5016⟩,⟨8516,2,49638⟩,⟨18473,1,27773⟩]
theorem p39 : CoverBook.AtBlocks record.model prior39 :=
  CoverBook.atBlocks_of_partition HeavyS1P24L6.EGT2To44.t39 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.Even
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS1P24L6.Even.p39
