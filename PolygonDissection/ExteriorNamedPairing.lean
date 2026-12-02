import PolygonDissection.ExteriorEndpointDiagram
import PolygonDissection.ExteriorNamedCover

namespace PolygonDissection.ExteriorPortWords.Search
open MatchedParity
noncomputable section
open scoped Classical

private theorem enumerate_mates {m : Model} (bs : List Block)
    (mate : Fin m.leaves.length → Fin m.leaves.length) (rev : Fin m.leaves.length → Bool)
    (back : Function.Involutive mate) (free : ∀ i, mate i≠i)
    (ok : ∀ i : Fin m.leaves.length, orderOK m bs (.cut 0) ⟨i,mate i,rev i⟩=true) :
    ∃ ps, Pairing m bs (.cut 0) m.leaves.length (List.range m.leaves.length) [] ps ∧
      (ps.flatMap Pick.ends).Perm (List.range m.leaves.length) ∧
      ∀ p∈ps, ∃ i : Fin m.leaves.length, p=⟨i,mate i,rev i⟩ := by
  let n := m.leaves.length
  let a (i : Nat) := if h : i<n then (mate ⟨i,h⟩).val else i
  let r (i : Nat) := if h : i<n then rev ⟨i,h⟩ else false
  obtain ⟨ps,pa,full,read⟩ := pairing_of_involution m bs (.cut 0) a r n (List.range n) []
    (by simp) List.nodup_range (by
      intro i hi; have h := List.mem_range.mp hi
      exact List.mem_range.mpr (by rw [show a i=(mate ⟨i,h⟩).val by simp [a,h]]; exact (mate ⟨i,h⟩).isLt)) (by
      intro i hi; have h := List.mem_range.mp hi
      have hm : (mate ⟨i,h⟩).val<n := (mate ⟨i,h⟩).isLt
      simp only [a,dif_pos h,dif_pos hm,Fin.eta,back ⟨i,h⟩]) (by
      intro i hi; have h := List.mem_range.mp hi
      simp only [a,dif_pos h]; exact fun eq => free ⟨i,h⟩ (Fin.ext eq)) (by
      intro i hi; have h := List.mem_range.mp hi
      simpa [a,r,h] using ok ⟨i,h⟩)
  refine ⟨ps,by simpa using pa,full,?_⟩
  intro p hp
  have hi := List.mem_range.mp (full.mem_iff.mp (List.mem_flatMap.mpr ⟨p,hp,by simp⟩) : p.first∈List.range n)
  obtain ⟨s,z⟩ := read p hp
  refine ⟨⟨p.first,hi⟩,?_⟩
  cases p with
  | mk i j v => simp_all [a,r]

/-- The same geometric partner supplies the mod-two tests needed before
the cover exists and then the rank-sensitive checks inside that cover. -/
theorem named_cover_pairing {K : Type*} [DecidableEq K] (m : Model)
    (name : Nat → K) (rank : K → Nat)
    (mate : Fin m.leaves.length → Fin m.leaves.length) (rev : Fin m.leaves.length → Bool)
    (back : Function.Involutive mate) (free : ∀ i, mate i≠i)
    (bound : ∀ (i : Fin m.leaves.length) b, endpointIndex m i b < m.vertices.size)
    (paths : ∀ (i : Fin m.leaves.length) b, let a := endpointIndex m i b; let d := endpointIndex m (mate i) (b ^^ rev i)
      name a=name d ∧ (a=d → 0<rank (name a)))
    (balance : ∀ c, ((List.range m.vertices.size).map (fun i => if name i=c then m.vertices[i]!.charge else 0)).sum=0)
    (euler : ∀ j < m.vertices.size, ((List.range m.vertices.size).map (fun i => if name i=name j then (m.vertices[i]!.degree:Int)-2 else 0)).sum=2*(rank (name j):Int)-2)
    (visible : ∃ j < m.vertices.size, 0<rank (name j)) :
    ∃ bs ps, Cover m m.vertices.size (fullMask m.vertices.size) [] bs ∧
      Pairing m bs (.cut 0) m.leaves.length (List.range m.leaves.length) [] ps ∧
      (ps.flatMap Pick.ends).Perm (List.range m.leaves.length) ∧
      (∀ p∈ps, ∃ i : Fin m.leaves.length, p=⟨i,mate i,rev i⟩) ∧
      ∀ b, b∈bs ↔ ∃ j < m.vertices.size, b=⟨classBits m.vertices.size name (name j),
        rank (name j)+1,edgeCut m (classBits m.vertices.size name (name j))⟩ := by
  let bits := classBits m.vertices.size name
  have eq (c) (i : Fin m.leaves.length) (b) : (bits c).testBit (endpointIndex m i b)=
      (bits c).testBit (endpointIndex m (mate i) (b ^^ rev i)) := by
    apply Bool.eq_iff_iff.mpr
    simp only [bits,classBits_spec,bound,true_and,(paths i b).1]
  obtain ⟨ps,_,full,rec⟩ := enumerate_mates [] mate rev back free (by intro i; simp [orderOK,Id.run])
  obtain ⟨bs,co,mem⟩ := named_cover m name rank ps full (by
    intro c p hp
    obtain ⟨i,rfl⟩ := rec p hp
    have l := eq c i false
    have r := eq c i true
    cases h : rev i
    · left; simpa [endpointIndex,h] using And.intro l r
    · right; simpa [endpointIndex,h] using And.intro l r) balance euler visible
  have checks (i : Fin m.leaves.length) (side : Bool) : bs.all (fun block =>
      let a := endpointIndex m i side
      let d := endpointIndex m (mate i) (side ^^ rev i)
      block.bits.testBit a == block.bits.testBit d && (!block.bits.testBit a || a != d || block.limit>1))=true := by
    apply List.all_eq_true.mpr
    intro block h
    obtain ⟨j,_,rfl⟩ := (mem block).mp h
    dsimp only
    let a := endpointIndex m i side
    let d := endpointIndex m (mate i) (side ^^ rev i)
    change ((bits (name j)).testBit a == (bits (name j)).testBit d &&
      (!(bits (name j)).testBit a || a != d || decide (1<rank (name j)+1)))=true
    have equal : (bits (name j)).testBit a=(bits (name j)).testBit d := eq _ _ _
    by_cases hit : (bits (name j)).testBit a=true
    · by_cases same : a=d
      · have belongs := ((classBits_spec ..).mp hit).2
        have pos := (paths i side).2 same
        change name a=name j at belongs
        change 0<rank (name a) at pos
        rw [belongs] at pos
        simp [← equal,hit,Nat.succ_lt_succ pos]
      · simp [← equal,hit,same]
    · simp [← equal,Bool.eq_false_iff.mpr hit]
  obtain ⟨qs,pa,all,read⟩ := enumerate_mates bs mate rev back free (by
    intro i
    have l := checks i false
    have r := checks i true
    cases h : rev i <;> simpa [orderOK,Id.run,endpointIndex,h] using And.intro l r)
  exact ⟨bs,qs,co,pa,all,read,mem⟩
end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.named_cover_pairing
