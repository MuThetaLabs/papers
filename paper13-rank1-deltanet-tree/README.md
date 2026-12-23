# Exact Zero-Clone Speculative Trees for Gated DeltaNet via Rank-One Ancestor Logs

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25548257.svg)](https://doi.org/10.5281/zenodo.25548257)

- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab, `mtenorio@mutheta.dev`)
- **Status:** `PUBLISHED_ZENODO` (`v1.1` triple-silicon update, 2026-12-22) | `READY_FOR_ARXIV` (`cs.LG`, cross-list `cs.DC`, `cs.LO`)
- **DOI:** [https://doi.org/10.5281/zenodo.25548257](https://doi.org/10.5281/zenodo.25548257)
- **Files:** [paper13-rank1-deltanet-tree.pdf](paper13-rank1-deltanet-tree.pdf) (`13 pp`, `457,123 B`) | [main.tex](main.tex) | [references.bib](references.bib) | [arxiv_submission.tar.gz](arxiv_submission.tar.gz) (`118,857 B`, `5` files) | [lean/RankOneTree.lean](lean/RankOneTree.lean) (`18,550 B`, Apache-2.0)

## Verified summary

- **Lean `4.36.0` (`Init`-only, zero Mathlib):** `58` named declarations (`23` theorems: `14` substantive, `4` arithmetic, `5` adversarial; `0 sorry`, `0 Classical.choice`, `leanchecker -v` exit `0`, `6` rejected false claims).
- **Payload reduction (`30L, H=32, d=128`):** `63.75x` in FP32 (`1,028 B/head`; `481.875 MiB` at `N=512` vs `30,720 MiB` clone) and `127.0x` in mixed FP16 (`516 B/head`; `241.875 MiB` at `N=512`).
- **RTX 3090 `250.00 W` (`sm_86`, CUDA `13.0.1`):** `2.31x-4.73x` vs Naive Clone and `1.59x-2.39x` vs Fused Out-of-Place; runs `N=512` live (`107.02 ms` FP32 / `107.66 ms` FP16) where cloning overflows `24 GiB` VRAM; FP32 max error `8.77e-8` vs FP64; `0` spills/`0` LDL/`0` STL; `0 B` leak.
- **NVIDIA L4 (`sm_89`, 48 MiB L2, `22,563.1 MiB` VRAM):** `5.36x-11.61x` vs Naive Clone and `2.69x-5.84x` vs Fused Out-of-Place (`beam_4x4`: `1.51` vs `8.80 / 17.49 ms`; `eagle_32`: `3.27` vs `17.61 / 35.02 ms`); runs `N=512` live (`164.66 ms` FP32 / `166.94 ms` FP16) where cloning overflows VRAM; FP32 max error `8.77e-8` vs FP64; `0` spills/`0` LDL/`0` STL; `0 B` leak.
- **Apple M4 Metal (`16 GB` UMA, `0` OS swap-outs):** `3.48x-5.60x` vs Naive Clone and `1.84x-2.97x` vs Fused Out-of-Place; runs `N=128, 256, 512` live at `0` swap-outs (`1,341.3 MiB` peak RSS); FP32 max error `8.93e-8` vs FP64; `0 B` leak.

## License

Preprint: **CC BY 4.0**. Lean 4 proofs and code: **Apache License 2.0**.
