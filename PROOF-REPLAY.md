# Reproduce the formal proof

Use a fresh checkout with Git, Lean 4.19.0 (see `lean-toolchain`), Python 3
and Node.js. The lock file pins the nine external packages. Run the following
from the repository root.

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

For the manuscript install pdfLaTeX with the packages loaded in the TeX
preamble, including TikZ. Run the following command three times from
`research/proof/paper/`.

```sh
pdflatex -interaction=nonstopmode -halt-on-error triangle-square-reflections.tex
```

The PDF and its internal source links target [v1.0.0](https://github.com/kanicoro0/triangle-square-dissection/releases/tag/v1.0.0).
To verify the compiled PDF included in that release, place
`triangle-square-reflections-v1.0.0.pdf` beside the tagged `PDF-SHA256SUMS` file and run:

```sh
sha256sum -c PDF-SHA256SUMS
```

The repository manifest `SHA256SUMS` checks the tracked source files and the
PDF digest record.
