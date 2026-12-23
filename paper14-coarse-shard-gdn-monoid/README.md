# Coarse-Shard Associative Monoids for Parallel and Editable Gated DeltaNet Prefill

- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab, `mtenorio@mutheta.dev`)
- **Status:** `LIVE_ON_ZENODO` (`v1.1` triple-silicon evaluation) | `READY_FOR_ARXIV` (`cs.LG`, cross-list `cs.DC`, `cs.LO`)
- **DOI:** [https://doi.org/10.5281/zenodo.25579842](https://doi.org/10.5281/zenodo.25579842) (`10.5281/zenodo.25579842`)
- **Files:** [paper14-coarse-shard-gdn-monoid.pdf](paper14-coarse-shard-gdn-monoid.pdf) ([main.pdf](main.pdf), `13 pp`, `462,509 B`, SHA-256 `ac6c1f523ff9a36a962c03a9d77e8aba99ac97308822e89d912ada0edd18fd03`) | [main.tex](main.tex) | [references.bib](references.bib) | [arxiv_submission.tar.gz](arxiv_submission.tar.gz) (`105,324 B`, `5` files incl. `2` vector PDF figures, SHA-256 `9361bee7d0ace3509f3213d53fbc8aaee1779994690cce3959c915d5ca4c1649`) | [lean/CoarseShardMonoid.lean](lean/CoarseShardMonoid.lean) (`20,416 B`, Apache-2.0)

## Verified summary

- **Mechanized Lean `4.36.0` (`Init`-only, zero Mathlib):** `102` named declarations (`63` theorems across finite matrices, affine action, scan/editing, outputs, storage/transfer, rounding witness, and adversarial groups; `16` axiom-free theorems; axiom union `{propext, Quot.sound}`; `0` `sorry`; `0` warnings; `leanchecker -v` exit `0`; `9/9` isolated false claims rejected).
- **Operator storage (`30L, H=32, d=128, FP16` at `T=262,144`):** `4-16 MiB/layer` (`120-480 MiB` across 30L) vs `8,192 MiB/layer` (`240 GiB` across 30L) for `C=64` dense Blelloch scans (`512x-2,048x` exact reduction). Transfer: `2.44140625 ms` per `60 MiB` at binary `24 GiB/s` (`2.62144 ms` at decimal `24 GB/s`).
- **Monotonic Triple-Silicon SM-Saturation Law (`0` spills/`LDL`/`STL`/`leak`/`NaN` across all 3 NVIDIA generations; `0-ULP` `S_T` at `P=2,4`, `max_err_O=6.706e-08`):**
  - **Ada NVIDIA L4 (`sm_89`, 58 SMs, 44.8% idle at `P=1`):** two-pass overhead keeps 1-GPU at `0.73x-0.81x` (`+32%..+38%`), while analytical 4-GPU projections reach `2.91x-3.01x` and analytical single-suffix-shard estimates reach `5.87x-6.01x`.
  - **Ampere RTX 3090 `250.00 W` (`sm_86`, 82 SMs, 61.0% idle at `P=1`):** crosses `1.0x` to `1.197x` (`T=16K`) / `1.281x` (`T=4K`) on 1 GPU (`4.74x` analytical 4-GPU, `9.58x` edit est.).
  - **Blackwell RTX PRO 6000 (`sm_120`, 188 SMs, 83.0% idle at `P=1`):** surges to `1.672x` (`T=16K`) / `1.528x` (`T=4K`) / `1.279x` (`T=32K`) on 1 GPU (`6.54x` analytical 4-GPU, `13.37x` edit est.).

## Scope and limits

Single-GPU `P=8` incurs `+20%..+37%` two-pass overhead at `T=65K-262K` relative to `P=1`. Multi-GPU and edited-suffix speedups are analytical projections/estimates from measured single-GPU shard timings, not independent multi-GPU or edit wall timers. Monoid composition applies strictly within individual Gated DeltaNet layers.

## License

Preprint: **CC BY 4.0**. Lean 4 proofs and code: **Apache License 2.0**.
