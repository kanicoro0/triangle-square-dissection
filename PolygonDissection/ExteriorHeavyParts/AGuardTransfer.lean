import PolygonDissection.ExteriorHeavyParts.AGuardN3306Gc05967ef2f0b
namespace PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
set_option maxHeartbeats 0
set_option maxRecDepth 100000
theorem transfer (target : ∀ b∈bansFor HeavyB.record.model, ¬Candidate HeavyB.record.model b)
    {b} (hb : b∈bansFor record.model) : ¬Candidate record.model b := by
  rintro ⟨bs,ps,co,pa,le,sites⟩
  exact p3311 target bs co (by simp [prior3311]) b hb ps pa le sites
end PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded
#print axioms PolygonDissection.ExteriorPortWords.Search.HeavyA.Guarded.transfer
