# Manuscript v1.0.5

This revision adds pinpoint citations, compares the proof with earlier mathematical arguments, and thanks hyperfinitism for bibliographic advice. The mathematical theorem and its Lean proof are unchanged. [Bibliographic comment](https://github.com/kanicoro0/triangle-square-dissection/issues/1#issuecomment-7416044304)

- Sections 2–4 and Appendix A cite the specific ownership and simplicity lemmas, matching diagrams, angle balance, and corner-count filters of Demaine, Kamata and Uehara.
- Section 7 compares field-linear length separation with Freiling–Rinne and Keating–King, and explains the relation of the signed-area and subdivision arguments to Kenyon–Smillie and Labbé–Rote–Ziegler.
- The Oka references and their stated scope carry over from the preceding manuscript.

The published PDF is byte-identical to the approved PDF. A clean local replay with pdfTeX 1.40.26 reproduced the rasterized pages, extracted text, and link annotations on all 21 pages. The locally rebuilt file differs in its PDF bytes. The checksums identify the distributed files. [Reproduction commands](PROOF-REPLAY.md) · [Checksums](PDF-SHA256SUMS)

The fixed proof and the project and third-party verification records remain the basis for the formal claims. [Lean artifact v1.0.0](https://github.com/kanicoro0/triangle-square-dissection/releases/tag/v1.0.0) · [Verification records](verification/README.md) · [Earlier mathematical review](MANUSCRIPT-v1.0.4.md)
