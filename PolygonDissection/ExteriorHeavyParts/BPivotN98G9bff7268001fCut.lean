import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotCut4
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotN0G54229862f13d
import PolygonDissection.ExteriorHeavyParts.BU48To63
import PolygonDissection.ExteriorHeavyParts.BU80To95
import PolygonDissection.ExteriorHeavyParts.BU848To863
import PolygonDissection.ExteriorHeavyParts.BU864To871
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior98 : List Block := [⟨258,2,195⟩,⟨648,1,2508⟩,⟨5152,1,3888⟩,⟨65536,2,98304⟩,⟨190549,1,99903⟩]
private def terminal98 : RejectedPartition record.model := ⟨HeavyB.U864To871.c869,HeavyB.U864To871.rejects _ (by decide +kernel)⟩
theorem p98 : CoverBook.AtBlocks record.model prior98 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal98.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal98 (by exact fun _ h => h))
def prior121 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩]
theorem p121 : CoverBook.AtBlocks record.model prior121 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior122 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨65536,2,98304⟩]
theorem p122 : CoverBook.AtBlocks record.model prior122 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior123 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨122912,2,188464⟩]
theorem p123 : CoverBook.AtBlocks record.model prior123 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior124 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨245760,2,221184⟩]
theorem p124 : CoverBook.AtBlocks record.model prior124 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior125 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨253984,2,24624⟩]
theorem p125 : CoverBook.AtBlocks record.model prior125 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior126 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8200,2,196620⟩,⟨245760,2,221184⟩]
private def next126 : List Block := [⟨5152,1,3888⟩]
theorem p126 : CoverBook.AtBlocks record.model prior126 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next126) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior126) (dest:=prior23) (by decide +kernel) p23),(by simp)⟩)
def prior127 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨8200,2,196620⟩,⟨250912,1,225072⟩]
private def terminal127 : RejectedPartition record.model := ⟨HeavyB.U48To63.c54,HeavyB.U48To63.rejects _ (by decide +kernel)⟩
theorem p127 : CoverBook.AtBlocks record.model prior127 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal127.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal127 (by exact fun _ h => h))
def prior128 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨13352,1,200508⟩,⟨245760,2,221184⟩]
private def terminal128 : RejectedPartition record.model := ⟨HeavyB.U48To63.c60,HeavyB.U48To63.rejects _ (by decide +kernel)⟩
theorem p128 : CoverBook.AtBlocks record.model prior128 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal128.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal128 (by exact fun _ h => h))
def prior129 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨65536,2,98304⟩,⟨188424,2,122892⟩]
private def next129 : List Block := [⟨5152,1,3888⟩]
theorem p129 : CoverBook.AtBlocks record.model prior129 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next129) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior129) (dest:=prior24) (by decide +kernel) p24),(by simp)⟩)
def prior130 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨65536,2,98304⟩,⟨193576,1,126780⟩]
private def terminal130 : RejectedPartition record.model := ⟨HeavyB.U80To95.c88,HeavyB.U80To95.rejects _ (by decide +kernel)⟩
theorem p130 : CoverBook.AtBlocks record.model prior130 :=
  FamilyAction.fromSubset GBAction1.act (dest:=terminal130.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal130 (by exact fun _ h => h))
def prior131 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨2069,1,1599⟩,⟨70664,1,102156⟩,⟨188448,2,122928⟩]
private def terminal131 : RejectedPartition record.model := ⟨HeavyB.U80To95.c81,HeavyB.U80To95.rejects _ (by decide +kernel)⟩
theorem p131 : CoverBook.AtBlocks record.model prior131 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal131.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal131 (by exact fun _ h => h))
def prior133 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨10293,1,198159⟩,⟨245760,2,221184⟩]
theorem p133 : CoverBook.AtBlocks record.model prior133 :=
  FamilyAction.fromSubset GBAction16.act (dest:=HeavyB.Cut4.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t1 (by exact fun _ h => h))
def prior134 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨65536,2,98304⟩,⟨190517,1,124431⟩]
private def terminal134 : RejectedPartition record.model := ⟨HeavyB.U848To863.c855,HeavyB.U848To863.rejects _ (by decide +kernel)⟩
theorem p134 : CoverBook.AtBlocks record.model prior134 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction16.act) (dest:=terminal134.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal134 (by exact fun _ h => h))
def prior135 : List Block := [⟨258,2,195⟩,⟨704,1,27072⟩,⟨5128,1,3852⟩,⟨67605,1,99903⟩,⟨188448,2,122928⟩]
theorem p135 : CoverBook.AtBlocks record.model prior135 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior136 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨213696,1,219584⟩]
theorem p136 : CoverBook.AtBlocks record.model prior136 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior137 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨8224,2,196656⟩,⟨246464,1,199104⟩]
theorem p137 : CoverBook.AtBlocks record.model prior137 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior144 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨230080,1,211392⟩]
theorem p144 : CoverBook.AtBlocks record.model prior144 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior145 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨16384,2,12288⟩,⟨238304,1,14832⟩]
theorem p145 : CoverBook.AtBlocks record.model prior145 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior149 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨24608,2,208944⟩,⟨66240,1,125376⟩]
theorem p149 : CoverBook.AtBlocks record.model prior149 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior150 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨24608,2,208944⟩,⟨230080,1,211392⟩]
theorem p150 : CoverBook.AtBlocks record.model prior150 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior152 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨65536,2,98304⟩,⟨189152,1,100848⟩]
theorem p152 : CoverBook.AtBlocks record.model prior152 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior155 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨66240,1,125376⟩,⟨147456,2,176128⟩]
theorem p155 : CoverBook.AtBlocks record.model prior155 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior156 : List Block := [⟨258,2,195⟩,⟨2069,1,1599⟩,⟨5128,1,3852⟩,⟨66240,1,125376⟩,⟨188448,2,122928⟩]
theorem p156 : CoverBook.AtBlocks record.model prior156 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction16.act) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p156
