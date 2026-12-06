# Triangle–square dissection with reflections

An equal-area equilateral triangle and square cannot be dissected into three
or fewer compact polygonal pieces with connected interiors, even allowing
reflections. The Lean proof imposes no upper bound on the number of sides.
It also supplies the simple-polygon formulation. The classical four-piece
construction comes from the literature.

- [Latest manuscript v1.0.5](https://github.com/kanicoro0/triangle-square-dissection/releases/tag/manuscript-v1.0.5) ([PDF in tagged tree](https://github.com/kanicoro0/triangle-square-dissection/blob/manuscript-v1.0.5/triangle-square-reflections-v1.0.5.pdf), [released TeX source](https://github.com/kanicoro0/triangle-square-dissection/blob/manuscript-v1.0.5/research/proof/paper/triangle-square-reflections.tex),
  [checksums](PDF-SHA256SUMS))
- [Lean artifact v1.0.0 and original manuscript](https://github.com/kanicoro0/triangle-square-dissection/releases/tag/v1.0.0)
- [Connected-interior theorem](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/InteriorConnectedTheorem.lean)
  and [simple-polygon theorem](https://github.com/kanicoro0/triangle-square-dissection/blob/v1.0.0/PolygonDissection/DissectionTheorem.lean),
  both through `import PolygonDissection`
- [Proof audit guide](PROOF-AUDIT.md)
- [Proof reproduction](PROOF-REPLAY.md) and [source provenance](PROVENANCE.json)
- [Independent rebuild report](https://github.com/kanicoro0/triangle-square-dissection/issues/2) and [verification records](verification/README.md)

The lower bound concerns pieces with connected interiors, including pieces
that need not be regular closed before the scope reduction. The exported
regularization equivalence for disconnected pieces leaves their existence
question open. The lower bounds for point-connected pieces with disconnected
interiors, disconnected pieces, and arbitrary measurable pieces remain open
here.

Manuscript v1.0.5 adds pinpoint citations, explains how the proof relates to earlier arguments, and acknowledges hyperfinitism’s bibliographic advice. The main theorem and Lean proof are unchanged. [Revision notes](MANUSCRIPT-v1.0.5.md) · [Mathematical review of the preceding revision](MANUSCRIPT-v1.0.4.md).

## Research process and review status

This is an AI-generated research report. ChatGPT and Codex were used for
most of the mathematical exploration, proof development, Lean formalization,
and writing. Human involvement comprised initiating and directing the project
and coordinating its computational and organizational work. The coordinator
has not independently verified or fully understood the argument.
[Attribution and contact](ATTRIBUTION.md).

A third party reported a successful rebuild from a fresh checkout of
`addbdb3` with cached mathlib dependencies. The report includes three
import-only type checks, an axiom audit of all six public nonexistence
theorems, and a reading of the formal problem definitions. The Lean sources
and locked dependencies at `addbdb3` match artifact v1.0.0 byte for byte.
The manuscript has undergone an AI-assisted review within the project. Independent human mathematical refereeing remains pending.
[Issue #2](https://github.com/kanicoro0/triangle-square-dissection/issues/2) · [Verification scope](verification/README.md#independent-third-party-rebuild)

See the [recommended citation](CITATION.md) and [license terms](LICENSE.md).
