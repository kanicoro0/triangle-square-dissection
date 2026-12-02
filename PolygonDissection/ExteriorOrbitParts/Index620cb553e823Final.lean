import PolygonDissection.ExteriorOrbitParts.Index620cb553e823Staged
import PolygonDissection.ExteriorReplays.Run1P14L0
import PolygonDissection.ExteriorReplays.Run1P14L12
import PolygonDissection.ExteriorReplays.Run1P14L2
import PolygonDissection.ExteriorReplays.Run1P15L12
import PolygonDissection.ExteriorReplays.Run1P15L2
import PolygonDissection.ExteriorReplays.Run1P17L12
import PolygonDissection.ExteriorReplays.Run1P17L2
import PolygonDissection.ExteriorReplays.Run1P1L12
import PolygonDissection.ExteriorReplays.Run1P22L12
import PolygonDissection.ExteriorReplays.Run1P22L2
import PolygonDissection.ExteriorReplays.Run1P24L1
import PolygonDissection.ExteriorReplays.Run1P24L3
import PolygonDissection.ExteriorReplays.Run1P24L6
import PolygonDissection.ExteriorReplays.Run1P4L0
import PolygonDissection.ExteriorReplays.Run1P4L12
import PolygonDissection.ExteriorReplays.Run1P4L2
import PolygonDissection.ExteriorReplays.Run1P6L12
import PolygonDissection.ExteriorReplays.Run1P6L2
import PolygonDissection.ExteriorReplays.Run1P9L12
import PolygonDissection.ExteriorReplays.Run1P9L2
import PolygonDissection.ExteriorReplays.Run2P0L12
import PolygonDissection.ExteriorReplays.Run2P0L147
import PolygonDissection.ExteriorReplays.Run2P0L15
import PolygonDissection.ExteriorReplays.Run2P0L158
import PolygonDissection.ExteriorReplays.Run2P0L163
import PolygonDissection.ExteriorReplays.Run2P0L18
import PolygonDissection.ExteriorReplays.Run2P0L183
import PolygonDissection.ExteriorReplays.Run2P0L22
import PolygonDissection.ExteriorReplays.Run2P0L4
import PolygonDissection.ExteriorReplays.Run2P0L80
import PolygonDissection.ExteriorReplays.Run2P0L9
import PolygonDissection.ExteriorReplays.Run2P1L12
import PolygonDissection.ExteriorReplays.Run2P1L156
import PolygonDissection.ExteriorReplays.Run2P1L158
import PolygonDissection.ExteriorReplays.Run2P1L168
import PolygonDissection.ExteriorReplays.Run2P1L2
import PolygonDissection.ExteriorReplays.Run2P1L26
import PolygonDissection.ExteriorReplays.Run2P1L28
import PolygonDissection.ExteriorReplays.Run2P1L38
import PolygonDissection.ExteriorReplays.Run2P2L1
import PolygonDissection.ExteriorReplays.Run2P2L14
import PolygonDissection.ExteriorReplays.Run2P2L15
import PolygonDissection.ExteriorReplays.Run2P2L17
import PolygonDissection.ExteriorReplays.Run2P2L20
import PolygonDissection.ExteriorReplays.Run2P2L6
import PolygonDissection.ExteriorReplays.Run2P2L85
import PolygonDissection.ExteriorReplays.Run2P2L87
import PolygonDissection.ExteriorReplays.Run2P2L90
namespace PolygonDissection.ExteriorPortWords.Search.Index620cb553e823Final
set_option maxRecDepth 100000
set_option maxHeartbeats 0
open ProblemStatement

def need1 : List (Nat × Nat) := []

private def done1 : List (Nat × Nat) := [(1,12),(4,0),(4,2),(4,12),(6,2),(6,12),(9,2),(9,12),(14,0),(14,2),(14,12),(15,2),(15,12),(17,2),(17,12),(22,2),(22,12),(24,1),(24,3),(24,6)]

private theorem key1P1L12 : IndexedExclusion 1 (1,12) := by
  intro m hm b hb
  exact Run1P1L12.excluded (r:=Run1P1L12.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P4L0 : IndexedExclusion 1 (4,0) := by
  intro m hm b hb
  exact Run1P4L0.excluded (r:=Run1P4L0.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P4L2 : IndexedExclusion 1 (4,2) := by
  intro m hm b hb
  exact Run1P4L2.excluded (r:=Run1P4L2.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P4L12 : IndexedExclusion 1 (4,12) := by
  intro m hm b hb
  exact Run1P4L12.excluded (r:=Run1P4L12.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P6L2 : IndexedExclusion 1 (6,2) := by
  intro m hm b hb
  exact Run1P6L2.excluded (r:=Run1P6L2.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P6L12 : IndexedExclusion 1 (6,12) := by
  intro m hm b hb
  exact Run1P6L12.excluded (r:=Run1P6L12.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P9L2 : IndexedExclusion 1 (9,2) := by
  intro m hm b hb
  exact Run1P9L2.excluded (r:=Run1P9L2.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P9L12 : IndexedExclusion 1 (9,12) := by
  intro m hm b hb
  exact Run1P9L12.excluded (r:=Run1P9L12.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P14L0 : IndexedExclusion 1 (14,0) := by
  intro m hm b hb
  exact Run1P14L0.excluded (r:=Run1P14L0.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P14L2 : IndexedExclusion 1 (14,2) := by
  intro m hm b hb
  exact Run1P14L2.excluded (r:=Run1P14L2.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P14L12 : IndexedExclusion 1 (14,12) := by
  intro m hm b hb
  exact Run1P14L12.excluded (r:=Run1P14L12.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P15L2 : IndexedExclusion 1 (15,2) := by
  intro m hm b hb
  exact Run1P15L2.excluded (r:=Run1P15L2.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P15L12 : IndexedExclusion 1 (15,12) := by
  intro m hm b hb
  exact Run1P15L12.excluded (r:=Run1P15L12.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P17L2 : IndexedExclusion 1 (17,2) := by
  intro m hm b hb
  exact Run1P17L2.excluded (r:=Run1P17L2.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P17L12 : IndexedExclusion 1 (17,12) := by
  intro m hm b hb
  exact Run1P17L12.excluded (r:=Run1P17L12.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P22L2 : IndexedExclusion 1 (22,2) := by
  intro m hm b hb
  exact Run1P22L2.excluded (r:=Run1P22L2.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P22L12 : IndexedExclusion 1 (22,12) := by
  intro m hm b hb
  exact Run1P22L12.excluded (r:=Run1P22L12.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P24L1 : IndexedExclusion 1 (24,1) := by
  intro m hm b hb
  exact Run1P24L1.excluded (r:=Run1P24L1.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P24L3 : IndexedExclusion 1 (24,3) := by
  intro m hm b hb
  exact Run1P24L3.excluded (r:=Run1P24L3.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key1P24L6 : IndexedExclusion 1 (24,6) := by
  intro m hm b hb
  exact Run1P24L6.excluded (r:=Run1P24L6.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem close1 (unresolved : ∀ k∈need1, IndexedExclusion 1 k) :
    ∀ k∈Index620cb553e823P1.pending, IndexedExclusion 1 k := by
  have bound : Index620cb553e823P1.pending ⊆ need1 ++ done1 := by decide +kernel
  have solved : ∀ k∈done1, IndexedExclusion 1 k := (List.forall_mem_cons.mpr ⟨key1P1L12,(List.forall_mem_cons.mpr ⟨key1P4L0,(List.forall_mem_cons.mpr ⟨key1P4L2,(List.forall_mem_cons.mpr ⟨key1P4L12,(List.forall_mem_cons.mpr ⟨key1P6L2,(List.forall_mem_cons.mpr ⟨key1P6L12,(List.forall_mem_cons.mpr ⟨key1P9L2,(List.forall_mem_cons.mpr ⟨key1P9L12,(List.forall_mem_cons.mpr ⟨key1P14L0,(List.forall_mem_cons.mpr ⟨key1P14L2,(List.forall_mem_cons.mpr ⟨key1P14L12,(List.forall_mem_cons.mpr ⟨key1P15L2,(List.forall_mem_cons.mpr ⟨key1P15L12,(List.forall_mem_cons.mpr ⟨key1P17L2,(List.forall_mem_cons.mpr ⟨key1P17L12,(List.forall_mem_cons.mpr ⟨key1P22L2,(List.forall_mem_cons.mpr ⟨key1P22L12,(List.forall_mem_cons.mpr ⟨key1P24L1,(List.forall_mem_cons.mpr ⟨key1P24L3,(List.forall_mem_cons.mpr ⟨key1P24L6,(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
  intro k hk
  exact (List.mem_append.mp (bound hk)).elim (unresolved k) (solved k)

def need2 : List (Nat × Nat) := []

private def done2 : List (Nat × Nat) := [(0,4),(0,9),(0,12),(0,15),(0,18),(0,22),(0,80),(0,147),(0,158),(0,163),(0,183),(1,2),(1,12),(1,26),(1,28),(1,38),(1,156),(1,158),(1,168),(2,1),(2,6),(2,14),(2,15),(2,17),(2,20),(2,85),(2,87),(2,90)]

private theorem key2P0L4 : IndexedExclusion 2 (0,4) := by
  intro m hm b hb
  exact Run2P0L4.excluded (r:=Run2P0L4.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P0L9 : IndexedExclusion 2 (0,9) := by
  intro m hm b hb
  exact Run2P0L9.excluded (r:=Run2P0L9.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P0L12 : IndexedExclusion 2 (0,12) := by
  intro m hm b hb
  exact Run2P0L12.excluded (r:=Run2P0L12.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P0L15 : IndexedExclusion 2 (0,15) := by
  intro m hm b hb
  exact Run2P0L15.excluded (r:=Run2P0L15.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P0L18 : IndexedExclusion 2 (0,18) := by
  intro m hm b hb
  exact Run2P0L18.excluded (r:=Run2P0L18.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P0L22 : IndexedExclusion 2 (0,22) := by
  intro m hm b hb
  exact Run2P0L22.excluded (r:=Run2P0L22.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P0L80 : IndexedExclusion 2 (0,80) := by
  intro m hm b hb
  exact Run2P0L80.excluded (r:=Run2P0L80.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P0L147 : IndexedExclusion 2 (0,147) := by
  intro m hm b hb
  exact Run2P0L147.excluded (r:=Run2P0L147.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P0L158 : IndexedExclusion 2 (0,158) := by
  intro m hm b hb
  exact Run2P0L158.excluded (r:=Run2P0L158.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P0L163 : IndexedExclusion 2 (0,163) := by
  intro m hm b hb
  exact Run2P0L163.excluded (r:=Run2P0L163.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P0L183 : IndexedExclusion 2 (0,183) := by
  intro m hm b hb
  exact Run2P0L183.excluded (r:=Run2P0L183.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P1L2 : IndexedExclusion 2 (1,2) := by
  intro m hm b hb
  exact Run2P1L2.excluded (r:=Run2P1L2.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P1L12 : IndexedExclusion 2 (1,12) := by
  intro m hm b hb
  exact Run2P1L12.excluded (r:=Run2P1L12.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P1L26 : IndexedExclusion 2 (1,26) := by
  intro m hm b hb
  exact Run2P1L26.excluded (r:=Run2P1L26.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P1L28 : IndexedExclusion 2 (1,28) := by
  intro m hm b hb
  exact Run2P1L28.excluded (r:=Run2P1L28.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P1L38 : IndexedExclusion 2 (1,38) := by
  intro m hm b hb
  exact Run2P1L38.excluded (r:=Run2P1L38.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P1L156 : IndexedExclusion 2 (1,156) := by
  intro m hm b hb
  exact Run2P1L156.excluded (r:=Run2P1L156.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P1L158 : IndexedExclusion 2 (1,158) := by
  intro m hm b hb
  exact Run2P1L158.excluded (r:=Run2P1L158.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P1L168 : IndexedExclusion 2 (1,168) := by
  intro m hm b hb
  exact Run2P1L168.excluded (r:=Run2P1L168.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P2L1 : IndexedExclusion 2 (2,1) := by
  intro m hm b hb
  exact Run2P2L1.excluded (r:=Run2P2L1.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P2L6 : IndexedExclusion 2 (2,6) := by
  intro m hm b hb
  exact Run2P2L6.excluded (r:=Run2P2L6.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P2L14 : IndexedExclusion 2 (2,14) := by
  intro m hm b hb
  exact Run2P2L14.excluded (r:=Run2P2L14.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P2L15 : IndexedExclusion 2 (2,15) := by
  intro m hm b hb
  exact Run2P2L15.excluded (r:=Run2P2L15.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P2L17 : IndexedExclusion 2 (2,17) := by
  intro m hm b hb
  exact Run2P2L17.excluded (r:=Run2P2L17.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P2L20 : IndexedExclusion 2 (2,20) := by
  intro m hm b hb
  exact Run2P2L20.excluded (r:=Run2P2L20.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P2L85 : IndexedExclusion 2 (2,85) := by
  intro m hm b hb
  exact Run2P2L85.excluded (r:=Run2P2L85.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P2L87 : IndexedExclusion 2 (2,87) := by
  intro m hm b hb
  exact Run2P2L87.excluded (r:=Run2P2L87.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem key2P2L90 : IndexedExclusion 2 (2,90) := by
  intro m hm b hb
  exact Run2P2L90.excluded (r:=Run2P2L90.records[0]'(by decide)) List.mem_cons_self hm hb

private theorem close2 (unresolved : ∀ k∈need2, IndexedExclusion 2 k) :
    ∀ k∈Index620cb553e823P2.pending, IndexedExclusion 2 k := by
  have bound : Index620cb553e823P2.pending ⊆ need2 ++ done2 := by decide +kernel
  have solved : ∀ k∈done2, IndexedExclusion 2 k := (List.forall_mem_cons.mpr ⟨key2P0L4,(List.forall_mem_cons.mpr ⟨key2P0L9,(List.forall_mem_cons.mpr ⟨key2P0L12,(List.forall_mem_cons.mpr ⟨key2P0L15,(List.forall_mem_cons.mpr ⟨key2P0L18,(List.forall_mem_cons.mpr ⟨key2P0L22,(List.forall_mem_cons.mpr ⟨key2P0L80,(List.forall_mem_cons.mpr ⟨key2P0L147,(List.forall_mem_cons.mpr ⟨key2P0L158,(List.forall_mem_cons.mpr ⟨key2P0L163,(List.forall_mem_cons.mpr ⟨key2P0L183,(List.forall_mem_cons.mpr ⟨key2P1L2,(List.forall_mem_cons.mpr ⟨key2P1L12,(List.forall_mem_cons.mpr ⟨key2P1L26,(List.forall_mem_cons.mpr ⟨key2P1L28,(List.forall_mem_cons.mpr ⟨key2P1L38,(List.forall_mem_cons.mpr ⟨key2P1L156,(List.forall_mem_cons.mpr ⟨key2P1L158,(List.forall_mem_cons.mpr ⟨key2P1L168,(List.forall_mem_cons.mpr ⟨key2P2L1,(List.forall_mem_cons.mpr ⟨key2P2L6,(List.forall_mem_cons.mpr ⟨key2P2L14,(List.forall_mem_cons.mpr ⟨key2P2L15,(List.forall_mem_cons.mpr ⟨key2P2L17,(List.forall_mem_cons.mpr ⟨key2P2L20,(List.forall_mem_cons.mpr ⟨key2P2L85,(List.forall_mem_cons.mpr ⟨key2P2L87,(List.forall_mem_cons.mpr ⟨key2P2L90,(by simp)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)⟩)
  intro k hk
  exact (List.mem_append.mp (bound hk)).elim (unresolved k) (solved k)

theorem original : simpleGoal ∧ generalSimpleGoal ∧ ProblemArea.measureGeneralGoal SimplePolygon :=
  Index620cb553e823Staged.original_of_pending (close1 (by simp [need1])) (close2 (by simp [need2]))
end PolygonDissection.ExteriorPortWords.Search.Index620cb553e823Final
#print axioms PolygonDissection.ExteriorPortWords.Search.Index620cb553e823Final.original
