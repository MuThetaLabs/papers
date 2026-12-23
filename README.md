# MuTheta Lab Preprint Hub

**Author:** Marco P. Tenorio-Esparza ([MuTheta Lab](https://github.com/MuThetaLabs))  
**Contact:** `mtenorio@mutheta.dev` | X: [@MuTheta_x](https://x.com/MuTheta_x) | Open-Source Codec: [MuThetaLabs/mih](https://github.com/MuThetaLabs/mih)

This repository hosts complete PDFs, LaTeX sources, bibliographies, and arXiv source bundles for MuTheta Lab technical reports and research papers on sub-3-bit quantization, high-density consumer LLM serving, speculative drafting, representation alignment, KV-cache compression, sparse bidirectional distillation, zero-materialization MoE-to-Dense execution, and proof-carrying `LOP3.LUT` silicon circuits. Every manuscript includes both positive silicon receipts and explicit negative controls evaluated under fixed hardware power and zero-swap envelopes.

> **Release Policy:** **12 papers carry live permanent Zenodo DOIs** (Papers 1, 3, 4, 5, 6, 8, 9, 10, 11, 13, 14, and 15 live on Zenodo; Papers 1, 3, and 5 updated 2026-12-22: updated builds live 2026-12-22 for Papers 1, 3, and 5; unchanged live v1 for Papers 4 and 6; plus permanent DOIs for **Paper 8** [`10.5281/zenodo.25429120`], **Paper 9 v1.1b** [`10.5281/zenodo.25429173`, `14` pages, `2` inline TikZ figures, `3`-member bundle, `216` Lean `4.36.0` declarations across `8` suites, `READY_FOR_ARXIV`], **Paper 10 v1.1c** [`10.5281/zenodo.25429266`, `14` pages, `2` inline TikZ figures, `3`-member bundle, `618` constructive Lean `4.36.0` abstract specification declarations, `READY_FOR_ARXIV`], **Paper 11 v1.0** [`10.5281/zenodo.25440032`, `6` pages, `2` inline TikZ figures, `Mih` + `Haro-UMF v2` + Per-Expert Hot-Pinning], **Paper 13** [`10.5281/zenodo.25548257`], **Paper 14 v1.1** [`10.5281/zenodo.25579842`], and **Paper 15 v1.1** [`10.5281/zenodo.25579946`]). **Paper 2 (Haro Engine)** is staged here as `READY_FOR_ZENODO_UPLOAD` (DOI pending). Under arXiv's 2-paper/month quota, **Paper 5 (Splat-KV)** and **Paper 3 (Plato-Gearbox / Cardan)** hold our **December 2026 arXiv slots**, while **Papers 1, 2, 4, 6, 8, 9, 10, 11, 13, 14, and 15** queue for **2027 arXiv slots**. Copy-paste arXiv/Zenodo metadata, ASCII abstracts (`<= 1,920` chars), and full SHA-256 digests live in **[`ARXIV-ZENODO-UPLOAD-PACKET.md`](ARXIV-ZENODO-UPLOAD-PACKET.md)**.

---

## Preprint Index (13 Public Papers)

| # | Paper | Status Badges | Primary Area | Length / Figs / Tables / SHA-256 | Direct Links |
| :-: | :--- | :--- | :--- | :---: | :--- |
| **5** | [**Splat-KV (v3)**](#5-splat-kv-training-free-analytical-gaussian-mgf-kv-compression) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25069295.svg)](https://doi.org/10.5281/zenodo.25069295) · `Updated Live` · `arXiv Dec 2026 Slot 1` | `cs.LG` / `cs.CL` | `19 pp` / `4 fig, 10 tab` (`573 KB` PDF · `178.9 KB` `.tar.gz`) | [DOI](https://doi.org/10.5281/zenodo.25069295) · [PDF](paper5-splat-kv/paper5-splat-kv.pdf) · [LaTeX](paper5-splat-kv/main.tex) · [BibTeX](paper5-splat-kv/references.bib) · [Bundle](paper5-splat-kv/arxiv_submission.tar.gz) |
| **3** | [**Representation Gearboxes (v2)**](#3-representation-gearboxes-plato-gearbox--cardan) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25070646.svg)](https://doi.org/10.5281/zenodo.25070646) · `v2 Live` · `arXiv Dec 2026 Slot 2` | `cs.LG` / `cs.CL` / `cs.AI` | `25 pp` / `2 fig, 25 tab` (`523,578 B` PDF `246b4369` · `117,916 B` `.tar.gz` `8013257d`) | [DOI](https://doi.org/10.5281/zenodo.25070646) · [PDF](paper3-gearbox-platonic/paper3-gearbox-platonic.pdf) · [LaTeX](paper3-gearbox-platonic/main.tex) · [BibTeX](paper3-gearbox-platonic/references.bib) · [Bundle](paper3-gearbox-platonic/arxiv_submission.tar.gz) |
| **1** | [**MIH1 and TQT (v2)**](#1-mih1-and-tqt-zero-lut-trellis-quantization-with-mechanized-lean-4-verification) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25071077.svg)](https://doi.org/10.5281/zenodo.25071077) · `v2 Live` · `arXiv 2027 Candidate` | `cs.LG` / `cs.CL` / `cs.AR` / `cs.LO` | `13 pp` / `0 fig, 6 tab` (`331,086 B` PDF `8caf296b` · `20,834 B` `.tar.gz` `c73ba111`) | [DOI](https://doi.org/10.5281/zenodo.25071077) · [PDF](paper1-mih1-tqt/paper1-mih1-tqt.pdf) · [LaTeX](paper1-mih1-tqt/main.tex) · [BibTeX](paper1-mih1-tqt/references.bib) · [Bundle](paper1-mih1-tqt/arxiv_submission.tar.gz) |
| **8** | [**MoE-to-Dense and Its Opposite**](#8-moe-to-dense-and-its-opposite) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25429120.svg)](https://doi.org/10.5281/zenodo.25429120) · `Zenodo LIVE` · `arXiv 2027 Candidate` | `cs.DC` / `cs.PF` / `cs.AR` / `cs.LO` | `17 pp` / `2 fig, 9 tab` (`394,371 B` PDF `b538a818` · `30,296 B` `.tar.gz` `b46cbb6e`) | [DOI](https://doi.org/10.5281/zenodo.25429120) · [PDF](paper8-moe2dense-and-opposite/paper8-moe2dense-and-opposite.pdf) · [LaTeX](paper8-moe2dense-and-opposite/main.tex) · [BibTeX](paper8-moe2dense-and-opposite/references.bib) · [Bundle](paper8-moe2dense-and-opposite/arxiv_submission.tar.gz) |
| **9** | [**Mechanized Lean 4 Specs for `LOP3.LUT` & `LUT3` RTL (v1.1b)**](#9-mechanized-lean-4-specifications-for-zero-vram-gpu-bitwise-kernels-and-synthesizable-lut3-rtl) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25429173.svg)](https://doi.org/10.5281/zenodo.25429173) · `Zenodo LIVE` · `v1.1b READY_FOR_ARXIV` | `cs.AR` / `cs.PL` / `cs.DC` / `cs.LO` | `14 pp` / `2 TikZ fig, 6 tab` (`471,942 B` PDF `5efa20a3` · `26,338 B` `.tar.gz` `85d2876c`) | [DOI](https://doi.org/10.5281/zenodo.25429173) · [PDF](paper9-lop3-proof-carrying-silicon/paper9-lop3-proof-carrying-silicon.pdf) · [LaTeX](paper9-lop3-proof-carrying-silicon/main.tex) · [BibTeX](paper9-lop3-proof-carrying-silicon/references.bib) · [Bundle](paper9-lop3-proof-carrying-silicon/arxiv_submission.tar.gz) |
| **10** | [**Bounded-Depth `O(log_16 L)` Screening & `Haro-Pinball` (v1.1c)**](#10-bounded-depth-o-log_16-l-context-screening-and-lock-free-on-gpu-particle-scheduling) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25429266.svg)](https://doi.org/10.5281/zenodo.25429266) · `Zenodo LIVE` · `v1.1c READY_FOR_ARXIV` | `cs.DC` / `cs.LG` / `cs.LO` | `14 pp` / `2 TikZ fig, 5 tab` (`479,126 B` PDF `1b3374b8` · `25,515 B` `.tar.gz` `cb8bd106`) | [DOI](https://doi.org/10.5281/zenodo.25429266) · [PDF](paper10-haro-pinball-o1-decode/paper10-haro-pinball-o1-decode.pdf) · [LaTeX](paper10-haro-pinball-o1-decode/main.tex) · [BibTeX](paper10-haro-pinball-o1-decode/references.bib) · [Bundle](paper10-haro-pinball-o1-decode/arxiv_submission.tar.gz) |
| **11** | [**`Mih` + `Haro-UMF v2` + Per-Expert Hot-Pinning (v1.0)**](#11-eliminating-pcie-offload-bottlenecks-on-80-w-consumer-gpus) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25440032.svg)](https://doi.org/10.5281/zenodo.25440032) · `Zenodo LIVE` · `arXiv 2027 Candidate` | `cs.AR` / `cs.DC` / `cs.LG` | `6 pp` / `2 TikZ fig, 2 tab` (`297,187 B` PDF `390ecbb2` · `8,992 B` `.tar.gz` `af7df1e5`) | [DOI](https://doi.org/10.5281/zenodo.25440032) · [PDF](paper11-haro-umf-hotpin/paper11-haro-umf-hotpin.pdf) · [LaTeX](paper11-haro-umf-hotpin/main.tex) · [Bundle](paper11-haro-umf-hotpin/arxiv_submission.tar.gz) |
| **2** | [**Haro Engine**](#2-haro-engine-high-density-multi-million-token-serving-across-five-silicon-tiers) | `Ready for Zenodo DOI` · `arXiv 2027 Candidate` | `cs.DC` / `cs.PF` / `cs.LG` / `cs.CL` | `12 pp` / `2 fig, 6 tab` (`446 KB` PDF · `112.0 KB` `.tar.gz`) | [PDF](paper2-haro-pure-vram/paper2-haro-pure-vram.pdf) · [LaTeX](paper2-haro-pure-vram/main.tex) · [BibTeX](paper2-haro-pure-vram/references.bib) · [Bundle](paper2-haro-pure-vram/arxiv_submission.tar.gz) |
| **4** | [**Vortex-D / Eolo**](#4-vortex-d--eolo-hybrid-state-parallel-tree-diffusion-drafting) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25072633.svg)](https://doi.org/10.5281/zenodo.25072633) · `arXiv 2027 Candidate` | `cs.CL` / `cs.LG` / `cs.DC` | `11 pp` / `0 fig, 11 tab` (`325 KB` PDF · `18.9 KB` `.tar.gz`) | [DOI](https://doi.org/10.5281/zenodo.25072633) · [PDF](paper4-vortex-d/paper4-vortex-d.pdf) · [LaTeX](paper4-vortex-d/main.tex) · [BibTeX](paper4-vortex-d/references.bib) · [Bundle](paper4-vortex-d/arxiv_submission.tar.gz) |
| **6** | [**BiCore**](#6-bicore-bidirectional-intersecting-weight-distillation) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25072700.svg)](https://doi.org/10.5281/zenodo.25072700) · `arXiv 2027 Candidate` | `cs.LG` / `cs.CL` | `7 pp` / `0 fig, 4 tab` (`309 KB` PDF · `10.8 KB` `.tar.gz`) | [DOI](https://doi.org/10.5281/zenodo.25072700) · [PDF](paper6-bicore/paper6-bicore.pdf) · [LaTeX](paper6-bicore/main.tex) · [BibTeX](paper6-bicore/references.bib) · [Bundle](paper6-bicore/arxiv_submission.tar.gz) |
| **13** | [**Rank-One Ancestor State Logs for Gated DeltaNet Trees**](#13-exact-zero-clone-speculative-trees-for-gated-deltanet-via-rank-one-ancestor-logs) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25548257.svg)](https://doi.org/10.5281/zenodo.25548257) · `Zenodo LIVE` · `READY_FOR_ARXIV` | `cs.LG` / `cs.DC` / `cs.LO` | `12 pp` / `2 fig, 4 tab` (`444,391 B` PDF `7965243f` · `116,556 B` `.tar.gz` `533b8834`) | [PDF](paper13-rank1-deltanet-tree/paper13-rank1-deltanet-tree.pdf) · [LaTeX](paper13-rank1-deltanet-tree/main.tex) · [BibTeX](paper13-rank1-deltanet-tree/references.bib) · [Bundle](paper13-rank1-deltanet-tree/arxiv_submission.tar.gz) · [Lean](paper13-rank1-deltanet-tree/lean/RankOneTree.lean) |
| **14** | [**Coarse-Shard Associative Monoids for Gated DeltaNet Prefill**](#14-coarse-shard-associative-monoids-for-parallel-and-editable-gated-deltanet-prefill) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25579842.svg)](https://doi.org/10.5281/zenodo.25579842) · `LIVE_ON_ZENODO` · `READY_FOR_ARXIV` | `cs.LG` / `cs.DC` / `cs.LO` | `13 pp` / `2 fig, 6 tab` (`462,509 B` PDF `ac6c1f52` · `105,324 B` `.tar.gz` `9361bee7`) | [DOI](https://doi.org/10.5281/zenodo.25579842) · [PDF](paper14-coarse-shard-gdn-monoid/paper14-coarse-shard-gdn-monoid.pdf) · [LaTeX](paper14-coarse-shard-gdn-monoid/main.tex) · [BibTeX](paper14-coarse-shard-gdn-monoid/references.bib) · [Bundle](paper14-coarse-shard-gdn-monoid/arxiv_submission.tar.gz) · [Lean](paper14-coarse-shard-gdn-monoid/lean/CoarseShardMonoid.lean) |
| **15** | [**Hessian-Weighted Active-Subspace MoE & Sub-2-Bit `LOP3.LUT` Residuals (v1.1)**](#15-hessian-weighted-active-subspace-clustering-and-sub-2-bit-lop3lut-residual-coding-for-mixture-of-experts-compression) | [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25579946.svg)](https://doi.org/10.5281/zenodo.25579946) · `LIVE_ON_ZENODO` · `READY_FOR_ARXIV` | `cs.LG` / `cs.AR` / `cs.LO` | `13 pp` / `2 fig, 8 tab` (`454,309 B` PDF `24920197` · `102,826 B` `.tar.gz` `1c499a61`) | [DOI](https://doi.org/10.5281/zenodo.25579946) · [PDF](paper15-hessian-subspace-moe/paper15-hessian-subspace-moe.pdf) · [LaTeX](paper15-hessian-subspace-moe/main.tex) · [BibTeX](paper15-hessian-subspace-moe/references.bib) · [Bundle](paper15-hessian-subspace-moe/arxiv_submission.tar.gz) · [Lean](paper15-hessian-subspace-moe/lean/HessianSubspaceMoE.lean) |

---

## 1. MIH1 and TQT: Zero-LUT Trellis Quantization with Mechanized Lean 4 Verification

- **Full Title:** MIH1 and TQT: Zero-LUT Trellis Quantization with Mechanized Lean 4 Verification Across 35B to 1.1T MoE Models
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25071077.svg)](https://doi.org/10.5281/zenodo.25071077) | `arXiv Jan/Feb 2027 Candidate` (`cs.LG`, cross-list `cs.CL`, `cs.AR`, `cs.LO`)
- **DOI:** [https://doi.org/10.5281/zenodo.25071077](https://doi.org/10.5281/zenodo.25071077)
- **Files:** [paper1-mih1-tqt/paper1-mih1-tqt.pdf](paper1-mih1-tqt/paper1-mih1-tqt.pdf) ([main.pdf](paper1-mih1-tqt/main.pdf)) | [main.tex](paper1-mih1-tqt/main.tex) | [references.bib](paper1-mih1-tqt/references.bib) | [arxiv_submission.tar.gz](paper1-mih1-tqt/arxiv_submission.tar.gz) | Code: [MuThetaLabs/mih](https://github.com/MuThetaLabs/mih)

**Summary:** TQT (table-free trellis quantization) and the MIH1 progressive binary container decode 2.125-bpw routed MoE weights and 4-bit KV caches strictly in ALU registers without lookup tables, eliminating cold-DRAM cache thrashing while locking non-routed spines and vision towers in untouched BF16/FP16. Every core decode specification, finite-scale clamp, and fused-GEMV duality lemma is formally machine-checked in Lean 4.36.0 with zero `sorry` and standard axioms only.

**Headline Verified Numbers:**
- **Formal verification:** `24/24` stated theorems (`65` lemmas, `0 sorry`, standard axioms only) under Lean 4.36.0 + Mathlib.
- **Universal 31.4x scaling law:** Identical rate-distortion within `0.01 dB` (`11.03-11.04 dB` base; `29.05-29.06 dB` with `RES3-LM`) across 35B Qwen4 (BF16), 321B GLM-5.3-Flash (FP8), 544B/552B DeepSeek-V4.1-Flash (MXFP4), and 1.1T Amazon-FMR/Ergo (MXFP4).
- **Fidelity and public quality:** Against the exact `60 GiB` BF16 model, unadapted `7.97 GiB` `Mih-4.1 Pro` has exact KL `0.0359` (`16.25 GiB` `UD-IQ4_XS`: `0.0512`). Public quality evaluation in progress (MATH-500, AIME 2025, BFCL v4 AST, RULER 64K/128K, MMMU, OCRBench v2 against a matching BF16 reference); table populates on v1.0 tag.
- **Zero-LUT cold-DRAM proof & negative control:** A 64 KiB codebook LUT beats ALU `1.52x` in an L2-hot microbench yet regresses `-21%` to `-38%` under real 40-layer 7.97 GiB streaming (vs `71.82 tok/s` zero-LUT edits on M4), directly paralleling independent full-model kernel benchmarking (`FastKernels`); block-64 Hadamard residual rotations yield `+0.00 dB` SQNR and hurt vision KL.

```bibtex
@misc{tenorio2026mih1tqt,
  title        = {MIH1 and TQT: Zero-LUT Trellis Quantization with Mechanized Lean 4 Verification Across 35B to 1.1T MoE Models},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.25071077},
  url          = {https://doi.org/10.5281/zenodo.25071077}
}
```

---

## 2. Haro Engine: High-Density Multi-Million-Token Serving Across Five Silicon Tiers

- **Full Title:** Haro Engine: High-Density Multi-Million-Token Serving Across Five Silicon Tiers with Deferred-Commit SealKV, Native Splat-KV, and Tiered KV Paging
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** `Ready for Zenodo DOI #6` | `arXiv Jan/Feb 2027 Candidate` (`cs.DC`, cross-list `cs.PF`, `cs.LG`, `cs.CL`)
- **Files:** [paper2-haro-pure-vram/paper2-haro-pure-vram.pdf](paper2-haro-pure-vram/paper2-haro-pure-vram.pdf) ([main.pdf](paper2-haro-pure-vram/main.pdf)) | [main.tex](paper2-haro-pure-vram/main.tex) | [references.bib](paper2-haro-pure-vram/references.bib) | [arxiv_submission.tar.gz](paper2-haro-pure-vram/arxiv_submission.tar.gz) (`2` vector PDF figures)

**Summary:** Haro Engine is a high-density CUDA and Apple Metal inference runtime unifying deferred-commit SealKV B=64 trellis KV compression, warp-level register-only LSA-32 +/-1 neighbor-page halos, native GPU Gaussian Splat-KV attention, PCIe Gen4 Splat-Page-Router DMA paging, zero-LUT 1.729-bpw 5-trit/byte arithmetic expert kernels, wide Suffix-AIMD verification, and asynchronous Tiered KV Paging with Ping-Pong Prefetch across five silicon tiers under strict power and zero-swap envelopes.

**Headline Verified Numbers:**
- **80.000 W 16 GB Laptop RTX 4090 (`<= 79 C`, `0` WDDM):** **`1,234.0 tok/s` (`15.43 tok/s/W`, `3.73x`, `100%` wide accept, `0` rewinds, `0.00 ms` novel overhead)**; `40/40L` `C=16`, `C=12` `251.9 agg / 341.6 sum`, `1.25M` pure-VRAM-KV, and Native Vision (BF16) on (`160.8 ms` turn-2 TTFT, `2.07 GiB` free).
- **250.00 W 24 GB RTX 3090 (`<= 71 C`, `0` Xids):** Pure-VRAM **`C=96` (`96/96`, `0` bleed, `524.2 sum` / `318.6 agg`; peak `609.8` @ `C=72`)**, **`1,241.1 tok/s` Base refactor**, **`4.00M` filled live `Splat-Page-Router` (`138.83 tok/s` decode / `3,882` prefill / `14.2 GiB` VRAM, `9.94 GiB` free)**, native CUDA `Splat-KV` `20.00M` pure-VRAM fit, standalone PCIe Gen4 DMA up to `10.00M` tokens with KV pages kept in host RAM (`4,883x` PCIe cut), zero-LUT `1.729 bpw` 5-trit/byte ALU (`-1.484 GiB`, `0` spills; explicitly documenting PTQ `-4.8 dB` SQNR needing ternary QAT), and `180.0x` `2x256K` Tiered KV Paging.
- **RTX PRO 6000 Blackwell 96 GB (`sm_120`, 100% VRAM):** **`571.0` / `453.0` tok/s repeat-stable speculative decode** (`MIH1 Base` / `Mih-4.1 Daily`; plain greedy `239.7` / `200.2`), exact against plain greedy decoding on `12/12` probes of `512` tokens (text-only; the Blackwell native-vision gate is pending), `1,502` sustained / `3,960` peak Base (`3,882` Daily), **`C=256` `0` bleed (`565.8 agg @ C=192`; `808.6 @ C=64`)**, and **`8.39M` pure-VRAM engine & `96.00M` standalone `Splat-KV` kernel (`86.95 GiB`, `0` OOM)**.
- **16 GB Mac Mini M4 (`0` OS swap-outs) & 125.00 W 12 GB RTX 2060:** M4 runs native Metal `Splat-KV` to **`1.00M` live filled context (`23.90 tok/s`, `10.8 GiB`, `0` swaps)** and **`2.50M` pure-Metal allocation (`0` swaps)** alongside `C=12` (`108.2 sum`, `0` swaps), `88.6 tok/s @ T=256`, and Native Vision (BF16) on (`10.45x` TTFT); RTX 2060 hits GPU-native LSA-PCA (`0` CPU fallback), `250K` context, and Native Vision (BF16) on.

```bibtex
@misc{tenorio2026haro,
  title        = {Haro Engine: High-Density Multi-Million-Token Serving Across Five Silicon Tiers with Deferred-Commit SealKV, Native Splat-KV, and Tiered KV Paging},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  howpublished = {MuTheta Lab Preprint (Ready for Zenodo DOI #6; arXiv Jan/Feb 2027 Candidate)},
  url          = {https://github.com/MuThetaLabs/papers}
}
```

---

## 3. Representation Gearboxes (Plato-Gearbox / Cardan)

- **Full Title:** Representation Gearboxes: Cross-Architecture MoE Routing Shafts, Circuit-Aware VRAM Pinning, Upgrade Porting, and Automatic Transmission Across Model Families
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25070646.svg)](https://doi.org/10.5281/zenodo.25070646) | `arXiv Dec 2026 Slot 2` (`cs.LG`, cross-list `cs.CL`, `cs.AI`)
- **DOI:** [https://doi.org/10.5281/zenodo.25070646](https://doi.org/10.5281/zenodo.25070646)
- **Files:** [paper3-gearbox-platonic/paper3-gearbox-platonic.pdf](paper3-gearbox-platonic/paper3-gearbox-platonic.pdf) ([main.pdf](paper3-gearbox-platonic/main.pdf)) | [main.tex](paper3-gearbox-platonic/main.tex) | [references.bib](paper3-gearbox-platonic/references.bib) | [arxiv_submission.tar.gz](paper3-gearbox-platonic/arxiv_submission.tar.gz)

**Summary:** We prove empirically with paired placebo and shuffled-shaft controls that load-bearing reasoning pathways in sparse MoE and dense LLMs remain conserved across quantization precisions, CUDA-to-Metal runtimes, and distinct model families. Building on these shafts, Representation Gearboxes use norm-preserving orthogonal operators and entropy-gated clutches to cut tight-VRAM latency, accelerate prefill without training, port small-model upgrades onto frozen 8B targets, and shift compute mid-sentence.

**Headline Verified Numbers:**
- **Cross-arch MoE shaft & VRAM pinning:** `0.9916` cross-pack routing cosine; `8.88x` CUDA-to-Metal enrichment with exact L19 Rank `#1/#2/#3` match; `-3.00` knockout triggers `6.73x` (RTX 3090, `p=0.00443`) and `4.49x` (Mac Mini M4) collapse while blind `+0.30` boosts fail placebo (`p=1.0`); pinning 128 experts at `0.0 MiB` overhead cuts tight-VRAM wall time `-20.3%` (3090) and lifts VRAM hit rate `+52.9%` relative (80 W Laptop 4090).
- **Orthogonal gearboxes & early-exit prefill:** Orthogonal shafts keep CKA `>= 0.997` where matched rank-16 LoRA drifts to `0.851`, and lower held-out validation NLL against shuffled and random controls (`0.2465` vs at best `0.336`); their task pass rate is not a significant gain (exact McNemar `p = 0.50`), so we make no accuracy claim. Zero-training `1.7B -> 8B` early-exit prefill delivers `1.82x-1.87x` speedup across `1K-8K` tokens (`76.95-78.05%` Top-1 agreement vs `64.69%` for the 1.7B alone); spherical retraction transfers unhinted skills zero-shot (`-1.32 NLL`, `3.75x` PPL drop).
- **Zero-Big-Training Upgrade Porting (8B & 35B Hybrid MoE), Cross-Modal Speech Gearbox, & Automatic Transmission:** Porting a `0.6B` adaptation reduces frozen `8B` eval PPL `76.82 -> 34.27` (`-55.4%`); across the shared `248K` vocab, zero-FLOP Stiefel porting onto frozen `35B` hybrid MoE cuts PPL `-38.5%` (`49.80 -> 30.62`, `96.31%` WT2 Top-1, `3.51x` better than Random Ortho, 4-stream `mHC` `cos 0.80-0.93`, `0%` greedy schema boundary). Across speech-to-text, a frozen `Whisper-small -> Qwen3-1.7B` Stiefel Gearbox hits `0.9556` cos and `37.6% R@1 / 66.7% R@5` (`2.49x` over exploding Ridge). Mid-sentence Automatic Transmission hits `100.0%` Top-1 saving `54.19%` of 8B calls and scales to frozen `Qwen4-35B-A3B` (`4.014x` live speedup saving `91.38%` of 35B calls at 100% Code & Prose parity).
- **Explicit negative closures:** Negative closures on online zero-init reverse-gear synchromesh clutches (`+0.0000 tau`), blind additive logit boosting (`p=1.0`), and unconstrained multi-layer Ridge spectral blowup (`17.08 NLL`).

```bibtex
@misc{tenorio2026gearboxes,
  title        = {Representation Gearboxes: Cross-Architecture MoE Routing Shafts, Circuit-Aware VRAM Pinning, Upgrade Porting, and Automatic Transmission Across Model Families},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.25070646},
  url          = {https://doi.org/10.5281/zenodo.25070646}
}
```

---

## 4. Vortex-D / Eolo: Hybrid-State Parallel Tree-Diffusion Drafting

- **Full Title:** Vortex-D / Eolo: Hybrid-State Parallel Tree-Diffusion Drafting for Linear-Recurrent and Attention MoE Models
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25072633.svg)](https://doi.org/10.5281/zenodo.25072633) | `arXiv Jan/Feb 2027 Candidate` (`cs.CL`, cross-list `cs.LG`, `cs.DC`)
- **DOI:** [https://doi.org/10.5281/zenodo.25072633](https://doi.org/10.5281/zenodo.25072633) (Concept DOI: `10.5281/zenodo.25072632`)
- **Files:** [paper4-vortex-d/paper4-vortex-d.pdf](paper4-vortex-d/paper4-vortex-d.pdf) ([main.pdf](paper4-vortex-d/main.pdf)) | [main.tex](paper4-vortex-d/main.tex) | [references.bib](paper4-vortex-d/references.bib) | [arxiv_submission.tar.gz](paper4-vortex-d/arxiv_submission.tar.gz)

**Summary:** After falsifying in-trunk block-diffusion LoRA adaptation on hybrid linear-recurrent and sparse-attention MoE models, we introduce Vortex-D / Eolo, a compact 193.7 MiB external parallel tree-diffusion drafter packaged in the VXDF v5 container with zero vocabulary selector codebooks and 0% OOV. Pairing the same 193.7 MiB trunk with optimal best-first tree verification, zero-weight attention-pointer copy teleportation, and Monte Carlo SMC trees sets lossless acceptance records while beating 514-610 MiB DFlash2 live across CUDA and Apple Metal.

**Headline Verified Numbers:**
- **Compact footprint & speed:** `193.67 MiB` mixed `Q4/Q8` VXDF v5 (`2.65x` smaller than 514 MiB DFlash2+Selector, `0 B` extra shared 248,320 `lm_head`, `0.00%` OOV), running `1.804 ms` Hybrid FP8 (`2.26x` faster than DFlash2's `4.070 ms`) with `0.0` CUDA-graph diff.
- **Lossless acceptance records:** `tau=3.4732` BF16 on 48 disjoint prompts (`48/48` lossless, `+0.2164` over DFlash2), rising to `tau=3.9285` (`4.93 tok/verify`, `+21.1%` vs DFlash2, `60/60` exact lossless) on the identical 193.7 MiB weights via Attention-Pointer Copy + Engram + `T=32` MC-SMC trees.
- **Live 3-tier silicon serving:** Beats 610 MiB DFlash2 live on BOTH tiers on a 250.00 W RTX 3090 (`354.8` Base mean, `402.8` edit, `824.7` `C=32` sum, `-363 MiB` VRAM) AND on an 80.00 W Laptop RTX 4090 (`207.2` Base / `30.7` Daily, `1.25 ms` FP16-Act TC `cos=0.999999`, `276.8` T2 live SSE, `502.0` `C=8` steady, `0` WDDM), and runs natively on 16 GB Apple M4 Metal (`-310 MiB` RAM, `0` swaps) with `+0 B` `CopyPtr + Engram T=16` hitting `48.84 tok/s` (`+33.5%`) edit, `56.83` `C=4` sum (`85.6%` Zero-FLOP), and `26.80 tok/s` Vision.
- **Falsification:** In-trunk QSA block-diffusion LoRA lowers masked CE `8.86 -> 5.75` yet leaves 1-step Top-1 stuck at `12.50%` and degrades causal prefix fidelity to `85.63%`.

```bibtex
@misc{tenorio2026vortexd,
  title        = {Vortex-D / Eolo: Hybrid-State Parallel Tree-Diffusion Drafting for Linear-Recurrent and Attention MoE Models},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.25072633},
  url          = {https://doi.org/10.5281/zenodo.25072633}
}
```

---

## 5. Splat-KV: Training-Free Analytical Gaussian MGF KV Compression

- **Full Title:** Splat-KV: Training-Free Long-Context KV Cache Compression via Analytical Gaussian Moment-Generating Functions and Salient Point-Splat Hybrids
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25069295.svg)](https://doi.org/10.5281/zenodo.25069295) | `arXiv Dec 2026 Slot 1` (`cs.LG`, cross-list `cs.CL`)
- **DOI:** [https://doi.org/10.5281/zenodo.25069295](https://doi.org/10.5281/zenodo.25069295)
- **Files:** [paper5-splat-kv/paper5-splat-kv.pdf](paper5-splat-kv/paper5-splat-kv.pdf) ([main.pdf](paper5-splat-kv/main.pdf)) | [main.tex](paper5-splat-kv/main.tex) | [references.bib](paper5-splat-kv/references.bib) | [arxiv_submission.tar.gz](paper5-splat-kv/arxiv_submission.tar.gz)

**Summary:** Splat-KV represents cold Transformer KV clusters as diagonal anisotropic Gaussian splats and evaluates closed-form expected softmax attention logits through the analytical Gaussian Moment-Generating Function (MGF), directly correcting the Jensen gap of mean pooling with zero training and zero learned parameters. Pairing zero-query-peeking global novelty-norm Salient Point-Splats with 16x Gaussian background splats keeps long-context perplexity close to exact attention at 5.0x total KV memory compression. Public long-context evaluation (RULER 64K/128K) is in progress.

**Headline Verified Numbers:**
- **Dense 36-layer `Qwen3-8B` 8K-64K scaling:** Keeping `8%` global novelty-norm salient keys exact over `16x` Splat-KV cuts 64K GPU KV `9,000 -> 1,795 MiB (-80.1%)` and peak VRAM `24.57 -> 17.08 GiB` (`-7.49 GiB` at `17.0%` effective KV). At `12%` salience (`20.6%` effective KV at 64K), Splat-KV has lower perplexity than uniform pooling at all four lengths (`8K`, `16K`, `32K`, `64K`).
- **Hybrid 30-GDN + 10-QSA `Qwen4-35B-A3B` 8K-64K scaling:** Keeping the 30 linear-recurrent GDN layers exact O(1) and compressing the 10 full-attention QSA layers, `Arm3` lowers `8K` NLL by `0.0661` purely from MGF and keeps `100.0%` Top-1 agreement across `16K-64K`, shrinking 64K QSA GPU KV `1,312.0 -> 311.0 MiB (-1.00 GiB)` while explicitly showing exact GDN recurrence saturates both salient arms at `16K-64K`.
- **128K YaRN, Native CUDA 4M/20M & Metal 1M/2.5M, 96M Kernel, Stiefel-MoDA, & Barnes-Hut `O(log N)` (v2):** Stacking calibrated damped-MGF with `TQT-KV4` reaches `15.83x` at `32K` and `22.01x` at `128K` YaRN (`19.33 -> 0.878 GB`, `3.99x` lower KL, `8.27x` lower PPL vs Uniform); `Splat-Batch` packs `8.39M` concurrent tokens into `13.4-13.9 GB` and compresses 1-hour video `63.1x` (`0.60 GB`, `1.000` cos); zero-training `Stiefel-MoDA` lifts cross-layer cos `104x` K / `950x` V to beat single-layer `Splat-KV`; native CUDA reaches `20.00M` pure-VRAM fit, live `4.00M` decode at `138.83 tok/s` (`7.12x`), `10.00M` standalone DMA with KV pages in host RAM (`4,883x` PCIe cut), and `96.00M` standalone Blackwell kernel (`86.95 GiB`); native Metal hits `1.00M` filled (`23.90 tok/s`) & `2.50M` pure-Metal (`0` swaps) on 16 GB Apple M4; and `Fourier-RoPE` + `Barnes-Hut O(log N)` Splat-Tree cuts `10M` scan latency `4.63x` (`21.16 -> 4.57 ms`; `2.42x` @ `4M`, `0.9946` cos).
- **End-to-end 8K fidelity & explicit negative controls:** At `4x` pure compression on 8K Qwen3-8B, Clustered Splat-KV cuts PPL `5.522 -> 2.826` (`-2.70` vs Uniform, `-1.36` pure MGF, `78.12%` Top-1) and lifts `16x` cosine to `0.8973`. Negative controls: pure un-augmented `16x` splatting and local-window outlier scoring both lose exact retrieval of planted keys, so global novelty-norm salience is required.

```bibtex
@misc{tenorio2026splatkv,
  title        = {Splat-KV: Training-Free Long-Context KV Cache Compression via Analytical Gaussian Moment-Generating Functions and Salient Point-Splat Hybrids},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.25069295},
  url          = {https://doi.org/10.5281/zenodo.25069295}
}
```

---

## 6. BiCore: Bidirectional Intersecting-Weight Distillation

- **Full Title:** BiCore: Bidirectional Intersecting-Weight Distillation (`S_fwd intersect S_rev`) for Retention-Preserving Reverse-Consistent Language Model Adaptation
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25072700.svg)](https://doi.org/10.5281/zenodo.25072700) | `arXiv Jan/Feb 2027 Candidate` (`cs.LG`, cross-list `cs.CL`)
- **DOI:** [https://doi.org/10.5281/zenodo.25072700](https://doi.org/10.5281/zenodo.25072700) (Concept DOI: `10.5281/zenodo.25072699`)
- **Files:** [paper6-bicore/paper6-bicore.pdf](paper6-bicore/paper6-bicore.pdf) ([main.pdf](paper6-bicore/main.pdf)) | [main.tex](paper6-bicore/main.tex) | [references.bib](paper6-bicore/references.bib) | [arxiv_submission.tar.gz](paper6-bicore/arxiv_submission.tar.gz)

**Summary:** BiCore profiles per-row gradient sensitivity independently for forward generation (`X -> Y`) and reverse prompt reconstruction (`Y -> X`), isolating the compact intersecting weight core active in both directions. Restricting bidirectional distillation strictly to this 12% intersecting core cuts reverse prompt-reconstruction NLL by 8.21x in perplexity terms while improving general-text retention NLL.

**Headline Verified Numbers:**
- **Compact bidirectional core:** Across `344,064` linear rows of Qwen3-1.7B, forward and reverse sensitivities correlate at `r = 0.4055` with `22.94%` top-12% Jaccard overlap (`3.59x` above chance) while differing from forward-only rows on `47.4%` of entries.
- **12% sweet spot:** Updating strictly the `12%` intersecting core (`41,288` rows) cuts Forward NLL `0.6594 -> 0.1665` (beating 12% Random `0.1936`), collapses Reverse NLL `2.9431 -> 0.8381` (`8.21x` PPL reduction vs base; `6.90x` vs Forward-Only `2.7697`), and improves general retention NLL `1.9172 -> 1.6424` (`-0.2748`).
- **Joint causal control & 2% sparsity floor:** Forward-Only tuning on the exact same `12%` intersection leaves Reverse NLL at `2.7277`, proving both the mask and bidirectional loss are required. Shrinking to a `2%` intersecting mask still beats `5%` Random Bidirectional (Forward `0.5029` vs `0.5146`) and `5%` Forward-Only (Reverse `2.3549` vs `2.9042`) at `2.5x` fewer tuned rows while revealing mild retention drift (`+0.1134`) and unchanged discrete greedy task pass (`15/32`) under 48-transcript budgets.

```bibtex
@misc{tenorio2026bicore,
  title        = {BiCore: Bidirectional Intersecting-Weight Distillation (S_fwd intersect S_rev) for Retention-Preserving Reverse-Consistent Language Model Adaptation},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.25072700},
  url          = {https://doi.org/10.5281/zenodo.25072700}
}
```

---

## 8. MoE-to-Dense and Its Opposite

- **Full Title:** MoE-to-Dense and Its Opposite: Zero-Materialization Quantized MMA, MVCC Cross-Stream Page Coalescing, Activation-Shipping Crossover Bounds, and Billion-Token Working Memory
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25429120.svg)](https://doi.org/10.5281/zenodo.25429120) | `arXiv 2027 Candidate` (`cs.DC`, cross-list `cs.PF`, `cs.AR`, `cs.LO`)
- **DOI:** [https://doi.org/10.5281/zenodo.25429120](https://doi.org/10.5281/zenodo.25429120)
- **Files:** [paper8-moe2dense-and-opposite/paper8-moe2dense-and-opposite.pdf](paper8-moe2dense-and-opposite/paper8-moe2dense-and-opposite.pdf) (`17 pp`, `394,371 B`, SHA-256 `b538a81880095f883e124e4ba425ce43fc3116844c3d248a5c684c093b5dbca7`) | [main.tex](paper8-moe2dense-and-opposite/main.tex) | [references.bib](paper8-moe2dense-and-opposite/references.bib) | [arxiv_submission.tar.gz](paper8-moe2dense-and-opposite/arxiv_submission.tar.gz) (`30,296 B`, SHA-256 `b46cbb6e2bc85257bf1ba405e9b9e1d9640ddef1d44e25ad28c5681ab5457234`)

**Summary:** Measures complementary sparse Mixture-of-Experts regimes: zero-materialization `Mih-MMA v2/v3` quantized tensor execution, MVCC origin-key KV page coalescing (`1,668.04 GiB` saved), upstream `llama.cpp` `-cts q8_0` GDN recurrent-state compaction (`3.765x`, doubling `C=32 -> C=64` on a `250 W` RTX 3090), machine-checked Lean `4.36.0` activation-shipping crossover bounds (`m < 3fw / (2a)`), and simultaneous two-tier billion-token host DRAM (`42.477 GB`).

```bibtex
@misc{tenorio2026moe2dense,
  title        = {MoE-to-Dense and Its Opposite: Zero-Materialization Quantized MMA, MVCC Cross-Stream Page Coalescing, Activation-Shipping Crossover Bounds, and Billion-Token Working Memory},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.25429120},
  url          = {https://doi.org/10.5281/zenodo.25429120}
}
```

---

## 9. Mechanized Lean 4 Specifications for Zero-VRAM GPU Bitwise Kernels and Synthesizable LUT3 RTL

- **Full Title:** Mechanized Lean 4 Specifications for Zero-VRAM GPU Bitwise Kernels and Synthesizable `LUT3` RTL (`v1.1b`)
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25429173.svg)](https://doi.org/10.5281/zenodo.25429173) | `v1.1b READY_FOR_ARXIV` (`cs.AR`, cross-list `cs.PL`, `cs.DC`, `cs.LO`)
- **DOI:** [https://doi.org/10.5281/zenodo.25429173](https://doi.org/10.5281/zenodo.25429173)
- **Files:** [paper9-lop3-proof-carrying-silicon/paper9-lop3-proof-carrying-silicon.pdf](paper9-lop3-proof-carrying-silicon/paper9-lop3-proof-carrying-silicon.pdf) ([main.pdf](paper9-lop3-proof-carrying-silicon/main.pdf), `14 pp`, `471,942 B`, SHA-256 `5efa20a3bb5932d013492da3fc9de376ccf6c28208c97b741ddc74374e40544e`) | [main.tex](paper9-lop3-proof-carrying-silicon/main.tex) | [references.bib](paper9-lop3-proof-carrying-silicon/references.bib) | [arxiv_submission.tar.gz](paper9-lop3-proof-carrying-silicon/arxiv_submission.tar.gz) (`26,338 B`, `3` members, `2` inline pure-TikZ vector figures, SHA-256 `85d2876cbe9c05505ad3483eaa7edeae3bbf78d63a5476dc6d92b8e0673fd18a`)

**Summary:** Presents a mechanized Lean `4.36.0` specification suite (`216` machine-checked declarations across eight suites: `128` positive + `88` inverted negative checks, zero `sorry`, standard axioms only, `100%` `leanchecker -v` replayed, explicit TCB) modeling nine canonical three-input Boolean opcodes across NVIDIA PTX `LOP3.LUT`, Apple Metal (`metal::bitselect`), ARM64 NEON (`vbslq_u32`), and synthesizable FPGA `LUT3`/`LUT6` Verilog RTL, paired with a 32-bit aligned multi-target prototype emitter (`100,000` vectors = `9.6M` bits, `0` mismatches) and hand-integrated serving kernels inside Haro Engine.

**Headline Verified Numbers:**
- **1-Billion-Token Binary KV Page Scorer (`0xC5`/`0xC3`/`0xEB`, `16.90 MiB` active working set backed by `476.84 MiB` flat leaf store):** Ada `L4` `18.64 us` (warm `48 MiB` L2, `ptxas -v` spill check only), Ampere `RTX 3090` (`250 W`) `26.30 us`, Turing `RTX 2060` (`125 W`) `74.20 us` (`568.96x` vs linearly extrapolated flat `d=256` FP16), Apple `M4` Metal `201.35 us` (`457.24x` vs linearly extrapolated flat `d=256` FP16; `4M` flat `20.54 us` / `18.14x`, `100M` flat `536.15 us` / `17.17x`).
- **Live `Qwen4-35B-A3B` Serving on `250.00 W` RTX 3090 (`0` spills across `165` hot kernels, `512/512` OFF parity & restart determinism, Native Vision BF16 verified):** Raw unsticky `0xC5`/`0xC3` lifted `64K` (`253.35 -> 258.05`) and `256K` (`243.55 -> 262.33`, `0%` `0xC5` pruning) but regressed `1M` via repeat loops (`0%` host RAM) and `4M` via Coda churn (`63.30% -> 26.61%`, `56.3%` host-KV share). Adding `0xEB` Coda-sticky + dead-zone masking cures `1M` loops (`217.08 -> 223.51 tok/s`, `+3.0%`), lifts `4M` `C=1` decode `+20.5%` to **`205.44 tok/s`** (`70.07%` Coda hit, `2.61x` scan cut), lifts `256K C=4` aggregate `+8.1%` (`314.99 -> 340.52 tok/s`), and keeps `1M C=2` above `120 tok/s/stream` (`140.39` vs `138.00`).
- **Zero-Weight-VRAM `151,936`-Vocab x `4`-Role Guardrail (`0x40`/`0x30`/`0xCA`, `144 B` I-cache, `607,744/607,744` exact, `0` bleed, tampered `0x40->0xFF`/`0x30->0xF0` rejected):** Standalone (`185.5 KiB` input planes) `1.94 us` RTX 3090, `2.23 us` RTX 2060, `5.32 us` Ada L4, `16.07 us` Apple M4; live captured 35B CUDA-graph logit masking `7.64 us/step` (`270.56 -> 269.75 tok/s`, `-0.30%`, `+0.0 MiB` VRAM delta).
- **Verified Auxiliary Microbenchmarks, Linear Gate Scaling & Explicit Exclusions:** 32-way `0x10` swarm mask `2.48 us` (3090) / `6.25 us` (L4); 448-gate zero-VRAM kernel `7,277.2 G gates/s` (`4.03 us` at `B=65,536`, `24` regs, `455` `LOP3.LUT`). Gate sweep (`G=256..6,144`) scales linearly on both Ada L4 (`6.100 us/1K`) and RTX 3090 (`4.56 us/1K`, `R^2=0.999999`) with no observed L1I cliff (SM L1I = `128 KiB`). Prototype emitter `fused_3stage.cu` audits offline via `nvcc` + `cuobjdump --dump-sass` across `sm_75/80/86/89` at `21-22` regs, `0` spills, `19` `LOP3.LUT`. Three flawed earlier microbenchmarks (buggy DFA harness, 32-bit L2-resident XOR cipher, naive `0.323 TFLOPS` FP16 MLP baseline) were excluded from `v1.1`; matched-prompt multi-seed public accuracy evaluation (RULER, LongBench v2) remains open work.

```bibtex
@misc{tenorio2026lop3silicon,
  title        = {Mechanized Lean 4 Specifications for Zero-VRAM GPU Bitwise Kernels and Synthesizable LUT3 RTL},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  version      = {v1.1b},
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.25429173},
  url          = {https://doi.org/10.5281/zenodo.25429173}
}
```

---

## 10. Bounded-Depth O(log_16 L) Context Screening and Lock-Free On-GPU Particle Scheduling

- **Full Title:** Bounded-Depth `O(log_16 L)` Context Screening, `0xEB` Host-KV Hysteresis, and Lock-Free On-GPU Particle Scheduling for Hybrid MoE Serving (`v1.1c`)
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25429266.svg)](https://doi.org/10.5281/zenodo.25429266) | `v1.1c READY_FOR_ARXIV` (`cs.DC`, cross-list `cs.LG`, `cs.LO`)
- **DOI:** [https://doi.org/10.5281/zenodo.25429266](https://doi.org/10.5281/zenodo.25429266)
- **Files:** [paper10-haro-pinball-o1-decode/paper10-haro-pinball-o1-decode.pdf](paper10-haro-pinball-o1-decode/paper10-haro-pinball-o1-decode.pdf) ([main.pdf](paper10-haro-pinball-o1-decode/main.pdf), `14 pp`, `479,126 B`, SHA-256 `1b3374b8256c5ff89a2a5106007186a22c69e6b3e6294cbcc89992a7836ed6f5`) | [main.tex](paper10-haro-pinball-o1-decode/main.tex) | [references.bib](paper10-haro-pinball-o1-decode/references.bib) | [arxiv_submission.tar.gz](paper10-haro-pinball-o1-decode/arxiv_submission.tar.gz) (`25,515 B`, `3` members, `2` inline pure-TikZ vector figures, SHA-256 `cb8bd106fbda342b5d00331dd9565e32389f818aa4755daba8cd41eef166ab13`)

**Summary:** Combines hierarchical `b=16` `LOP3.LUT` bitwise KV page screening (`0xC5`/`0xC3`) with `0xEB` Coda-sticky host-KV hysteresis, the lock-free `Haro-Pinball` on-GPU particle-queue MoE scheduler (`0xEA`/`0x80`/`0xCA`, `__match_any_sync` coalescing), `Haro-Coda` speculative host-KV amortization, and copy-on-write sleep-consolidated `.hctx` working memory, backed by `618` strictly constructive Lean `4.36.0` abstract specification declarations (`12` suites / `24` modules, `382` positive + `236` refuted, `0` `sorry`, `0` `Classical.choice`, explicit TCB, `518,000/65,200` CPU controls).

**Headline Verified Numbers:**
- **Live `35B` hybrid MoE serving (`Native Vision BF16` intact, `0` OS swaps, `max_tokens = 131,072`):** On a `250.00 W` RTX 3090 (`165` `0`-spill `sm_86` kernels, `512/512` OFF parity & ON restart determinism), `0xEB` Coda-sticky hysteresis eliminates raw 1-bit `4M` churn and lifts `4M C=1` decode `+20.5%` (`170.46 -> 205.44 tok/s`, `70.07%` Coda hit / `3.34x` PCIe cut, `2.61x` scan cut), `256K C=4` to `340.52 agg` (`+8.1%`), and `1M C=2` to `138.00-140.39 tok/s/stream` (`>= 120`). On `125 W` `12 GB` RTX 2060, `144 MiB` Coda cache lifts `2M` `+28.21%` to `75.16 tok/s` (`9,708/9,708` exact `Splat-KV ON`). On `16 GB` Apple M4 (`0` OS swap-outs, `12/12` audited), `1M` (`1,042,008` tok) + Native Vision BF16 resident simultaneously reaches `205.18 tok/s` prefill, `26.154` T1 / `32.129` T2 `tok/s`, and `2.079 s` warm TTFT (`11.156 GiB` RSS), alongside standalone M4 Metal `1B` KV screening in `201.35 us` (`457.2x`) and `16.07 us` `0 B` VRAM guardrails.
- **Cross-architecture standalone CUDA surrogates (`Vision: NOT_RUN` standalone, `0` spills, `0 B` leak):** Bounded-depth `O(log_16 L)` `64K -> 1B` curve flatness `1.0076x` (`sm_86`) / `1.0151x` (`sm_89`, `2.588 -> 2.599 ms`, `0%` FN, empirical `64 MiB` `2.099x` PCIe cliff), synthetic `40L` spin-wait `Haro-Pinball` `C=64` HoL latency cut `7.798x` (`sm_86`, `1.025x` makespan) / `7.796x` (`sm_89`, `1.028x` makespan, `4.0x` coalescing), synthetic ideal `alpha=1.0` `Haro-Coda` `4.001x` PCIe / `3.651x` H2D+dot cut at `tau=4` (DRR `max_wait=1`), `Sleep .hctx` `0/16,384` `0xC5` violations & `131,072/131,072` `0` torn reads, `NSP-Swarm K=16` `13.0x` VRAM cut, `64 KiB` Virtual `PTE-Tuning` `48.71 us` switch, Hysteresis QoS `100.0%` thrash cut, and `748B` Dual-Codec `H=96/384` `+4.048 dB` @ `435.73 GB/s` L2-cache-resident on `3.93 MB` (cold-L2 `256 MiB` DRAM audit: `MIH1 170.17` vs `Q4_128 218.80 GB/s`).

```bibtex
@misc{tenorio2026haropinball,
  title        = {Bounded-Depth O(log_16 L) Context Screening, 0xEB Host-KV Hysteresis, and Lock-Free On-GPU Particle Scheduling for Hybrid MoE Serving},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  version      = {v1.1c},
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.25429266},
  url          = {https://doi.org/10.5281/zenodo.25429266}
}
```

---

## 11. Eliminating PCIe Offload Bottlenecks on 80 W Consumer GPUs

- **Full Title:** Eliminating PCIe Offload Bottlenecks on 80 W Consumer GPUs: Zero-LUT Trellis Compression, Zero-Copy Pinned Ring DMA, and Per-Expert Hot-Pinning (`v1.0`)
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25440032.svg)](https://doi.org/10.5281/zenodo.25440032) | `PUBLISHED_ZENODO` (`cs.AR`, cross-list `cs.DC`, `cs.LG`)
- **DOI:** [https://doi.org/10.5281/zenodo.25440032](https://doi.org/10.5281/zenodo.25440032)
- **Files:** [paper11-haro-umf-hotpin/paper11-haro-umf-hotpin.pdf](paper11-haro-umf-hotpin/paper11-haro-umf-hotpin.pdf) ([main.pdf](paper11-haro-umf-hotpin/main.pdf), `6 pp`, `297,187 B`, SHA-256 `390ecbb29c178818ad29125ed5a9517d38986b535d8796b0d8afc5b0cacf3aef`) | [main.tex](paper11-haro-umf-hotpin/main.tex) | [arxiv_submission.tar.gz](paper11-haro-umf-hotpin/arxiv_submission.tar.gz) (`8,992 B`, `main.tex` only, SHA-256 `af7df1e5412521990dacb9efdcd93c0d612fecb71e616b2373ba6303c7ff308e`)

**Summary:** Three-layer consumer-GPU serving stack combining zero-LUT in-register trellis compression (`Mih kv6_ldlq` and per-layer `Mixed-K15`), zero-copy 64 B double-buffered pinned DMA ring (`Haro-UMF v2` with monotonic generation/epoch/CRC32 fences and Shadow-LRU heat), and per-expert hot-VRAM pinning with `44 MiB` hardware L2 residency and unified unbound `64K -> 512K` KV paging (`80.000 W` Laptop RTX 4090, BF16 vision resident, `0` OS swap-outs).

**Headline Verified Numbers:**
- **Three-layer progression (`80.000 W` RTX 4090 Laptop, BF16 vision resident):** Whole-layer `kv6_ldlq` offload `68.00 tok/s` -> `Haro-UMF v2` + Shadow-LRU `76.73 tok/s` (`+12.84%`, `544.0 GB` PCIe saved, `0` faults) -> Per-Expert Hot-Pinning `224/256` slots **`195.99 tok/s` warm (`2.88x`) / `234.74 tok/s` cold thermal (`3.45x`, `99.56%` VRAM hit, `3.04 TB` PCIe saved)**.
- **Fully resident `Mixed-K15` & unified single-server paging:** `40/40`-VRAM `Mixed-K15` hits `248.93 tok/s` coding and `173.79 tok/s` at `100.6K` context; unified single live server integrates `cudaGraphCondTypeWhile` + `1M` INT8 host-RAM Engram (`62.94 MiB`, `0 B` weight VRAM, `2.0 MiB` `LOP3` Bloom `98.03%` read cut) and transitions from `64K` (`68.09 tok/s`) to `512K` (`80.75 tok/s`, `15.18 GiB` peak, `0` WDDM, `0` OS swaps). Stage-2 matched-BF16 public accuracy suites remain queued.

```bibtex
@misc{tenorio2026haroumfhotpin,
  title        = {Eliminating PCIe Offload Bottlenecks on 80 W Consumer GPUs: Zero-LUT Trellis Compression, Zero-Copy Pinned Ring DMA, and Per-Expert Hot-Pinning},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  version      = {v1.0},
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.25440032},
  url          = {https://doi.org/10.5281/zenodo.25440032}
}
```

---

## 13. Exact Zero-Clone Speculative Trees for Gated DeltaNet via Rank-One Ancestor Logs

- **Full Title:** Exact Zero-Clone Speculative Trees for Gated DeltaNet via Rank-One Ancestor Logs
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25548257.svg)](https://doi.org/10.5281/zenodo.25548257) | `PUBLISHED_ZENODO` | `READY_FOR_ARXIV` | `arXiv 2027 Candidate` (`cs.LG`, cross-list `cs.DC`, `cs.LO`)
- **DOI:** [https://doi.org/10.5281/zenodo.25548257](https://doi.org/10.5281/zenodo.25548257)
- **Files:** [paper13-rank1-deltanet-tree/paper13-rank1-deltanet-tree.pdf](paper13-rank1-deltanet-tree/paper13-rank1-deltanet-tree.pdf) ([main.pdf](paper13-rank1-deltanet-tree/main.pdf), `12 pp`, `444,391 B`, SHA-256 `7965243f7e79af3e2f9fb26cf3e58b82a4b9824ce2cb64549d0fe40481d5c512`) | [main.tex](paper13-rank1-deltanet-tree/main.tex) | [references.bib](paper13-rank1-deltanet-tree/references.bib) | [arxiv_submission.tar.gz](paper13-rank1-deltanet-tree/arxiv_submission.tar.gz) (`116,556 B`, `5` files incl. `2` vector PDF figures, SHA-256 `533b8834af677937fc0ab09122b5b9f2ae0f66685986226e34b59cc2f930e044`) | [lean/RankOneTree.lean](paper13-rank1-deltanet-tree/lean/RankOneTree.lean) (`18,550 B`, SHA-256 `3407f4ae04717767b370eb09f4aec8558ae35b5d0f145580e869aa406a175a3f`)

**Summary:** Speculative tree verification breaks on Gated DeltaNet hybrids because cloning a dense 30-layer matrix state writes `60 MiB` per candidate node and overflows device memory on wide trees. Rank-One Ancestor State Logs keep one immutable root matrix `S_0` and store only a decay scalar and two vectors per node, computing exact outputs and delta updates via a division-free `O(N * depth)` ancestor-only Gram pass, resolving width-`W` short convolutions via 32-bit parent pointers, and committing `d^2` dense matrix writes exclusively along the accepted branch.

**Headline Verified Numbers:**
- **Mechanized Lean `4.36.0` verification (`Init`-only, zero Mathlib):** `58` named declarations (`23` theorems: `14` substantive, `4` arithmetic, `5` adversarial; `0 sorry`, `0 Classical.choice`, `0` warnings, `leanchecker -v` replayed `1/1` module exit `0`, `6` injected false claims rejected).
- **Payload reduction (`30L`, `H=32`, `d=128`):** **`63.75x`** in FP32 (`1,028 B/head`; `481.875 MiB` at `N=512` vs `30,720 MiB` clone) and **`127.0x`** in mixed FP16 (`516 B/head`; `241.875 MiB` at `N=512`).
- **RTX 3090 `250.00 W` (`sm_86`, CUDA `13.0.1`, `0` spills/`0` LDL/`0` STL, `0` breaches, max `247.2 W`, `67.0 C`, `0 B` leak):** `2.31x-4.73x` vs Naive Clone and `1.59x-2.39x` vs Fused Out-of-Place across 12 runnable topologies; runs `N=512` live (`107.02 ms` FP32 / `107.66 ms` FP16) where dense cloning exceeds `24 GiB` VRAM; FP32 max error `8.77e-8` vs FP64 (`1.19e-7` vs OOP), FP16 max error `1.27e-4`.
- **Apple M4 Metal (`16 GB` UMA, `0` OS swap-outs, `1,341.3 MiB` peak RSS, `0 B` leak):** `3.48x-5.60x` vs Naive Clone and `1.84x-2.97x` vs Fused Out-of-Place (`eagle_32`: `78.92 / 41.80 -> 14.09 ms`, `eagle_64`: `158.49 / 83.69 -> 32.58 ms`); runs `N=128, 256, 512` live at `0` swap-outs where cloning (`7.50 / 15.00 / 30.00 GiB`) exceeds `16 GB` UMA zero-swap capacity; FP32 max error `8.93e-8` vs FP64, FP16 max error `1.93e-4`.

```bibtex
@misc{tenorio2026rank1deltanettree,
  title        = {Exact Zero-Clone Speculative Trees for Gated DeltaNet via Rank-One Ancestor Logs},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  publisher    = {Zenodo},
  doi          = {10.5281/zenodo.25548257},
  url          = {https://doi.org/10.5281/zenodo.25548257}
}
```

---

## 14. Coarse-Shard Associative Monoids for Parallel and Editable Gated DeltaNet Prefill

- **Full Title:** Coarse-Shard Associative Monoids for Parallel and Editable Gated DeltaNet Prefill
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25579842.svg)](https://doi.org/10.5281/zenodo.25579842) | `LIVE_ON_ZENODO` | `READY_FOR_ARXIV` | `arXiv 2027 Candidate` (`cs.LG`, cross-list `cs.DC`, `cs.LO`)
- **DOI:** [https://doi.org/10.5281/zenodo.25579842](https://doi.org/10.5281/zenodo.25579842)
- **Files:** [paper14-coarse-shard-gdn-monoid/paper14-coarse-shard-gdn-monoid.pdf](paper14-coarse-shard-gdn-monoid/paper14-coarse-shard-gdn-monoid.pdf) ([main.pdf](paper14-coarse-shard-gdn-monoid/main.pdf), `13 pp`, `462,509 B`, SHA-256 `ac6c1f523ff9a36a962c03a9d77e8aba99ac97308822e89d912ada0edd18fd03`) | [main.tex](paper14-coarse-shard-gdn-monoid/main.tex) | [references.bib](paper14-coarse-shard-gdn-monoid/references.bib) | [arxiv_submission.tar.gz](paper14-coarse-shard-gdn-monoid/arxiv_submission.tar.gz) (`105,324 B`, `5` files incl. `2` vector PDF figures, SHA-256 `9361bee7d0ace3509f3213d53fbc8aaee1779994690cce3959c915d5ca4c1649`) | [lean/CoarseShardMonoid.lean](paper14-coarse-shard-gdn-monoid/lean/CoarseShardMonoid.lean) (`20,416 B`, SHA-256 `25f9b37d4078e9fce0d62e348c33e6bea1c4426e5ef91b79c1a0c6f5d7490f2b`)

**Summary:** Single-request Gated DeltaNet prefill underutilizes modern GPUs (`32` heads leave `61%` of an 82-SM RTX 3090 and `83%` of a 188-SM Blackwell GPU idle), prevents multi-GPU sequence parallelism, and forces full recomputation on suffix edits, while fine-grained `C=64` Blelloch scans balloon to `240 GiB` in FP16 across 30 layers at `262K` tokens. Coarse-Shard Associative Monoids partition a layer's prompt into `2`, `4`, or `8` shards summarized by right-linear affine pairs `(M_s, B_s)` (`4-16 MiB/layer`, `512x-2,048x` below dense scans) with exact absorbing resets (`alpha_t=0`) and linear output decomposition `o_t(S_in) = o_t(0) + S_in * q_tilde_t`.

**Headline Verified Numbers:**
- **Mechanized Lean `4.36.0` (`Init`-only, zero Mathlib):** `102` named declarations (`63` theorems, `16` axiom-free, axiom union `{propext, Quot.sound}`, `0` `sorry`, `0` warnings, `leanchecker -v` exit `0`, `9/9` isolated false claims rejected).
- **Triple-silicon CUDA parity & monotonic SM-saturation law (`T=4,096` / `T=16K`, `alpha_t=0` reset at `t=1,500`, `0` spills/`LDL`/`STL`/`leak`/`NaN`):** `0-ULP` `S_T` at `P=2,4` (`1.863e-09` / `2,048 ULP` at `P=8`), `max_err_O=6.706e-08`. At `P=8`: **58-SM Ada L4** (`0.74x-0.81x` 1-GPU; `2.91x-3.01x` analytical 4-GPU; `5.87x-6.01x` edit est.) -> **82-SM Ampere RTX 3090** (`1.20x-1.28x` 1-GPU; `4.74x` 4-GPU; `9.58x` edit est.) -> **188-SM Blackwell** (`1.53x-1.67x` 1-GPU, `1.28x` at `32K`; `6.54x` 4-GPU; `13.37x` edit est.).

---

## 15. Hessian-Weighted Active-Subspace Clustering and Sub-2-Bit `LOP3.LUT` Residual Coding for Mixture-of-Experts Compression (`v1.1`)

- **Full Title:** Hessian-Weighted Active-Subspace Clustering and Sub-2-Bit `LOP3.LUT` Residual Coding for Mixture-of-Experts Compression
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25579946.svg)](https://doi.org/10.5281/zenodo.25579946) | `LIVE_ON_ZENODO` | `READY_FOR_ARXIV` | `arXiv 2027 Candidate` (`cs.LG`, cross-list `cs.AR`, `cs.DC`, `cs.LO`)
- **DOI:** [https://doi.org/10.5281/zenodo.25579946](https://doi.org/10.5281/zenodo.25579946)
- **Files:** [paper15-hessian-subspace-moe/paper15-hessian-subspace-moe.pdf](paper15-hessian-subspace-moe/paper15-hessian-subspace-moe.pdf) ([main.pdf](paper15-hessian-subspace-moe/main.pdf), `13 pp`, `454,309 B`, SHA-256 `24920197a14356235f3f42511d77f7674820e9913565e84d5e9ec2fa7cf7b5a8`) | [main.tex](paper15-hessian-subspace-moe/main.tex) | [references.bib](paper15-hessian-subspace-moe/references.bib) | [arxiv_submission.tar.gz](paper15-hessian-subspace-moe/arxiv_submission.tar.gz) (`102,826 B`, `5` files incl. `2` vector PDF figures, SHA-256 `1c499a616006ca25516ce991144e9f9bf4247319f215de299ac7bf893d068d6f`) | [lean/HessianSubspaceMoE.lean](paper15-hessian-subspace-moe/lean/HessianSubspaceMoE.lean) (`30,278 B`, SHA-256 `c7dcba0250a03b7b7e618f3178397fdeb736d081c7d334852cf52716217aed99`)

**Summary:** Routed MoE weights dominate sparse LLM memory, yet pushing scalar quantization below 3 bpw degrades quality while unweighted SVD wastes rank on low-energy activation directions. Combining Hessian-weighted clustered rank-32 bases and register-expanded `LOP3.LUT` (`0xE4`) two-weight residuals with block-64 FWHT rotations, damped LDLQ (`lambda=0.50`), and scale-invariant routed-output expert sensitivity matches same-run BF16 (`5.4943` vs `5.4960`) and beats `INT4 g128` at `2.404 bpw` (`9.014 GiB`, `-41.7%` slab), while sub-2-bit `1.654 bpw` (`6.201 GiB`) beats `INT3 g128` at `-47.1%` slab.

**Headline Verified Numbers (`v1.1`):**
- **Full 40-layer Qwen4-35B-A3B BF16 matched frontier (Blackwell, `10,240` experts, `738` held-out tokens, `0` NaN/Inf, `80.55 GiB` peak):** `BF16` `5.4960` (`60.000 GiB`), `INT4 g128` `5.5416` (`15.469 GiB`), `INT3 g128` `6.2761` (`11.719 GiB`); **`K=8, Scale-Inv H_out` `2.404 bpw` (`9.014 GiB`) `5.4943` PPL (`-0.0017` vs BF16, `-0.0473` vs INT4 at `-41.7%` size, `89.30%` top-1)**; **`K=8, Proxy H_out` `1.904 bpw` (`7.139 GiB`) `5.6685` PPL (replicated identically on two Blackwell runs, `-0.6076` vs INT3 at `-39.1%` size, `85.50%` top-1)**; **`K=8, Proxy H_out` `1.654 bpw` (`6.201 GiB`) `6.2452` PPL (`-0.0309` vs INT3 at `-47.1%` size, `80.89%` top-1)**.
- **Causal ablation at `1.904 bpw`:** Raw v1 (`6.7680` / `7.0085`) -> `+FWHT64` (`6.5662`) -> `+damp=0.01 LDLQ` (`7.1703`, rank-deficient `1073/2048` Gram blowup) -> `H_in` (`6.4252`, `121` hi-tier in `L0..24`) -> proxy `H_out` (`6.1282`, `1,262` hi-tier = `10.4x`) -> `+damp=0.50 LDLQ` (`5.6685`). Scale-invariant routed-output `H_out` removes SwiGLU rescaling bias (`592` hi-tier in `L0..24`, `rho=0.5286` vs proxy `H_out`).
- **Mechanized Lean `4.36.0` (`Init`-only, zero Mathlib):** `115` named declarations (`86` theorems, `19` axiom-free, `0` `sorry`, `leanchecker -v` exit `0`, `11/11` isolated mutants rejected, universal `BitVec 32` `0xE4` vs `0xCA`, exact `731/384` and `29/12` bpw bounds).

---

## Reproducibility, Hardware Envelopes, and Prior-Art Acknowledgments

- **Verified Hardware Envelopes:** Consumer measurements enforce strict, continuously monitored power and memory limits: 24 GB RTX 3090 capped at `250.00 W` exact, 16 GB Laptop RTX 4090 capped at `80.000 W` exact (`0` WDDM paging), 16 GB Mac Mini M4 held to strictly `0` OS swap-outs, 12 GB RTX 2060 capped at `150.00 W` cap, and default output budgets (`max_tokens = 131,072`).
- **Build From Source:** Each paper folder contains `main.tex`, `references.bib`, and a clean `arxiv_submission.tar.gz` (`main.tex`, `references.bib`, `main.bbl`, plus `figures/*.pdf` vector figures for Papers 2, 3, 5, and 9, and inline TikZ figures for Paper 8) compiling via `pdflatex` + `bibtex` with `0` undefined references and `0` overfull hboxes.
- **Prior Art:** Our work builds directly upon open research and systems foundations including QTIP, tqLLM, SealKV, StreamingLLM, TensorLean, FastKernels, Flash-GDN2, DFlash2, S-Code, 3D Gaussian Splatting, Orthogonal Procrustes / OFT, Proof-Carrying Code, Keccak, Outlines, PagedAttention, `llama.cpp/ggml`, and vLLM; complete citations appear in each paper's `references.bib`.
