import PolygonDissection.ExteriorFixedCoverRows
import PolygonDissection.ExteriorCoverBook

namespace PolygonDissection.ExteriorPortWords.Search
open Renamed

/-- Model-only proofs are shared between all the partitions using a map. -/
structure FixedMap (m n : Model) where
  data : Renamed.Data
  used : List Nat
  geom : localGeometry m n data=true
  rules : banRows m n data=true
  endsOK : endpointTest m data.sites used=true

structure RejectedPartition (m : Model) where
  blocks : List Block
  rejects : ∀ b ∈ bansFor m, OddDual.Job.Refuted m (blocks,b)

/-- The destination proof is already constructed, so routes cannot form
an ungrounded cycle. Different leaves can refer to the same proof. -/
inductive CoverRoutes (m n : Model) where
  | leaf (blocks : List Block) (map : FixedMap m n) (dst : RejectedPartition n)
  | split (pivot : Nat) (left right : CoverRoutes m n)

namespace CoverRoutes

def book : CoverRoutes m n → CoverBook
  | .leaf bs _ _ => .leaf bs
  | .split p l r => .split p l.book r.book

def check : CoverRoutes m n → Bool
  | .leaf bs f dst => fixedRows m n f.data.sites f.used bs dst.blocks
  | .split _ l r => l.check && r.check

theorem sound {r : CoverRoutes m n} (ok : r.check=true) : r.book.Sound m := by
  induction r with
  | leaf bs f dst => exact fixed_all f.geom f.rules (fixedTest_of_rows f.geom f.endsOK ok) dst.rejects
  | split p l r hl hr =>
    obtain ⟨a,b⟩ := Bool.and_eq_true_iff.mp ok
    exact ⟨hl a,hr b⟩

end CoverRoutes
end PolygonDissection.ExteriorPortWords.Search
#print axioms PolygonDissection.ExteriorPortWords.Search.CoverRoutes.sound
