import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.S2P2L85Data
import PolygonDissection.ExteriorHeavyParts.S2P2L85VZEGL430To2714
import PolygonDissection.ExteriorHeavyParts.S2P2L85VZEGT1To33
import PolygonDissection.ExteriorHeavyParts.SelfS2P2L85G1x2x4x8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior0 : List Block := [⟨642,1,2499⟩,⟨8200,2,196620⟩,⟨18453,1,13887⟩,⟨103776,1,212976⟩]
private def terminal0 : RejectedPartition record.model := ⟨HeavyS2P2L85.VZEGL430To2714.c1528,HeavyS2P2L85.VZEGL430To2714.rejects _ (by decide +kernel)⟩
theorem p0 : CoverBook.AtBlocks record.model prior0 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal0 (by exact fun _ h => h))
def prior1 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨114952,2,221388⟩]
theorem p1 : CoverBook.AtBlocks record.model prior1 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT1To33.t1 (fun _ h => h)
def prior2 : List Block := [⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8194,2,196611⟩,⟨120104,1,225276⟩]
private def terminal2 : RejectedPartition record.model := ⟨HeavyS2P2L85.VZEGL430To2714.c430,HeavyS2P2L85.VZEGL430To2714.rejects _ (by decide +kernel)⟩
theorem p2 : CoverBook.AtBlocks record.model prior2 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal2 (by exact fun _ h => h))
def prior3 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8224,2,196656⟩,⟨117077,1,198399⟩]
private def terminal3 : RejectedPartition record.model := ⟨HeavyS2P2L85.VZEGL430To2714.c2714,HeavyS2P2L85.VZEGL430To2714.rejects _ (by decide +kernel)⟩
theorem p3 : CoverBook.AtBlocks record.model prior3 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal3 (by exact fun _ h => h))
def prior4 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8256,2,221184⟩,⟨18741,1,112335⟩]
theorem p4 : CoverBook.AtBlocks record.model prior4 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT1To33.t4 (fun _ h => h)
def prior5 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨8256,2,221184⟩,⟨117045,1,222927⟩]
private def terminal5 : RejectedPartition record.model := ⟨HeavyS2P2L85.VZEGL430To2714.c2678,HeavyS2P2L85.VZEGL430To2714.rejects _ (by decide +kernel)⟩
theorem p5 : CoverBook.AtBlocks record.model prior5 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L85G1x2x4x8.act2 SelfS2P2L85G1x2x4x8.act4) (dest:=terminal5.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal5 (by exact fun _ h => h))
def prior6 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨18741,1,112335⟩,⟨98304,2,184320⟩]
theorem p6 : CoverBook.AtBlocks record.model prior6 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT1To33.t6 (fun _ h => h)
def prior7 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨18741,1,112335⟩,⟨106560,2,110592⟩]
private def terminal7 : RejectedPartition record.model := ⟨HeavyS2P2L85.VZEGL430To2714.c1636,HeavyS2P2L85.VZEGL430To2714.rejects _ (by decide +kernel)⟩
theorem p7 : CoverBook.AtBlocks record.model prior7 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L85G1x2x4x8.act2 SelfS2P2L85G1x2x4x8.act4) (dest:=terminal7.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal7 (by exact fun _ h => h))
def prior8 : List Block := [⟨1154,1,2883⟩,⟨4616,1,3468⟩,⟨26997,1,186063⟩,⟨98304,2,184320⟩]
private def terminal8 : RejectedPartition record.model := ⟨HeavyS2P2L85.VZEGL430To2714.c1803,HeavyS2P2L85.VZEGL430To2714.rejects _ (by decide +kernel)⟩
theorem p8 : CoverBook.AtBlocks record.model prior8 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L85G1x2x4x8.act2 SelfS2P2L85G1x2x4x8.act4) (dest:=terminal8.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal8 (by exact fun _ h => h))
def prior9 : List Block := [⟨1154,1,2883⟩,⟨8256,2,221184⟩,⟨18717,1,112371⟩,⟨102944,1,187824⟩]
private def terminal9 : RejectedPartition record.model := ⟨HeavyS2P2L85.VZEGL430To2714.c1639,HeavyS2P2L85.VZEGL430To2714.rejects _ (by decide +kernel)⟩
theorem p9 : CoverBook.AtBlocks record.model prior9 :=
  FamilyAction.fromSubset (FamilyAction.comp SelfS2P2L85G1x2x4x8.act8 SelfS2P2L85G1x2x4x8.act4) (dest:=terminal9.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal9 (by exact fun _ h => h))
def prior10 : List Block := [⟨1154,1,2883⟩,⟨12872,1,224652⟩,⟨18741,1,112335⟩,⟨98304,2,184320⟩]
private def terminal10 : RejectedPartition record.model := ⟨HeavyS2P2L85.VZEGL430To2714.c1637,HeavyS2P2L85.VZEGL430To2714.rejects _ (by decide +kernel)⟩
theorem p10 : CoverBook.AtBlocks record.model prior10 :=
  FamilyAction.fromSubset SelfS2P2L85G1x2x4x8.act8 (dest:=terminal10.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal10 (by exact fun _ h => h))
def prior11 : List Block := [⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨16648,2,110796⟩,⟨66240,1,190912⟩]
theorem p11 : CoverBook.AtBlocks record.model prior11 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT1To33.t11 (fun _ h => h)
def prior12 : List Block := [⟨2069,1,1599⟩,⟨16642,2,110787⟩,⟨40968,2,217100⟩,⟨66240,1,190912⟩]
theorem p12 : CoverBook.AtBlocks record.model prior12 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT1To33.t12 (fun _ h => h)
def prior13 : List Block := [⟨2069,1,1599⟩,⟨16642,2,110787⟩,⟨46120,1,220988⟩,⟨66240,1,190912⟩]
private def terminal13 : RejectedPartition record.model := ⟨HeavyS2P2L85.VZEGL430To2714.c507,HeavyS2P2L85.VZEGL430To2714.rejects _ (by decide +kernel)⟩
theorem p13 : CoverBook.AtBlocks record.model prior13 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal13.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal13 (by exact fun _ h => h))
def prior14 : List Block := [⟨2069,1,1599⟩,⟨21770,1,114639⟩,⟨40992,2,217136⟩,⟨66240,1,190912⟩]
private def terminal14 : RejectedPartition record.model := ⟨HeavyS2P2L85.VZEGL430To2714.c561,HeavyS2P2L85.VZEGL430To2714.rejects _ (by decide +kernel)⟩
theorem p14 : CoverBook.AtBlocks record.model prior14 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal14.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal14 (by exact fun _ h => h))
def prior15 : List Block := [⟨258,2,98499⟩,⟨648,1,2508⟩,⟨2069,1,1599⟩]
theorem p15 : CoverBook.AtBlocks record.model prior15 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT1To33.t15 (fun _ h => h)
def prior16 : List Block := [⟨258,2,98499⟩,⟨648,1,2508⟩,⟨92245,1,120383⟩]
theorem p16 : CoverBook.AtBlocks record.model prior16 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT1To33.t16 (fun _ h => h)
def prior17 : List Block := [⟨258,2,98499⟩,⟨648,1,2508⟩,⟨124981,1,124431⟩]
theorem p17 : CoverBook.AtBlocks record.model prior17 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT1To33.t17 (fun _ h => h)
def prior18 : List Block := [⟨258,2,98499⟩,⟨648,1,2508⟩,⟨125013,1,99903⟩]
theorem p18 : CoverBook.AtBlocks record.model prior18 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT1To33.t18 (fun _ h => h)
def prior19 : List Block := [⟨258,2,98499⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩]
theorem p19 : CoverBook.AtBlocks record.model prior19 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT1To33.t19 (fun _ h => h)
def prior20 : List Block := [⟨258,2,98499⟩,⟨2069,1,1599⟩,⟨17032,1,14796⟩]
theorem p20 : CoverBook.AtBlocks record.model prior20 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT1To33.t20 (fun _ h => h)
def prior21 : List Block := [⟨258,2,98499⟩,⟨2069,1,1599⟩,⟨90824,1,121292⟩]
theorem p21 : CoverBook.AtBlocks record.model prior21 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT1To33.t21 (fun _ h => h)
def prior22 : List Block := [⟨258,2,98499⟩,⟨2069,1,1599⟩,⟨123560,1,125436⟩]
theorem p22 : CoverBook.AtBlocks record.model prior22 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT1To33.t22 (fun _ h => h)
def prior23 : List Block := [⟨258,2,98499⟩,⟨2069,1,1599⟩,⟨123592,1,100812⟩]
theorem p23 : CoverBook.AtBlocks record.model prior23 :=
  CoverBook.atBlocks_of_partition HeavyS2P2L85.VZEGT1To33.t23 (fun _ h => h)
end PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyS2P2L85.Grouped.p23
