import PolygonDissection.ExteriorProfileData

namespace PolygonDissection.ExteriorPortWords
namespace ArcPalette
abbrev original (w : Word) :=
  (sites w).zipIdx.filterMap fun ((c,p),k) => c.map fun i => (i,p,k)
def hop (w : Word) (i : Nat) := (i+1)%(sites w).length
def port (w : Word) (i : Nat) := (sites w)[i]!.2
def walk (w : Word) : Nat → Nat → List Nat
  | 0,i => [i]
  | n+1,i => i :: (if port w i=0 then walk w n (hop w i) else [])
def arc (w : Word) (j : Nat) :=
  walk w (sites w).length (hop w (cuts w)[j]!)
def nextCut (w : Word) (j : Nat) := (j+1)%(cuts w).length

/-- Certify the closed arc convention, including the wrapped arc and
its two endpoints, without a search over the possible owner names. -/
def test (w : Word) : Bool :=
  let cs := cuts w
  2≤cs.length && (List.range cs.length).all fun j =>
    let stop := cs[nextCut w j]!
    (arc w j).contains stop && port w stop != 0 &&
    (original w).all fun (_,_,k) =>
      !between cs[j]! stop k || (arc w j).contains k || (arc w j).contains (hop w k)

theorem square_arcs : squareWords.toList.all test=true := by decide +kernel

private theorem walk_owner (w : Word) (o : Nat → Fin 3)
    (same : ∀ k, port w k=0 → o k=o (hop w k))
    (i n k) (h : k∈walk w n i) : o k=o i := by
  induction n generalizing i with
  | zero => simpa [walk] using congrArg o (List.mem_singleton.mp h)
  | succ n ih =>
    rw [walk,List.mem_cons] at h
    rcases h with rfl|h
    · rfl
    · split_ifs at h with z
      · exact (ih _ h).trans (same _ z).symm
      · contradiction

private def paint (w : Word) (o : Nat → Fin 3) : List Nat :=
  (List.range (cuts w).length).map fun j => (o (hop w (cuts w)[j]!)).val

private theorem paint_at (w : Word) (o : Nat → Fin 3) {j} (h : j<(cuts w).length) :
    (paint w o)[j]! =(o (hop w (cuts w)[j]!)).val := by
  simp [paint,getElem!_pos,h]

def touched (w : Word) (l : List Nat) (color : Nat) : List Nat :=
  (original w).filterMap fun (i,p,k) =>
    if p=2 || (List.range (cuts w).length).any (fun j => l[j]! == color &&
      between (cuts w)[j]! (cuts w)[nextCut w j]! k) then some i else none

/-- A function on the incoming boundary intervals suffices. Adjacent
incoming owners agree exactly at port-free vertices. Any named original
corner touches its two neighboring owners, or all three at a double port. -/
theorem colorable_of_arcs (w : Word) (cert : test w=true)
    (o : Nat → Fin 3) (switch : ∀ k, o k=o (hop w k) ↔ port w k=0)
    (inc : Nat → Fin 3 → Prop)
    (corner : ∀ i p k, (i,p,k)∈original w →
      inc i (o k) ∧ inc i (o (hop w k)) ∧ (p=2 → ∀ c, inc i c))
    (diagonal : ∀ c, ¬(inc 0 c ∧ inc 2 c) ∧ ¬(inc 1 c ∧ inc 3 c)) :
    colorable false w=true := by
  let cs := cuts w
  let l := paint w o
  have len : l.length=cs.length := by simp [l,cs,paint]
  have checks := Bool.and_eq_true_iff.mp cert
  have row (j) (hj : j<cs.length) := Bool.and_eq_true_iff.mp (List.all_eq_true.mp checks.2 j (List.mem_range.mpr hj))
  have reach (j k) (hk : k∈arc w j) : o k=o (hop w cs[j]!) :=
    walk_owner w o (fun a => (switch a).mpr) _ _ _ hk
  have size : 2≤cs.length := of_decide_eq_true checks.1
  have pos : 0<cs.length := by omega
  have next (j) : nextCut w j<cs.length := Nat.mod_lt _ pos
  have diff (j) (hj : j<cs.length) : l[j]!≠l[nextCut w j]! := by
    rw [show l=paint w o from rfl,paint_at _ _ hj,paint_at _ _ (next j)]
    intro h
    have h₁ := Bool.and_eq_true_iff.mp (row j hj).1
    have eq := (reach j _ (List.contains_iff_mem.mp h₁.1)).trans (Fin.ext h)
    exact (bne_iff_ne.mp h₁.2) ((switch _).mp eq)
  have inside (c : Fin 3) {i} (hit : i∈touched w l c.val) : inc i c := by
    obtain ⟨⟨a,p,k⟩,mem,h⟩ := List.mem_filterMap.mp hit
    dsimp only at h
    split_ifs at h with ok
    · obtain rfl := Option.some.inj h
      obtain ⟨before,after,all⟩ := corner _ _ _ mem
      rcases Bool.or_eq_true_iff.mp ok with double|someArc
      · exact all (of_decide_eq_true double) c
      obtain ⟨j,hj,accept⟩ := List.any_eq_true.mp someArc
      have bound := List.mem_range.mp hj
      obtain ⟨painted,within⟩ := Bool.and_eq_true_iff.mp accept
      have col : o (hop w cs[j]!)=c :=
        Fin.ext ((paint_at w o bound).symm.trans (beq_iff_eq.mp painted))
      have check := List.all_eq_true.mp (row j bound).2 _ mem
      simp only [within,Bool.not_true,Bool.false_or,Bool.or_eq_true] at check
      rcases check with prev|succ
      · rwa [← col,← reach j k (List.contains_iff_mem.mp prev)]
      · rwa [← col,← reach j (hop w k) (List.contains_iff_mem.mp succ)]
  apply colorable_of_owner false w l len
  · intro b hb
    obtain ⟨j,_,rfl⟩ := List.mem_map.mp hb
    exact Fin.isLt _
  · unfold allowedColors
    dsimp only [Id.run]
    have pre : ((cuts w).length<2 || l.length != (cuts w).length)=false := by simp [len,cs,show ¬cs.length<2 by omega]
    rw [pre]
    have adjacent : (List.range cs.length).all (fun j => l[j]! != l[nextCut w j]!)=true :=
      List.all_eq_true.mpr (fun j hj => bne_iff_ne.mpr (diff j (List.mem_range.mp hj)))
    change (if !((List.range cs.length).all (fun j => l[j]! != l[nextCut w j]!)) then false else _) = true
    rw [adjacent]
    apply List.all_eq_true.mpr
    intro c hc
    let v : Fin 3 := ⟨c,List.mem_range.mp hc⟩
    change (!((touched w l c).contains 0 && (touched w l c).contains 2 ||
      (touched w l c).contains 1 && (touched w l c).contains 3))=true
    simp only [Bool.not_eq_true',Bool.or_eq_false_iff,Bool.and_eq_false_imp,List.contains_iff_mem]
    constructor
    · intro a; apply Bool.eq_false_iff.mpr; intro b
      exact (diagonal v).1 ⟨inside v a,inside v (List.contains_iff_mem.mp b)⟩
    · intro a; apply Bool.eq_false_iff.mpr; intro b
      exact (diagonal v).2 ⟨inside v a,inside v (List.contains_iff_mem.mp b)⟩

end ArcPalette
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.ArcPalette.colorable_of_arcs
