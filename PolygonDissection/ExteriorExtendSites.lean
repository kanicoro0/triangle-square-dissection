import PolygonDissection.ExteriorBaseWeights
import Batteries.Tactic.OpenPrivate

namespace PolygonDissection.ExteriorPortWords

open scoped Classical
noncomputable section
open private embedding_covers from PolygonDissection.ExteriorOldWeights

/-- During layout insertion each site appears once, with its exact original
attributes. Ordinary omitted bends have zero charge and zero degree excess. -/
structure PlacedSites {X : Type*} (physical : X → Site) (vs : Array Site) where
  name : Fin vs.size ↪ X
  read : ∀ i, vs[i.val]! =physical (name i)
  neutral : ∀ x∉Set.range name, (physical x).weight=0

namespace PlacedSites
variable {X : Type*} {physical : X → Site} {vs : Array Site}

theorem weighted [DecidableEq X] (p : PlacedSites physical vs) :
    WeightedVertexNames.Covers p.name (fun i => vs[i.val]!.weight) (fun x => (physical x).weight) :=
  embedding_covers _ _ _ (fun i => congrArg Site.weight (p.read i)) p.neutral

/-- Recover literal attributes from the two component weights, the disk
tag and an injective placement of the original names. -/
def ofWeights [DecidableEq X] (e : Fin vs.size ↪ X)
    (hw : WeightedVertexNames.Covers e (fun i => vs[i.val]!.weight) (fun x => (physical x).weight))
    (disk : ∀ i, vs[i.val]!.disk=(physical (e i)).disk) : PlacedSites physical vs where
  name := e
  read := by
    intro i
    have eq : vs[i.val]!.weight=(physical (e i)).weight := by
      simpa [Finset.sum_filter,e.injective.eq_iff] using hw (e i)
    have d := congrArg Prod.snd eq
    have c := congrArg Prod.fst eq
    have side := disk i
    cases a : vs[i.val]! with
    | mk a1 a2 a3 =>
      cases b : physical (e i) with
      | mk b1 b2 b3 =>
        rw [a,b] at c d side
        change a3=b3 at c
        change (a2:ℤ)-2=(b2:ℤ)-2 at d
        change a1=b1 at side
        congr 1 <;> first | assumption | omega
  neutral := by
    intro x hx
    have ne (i : Fin vs.size) : e i≠x := fun h => hx ⟨i,h⟩
    simpa [Finset.sum_filter,ne] using (hw x).symm

private def pushName (p : PlacedSites physical vs) (x : X) (new : x∉Set.range p.name) :
    Fin (vs.size+1) ↪ X where
  toFun := Fin.snoc (α:=fun _ => X) p.name x
  inj' := by
    intro i j
    induction i using Fin.lastCases <;> induction j using Fin.lastCases <;>
      simp only [Fin.snoc_last,Fin.snoc_castSucc]
    · exact fun _ => True.intro
    · exact fun eq => (new ⟨_,eq.symm⟩).elim
    · exact fun eq => (new ⟨_,eq⟩).elim
    · exact fun eq => congrArg Fin.castSucc (p.name.injective eq)

def push (p : PlacedSites physical vs) (x : X) (new : x∉Set.range p.name) :
    PlacedSites physical (vs.push (physical x)) where
  name := (finCongr (Array.size_push ..)).toEmbedding.trans (pushName p x new)
  read := by
    intro j
    let e := finCongr (Array.size_push (xs:=vs) (physical x))
    obtain ⟨i,rfl⟩ := e.symm.surjective j
    change _ = physical (pushName p x new (e (e.symm i)))
    rw [Equiv.apply_symm_apply]
    induction i using Fin.lastCases with
    | last =>
      change (vs.push (physical x))[vs.size]! = physical (Fin.snoc (α:=fun _ => X) p.name x (Fin.last _))
      simp [getElem!_pos]
    | cast j =>
      change (vs.push (physical x))[j.val]! = physical (Fin.snoc (α:=fun _ => X) p.name x j.castSucc)
      rw [Fin.snoc_castSucc,← p.read j]
      have h : j.val < (vs.push (physical x)).size := by simp; omega
      rw [getElem!_pos (vs.push (physical x)) j.val h,getElem!_pos vs j.val j.isLt,Array.getElem_push_lt j.isLt]
  neutral := by
    intro y hy
    apply p.neutral y
    rintro ⟨i,rfl⟩
    apply hy
    let e := finCongr (Array.size_push (xs:=vs) (physical x))
    refine ⟨e.symm i.castSucc,?_⟩
    change pushName p x new (e (e.symm i.castSucc))=p.name i
    rw [Equiv.apply_symm_apply]
    simp [pushName]

/-- Reuse a prior endpoint if present; otherwise its actual weight forces
exactly the fresh site appended by the original addEndpoint. -/
theorem resolve (p : PlacedSites physical vs) (x : X) :
    ∃ opt : Option Nat,
      (∀ i, opt=some i → ∃ j : Fin vs.size, j.val=i ∧ p.name j=x) ∧
      (opt=none → x∉Set.range p.name) ∧
      let z := addEndpoint vs (physical x).disk opt
      ∃ q : PlacedSites physical z.1, (∀ i : Fin vs.size, ∃ j, j.val=i.val ∧ q.name j=p.name i) ∧
        ∃ j, j.val=z.2 ∧ q.name j=x := by
  by_cases old : x∈Set.range p.name
  · obtain ⟨i,rfl⟩ := old
    exact ⟨some i.val,fun j h => ⟨i,Option.some.inj h,rfl⟩,by simp,
      p,fun j => ⟨j,rfl,rfl⟩,i,rfl,rfl⟩
  · have h := p.neutral x old
    have charge := congrArg Prod.fst h
    have excess := congrArg Prod.snd h
    change (physical x).charge=0 at charge
    change ((physical x).degree:ℤ)-2=0 at excess
    have site : Site.mk (physical x).disk 2 0=physical x := by
      cases e : physical x with
      | mk d n c =>
        rw [e] at charge excess
        change c=0 at charge
        change (n:ℤ)-2=0 at excess
        have hn : n=2 := by omega
        subst c; subst n; rfl
    refine ⟨none,by simp,fun _ => old,?_⟩
    dsimp only [addEndpoint]
    rw [site]
    let e := finCongr (Array.size_push (xs:=vs) (physical x))
    refine ⟨p.push x old,fun i => ⟨e.symm i.castSucc,rfl,?_⟩,e.symm (Fin.last _),rfl,?_⟩
    · change pushName p x old (e (e.symm i.castSucc))=p.name i
      rw [Equiv.apply_symm_apply]; simp [pushName]
    · change pushName p x old (e (e.symm (Fin.last _)))=x
      rw [Equiv.apply_symm_apply]; simp [pushName]

end PlacedSites
end
end PolygonDissection.ExteriorPortWords
#print axioms PolygonDissection.ExteriorPortWords.PlacedSites.resolve
