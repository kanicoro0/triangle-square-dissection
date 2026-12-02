import PolygonDissection.RibbonThreeOwners
import PolygonDissection.LeafActualComponent

/-! The actual VD supplies the component, its cycle rank, and the
three-owner degree cap directly. Only local completed slot links and
their boundary colors are inputs to the inequality. -/
namespace PolygonDissection.LeafActualRibbon
open Set ProblemStatement LeafActualCongruence LeafActualVD LeafActualComponent
open LeafVDComponent RibbonThreeOwners
noncomputable section

variable {X Y : Type*} {Q S : Fin 3 → Set Plane}
variable (et : EdgeSystem Q X) (es : EdgeSystem S Y)
variable (f : Fin 3 → RigidMotion) (hf : ∀ i, (f i).toEquiv '' Q i = S i)
local notation "u" => LeafActualVD.src et es f hf
local notation "v" => LeafActualVD.dst et es f hf
variable (r : LeafActualVD.V et es)
local notation "Edges" => CE u v r
local notation "Sites" => CV u v r
abbrev site (d : End Edges) : Sites :=
  if d.2 then LeafVDComponent.dst u v r d.1 else LeafVDComponent.src u v r d.1

theorem read (d : End Edges) :
    (site et es f hf r d).val.val = endVertex f d.1.val.val d.2 := by
  rcases d with ⟨e,k⟩; cases k <;> rfl

theorem owner_distinguishes {x y : End Edges}
    (h : site et es f hf r x = site et es f hf r y)
    (ho : x.1.val.val.1 = y.1.val.val.1) : x = y := by
  have eq := congrArg (fun z : Sites => z.val.val) h
  dsimp only at eq
  rw [read,read] at eq
  rcases x with ⟨e,k⟩; rcases y with ⟨g,l⟩
  have ends : k = l := by
    have := congrArg Prod.fst eq
    cases k <;> cases l <;> simp_all [endVertex]
  subst l
  have point : e.val.val.2 = g.val.val.2 := by
    have hh := congrArg Prod.snd eq
    cases k
    · exact hh
    · change (f e.val.val.1).toEquiv e.val.val.2 =
          (f g.val.val.1).toEquiv g.val.val.2 at hh
      dsimp only at ho
      rw [ho] at hh
      exact (f _).toEquiv.injective hh
  exact Prod.ext (Subtype.ext (Subtype.ext (Prod.ext ho point))) rfl

theorem present : Function.Surjective (site et es f hf r) := by
  intro z
  obtain ⟨d,hd⟩ := z.val.property
  have hv : LeafActualVD.vertex et es d = z.val := Subtype.ext hd
  rcases C_ends et es f hf d with h|h
  · have he := h.1.symm.trans hv
    let e : Edges := ⟨edge et es f d,he.symm ▸ z.property⟩
    exact ⟨(e,false),Subtype.ext he⟩
  · have he := h.1.symm.trans hv
    let e : Edges := ⟨edge et es f d,(edge_connected_iff u v r _).mpr (he.symm ▸ z.property)⟩
    exact ⟨(e,true),Subtype.ext he⟩

variable [Finite X] [Finite Y]
local instance : Fintype Edges := Fintype.ofFinite _
local instance : Fintype Sites := Fintype.ofFinite _
local instance : DecidableEq Edges := Classical.decEq _
local instance : DecidableEq Sites := Classical.decEq _

theorem degree_le_three (z : Sites) :
    (Finset.univ.filter (fun d : End Edges => site et es f hf r d = z)).card ≤ 3 := by
  classical
  let D := Finset.univ.filter (fun d : End Edges => site et es f hf r d = z)
  let own : ↥D → Fin 3 := fun d => d.val.1.val.val.1
  have inj : Function.Injective own := by
    intro x y h
    have hx := (Finset.mem_filter.mp x.property).2
    have hy := (Finset.mem_filter.mp y.property).2
    exact Subtype.ext (owner_distinguishes et es f hf r (hx.trans hy.symm) h)
  change D.card ≤ 3
  simpa only [Fintype.card_coe,Fintype.card_fin] using Fintype.card_le_of_injective own inj

/-- A local gluing test for actual components.  If two slots of one
owner are joined at a point, it must have no other corner end.
The other endpoint permutations and colors can be supplied afterwards. -/
theorem boundary_bound {B : Type*} [Fintype B] [DecidableEq B] (b : B)
    (j : RibbonThreeOwners.Flag Edges → RibbonThreeOwners.Flag Edges)
    (inv : Function.Involutive j) (free : ∀ d, j d ≠ d)
    (atSite : ∀ d, site et es f hf r (j d).1 = site et es f hf r d.1)
    (sole : ∀ d, (j d).1 = d.1 →
      ∀ g, site et es f hf r g = site et es f hf r d.1 → g = d.1)
    (color : Edges → Bool → B)
    (link : ∀ d : RibbonThreeOwners.Flag Edges, color (j d).1.1 (j d).2 = color d.1.1 d.2)
    (used : Function.Surjective (fun d : Edges × Bool => color d.1 d.2)) :
    Fintype.card B ≤ rankAt et es f hf r + 1 := by
  let J : Links Edges Sites := ⟨site et es f hf r,present et es f hf r,j,inv,free,atSite,sole⟩
  have bound := RibbonThreeOwners.count J color link (base u v r) b
    (connected u v r) used (degree_le_three et es f hf r)
  change Fintype.card B + Fintype.card Sites ≤ Fintype.card Edges + 2 at bound
  change Fintype.card B ≤ Nat.card Edges + 1 - Nat.card Sites + 1
  rw [Nat.card_eq_fintype_card,Nat.card_eq_fintype_card]
  omega

end
end PolygonDissection.LeafActualRibbon
#print axioms PolygonDissection.LeafActualRibbon.degree_le_three
#print axioms PolygonDissection.LeafActualRibbon.boundary_bound
