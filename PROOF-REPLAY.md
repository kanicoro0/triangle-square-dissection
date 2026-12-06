# Reproduce the formal proof

Use a fresh checkout of [Lean artifact v1.0.0](https://github.com/kanicoro0/triangle-square-dissection/releases/tag/v1.0.0)
with Git, Lean 4.19.0 (see `lean-toolchain`), Python 3
and Node.js. The lock file pins the nine external packages. Run the following
from the repository root. The same commands apply to a fresh checkout of
main, using that checkout's own checksums and receipt. For the independent
run on the released proof sources, see [Issue #2](https://github.com/kanicoro0/triangle-square-dissection/issues/2) and the
[comparison of the checked snapshots](verification/README.md#independent-third-party-rebuild).

```sh
sha256sum -c --quiet SHA256SUMS
lean --version
lake --version
lake exe cache get
python3 -B verification/check-dependencies.py
test ! -e .lake/build/lib/lean/PolygonDissection.olean
test ! -d .lake/build/lib/lean/PolygonDissection
LEAN_NUM_THREADS=1 lake build +PolygonDissection
python3 -B research/geometry/port-profiles/replay/audit_public.py --check
node research/proof/paper/check-examples.mjs
```

The `test` commands check for the absence of project Lean objects after
fetching external dependency caches. Use a fresh checkout for a new
project-cold replay. If an interrupted replay resumes in the same checkout,
its locally generated objects are part of that replay. Record the interruption
and preserve its logs. The
previously fetched mathlib dependency cache may be reused with the same
toolchain and lock. See [verification records](verification/README.md) for
the actual replay environment and outcomes.

The inventory hashes 2,551 project modules plus the public root. The public
client imports only `PolygonDissection` and tests the normalized, arbitrary
scale and equal-area conclusions for both classes of pieces. It also tests
the disconnected regularization equivalence. The accepted axioms are
`propext`, `Classical.choice` and `Quot.sound`. The Node checker covers
two illustrative finite examples from the manuscript.

## Compile and verify the manuscript

Use the TeX at tag `manuscript-v1.0.5` for the [current manuscript](https://github.com/kanicoro0/triangle-square-dissection/releases/tag/manuscript-v1.0.5). The fixed proof uses tag `v1.0.0`. For a reading route through the proof, see the [audit guide](PROOF-AUDIT.md).
The earlier PDFs retain the sources at their respective tags.
Install pdfLaTeX and latexmk with the packages loaded in the preamble,
including TikZ. Run from the repository root.

```sh
export SOURCE_DATE_EPOCH=1796511600 FORCE_SOURCE_DATE=1
latexmk -pdf -interaction=nonstopmode -halt-on-error -outdir=build-manuscript research/proof/paper/triangle-square-reflections.tex
```

The published file is the approved PDF. A local build can have a different
PDF identifier despite reproducing the typeset pages.

The PDF links to Lean artifact v1.0.0. Verify the distributed PDFs and
the tree manifest from the repository root:

```sh
sha256sum -c PDF-SHA256SUMS
sha256sum -c --quiet SHA256SUMS
```

[Provenance](PROVENANCE.json) identifies the current TeX and PDF hashes.
The [v1.0.5 revision notes](MANUSCRIPT-v1.0.5.md) record the citation and publication checks. The [v1.0.4 review record](MANUSCRIPT-v1.0.4.md) documents mathematical and typesetting checks. The [verification records](verification/README.md) describe the project and third-party rebuilds.
