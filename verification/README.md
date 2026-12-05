# Verification records

[Final manuscript v1.0.4](https://github.com/kanicoro0/triangle-square-dissection/releases/tag/manuscript-v1.0.4) · [Manuscript review and checks](../MANUSCRIPT-v1.0.4.md) · [Proof audit guide](../PROOF-AUDIT.md) · [Reproduction commands](../PROOF-REPLAY.md)

## Lean artifact v1.0.0

The fixed export checked 2,551 reachable Lean modules plus the public root,
including every individual SHA-256 digest, the aggregate inventory digest,
and the 36 source files referenced by the paper. The [saved public audit](../research/proof/interior-connected/public-root-audit.txt)
records an earlier kernel run.

The project-cold rebuild of v1.0.0 succeeded within the project using
Codex. It began with no project build objects and reused the caches for
the nine locked external packages.
The [two-worker attempt](cold-parallel-attempt.txt) reached the 8 GiB memory
limit. A one-worker continuation used only project objects produced in that
same replay. On 3 December 2026 JST, the public-root build and the public
type and axiom audit both exited with code 0. The audit covered the six
public nonexistence declarations and the disconnected regularization
equivalence. Each depends only on `propext`, `Classical.choice`, and
`Quot.sound`. See the [run record](cold-replay/README.md) and
[axiom output](cold-replay/cold-public-axioms.txt).

[Illustrative example replay](examples.txt) succeeded using Node.js v24.22.3.
These checks exercise the manuscript's examples. The proof's full coverage
comes from the Lean development.

## Independent third-party rebuild

A third party reported a successful build of
[`addbdb3`](https://github.com/kanicoro0/triangle-square-dissection/tree/addbdb325249e2a8c76860d90e32e4378b8a8e3c)
on a separate x86-64 Ubuntu machine under WSL2. The report records a fresh
checkout, a passing checkout checksum verification, Lean 4.19.0
(`6caaee842e94`), Lake 5.0.0-6caaee8, a mathlib cache fetch, and a check
for the absence of project objects before the build. With
`LEAN_NUM_THREADS=4` and a 24 GB memory limit, the public-root build exited
0 after 66 minutes 35 seconds. [Issue #2](https://github.com/kanicoro0/triangle-square-dissection/issues/2)

An import-only file outside the project checked three statement types
(the arbitrary-scale theorems for both piece classes and the normalized
connected-interior theorem). The reporter audited all six public
nonexistence theorems and found only `propext`, `Classical.choice`,
and `Quot.sound`. The report also records a reading of the printed
`GeneralGoal`, `CommonDissection`, `RigidMotion`, and
`InteriorConnectedPolygon` definitions, including the reflection convention.
The report does not include an audit of the disconnected regularization
equivalence. Independent mathematical review of the manuscript and its
proof argument remains pending. [Issue #2](https://github.com/kanicoro0/triangle-square-dissection/issues/2)

We compared the public Git trees at `addbdb3` and `v1.0.0`. Every Lean
proof source, the public root, the audit client, the Lean toolchain,
Lake configuration and dependency manifest, and the package revision
list match byte for byte. Thus the third-party result applies to the fixed
Lean artifact's proof sources and build inputs.

## Comment correction on main

The docstrings in `PolygonDissection/ProblemStatement.lean` now describe
the public import and theorem scope. Removing the three changed docstrings
from both versions gives identical remaining bytes. No other Lean file or
locked build input changed from `addbdb3`.

The project previously rebuilt these exact comment-edited Lean sources
from a warm project cache. Lake rebuilt the affected modules and reached
the public root in 50 minutes 3.113 seconds. The public audit passed for
the six theorem types and the disconnected regularization equivalence,
with the same three axioms. The current
[proof receipt](../research/geometry/port-profiles/replay/public-proof.json)
and [source inventory](../research/geometry/port-profiles/replay/public-sources.sha256.gz)
come from that cached run. The third-party report and the historical
project-cold log concern the pre-correction source bytes.

## Manuscript v1.0.0

The v1.0.0 manuscript was compiled in three passes with pdfTeX 1.40.26
(TeX Live 2025/dev/Debian) to 18 A4 pages. The final log had zero unresolved references,
overfull boxes or underfull boxes. The credit, AI disclosure, licenses,
seven Oka DOI links and 43 distinct tagged file links were checked against the staged
source tree. The Report 25 and 26 citations and the cold replay statement appear in the final PDF text. See
[PDF-SHA256SUMS](../PDF-SHA256SUMS) for the release PDF digest.

## Manuscript v1.0.1

The revised TeX source compiled in three passes using pdfTeX 1.40.29
(TeX Live 2026) to 19 A4 pages. The final log had no undefined citations or
references and no overfull or underfull boxes. The rendered pages, title-block
credit, AI disclosure, licenses and nine Oka DOI links were checked. The
PDF contains 44 distinct tagged file links, including 37 Lean modules
and the Lean audit client. The revised diagonal-separation argument links to
`TargetDiagonalClosure.common_pieces_no_diagonal` and cites Oka's Report 27,
Lemma 1. The DOI records for Reports 27 and 28 resolve to public PDFs that
matched the copies supplied for review byte for byte.

[PDF-SHA256SUMS](../PDF-SHA256SUMS) records both PDF digests and
[PROVENANCE.json](../PROVENANCE.json) identifies the revised TeX digest.
The released Lean sources, dependency lock and proof inventory were verified
by byte comparison with v1.0.0. This manuscript revision involved no new Lean
build or kernel run. The publication tag identifies the TeX source used
for the released PDF. The TeX on main adds the later independent rebuild
reference.

## Manuscript correspondence

The theorem uses the compact finite-segment definition in
[ProblemStatement.lean](../PolygonDissection/ProblemStatement.lean), which the
public root reaches. The opening docstring describes the scope of
the public theorems.

The equal-area and arbitrary-scale statements follow from the normalized
proof. The paper's scope reduction uses the three distinct triangle-tip owners
and polygonal Jordan separation. The simple-polygon proof bounds the free-edge
inventory, carries one actual endpoint matching into the certified finite
exclusions, and sends the resulting phase constraints to the projected-area
obstruction. The source map in the manuscript appendix links these interfaces
and the unconditional theorem. The two example replays check local finite
data rather than the completeness of this chain.

[Demaine, Kamata and Uehara](https://doi.org/10.4230/LIPIcs.ITCS.2026.47)
established the lower bound without flipping and posed the flipping question.
The convex-piece results cited in the paper have a more restrictive piece
predicate. The four-piece construction and its attribution are taken from
the literature. The manuscript's accompanying Lean artifact verifies the
lower bound. Independent mathematical review of the manuscript is pending.
