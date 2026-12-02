import PolygonDissection.ExteriorBlockCertificate
import PolygonDissection.ExteriorMatchedParity

namespace PolygonDissection.ExteriorPortWords.Search.Renamed

private theorem fold_bits (v : Sites) (b j : Nat) (xs : List Nat) (acc : Nat) :
    (xs.foldl (fun mask i => if b.testBit i then mask ||| 2^(site v i) else mask) acc).testBit j=true ↔
      acc.testBit j=true ∨ ∃ i∈xs, b.testBit i=true ∧ site v i=j := by
  induction xs generalizing acc with
  | nil => simp
  | cons a xs ih =>
    simp only [List.foldl_cons,ih,List.mem_cons]
    cases h : b.testBit a <;> simp [h,Nat.testBit_or,Nat.testBit_two_pow] <;> aesop

private theorem image_hits (n : Model) (v : Sites) (b : Block) (j : Nat) :
    (imageBlock n v b).bits.testBit j=true ↔ ∃ i<v.size, b.bits.testBit i=true ∧ site v i=j := by
  simpa only [imageBlock,Nat.zero_testBit,Bool.false_eq_true,false_or,List.mem_range] using
    fold_bits v b.bits j (List.range v.size) 0

theorem image_bits {m n : Model} {v w : Sites} (inv : inverseTest m.vertices.size n.vertices.size v w=true)
    (size : v.size=m.vertices.size) (b : Block) :
    (imageBlock n v b).bits<2^n.vertices.size ∧
      ∀ i < m.vertices.size, (imageBlock n v b).bits.testBit (site v i)=b.bits.testBit i := by
  have back (i) (hi : i < m.vertices.size) := of_decide_eq_true
    (List.all_eq_true.mp (Bool.and_eq_true_iff.mp inv).1 i (List.mem_range.mpr hi))
  constructor
  · apply Nat.lt_pow_two_of_testBit
    intro j hj
    apply Bool.eq_false_iff.mpr
    rintro yes
    obtain ⟨i,hi,_,rfl⟩ := (image_hits ..).mp yes
    exact Nat.not_lt_of_ge hj (back _ (size ▸ hi)).1
  · intro i hi
    apply Bool.eq_iff_iff.mpr
    rw [image_hits]
    constructor
    · rintro ⟨a,ha,h,eq⟩
      have same : a=i := (back a (size ▸ ha)).2.symm.trans ((congrArg (site w) eq).trans (back i hi).2)
      exact same ▸ h
    · exact fun h => ⟨i,size.symm ▸ hi,h,rfl⟩

/-- Every unordered leaf is indexed, and its two sites are carried by
the same vertex permutation that acts on component blocks. -/
def graphTest (m n : Model) (d : Data) :=
  decide (((List.range m.vertices.size).map (site d.sites)).Perm (List.range n.vertices.size)) &&
  (List.range m.vertices.size).all (fun i =>
    let j := site d.sites i
    decide (m.vertices[i]!.charge=n.vertices[j]!.charge ∧ m.vertices[i]!.degree=n.vertices[j]!.degree)) &&
  decide (((SiteFixed.ends m).map (site d.sites)).Perm (SiteFixed.ends n)) &&
  (List.range m.leaves.length).all (fun i =>
    let a := m.leaves[i]!
    let c := n.leaves[d.leaves.data.leaf i]!
    decide (a.start < m.vertices.size ∧ a.finish < m.vertices.size ∧
      ((site d.sites a.start=c.start ∧ site d.sites a.finish=c.finish) ∨
       (site d.sites a.start=c.finish ∧ site d.sites a.finish=c.start))))

theorem image_edges {m n d} (graph : graphTest m n d=true) {b : Block}
    (bit : ∀ i < m.vertices.size, (imageBlock n d.sites b).bits.testBit (site d.sites i)=b.bits.testBit i)
    {i} (hi : i < m.leaves.length) :
    let a := m.leaves[i]!
    let c := n.leaves[d.leaves.data.leaf i]!
    MatchedParity.inside (imageBlock n d.sites b).bits c=MatchedParity.inside b.bits a ∧
      MatchedParity.crossing (imageBlock n d.sites b).bits c=MatchedParity.crossing b.bits a := by
  have row := of_decide_eq_true (List.all_eq_true.mp (Bool.and_eq_true_iff.mp graph).2 i (List.mem_range.mpr hi))
  dsimp only at row ⊢
  obtain ⟨boundA,boundB,eq|eq⟩ := row <;>
    simp only [MatchedParity.inside,MatchedParity.crossing,←eq.1,←eq.2,bit _ boundA,bit _ boundB] <;> simp [Bool.and_comm,bne_comm]

end PolygonDissection.ExteriorPortWords.Search.Renamed
#print axioms PolygonDissection.ExteriorPortWords.Search.Renamed.image_bits
