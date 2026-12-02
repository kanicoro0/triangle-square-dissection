import PolygonDissection.ExteriorPivotRemainder

namespace PolygonDissection.ExteriorPortWords.Search
open Renamed

structure FamilyAction (m : Model) where
  blocks : List Block → List Block
  pull : ∀ prior, CoverBook.AtBlocks m (blocks prior) → CoverBook.AtBlocks m prior

namespace FamilyAction

def ofGraph (d : PartitionPull m m) {w}
    (size : d.data.sites.size=m.vertices.size)
    (inv : inverseTest m.vertices.size m.vertices.size d.data.sites w=true)
    (graph : graphTest m m d.data=true) : FamilyAction m where
  blocks := List.map (imageBlock m d.data.sites)
  pull := fun _ => d.atBlocks size inv graph

def id (m) : FamilyAction m := ⟨fun x => x, fun _ h => h⟩

def comp (a b : FamilyAction m) : FamilyAction m where
  blocks xs := b.blocks (a.blocks xs)
  pull _ h := a.pull _ (b.pull _ h)

/-- The canonical destination may reorder the prior or omit constraints. -/
theorem fromSubset (a : FamilyAction m) {prior dest}
    (ok : dest ⊆ a.blocks prior) (h : CoverBook.AtBlocks m dest) : CoverBook.AtBlocks m prior :=
  a.pull prior fun bs co sub => h bs co (fun {_} hi => sub (ok hi))

end FamilyAction
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.FamilyAction.fromSubset
