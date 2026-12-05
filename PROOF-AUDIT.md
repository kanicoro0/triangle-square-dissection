# Audit the formal proof

Use the final [manuscript v1.0.4](https://github.com/kanicoro0/triangle-square-dissection/releases/tag/manuscript-v1.0.4)
alongside the [fixed Lean artifact v1.0.0](https://github.com/kanicoro0/triangle-square-dissection/releases/tag/v1.0.0).
The manuscript's Appendix C maps its arguments to the frozen sources. The
following reading order highlights the implications an audit needs to check.

| Step | What to check in the fixed artifact |
|---|---|
| 1. Scope | In [ProblemStatement.lean](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/ProblemStatement.lean), read `RigidMotion`, `CommonDissection` and the two piece predicates. Then check `reduce_normalized` in [InteriorScopeJordan.lean](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/InteriorScopeJordan.lean) for the connected-interior reduction. |
| 2. Geometry | Check the Euler and two-pass bounds, exact overlap, visible rank and site trace in the source map in Appendix C. Follow the actual placements into [ExteriorActualSupply.lean](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/ExteriorActualSupply.lean) and [ExteriorZeroComplete.lean](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/ExteriorZeroComplete.lean). Check that the cover, pairing and positive lengths refer to the same placements. |
| 3. Coverage | Follow `actual_profile` in [ExteriorActualProfile.lean](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/ExteriorActualProfile.lean) and `model_cover` in [ExteriorRunModels.lean](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/ExteriorRunModels.lean). Check that each remaining index is covered by a proved seed or an arrow to one in [ExteriorOrbitClosure.lean](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/ExteriorOrbitClosure.lean). |
| 4. Certificate soundness | Read `Candidate` and `refute` in [ExteriorFiniteCheck.lean](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/ExteriorFiniteCheck.lean) alongside Appendix B. Check that Boolean success implies exclusion under each required ban, that recursive branches cover every admissible completion, and that an indexed arrow pulls exclusion back from destination to source. |
| 5. Close the proof | Trace the half, anchor and cut events on the same pairing through [ExteriorPathPhases.lean](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/ExteriorPathPhases.lean) and the conditional field obstruction in [LeafAreaScaleObstruction.lean](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/LeafAreaScaleObstruction.lean). The [final normalized and general closure](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/ExteriorOrbitParts/Index620cb553e823Final.lean) discharges the remaining indexed premises. |
| 6. Public statements | Use the [import-only client](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/research/proof/interior-connected/check.lean) to inspect the exact types and axioms of the six nonexistence declarations and the separate disconnected regularization equivalence. |

[Reproduction commands](PROOF-REPLAY.md) · [Verification records and scope](verification/README.md) ·
[Manuscript v1.0.4 review and checks](MANUSCRIPT-v1.0.4.md) · [Attribution](ATTRIBUTION.md)
