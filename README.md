# Triangle–square dissection with reflections

An equal-area equilateral triangle and square cannot be dissected into three
or fewer compact polygonal pieces with connected interiors, even allowing
reflections. The Lean proof imposes no upper bound on the number of sides.
It also supplies the simple-polygon formulation. The classical four-piece
construction comes from the literature.

- Manuscript v1.0.1 ([PDF](triangle-square-reflections-v1.0.1.pdf), [TeX source](research/proof/paper/triangle-square-reflections.tex),
  [checksums](PDF-SHA256SUMS))
- [Lean artifact v1.0.0 and original manuscript](https://github.com/kanicoro0/triangle-square-dissection/releases/tag/v1.0.0)
- [Connected-interior theorem](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/InteriorConnectedTheorem.lean)
  and [simple-polygon theorem](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/DissectionTheorem.lean),
  both through `import PolygonDissection`
- [Proof reproduction](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PROOF-REPLAY.md) and [source provenance](PROVENANCE.json)
- [Successful project-cold rebuild](verification/README.md)

The lower bound concerns pieces with connected interiors, including pieces
that need not be regular closed before the scope reduction. The exported
regularization equivalence for disconnected pieces leaves their existence
question open. The lower bounds for point-connected pieces with disconnected
interiors, disconnected pieces, and arbitrary measurable pieces remain open
here.

Manuscript v1.0.1 updates the comparison with Oka's reports through Report 28
and records the scope of the chronology and verification evidence.

## Research attribution and review status

This work is an AI-generated research report. Kaito Ariga (k.a.256), an
independent researcher, initiated and coordinated the research. The
mathematical exploration, proof development, Lean formalization, and
manuscript preparation were carried out predominantly using AI systems,
including ChatGPT and Codex. Ariga has not yet independently verified or
fully understood the mathematical argument.

The formal verification records are provided for independent examination.
See [research attribution and AI involvement](ATTRIBUTION.md) for the
human contributor's role, contact information, and disclosure. This is
not a claim of independent human authorship or a human-verified proof.

See the [recommended citation](CITATION.md) for how to refer to the report
and Lean artifact. The recorded project-cold rebuild was performed by the project using Codex,
starting without project build outputs and reusing the pinned external
dependency caches. It was not an independent third-party reproduction.
Third-party reproduction and independent mathematical review remain pending. See the [license terms](LICENSE.md) for the code, manuscript and figures.
