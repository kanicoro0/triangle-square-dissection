# Triangle–square dissection with reflections

An equal-area equilateral triangle and square cannot be dissected into three
or fewer compact polygonal pieces with connected interiors, even allowing
reflections. The Lean proof imposes no upper bound on the number of sides.
It also supplies the simple-polygon formulation. The classical four-piece
construction comes from the literature.

- Manuscript v1.0.1 ([PDF](triangle-square-reflections-v1.0.1.pdf), [released TeX source](https://github.com/kanicoro0/triangle-square-dissection/blob/manuscript-v1.0.1/research/proof/paper/triangle-square-reflections.tex),
  [checksums](PDF-SHA256SUMS))
- [Lean artifact v1.0.0 and original manuscript](https://github.com/kanicoro0/triangle-square-dissection/releases/tag/v1.0.0)
- [Connected-interior theorem](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/InteriorConnectedTheorem.lean)
  and [simple-polygon theorem](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/DissectionTheorem.lean),
  both through `import PolygonDissection`
- [Proof reproduction](PROOF-REPLAY.md) and [source provenance](PROVENANCE.json)
- [Independent rebuild report](https://github.com/kanicoro0/triangle-square-dissection/issues/2) and [verification records](verification/README.md)

The lower bound concerns pieces with connected interiors, including pieces
that need not be regular closed before the scope reduction. The exported
regularization equivalence for disconnected pieces leaves their existence
question open. The lower bounds for point-connected pieces with disconnected
interiors, disconnected pieces, and arbitrary measurable pieces remain open
here.

Manuscript v1.0.1 revises the mathematical exposition, related-work discussion,
and verification notes.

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

A third party reported a successful rebuild from a fresh checkout of
`addbdb3` with cached mathlib dependencies. The report includes three
import-only type checks, an axiom audit of all six public nonexistence
theorems, and a reading of the formal problem definitions. The Lean sources
and locked dependencies at `addbdb3` match artifact v1.0.0 byte for byte.
Independent mathematical review of the manuscript remains pending.
[Issue #2](https://github.com/kanicoro0/triangle-square-dissection/issues/2) · [Verification scope](verification/README.md#independent-third-party-rebuild)

See the [recommended citation](CITATION.md) and [license terms](LICENSE.md).
