import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.BC728To728
import PolygonDissection.ExteriorHeavyParts.BData
import PolygonDissection.ExteriorHeavyParts.BPivotCut0
import PolygonDissection.ExteriorHeavyParts.BPivotCut3
import PolygonDissection.ExteriorHeavyParts.BPivotCut4
import PolygonDissection.ExteriorHeavyParts.BPivotCut5
import PolygonDissection.ExteriorHeavyParts.BPivotCut6
import PolygonDissection.ExteriorHeavyParts.BPivotCut7
import PolygonDissection.ExteriorHeavyParts.BPivotN164Ga5551b3f2b4aCut
import PolygonDissection.ExteriorHeavyParts.BU544To559
import PolygonDissection.ExteriorHeavyParts.BU688To703
import PolygonDissection.ExteriorHeavyParts.BU752To767
import PolygonDissection.ExteriorHeavyParts.BU768To783
import PolygonDissection.ExteriorHeavyParts.BU816To831
import PolygonDissection.ExteriorHeavyParts.BU864To871
import PolygonDissection.ExteriorHeavyParts.GBAction1
import PolygonDissection.ExteriorHeavyParts.GBAction16
import PolygonDissection.ExteriorHeavyParts.GBAction2
import PolygonDissection.ExteriorHeavyParts.GBAction8
namespace PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior649 : List Block := [⟨258,2,195⟩,⟨21512,1,16140⟩,⟨66208,1,100848⟩,⟨174165,1,112191⟩]
private def terminal649 : RejectedPartition record.model := ⟨HeavyB.U816To831.c823,HeavyB.U816To831.rejects _ (by decide +kernel)⟩
theorem p649 : CoverBook.AtBlocks record.model prior649 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal649.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal649 (by exact fun _ h => h))
def prior650 : List Block := [⟨258,2,195⟩,⟨21512,1,16140⟩,⟨67605,1,99903⟩,⟨172768,1,113136⟩]
private def terminal650 : RejectedPartition record.model := ⟨HeavyB.U688To703.c693,HeavyB.U688To703.rejects _ (by decide +kernel)⟩
theorem p650 : CoverBook.AtBlocks record.model prior650 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal650.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal650 (by exact fun _ h => h))
def prior651 : List Block := [⟨258,2,195⟩,⟨24584,2,208908⟩,⟨66240,1,125376⟩,⟨165909,1,185919⟩]
private def next651 : List Block := [⟨5152,1,3888⟩]
theorem p651 : CoverBook.AtBlocks record.model prior651 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next651) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GBAction8.act GBAction16.act) (prior:=⟨5152,1,3888⟩::prior651) (dest:=prior194) (by decide +kernel) p194),(by simp)⟩)
def prior652 : List Block := [⟨258,2,195⟩,⟨25256,1,211452⟩,⟨70720,1,126720⟩,⟨165909,1,185919⟩]
private def terminal652 : RejectedPartition record.model := ⟨HeavyB.U752To767.c767,HeavyB.U752To767.rejects _ (by decide +kernel)⟩
theorem p652 : CoverBook.AtBlocks record.model prior652 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal652.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal652 (by exact fun _ h => h))
def prior653 : List Block := [⟨258,2,195⟩,⟨26653,1,210483⟩,⟨66240,1,125376⟩,⟨163840,2,184320⟩]
theorem p653 : CoverBook.AtBlocks record.model prior653 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut5.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut5.t3 (by exact fun _ h => h))
def prior656 : List Block := [⟨258,2,195⟩,⟨29736,1,212796⟩,⟨66240,1,125376⟩,⟨165909,1,185919⟩]
private def terminal656 : RejectedPartition record.model := ⟨HeavyB.U768To783.c768,HeavyB.U768To783.rejects _ (by decide +kernel)⟩
theorem p656 : CoverBook.AtBlocks record.model prior656 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction2.act) (dest:=terminal656.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal656 (by exact fun _ h => h))
def prior666 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨10293,1,198159⟩]
theorem p666 : CoverBook.AtBlocks record.model prior666 :=
  FamilyAction.fromSubset GBAction16.act (dest:=HeavyB.Cut4.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t2 (by exact fun _ h => h))
def prior668 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨5128,1,3852⟩,⟨124981,1,189967⟩]
theorem p668 : CoverBook.AtBlocks record.model prior668 :=
  FamilyAction.fromSubset GBAction16.act (dest:=HeavyB.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t2 (by exact fun _ h => h))
def prior672 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨10269,1,198195⟩,⟨250912,1,225072⟩]
theorem p672 : CoverBook.AtBlocks record.model prior672 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut4.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut4.t2 (by exact fun _ h => h))
def prior676 : List Block := [⟨320,2,24768⟩,⟨642,1,2499⟩,⟨70664,1,102156⟩,⟨190517,1,124431⟩]
theorem p676 : CoverBook.AtBlocks record.model prior676 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction16.act) (dest:=HeavyB.Cut7.t2.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut7.t2 (by exact fun _ h => h))
def prior681 : List Block := [⟨320,2,24768⟩,⟨2069,1,1599⟩,⟨5122,1,3843⟩,⟨254632,1,27132⟩]
theorem p681 : CoverBook.AtBlocks record.model prior681 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t3.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t3 (by exact fun _ h => h))
def prior689 : List Block := [⟨320,2,24768⟩,⟨5122,1,3843⟩,⟨10269,1,198195⟩,⟨246432,1,223728⟩]
private def terminal689 : RejectedPartition record.model := ⟨HeavyB.U544To559.c552,HeavyB.U544To559.rejects _ (by decide +kernel)⟩
theorem p689 : CoverBook.AtBlocks record.model prior689 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=terminal689.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal689 (by exact fun _ h => h))
def prior690 : List Block := [⟨320,2,24768⟩,⟨5122,1,3843⟩,⟨66184,1,100812⟩,⟨190517,1,124431⟩]
private def terminal690 : RejectedPartition record.model := ⟨HeavyB.U864To871.c867,HeavyB.U864To871.rejects _ (by decide +kernel)⟩
theorem p690 : CoverBook.AtBlocks record.model prior690 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction1.act GBAction16.act) (dest:=terminal690.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal690 (by exact fun _ h => h))
def prior691 : List Block := [⟨320,2,24768⟩,⟨5122,1,3843⟩,⟨67605,1,99903⟩,⟨189096,1,125436⟩]
theorem p691 : CoverBook.AtBlocks record.model prior691 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut6.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut6.t1 (by exact fun _ h => h))
def prior692 : List Block := [⟨320,2,24768⟩,⟨10263,1,198204⟩,⟨83080,1,113484⟩,⟨168480,1,187824⟩]
private def terminal692 : RejectedPartition record.model := ⟨HeavyB.U544To559.c558,HeavyB.U544To559.rejects _ (by decide +kernel)⟩
theorem p692 : CoverBook.AtBlocks record.model prior692 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal692.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal692 (by exact fun _ h => h))
def prior693 : List Block := [⟨320,2,24768⟩,⟨25738,1,211791⟩,⟨67605,1,99903⟩,⟨168480,1,187824⟩]
private def terminal693 : RejectedPartition record.model := ⟨HeavyB.C728To728.c728,HeavyB.C728To728.rejects _ (by decide +kernel)⟩
theorem p693 : CoverBook.AtBlocks record.model prior693 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal693.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal693 (by exact fun _ h => h))
def prior757 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨8520,2,221388⟩,⟨87072,1,114480⟩]
theorem p757 : CoverBook.AtBlocks record.model prior757 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior759 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨8520,2,221388⟩,⟨250912,1,225072⟩]
theorem p759 : CoverBook.AtBlocks record.model prior759 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior789 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨21512,1,16140⟩,⟨106848,2,176368⟩]
theorem p789 : CoverBook.AtBlocks record.model prior789 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior792 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨21512,1,16140⟩,⟨237920,2,12528⟩]
theorem p792 : CoverBook.AtBlocks record.model prior792 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior827 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨70664,1,102156⟩,⟨156000,2,119024⟩]
theorem p827 : CoverBook.AtBlocks record.model prior827 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior830 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨70664,1,102156⟩,⟨188768,2,98544⟩]
theorem p830 : CoverBook.AtBlocks record.model prior830 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior846 : List Block := [⟨642,1,2499⟩,⟨2069,1,1599⟩,⟨87048,1,114444⟩,⟨172384,2,110832⟩]
theorem p846 : CoverBook.AtBlocks record.model prior846 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=HeavyB.Cut0.t0.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut0.t0 (by exact fun _ h => h))
def prior864 : List Block := [⟨642,1,2499⟩,⟨2333,1,1779⟩,⟨8256,2,221184⟩,⟨87072,1,114480⟩]
theorem p864 : CoverBook.AtBlocks record.model prior864 :=
  FamilyAction.fromSubset (FamilyAction.comp GBAction16.act GBAction8.act) (dest:=HeavyB.Cut3.t1.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition HeavyB.Cut3.t1 (by exact fun _ h => h))
end PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyB.Pivots.p864
