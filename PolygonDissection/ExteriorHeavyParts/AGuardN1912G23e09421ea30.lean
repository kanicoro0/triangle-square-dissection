import PolygonDissection.ExteriorFamilyAction
import PolygonDissection.ExteriorHeavyParts.AC569To576
import PolygonDissection.ExteriorHeavyParts.AC577To584
import PolygonDissection.ExteriorHeavyParts.AC585To592
import PolygonDissection.ExteriorHeavyParts.AC593To600
import PolygonDissection.ExteriorHeavyParts.AData
import PolygonDissection.ExteriorHeavyParts.AGuardN201Gd5cef2284a77Cut
import PolygonDissection.ExteriorHeavyParts.AU1007To1022
import PolygonDissection.ExteriorHeavyParts.AU778To974
import PolygonDissection.ExteriorHeavyParts.GAAction1
import PolygonDissection.ExteriorHeavyParts.GAAction16
import PolygonDissection.ExteriorHeavyParts.GAAction2
import PolygonDissection.ExteriorHeavyParts.GAAction4
import PolygonDissection.ExteriorHeavyParts.GAAction8
import PolygonDissection.ExteriorHeavyParts.SharedAbsorption
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
def prior1912 : List Block := [⟨1216,1,27456⟩,⟨2314,2,1743⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def next1912 : List Block := [⟨4640,1,3504⟩]
theorem p1912 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1912 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1912) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction4.act GAAction16.act) (prior:=⟨4640,1,3504⟩::prior1912) (dest:=prior475) (by decide +kernel) (p475 target)),(by simp)⟩)
def prior1913 : List Block := [⟨1216,1,27456⟩,⟨2314,2,1743⟩,⟨135712,1,101808⟩,⟨385045,1,122943⟩]
private def terminal1913 : RejectedPartition record.model := ⟨HeavyA.U1007To1022.c1017,HeavyA.U1007To1022.rejects _ (by decide +kernel)⟩
theorem p1913 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1913 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction1.act GAAction4.act) (dest:=terminal1913.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1913 (by exact fun _ h => h))
def prior1914 : List Block := [⟨1216,1,27456⟩,⟨6954,1,2943⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def terminal1914 : RejectedPartition record.model := ⟨HeavyA.C585To592.c591,HeavyA.C585To592.rejects _ (by decide +kernel)⟩
theorem p1914 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1914 :=
  FamilyAction.fromSubset GAAction4.act (dest:=terminal1914.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1914 (by exact fun _ h => h))
def prior1915 : List Block := [⟨1216,1,27456⟩,⟨6954,1,2943⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def terminal1915 : RejectedPartition record.model := ⟨HeavyA.U1007To1022.c1022,HeavyA.U1007To1022.rejects _ (by decide +kernel)⟩
theorem p1915 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1915 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction1.act GAAction4.act) (dest:=terminal1915.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1915 (by exact fun _ h => h))
def prior1924 : List Block := [⟨1216,1,27456⟩,⟨24597,1,196671⟩,⟨33026,2,12483⟩,⟨465448,1,220092⟩]
private def terminal1924 : RejectedPartition record.model := ⟨HeavyA.C593To600.c595,HeavyA.C593To600.rejects _ (by decide +kernel)⟩
theorem p1924 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1924 :=
  FamilyAction.fromSubset GAAction4.act (dest:=terminal1924.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1924 (by exact fun _ h => h))
def prior1928 : List Block := [⟨1802,1,591⟩,⟨6368,1,25200⟩,⟨24597,1,196671⟩,⟨491520,2,221184⟩]
private def terminal1928 : RejectedPartition record.model := ⟨HeavyA.C569To576.c571,HeavyA.C569To576.rejects _ (by decide +kernel)⟩
theorem p1928 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1928 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1928.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1928 (by exact fun _ h => h))
def prior1929 : List Block := [⟨1802,1,591⟩,⟨6368,1,25200⟩,⟨131072,2,98304⟩,⟨385045,1,122943⟩]
private def terminal1929 : RejectedPartition record.model := ⟨HeavyA.U1007To1022.c1015,HeavyA.U1007To1022.rejects _ (by decide +kernel)⟩
theorem p1929 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1929 :=
  FamilyAction.fromSubset GAAction1.act (dest:=terminal1929.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1929 (by exact fun _ h => h))
def prior1930 : List Block := [⟨1802,1,591⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨465120,1,209520⟩]
private def terminal1930 : RejectedPartition record.model := ⟨HeavyA.C569To576.c572,HeavyA.C569To576.rejects _ (by decide +kernel)⟩
theorem p1930 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1930 :=
  FamilyAction.fromSubset GAAction2.act (dest:=terminal1930.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1930 (by exact fun _ h => h))
def prior1931 : List Block := [⟨1802,1,591⟩,⟨57365,1,208959⟩,⟨137440,1,123504⟩,⟨327680,2,184320⟩]
private def terminal1931 : RejectedPartition record.model := ⟨HeavyA.U778To974.c778,HeavyA.U778To974.rejects _ (by decide +kernel)⟩
theorem p1931 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1931 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1931.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1931 (by exact fun _ h => h))
def prior1933 : List Block := [⟨1858,1,25155⟩,⟨24597,1,196671⟩,⟨34824,2,13836⟩,⟨463008,1,218224⟩]
private def terminal1933 : RejectedPartition record.model := ⟨HeavyA.C569To576.c573,HeavyA.C569To576.rejects _ (by decide +kernel)⟩
theorem p1933 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1933 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1933.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1933 (by exact fun _ h => h))
def prior1935 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨67136,1,12928⟩]
private def next1935 : List Block := [⟨397472,1,197744⟩]
theorem p1935 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1935 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1935) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.id record.model) (prior:=⟨397472,1,197744⟩::prior1935) (dest:=prior507) (by decide +kernel) (p507 target)),(by simp)⟩)
def prior1936 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨394784,1,197296⟩]
private def next1936 : List Block := [⟨69824,1,13376⟩]
theorem p1936 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1936 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 6)) (next:=next1936) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction4.act (prior:=⟨69824,1,13376⟩::prior1936) (dest:=prior507) (by decide +kernel) (p507 target)),(by simp)⟩)
def prior1937 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨459456,1,211392⟩]
private def next1937 : List Block := [⟨5152,1,3888⟩]
theorem p1937 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1937 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1937) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior1937) (dest:=prior299) (by decide +kernel) (p299 target)),(by simp)⟩)
def prior1938 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨32768,2,12288⟩,⟨459968,1,211776⟩]
private def next1938 : List Block := [⟨4640,1,3504⟩]
theorem p1938 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1938 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1938) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction4.act GAAction16.act) (prior:=⟨4640,1,3504⟩::prior1938) (dest:=prior476) (by decide +kernel) (p476 target)),(by simp)⟩)
def prior1939 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨33440,1,14832⟩,⟨463936,1,212736⟩]
private def terminal1939 : RejectedPartition record.model := ⟨HeavyA.C569To576.c574,HeavyA.C569To576.rejects _ (by decide +kernel)⟩
theorem p1939 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1939 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1939.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1939 (by exact fun _ h => h))
def prior1940 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨33952,1,15216⟩,⟨463424,1,212352⟩]
private def terminal1940 : RejectedPartition record.model := ⟨HeavyA.C569To576.c575,HeavyA.C569To576.rejects _ (by decide +kernel)⟩
theorem p1940 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1940 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1940.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1940 (by exact fun _ h => h))
def prior1941 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨34368,1,21120⟩,⟨397472,1,197744⟩]
private def next1941 : List Block := [⟨65536,2,20480⟩]
theorem p1941 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1941 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 16)) (next:=next1941) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset GAAction2.act (prior:=⟨65536,2,20480⟩::prior1941) (dest:=prior507) (by decide +kernel) (p507 target)),(by simp)⟩)
def prior1942 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨34368,1,21120⟩,⟨463008,1,218224⟩]
private def terminal1942 : RejectedPartition record.model := ⟨HeavyA.C577To584.c579,HeavyA.C577To584.rejects _ (by decide +kernel)⟩
theorem p1942 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1942 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction2.act GAAction4.act) (dest:=terminal1942.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1942 (by exact fun _ h => h))
def prior1943 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨99872,1,25264⟩,⟨397504,1,222272⟩]
private def terminal1943 : RejectedPartition record.model := ⟨HeavyA.C569To576.c576,HeavyA.C569To576.rejects _ (by decide +kernel)⟩
theorem p1943 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1943 :=
  FamilyAction.fromSubset (FamilyAction.id record.model) (dest:=terminal1943.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1943 (by exact fun _ h => h))
def prior1944 : List Block := [⟨2314,2,1743⟩,⟨24597,1,196671⟩,⟨99904,1,640⟩,⟨397472,1,197744⟩]
private def terminal1944 : RejectedPartition record.model := ⟨HeavyA.C577To584.c578,HeavyA.C577To584.rejects _ (by decide +kernel)⟩
theorem p1944 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1944 :=
  FamilyAction.fromSubset GAAction4.act (dest:=terminal1944.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1944 (by exact fun _ h => h))
def prior1945 : List Block := [⟨2314,2,1743⟩,⟨34368,1,21120⟩,⟨90133,1,217151⟩,⟨397472,1,197744⟩]
private def terminal1945 : RejectedPartition record.model := ⟨HeavyA.U778To974.c781,HeavyA.U778To974.rejects _ (by decide +kernel)⟩
theorem p1945 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1945 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction2.act GAAction4.act) (dest:=terminal1945.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1945 (by exact fun _ h => h))
def prior1946 : List Block := [⟨2314,2,1743⟩,⟨57365,1,208959⟩,⟨131776,1,125376⟩,⟨327680,2,184320⟩]
private def next1946 : List Block := [⟨5152,1,3888⟩]
theorem p1946 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1946 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1946) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction8.act GAAction16.act) (prior:=⟨5152,1,3888⟩::prior1946) (dest:=prior300) (by decide +kernel) (p300 target)),(by simp)⟩)
def prior1947 : List Block := [⟨2314,2,1743⟩,⟨57365,1,208959⟩,⟨131776,1,125376⟩,⟨332832,1,188208⟩]
private def terminal1947 : RejectedPartition record.model := ⟨HeavyA.U778To974.c779,HeavyA.U778To974.rejects _ (by decide +kernel)⟩
theorem p1947 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1947 :=
  FamilyAction.fromSubset (FamilyAction.comp GAAction1.act GAAction8.act) (dest:=terminal1947.blocks) (by decide +kernel)
    (CoverBook.atBlocks_of_partition terminal1947 (by exact fun _ h => h))
def prior1948 : List Block := [⟨2314,2,1743⟩,⟨57365,1,208959⟩,⟨132288,1,125760⟩,⟨327680,2,184320⟩]
private def next1948 : List Block := [⟨4640,1,3504⟩]
theorem p1948 (target : ∀ ban∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model ban) : CoverBook.AtBlocks record.model prior1948 := by
  apply CoverBook.atBlocks_of_remainder (p:=(CoverBook.Pivot.site 5)) (next:=next1948) (by unfold CoverBook.Pivot.valid; decide) (by decide +kernel)
  exact (List.forall_mem_cons.mpr ⟨(FamilyAction.fromSubset (FamilyAction.comp GAAction4.act GAAction16.act) (prior:=⟨4640,1,3504⟩::prior1948) (dest:=prior477) (by decide +kernel) (p477 target)),(by simp)⟩)
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.p1948
