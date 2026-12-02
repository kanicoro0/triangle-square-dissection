import PolygonDissection.ExteriorRenamedCheck

namespace PolygonDissection.ExteriorPortWords.Search.Renamed
open SiteFixed

/-- One incidence row supplies both orientations of every pick containing the leaf. -/
private abbrev incident (v : Sites) (a b : Leaf) (flip : Bool) :=
  a.start<v.size ∧ a.finish<v.size ∧
    b.start=(if flip then site v a.finish else site v a.start) ∧
    b.finish=(if flip then site v a.start else site v a.finish)

private def leafOK (m n : Model) (d : Data) (i : Nat) :=
  let j := d.leaves.data.leaf i
  decide (d.leaves.backward[j]?.getD 0=i) &&
    rowTest d.rows m.leaves[i]! n.leaves[j]! &&
    decide (incident d.sites m.leaves[i]! n.leaves[j]! (d.leaves.data.flip i))

def leafGeometry (m n : Model) (d : Data) :=
  decide (((List.range m.leaves.length).map d.leaves.data.leaf).Perm (List.range n.leaves.length)) &&
    span d.rows [0,1,2] && span d.rows [3,4,5,6] &&
    (List.range m.leaves.length).all (leafOK m n d)

private theorem sym (a b : Nat) : unordered (a,b)=unordered (b,a) := by
  by_cases h : a=b
  · subst b; rfl
  · unfold unordered; split_ifs <;> simp_all <;> omega

private theorem recovered (d : Tables) {i j z} (lt : i<j)
    (a : d.backward[d.data.leaf i]?.getD 0=i) (b : d.backward[d.data.leaf j]?.getD 0=j) :
    d.data.back (d.data.move ⟨i,j,z⟩).normal=⟨i,j,z⟩ := by
  have hij : i ≤ j := lt.le
  have hji : ¬ (j ≤ i) := Nat.not_le_of_lt lt
  simp only [MapData.move,Pick.normal]
  split <;> simp only [Pick.swap,Tables.data] at * <;>
    simp only [a,b,Pick.normal,hij,hji,if_true,if_false,Pick.swap] <;>
    cases z <;> cases d.reverse[i]?.getD false <;> cases d.reverse[j]?.getD false <;> rfl

private theorem linked (m n : Model) (d : Data) (i j : Nat) (z : Bool)
    (a : incident d.sites m.leaves[i]! n.leaves[d.leaves.data.leaf i]! (d.leaves.data.flip i))
    (b : incident d.sites m.leaves[j]! n.leaves[d.leaves.data.leaf j]! (d.leaves.data.flip j)) :
    let p : Pick := ⟨i,j,z⟩
    let q := d.leaves.data.move p
    [q,q.swap].all (linkTest d.sites m n p)=true := by
  dsimp only
  unfold linkTest coloredLinks links sitePairs
  simp only [Pick.swap,MapData.move]
  obtain ⟨ai,af,as',af'⟩ := a
  obtain ⟨bi,bf,bs',bf'⟩ := b
  cases z <;> cases x : d.leaves.data.flip i <;> cases y : d.leaves.data.flip j <;>
    simp [x,y] at ai af bi bf as' af' bs' bf' <;>
    simp [as',af',bs',bf',ai,af,bi,bf,List.Perm.swap,sym]

theorem localGeometry_of_leaves {m n d} (ok : leafGeometry m n d=true) : localGeometry m n d=true := by
  simp only [leafGeometry,Bool.and_eq_true] at ok
  obtain ⟨pre,all⟩ := ok
  apply Bool.and_eq_true_iff.mpr
  refine ⟨?_,List.all_eq_true.mpr ?_⟩
  · simpa only [Bool.and_eq_true] using pre
  intro j hj
  apply List.all_eq_true.mpr
  intro i hi
  apply List.all_eq_true.mpr
  intro z _
  have atLeaf (k) (mem : k∈List.range m.leaves.length) := List.all_eq_true.mp all k mem
  have aj := atLeaf j hj
  have ai := atLeaf i (List.mem_range.mpr (lt_trans (List.mem_range.mp hi) (List.mem_range.mp hj)))
  simp only [leafOK,Bool.and_eq_true,decide_eq_true_eq] at ai aj
  exact Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr ⟨Bool.and_eq_true_iff.mpr
    ⟨decide_eq_true (recovered d.leaves (List.mem_range.mp hi) ai.1.1 aj.1.1),ai.1.2⟩,aj.1.2⟩,
    linked m n d i j z ai.2 aj.2⟩

end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.localGeometry_of_leaves
