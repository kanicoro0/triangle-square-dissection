import PolygonDissection.ExteriorWitnessOrder

namespace PolygonDissection.ExteriorPortWords.Search

private def maskedSum (w : Nat → Int) (b : Nat) (xs : List Nat) :=
  (xs.map fun i => if b.testBit i then w i else 0).sum

private theorem part_sums (m : Model) (b : Nat) (xs : List Nat) :
    (partOf m b xs).charge = maskedSum (fun i => m.vertices[i]!.charge) b xs ∧
    (partOf m b xs).excess = maskedSum (fun i => (m.vertices[i]!.degree:Int)-2) b xs := by
  induction xs with
  | nil => exact ⟨rfl,rfl⟩
  | cons i xs ih =>
    unfold maskedSum at *
    cases h : b.testBit i <;> simp [partOf,h,add,ih.1,ih.2] <;> omega

private theorem part_bits (m : Model) (b j : Nat) (xs : List Nat) :
    (partOf m b xs).bits.testBit j = true ↔ b.testBit j=true ∧ j∈xs := by
  induction xs with
  | nil => simp [partOf]
  | cons i xs ih =>
    by_cases e : j=i
    · subst j
      cases h : b.testBit i <;> simp [partOf,add,h,Nat.testBit_or,Nat.testBit_two_pow,ih]
    · have ne := Ne.symm e
      cases h : b.testBit i <;> simp [partOf,add,h,e,ne,Nat.testBit_or,Nat.testBit_two_pow,ih]

private theorem sum_disks (m : Model) (w : Nat → Int) (b : Nat) :
    maskedSum w b (indices m false) + maskedSum w b (indices m true) =
      maskedSum w b (List.range m.vertices.size) := by
  have perm : ((indices m false)++indices m true).Perm (List.range m.vertices.size) := by
    simpa [indices] using List.filter_append_perm (fun i : Nat => !m.vertices[i]!.disk) (List.range m.vertices.size)
  simpa [maskedSum] using (perm.map (fun i => if b.testBit i then w i else 0)).sum_eq

/-- A bounded nonempty actual class with balanced charge, Euler excess and
paired internal leaves is admitted by the original component search. -/
theorem blockAt_of_component (m : Model) (mask rank : Nat) (nz : mask≠0)
    (bounded : ∀ i, mask.testBit i=true → i<m.vertices.size)
    (balance : ((List.range m.vertices.size).map (fun i => if mask.testBit i then m.vertices[i]!.charge else 0)).sum=0)
    (euler : ((List.range m.vertices.size).map (fun i => if mask.testBit i then (m.vertices[i]!.degree:Int)-2 else 0)).sum=2*(rank:Int)-2)
    (even : internalEven m mask=true) :
    blockAt m mask=some ⟨mask,rank+1,edgeCut m mask⟩ := by
  let a := partOf m mask (indices m false)
  let b := partOf m mask (indices m true)
  have bits : a.bits ||| b.bits=mask := by
    apply Nat.eq_of_testBit_eq
    intro j
    apply Bool.eq_iff_iff.mpr
    simp only [Nat.testBit_or,Bool.or_eq_true,a,b,part_bits,indices,List.mem_filter,List.mem_range]
    cases h : m.vertices[j]!.disk <;> simp [h] <;> exact bounded j
  have charges : a.charge+b.charge=0 := by
    rw [show a.charge=_ from (part_sums m mask _).1,show b.charge=_ from (part_sums m mask _).1,
      sum_disks]; exact balance
  have excess : a.excess+b.excess=2*(rank:Int)-2 := by
    rw [show a.excess=_ from (part_sums m mask _).2,show b.excess=_ from (part_sums m mask _).2,
      sum_disks]; exact euler
  change blockOf m a b=_
  have low : ¬(2*(rank:Int)-2 < -2) := by omega
  have parity : (2*(rank:Int)-2)%2=0 := by omega
  have lim : (2+(2*(rank:Int)-2)/2).toNat=rank+1 := by omega
  simp [blockOf,Id.run,bits,nz,charges,excess,low,parity,even,lim]

end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.blockAt_of_component
