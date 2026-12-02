import PolygonDissection.ExteriorNamedCover
import PolygonDissection.ExteriorBaseWeights
import PolygonDissection.LeafCompactMatchingData

namespace PolygonDissection.ExteriorPortWords.Search
open Set ProblemStatement CommonEdgeOwners LeafRawPlacement LeafRawTargetProfile
open LeafRealPieces LeafRawDemand LeafVDComponent WeightedVertexNames
open scoped Classical BigOperators
noncomputable section
set_option maxHeartbeats 700000
attribute [local instance 5] Fintype.ofFinite

private theorem range_sum (n : Nat) (g : Nat → ℤ × ℤ) :
    ((List.range n).map g).sum = ∑ i : Fin n, g i := by
  rw [Fin.sum_univ_eq_sum_range]
  have sets : (List.range n).toFinset=Finset.range n := by ext i; simp
  rw [← sets,List.sum_toFinset _ List.nodup_range]

private theorem aggregate {X : Type*} [Fintype X] [DecidableEq X] {n : Nat}
    (point : Nat → X) (w : Nat → ℤ × ℤ) (actual : X → ℤ × ℤ)
    (hw : Covers (fun i : Fin n => point i) (fun i => w i) actual)
    (p : X → Prop) [DecidablePred p] [Fintype {x // p x}] :
    ((List.range n).map (fun i => if p (point i) then w i else 0)).sum =
      ∑ x : {x // p x}, actual x.val := by
  rw [range_sum,← Finset.sum_filter]
  exact (WeightedVertexNames.sum_class hw p).trans (Finset.sum_subtype _ (by simp) actual)

private theorem pair_sums {X : Type*} [Fintype X] (a b : X → ℤ) (k : ℤ)
    (ha : ∑ x, a x=0) (hb : 2*k=2+∑ x, b x) :
    (∑ x, (a x,b x))=(0,2*k-2) := by
  have eq : (∑ x, (a x,b x))=(∑ x,a x,∑ x,b x) :=
    by
      apply Prod.ext
      · exact map_sum (AddMonoidHom.fst ℤ ℤ) (fun x => (a x,b x)) Finset.univ
      · exact map_sum (AddMonoidHom.snd ℤ ℤ) (fun x => (a x,b x)) Finset.univ
  rw [eq,ha]
  congr 1
  omega

variable {P : Fin 3 → Set Plane} (f : Fin 3 → RigidMotion)
variable (t : Raw (withExterior (triangle unitAreaSide) P))
variable (s : Raw (withExterior (square 1) (fun i => (f i).toEquiv '' P i)))
local notation "T" => piecesOnly t.edges
local notation "S" => piecesOnly s.edges
local notation "V" => LeafActualVD.V T S
local notation "u" => LeafActualVD.src T S f (fun _ => rfl)
local notation "v" => LeafActualVD.dst T S f (fun _ => rfl)
local notation "key" => LeafCompactMatching.key T S f (fun _ => rfl)

private theorem eq_class (x y : V) : key y=key x ↔ Connected u v x y := by
  constructor
  · intro h
    have hy : y∈(key y).1 := Relation.ReflTransGen.refl
    rwa [h] at hy
  · exact fun h => (LeafCompactMatching.key_eq_of_reach T S f (fun _ => rfl) h).symm

/-- Charge and Euler rows for the actual cover, including neutral aliases.
The endpoint matching and the positive-rank site can be supplied separately
on these same names. No enumeration of unnamed components is needed. -/
theorem named_component_rows
    (hp : ∀ i, SimplePolygon (P i)) (ct : (⋃ i,P i)=triangle unitAreaSide)
    (cs : (⋃ i,(f i).toEquiv '' P i)=square 1)
    (dt : Pairwise (fun i j => Disjoint (interior (P i)) (interior (P j))))
    (ds : Pairwise (fun i j => Disjoint (interior ((f i).toEquiv '' P i)) (interior ((f j).toEquiv '' P j))))
    (m : Model) (point : Nat → V)
    (hw : Covers (fun i : Fin m.vertices.size => point i)
      (fun i => m.vertices[i.val]!.weight)
      (fun z => (actualBudget t s z,(LeafTreeSupport.degree u v z : ℤ)-2))) :
    (∀ c, ((List.range m.vertices.size).map (fun i => if key (point i)=c then m.vertices[i]!.charge else 0)).sum=0) ∧
    ∀ j, ((List.range m.vertices.size).map (fun i => if key (point i)=key (point j)
      then (m.vertices[i]!.degree : ℤ)-2 else 0)).sum=2*(rank u v (point j):ℤ)-2 := by
  let values (c : Set V × Nat) := (List.range m.vertices.size).map (fun i =>
    if key (point i)=c then m.vertices[i]!.weight else 0)
  have sums (x : V) : (values (key x)).sum=(0,2*(rank u v x:ℤ)-2) := by
    have read := aggregate point (fun i => m.vertices[i]!.weight) _ hw (Connected u v x)
    unfold values
    simp_rw [eq_class]
    rw [read]
    obtain ⟨hb,he⟩ := real_component_equations f t s hp ct cs dt ds x
    exact pair_sums (fun z : CV u v x => actualBudget t s z.val)
      (fun z : CV u v x => (LeafTreeSupport.degree u v z.val:ℤ)-2) _ hb he
  constructor
  · intro c
    by_cases occurs : ∃ i, key (point i)=c
    · obtain ⟨i,rfl⟩ := occurs
      have h := congrArg Prod.fst (sums (point i))
      change (AddMonoidHom.fst ℤ ℤ) _=0 at h
      rw [map_list_sum] at h
      simpa [values,List.map_map,Function.comp_def,apply_ite,Site.weight] using h
    · simp [show ∀ i, key (point i)≠c by simpa using occurs]
  · intro j
    have h := congrArg Prod.snd (sums (point j))
    change (AddMonoidHom.snd ℤ ℤ) _=_ at h
    rw [map_list_sum] at h
    simpa [values,List.map_map,Function.comp_def,apply_ite,Site.weight] using h

end
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.named_component_rows
