# MuTheta Lab Preprint Hub

**Author:** Marco P. Tenorio-Esparza ([MuTheta Lab](https://github.com/MuThetaLabs))  
**Contact:** `mtenorio@mutheta.dev` | X: [@MuTheta_x](https://x.com/MuTheta_x) | Open-Source Codec: [MuThetaLabs/mih](https://github.com/MuThetaLabs/mih)

This repository hosts complete PDFs, LaTeX sources, bibliographies, and arXiv source bundles for MuTheta Lab technical reports and research papers on sub-3-bit quantization, high-density consumer LLM serving, speculative drafting, representation alignment, KV-cache compression, and sparse bidirectional distillation. Every manuscript includes both positive silicon receipts and explicit negative controls evaluated under fixed hardware power and zero-swap envelopes.

> **Release Policy:** All verified papers publish immediately here as GitHub Preprints (PDF + LaTeX + clean source bundles). Under arXiv's 2-paper/month quota, **Paper 5 (Splat-KV)** and **Paper 3 (Plato-Gearbox / Cardan)** hold our **December 2026 arXiv slots**, while **Papers 1, 2, 4, and 6** ship immediately as GitHub Preprints and queue for **January / February 2027 arXiv slots**.

---

## Preprint Index (6 Papers)

| # | Paper | Status Badges | Primary Area | Length / Figs / Tables | Direct Links |
| :-: | :--- | :--- | :--- | :---: | :--- |
| **5** | [**Splat-KV**](#5-splat-kv-training-free-analytical-gaussian-mgf-kv-compression) | `GitHub Preprint Ready` · `arXiv Dec 2026 Slot 1` | `cs.LG` / `cs.CL` | `13 pp` / `2 fig, 6 tab` (`401 KB` PDF · `92.3 KB` `.tar.gz`) | [PDF](paper5-splat-kv/paper5-splat-kv.pdf) · [LaTeX](paper5-splat-kv/main.tex) · [BibTeX](paper5-splat-kv/references.bib) · [Bundle](paper5-splat-kv/arxiv_submission.tar.gz) |
| **3** | [**Representation Gearboxes (Plato-Gearbox / Cardan)**](#3-representation-gearboxes-plato-gearbox--cardan) | `GitHub Preprint Ready` · `arXiv Dec 2026 Slot 2` | `cs.LG` / `cs.CL` / `cs.AI` | `20 pp` / `2 fig, 21 tab` (`489 KB` PDF · `109.4 KB` `.tar.gz`) | [PDF](paper3-gearbox-platonic/paper3-gearbox-platonic.pdf) · [LaTeX](paper3-gearbox-platonic/main.tex) · [BibTeX](paper3-gearbox-platonic/references.bib) · [Bundle](paper3-gearbox-platonic/arxiv_submission.tar.gz) |
| **1** | [**MIH1 and TQT**](#1-mih1-and-tqt-zero-lut-trellis-quantization-with-mechanized-lean-4-verification) | `GitHub Preprint Ready` · `arXiv Jan/Feb 2027 Candidate` | `cs.LG` / `cs.CL` / `cs.AR` / `cs.LO` | `10 pp` / `0 fig, 4 tab` (`304 KB` PDF · `16.1 KB` `.tar.gz`) | [PDF](paper1-mih1-tqt/paper1-mih1-tqt.pdf) · [LaTeX](paper1-mih1-tqt/main.tex) · [BibTeX](paper1-mih1-tqt/references.bib) · [Bundle](paper1-mih1-tqt/arxiv_submission.tar.gz) |
| **2** | [**Haro Engine**](#2-haro-engine-300m-context-pure-vram-consumer-serving) | `GitHub Preprint Ready` · `arXiv Jan/Feb 2027 Candidate` | `cs.DC` / `cs.PF` / `cs.LG` / `cs.CL` | `9 pp` / `0 fig, 5 tab` (`292 KB` PDF · `18.0 KB` `.tar.gz`) | [PDF](paper2-haro-pure-vram/paper2-haro-pure-vram.pdf) · [LaTeX](paper2-haro-pure-vram/main.tex) · [BibTeX](paper2-haro-pure-vram/references.bib) · [Bundle](paper2-haro-pure-vram/arxiv_submission.tar.gz) |
| **4** | [**Vortex-D / Eolo**](#4-vortex-d--eolo-hybrid-state-parallel-tree-diffusion-drafting) | `GitHub Preprint Ready` · `arXiv Jan/Feb 2027 Candidate` | `cs.CL` / `cs.LG` / `cs.DC` | `11 pp` / `0 fig, 11 tab` (`325 KB` PDF · `18.9 KB` `.tar.gz`) | [PDF](paper4-vortex-d/paper4-vortex-d.pdf) · [LaTeX](paper4-vortex-d/main.tex) · [BibTeX](paper4-vortex-d/references.bib) · [Bundle](paper4-vortex-d/arxiv_submission.tar.gz) |
| **6** | [**BiCore**](#6-bicore-bidirectional-intersecting-weight-distillation) | `GitHub Preprint Ready` · `arXiv Jan/Feb 2027 Candidate` | `cs.LG` / `cs.CL` | `7 pp` / `0 fig, 4 tab` (`309 KB` PDF · `10.8 KB` `.tar.gz`) | [PDF](paper6-bicore/paper6-bicore.pdf) · [LaTeX](paper6-bicore/main.tex) · [BibTeX](paper6-bicore/references.bib) · [Bundle](paper6-bicore/arxiv_submission.tar.gz) |

---

## 1. MIH1 and TQT: Zero-LUT Trellis Quantization with Mechanized Lean 4 Verification

- **Full Title:** MIH1 and TQT: Zero-LUT Trellis Quantization with Mechanized Lean 4 Verification Across 35B to 1.1T MoE Models
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** `GitHub Preprint Ready` | `arXiv Jan/Feb 2027 Candidate` (`cs.LG`, cross-list `cs.CL`, `cs.AR`, `cs.LO`)
- **Files:** [paper1-mih1-tqt/paper1-mih1-tqt.pdf](paper1-mih1-tqt/paper1-mih1-tqt.pdf) ([main.pdf](paper1-mih1-tqt/main.pdf)) | [main.tex](paper1-mih1-tqt/main.tex) | [references.bib](paper1-mih1-tqt/references.bib) | [arxiv_submission.tar.gz](paper1-mih1-tqt/arxiv_submission.tar.gz) | Code: [MuThetaLabs/mih](https://github.com/MuThetaLabs/mih)

**Summary:** TQT (table-free trellis quantization) and the MIH1 progressive binary container decode 2.125-bpw routed MoE weights and 4-bit KV caches strictly in ALU registers without lookup tables, eliminating cold-DRAM cache thrashing while locking non-routed spines and vision towers in untouched BF16/FP16. Every core decode specification, finite-scale clamp, and fused-GEMV duality lemma is formally machine-checked in Lean 4.36.0 with zero `sorry` and standard axioms only.

**Headline Verified Numbers:**
- **Formal verification:** `24/24` stated theorems (`65` lemmas, `0 sorry`, standard axioms only) under Lean 4.36.0 + Mathlib.
- **Universal 31.4x scaling law:** Identical rate-distortion within `0.01 dB` (`11.03-11.04 dB` base; `29.05-29.06 dB` with `RES3-LM`) across 35B Qwen4 (BF16), 321B GLM-5.3-Flash (FP8), 544B/552B DeepSeek-V4.1-Flash (MXFP4), and 1.1T Amazon-FMR/Ergo (MXFP4).
- **Exact 60 GiB BF16 anchor (41-task RealBench, `max_tokens=131,072`):** Exact BF16 scores `36/41` (`87.8%`); unadapted `Mih-4.1 Pro` hits `34/41` (vs `25/41` `UD-IQ4_XS`), `Mih v4.4` hits `35/41`, and frozen-weight `S-Code` lifts consumer `MIH1` champions to `38/41` (80 W Laptop RTX 4090) and `40/41` (250 W RTX 3090 and 16 GB Mac Mini M4 at 0 swaps).
- **Zero-LUT cold-DRAM proof & negative control:** A 64 KiB codebook LUT beats ALU `1.52x` in an L2-hot microbench yet regresses `-21%` to `-38%` under real 40-layer 7.97 GiB streaming (vs `71.82 tok/s` zero-LUT edits on M4), directly paralleling independent full-model kernel benchmarking (`FastKernels`); block-64 Hadamard residual rotations yield `+0.00 dB` SQNR and hurt vision KL.

```bibtex
@misc{tenorio2026mih1tqt,
  title        = {MIH1 and TQT: Zero-LUT Trellis Quantization with Mechanized Lean 4 Verification Across 35B to 1.1T MoE Models},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  howpublished = {MuTheta Lab Preprint (GitHub Preprint; arXiv Jan/Feb 2027 Candidate)},
  url          = {https://github.com/MuThetaLabs/mih}
}
```

---

## 2. Haro Engine: 3.00M-Context Pure-VRAM Consumer Serving

- **Full Title:** Haro Engine: 3.00M-Context Pure-VRAM Consumer Serving with Deferred-Commit SealKV, LSA-32 +/-1 Halos, and Tiered KV Paging
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** `GitHub Preprint Ready` | `arXiv Jan/Feb 2027 Candidate` (`cs.DC`, cross-list `cs.PF`, `cs.LG`, `cs.CL`)
- **Files:** [paper2-haro-pure-vram/paper2-haro-pure-vram.pdf](paper2-haro-pure-vram/paper2-haro-pure-vram.pdf) ([main.pdf](paper2-haro-pure-vram/main.pdf)) | [main.tex](paper2-haro-pure-vram/main.tex) | [references.bib](paper2-haro-pure-vram/references.bib) | [arxiv_submission.tar.gz](paper2-haro-pure-vram/arxiv_submission.tar.gz)

**Summary:** Haro Engine is a high-density CUDA and Apple Metal inference engine combining deferred-commit SealKV B=64 trellis KV compression, a zero-VRAM warp-0 LSA-32 +/-1 neighbor-page halo, analytical FP64 rotary embeddings with automatic YaRN scaling, and asynchronous host-RAM / NVMe Tiered KV Paging with Ping-Pong Prefetch. It runs million-token contexts, high-concurrency sessions, Copy-on-Write retrieval prefixes, microsecond LoRA hot-swaps, and Native Vision (BF16) simultaneously on 12-24 GB consumer GPUs and 16 GB Apple Silicon under strict power and zero-swap envelopes.

**Headline Verified Numbers:**
- **250.00 W RTX 3090 (24 GB, 43,033 cumulative 1-Hz NVML samples, 0 breaches, 0 Xids):** `3.00M` pure-VRAM verified physical limit (`3/3` boundary needles, `345.7 tok/s` decode with live 193.7 MiB Vortex-D; clean OOM at `3.25M`), `354.8 tok/s` Base mean (`402.8` edit), `824.7 tok/s` concurrent sum at `C=32`, `798.5` sum / `501.7` agg at `C=40` (`0` bleed), `180.0x` faster `2x256K` Tiered KV Paging (`84.0 s -> 0.47 s`), `4/4` Native Vision (BF16), and `6/6` bash-only agent pass (`39/41` vs `2/6` unmodified multi-tool).
- **80.00 W 16 GB Laptop RTX 4090 (`39,411` cum. NVML, `<= 83 C`, `0` WDDM):** Beats `DFlash2` live on BOTH tiers (`207.2` Base / `30.7` Daily, `1.25 ms` FP16-Act TC `cos=0.999999`, `512/512` parity, `276.8` T2 live SSE), `502.0` steady Shared-Repo `C=8`, `326.9` steady Novel `C=12`, `1.25M` pure-VRAM-KV recall (`3/3`), and `4/4` Native Vision (BF16).
- **16 GB Mac Mini M4 (strictly 0 OS swap-outs):** `-89.9%` Metal scratch, `512K` pure-Metal (`3/3`), beats `UD-IQ2_XXS` on 41-task RealBench (`90%` coding, `100%` math, `0%` loops, `34.2 tok/s`), live Metal `Vortex-D` (`-310 MiB` RAM), and `+0 B` `CopyPtr + Anti-Loop Engram + T=16` (`48.84 tok/s +33.5%` edit, `56.83` `C=4` sum at `85.6%` Zero-FLOP, `26.80` Vision, `256K` `3/3`).
- **125.00 W 12 GB RTX 2060 (Turing):** GPU-native LSA-PCA (`0` CPU fallback), `250K` boundary needles (`3/3`, `654.4` pf / `62.6` dec), and `4/4` Native Vision (BF16).

```bibtex
@misc{tenorio2026haro,
  title        = {Haro Engine: 3.00M-Context Pure-VRAM Consumer Serving with Deferred-Commit SealKV, LSA-32 +/-1 Halos, and Tiered KV Paging},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  howpublished = {MuTheta Lab Preprint (GitHub Preprint; arXiv Jan/Feb 2027 Candidate)},
  url          = {https://github.com/MuThetaLabs/papers}
}
```

---

## 3. Representation Gearboxes (Plato-Gearbox / Cardan)

- **Full Title:** Representation Gearboxes: Cross-Architecture MoE Routing Shafts, Circuit-Aware VRAM Pinning, Upgrade Porting, and Automatic Transmission Across Model Families
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** `GitHub Preprint Ready` | `arXiv Dec 2026 Slot 2` (`cs.LG`, cross-list `cs.CL`, `cs.AI`)
- **Files:** [paper3-gearbox-platonic/paper3-gearbox-platonic.pdf](paper3-gearbox-platonic/paper3-gearbox-platonic.pdf) ([main.pdf](paper3-gearbox-platonic/main.pdf)) | [main.tex](paper3-gearbox-platonic/main.tex) | [references.bib](paper3-gearbox-platonic/references.bib) | [arxiv_submission.tar.gz](paper3-gearbox-platonic/arxiv_submission.tar.gz)

**Summary:** We prove empirically with paired placebo and shuffled-shaft controls that load-bearing reasoning pathways in sparse MoE and dense LLMs remain conserved across quantization precisions, CUDA-to-Metal runtimes, and distinct model families. Building on these shafts, Representation Gearboxes use norm-preserving orthogonal operators and entropy-gated clutches to cut tight-VRAM latency, accelerate prefill without training, port small-model upgrades onto frozen 8B targets, and shift compute mid-sentence.

**Headline Verified Numbers:**
- **Cross-arch MoE shaft & VRAM pinning:** `0.9916` cross-pack routing cosine; `8.88x` CUDA-to-Metal enrichment with exact L19 Rank `#1/#2/#3` match; `-3.00` knockout triggers `6.73x` (RTX 3090, `p=0.00443`) and `4.49x` (Mac Mini M4) collapse while blind `+0.30` boosts fail placebo (`p=1.0`); pinning 128 experts at `0.0 MiB` overhead cuts tight-VRAM wall time `-20.3%` (3090) and lifts VRAM hit rate `+52.9%` relative (80 W Laptop 4090).
- **Orthogonal gearboxes & early-exit prefill:** Orthogonal shafts beat matched rank-16 LoRA by `+27.5 pp` (`23/40` vs `12/40`); zero-training `1.7B -> 8B` early-exit prefill delivers `1.82x-1.87x` speedup across `1K-8K` tokens (`+12.3 pp` Top-1 vs Small Alone; `30.0%` 48-step autoregressive pass vs `0.0%` shuffled); spherical retraction transfers unhinted skills zero-shot (`-1.32 NLL`, `3.75x` PPL drop).
- **Zero-Big-Training Upgrade Porting & Automatic Transmission:** Porting a `0.6B`-only adaptation across Plato's Key Shaft (`Fwd cos=1.0`, `Rev cos=0.9999`) reduces frozen `8B` eval PPL `76.82 -> 34.27` (`-55.4%` vs `77.01` shuffled), while Coupled Gearbox `1.0` hits `48.04` PPL and improves retention (`4.5139 -> 4.4637`). Mid-sentence Automatic Transmission (`0.6B <-> 8B`) hits `100.0%` Top-1 match saving `54.19%` of 8B calls (`H > 0.50`), `99.78%` saving `58.49%` (`margin < 0.80`), and `1.136x` live eager-Python speedup (`margin < 0.50`).
- **Explicit negative closures:** Honest closures on online zero-init reverse-gear synchromesh clutches (`+0.0000 tau`), blind additive logit boosting (`p=1.0`), and unconstrained multi-layer Ridge spectral blowup (`17.08 NLL`).

```bibtex
@misc{tenorio2026gearboxes,
  title        = {Representation Gearboxes: Cross-Architecture MoE Routing Shafts, Circuit-Aware VRAM Pinning, Upgrade Porting, and Automatic Transmission Across Model Families},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  howpublished = {MuTheta Lab Preprint (arXiv Dec 2026 Slot 2)},
  url          = {https://github.com/MuThetaLabs/papers}
}
```

---

## 4. Vortex-D / Eolo: Hybrid-State Parallel Tree-Diffusion Drafting

- **Full Title:** Vortex-D / Eolo: Hybrid-State Parallel Tree-Diffusion Drafting for Linear-Recurrent and Attention MoE Models
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** `GitHub Preprint Ready` | `arXiv Jan/Feb 2027 Candidate` (`cs.CL`, cross-list `cs.LG`, `cs.DC`)
- **Files:** [paper4-vortex-d/paper4-vortex-d.pdf](paper4-vortex-d/paper4-vortex-d.pdf) ([main.pdf](paper4-vortex-d/main.pdf)) | [main.tex](paper4-vortex-d/main.tex) | [references.bib](paper4-vortex-d/references.bib) | [arxiv_submission.tar.gz](paper4-vortex-d/arxiv_submission.tar.gz)

**Summary:** After falsifying in-trunk block-diffusion LoRA adaptation on hybrid linear-recurrent and sparse-attention MoE models, we introduce Vortex-D / Eolo, a compact 193.7 MiB external parallel tree-diffusion drafter packaged in the VXDF v5 container with zero vocabulary selector codebooks and 0% OOV. Pairing the same 193.7 MiB trunk with optimal best-first tree verification, zero-weight attention-pointer copy teleportation, and Monte Carlo SMC trees sets lossless acceptance records while beating 514-610 MiB DFlash2 live across CUDA and Apple Metal.

**Headline Verified Numbers:**
- **Compact footprint & speed:** `193.67 MiB` mixed `Q4/Q8` VXDF v5 (`2.65x` smaller than 514 MiB DFlash2+Selector, `0 B` extra shared 248,320 `lm_head`, `0.00%` OOV), running `1.804 ms` Hybrid FP8 (`2.26x` faster than DFlash2's `4.070 ms`) with `0.0` CUDA-graph diff.
- **Lossless acceptance records:** `tau=3.4732` BF16 on 48 disjoint prompts (`48/48` lossless, `+0.2164` over DFlash2), rising to `tau=3.9285` (`4.93 tok/verify`, `+21.1%` vs DFlash2, `60/60` exact lossless) on the identical 193.7 MiB weights via Attention-Pointer Copy + Engram + `T=32` MC-SMC trees.
- **Live 3-tier silicon serving:** Beats 610 MiB DFlash2 live on BOTH tiers on a 250.00 W RTX 3090 (`354.8` Base mean, `402.8` edit, `824.7` `C=32` sum, `-363 MiB` VRAM) AND on an 80.00 W Laptop RTX 4090 (`207.2` Base / `30.7` Daily, `1.25 ms` FP16-Act TC `cos=0.999999`, `276.8` T2 live SSE, `502.0` `C=8` steady, `0` WDDM), and runs natively on 16 GB Apple M4 Metal (`-310 MiB` RAM, `0` swaps) with `+0 B` `CopyPtr + Engram T=16` hitting `48.84 tok/s` (`+33.5%`) edit, `56.83` `C=4` sum (`85.6%` Zero-FLOP), and `26.80 tok/s` Vision.
- **Honest falsification:** In-trunk QSA block-diffusion LoRA lowers masked CE `8.86 -> 5.75` yet leaves 1-step Top-1 stuck at `12.50%` and degrades causal prefix fidelity to `85.63%`.

```bibtex
@misc{tenorio2026vortexd,
  title        = {Vortex-D / Eolo: Hybrid-State Parallel Tree-Diffusion Drafting for Linear-Recurrent and Attention MoE Models},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  howpublished = {MuTheta Lab Preprint (GitHub Preprint; arXiv Jan/Feb 2027 Candidate)},
  url          = {https://github.com/MuThetaLabs/papers}
}
```

---

## 5. Splat-KV: Training-Free Analytical Gaussian MGF KV Compression

- **Full Title:** Splat-KV: Training-Free Long-Context KV Cache Compression via Analytical Gaussian Moment-Generating Functions and Salient Point-Splat Hybrids
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** `GitHub Preprint Ready` | `arXiv Dec 2026 Slot 1` (`cs.LG`, cross-list `cs.CL`)
- **Files:** [paper5-splat-kv/paper5-splat-kv.pdf](paper5-splat-kv/paper5-splat-kv.pdf) ([main.pdf](paper5-splat-kv/main.pdf)) | [main.tex](paper5-splat-kv/main.tex) | [references.bib](paper5-splat-kv/references.bib) | [arxiv_submission.tar.gz](paper5-splat-kv/arxiv_submission.tar.gz)

**Summary:** Splat-KV represents cold Transformer KV clusters as diagonal anisotropic Gaussian splats and evaluates closed-form expected softmax attention logits through the analytical Gaussian Moment-Generating Function (MGF), directly correcting the Jensen gap of mean pooling with zero training and zero learned parameters. Pairing zero-query-peeking global novelty-norm Salient Point-Splats with 16x Gaussian background splats achieves high exact long-context needle retrieval at 5.0x total KV memory compression.

**Headline Verified Numbers:**
- **Dense 36-layer `Qwen3-8B` 8K-64K scaling (`+60.0 pp` constant MGF lift at every length):** Keeping `8%` global novelty-norm salient keys exact over `16x` Splat-KV boosts 5-needle recall by exactly `+3/5 (+60.0 pp)` at `8K`, `16K`, `32K`, and `64K` (`17/20 = 85.0%` aggregate vs `5/20 = 25.0%` identical salient + Uniform and `0/20` pure `16x` Uniform), slashing 64K GPU KV `9,000 -> 1,795 MiB (-80.1%)` and peak VRAM `24.57 -> 17.08 GiB (-7.49 GiB at 17.0% eff KV)`. At `12%` salience (`20.6%` eff KV at 64K), Splat-KV holds `17/20` recall (`5/5` at 16K & 32K) while beating Uniform on PPL at all four lengths.
- **Hybrid 30-GDN + 10-QSA `Qwen4-35B-A3B` 8K-64K scaling (`19/20 = 95.0%` recall):** Keeping the 30 linear-recurrent GDN layers exact O(1) and compressing the 10 full-attention QSA layers, `Arm3` lifts `8K` recall `+1/5` (`3/5 -> 4/5`, `-0.0661` NLL) purely from MGF and hits `5/5 (100%)` needles and `100.0%` Top-1 across `16K-64K` (`19/20 = 95.0%` vs `0/20` pure `16x` Uniform), shrinking 64K QSA GPU KV `1,312.0 -> 311.0 MiB (-1.00 GiB)` while honestly showing exact GDN recurrence saturates both salient arms at `16K-64K`.
- **End-to-end 8K fidelity & explicit negative controls:** At `4x` pure compression on 8K Qwen3-8B, Clustered Splat-KV cuts PPL `5.522 -> 2.826` (`-2.70` vs Uniform, `-1.36` pure MGF, `78.12%` Top-1) and lifts `16x` cosine to `0.8973`. Pure un-augmented `16x` splatting loses passkeys (`0/3`), and local-window outlier scoring collapses needle recall from `4/5` to `0/5`.

```bibtex
@misc{tenorio2026splatkv,
  title        = {Splat-KV: Training-Free Long-Context KV Cache Compression via Analytical Gaussian Moment-Generating Functions and Salient Point-Splat Hybrids},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  howpublished = {MuTheta Lab Preprint (arXiv Dec 2026 Slot 1)},
  url          = {https://github.com/MuThetaLabs/papers}
}
```

---

## 6. BiCore: Bidirectional Intersecting-Weight Distillation

- **Full Title:** BiCore: Bidirectional Intersecting-Weight Distillation (`S_fwd intersect S_rev`) for Zero-Forgetting Reverse-Consistent Language Model Adaptation
- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab)
- **Status:** `GitHub Preprint Ready` | `arXiv Jan/Feb 2027 Candidate` (`cs.LG`, cross-list `cs.CL`)
- **Files:** [paper6-bicore/paper6-bicore.pdf](paper6-bicore/paper6-bicore.pdf) ([main.pdf](paper6-bicore/main.pdf)) | [main.tex](paper6-bicore/main.tex) | [references.bib](paper6-bicore/references.bib) | [arxiv_submission.tar.gz](paper6-bicore/arxiv_submission.tar.gz)

**Summary:** BiCore profiles per-row gradient sensitivity independently for forward generation (`X -> Y`) and reverse prompt reconstruction (`Y -> X`), isolating the compact intersecting weight core active in both directions. Restricting bidirectional distillation strictly to this 12% intersecting core slashes reverse perplexity by 8.21x while improving general text retention with zero catastrophic forgetting.

**Headline Verified Numbers:**
- **Compact bidirectional core:** Across `344,064` linear rows of Qwen3-1.7B, forward and reverse sensitivities correlate at `r = 0.4055` with `22.94%` top-12% Jaccard overlap (`3.59x` above chance) while differing from forward-only rows on `47.4%` of entries.
- **12% zero-forgetting sweet spot:** Updating strictly the `12%` intersecting core (`41,288` rows) cuts Forward NLL `0.6594 -> 0.1665` (beating 12% Random `0.1936`), collapses Reverse NLL `2.9431 -> 0.8381` (`8.21x` PPL reduction vs base; `6.90x` vs Forward-Only `2.7697`), and improves general retention NLL `1.9172 -> 1.6424` (`-0.2748`, zero forgetting).
- **Joint causal control & 2% sparsity floor:** Forward-Only tuning on the exact same `12%` intersection leaves Reverse NLL at `2.7277`, proving both the mask and bidirectional loss are required. Shrinking to a `2%` intersecting mask still beats `5%` Random Bidirectional (Forward `0.5029` vs `0.5146`) and `5%` Forward-Only (Reverse `2.3549` vs `2.9042`) at `2.5x` fewer tuned rows while revealing mild retention drift (`+0.1134`) and unchanged discrete greedy task pass (`15/32`) under 48-transcript budgets.

```bibtex
@misc{tenorio2026bicore,
  title        = {BiCore: Bidirectional Intersecting-Weight Distillation (S_fwd intersect S_rev) for Zero-Forgetting Reverse-Consistent Language Model Adaptation},
  author       = {Tenorio-Esparza, Marco P.},
  year         = {2026},
  month        = dec,
  howpublished = {MuTheta Lab Preprint (GitHub Preprint; arXiv Jan/Feb 2027 Candidate)},
  url          = {https://github.com/MuThetaLabs/papers}
}
```

---

## Reproducibility, Hardware Envelopes, and Prior-Art Acknowledgments

- **Verified Hardware Envelopes:** Consumer measurements enforce strict, continuously monitored power and memory limits: 24 GB RTX 3090 capped at `250.00 W` exact, 16 GB Laptop RTX 4090 capped at `80.00 W` exact (`0` WDDM paging), 16 GB Mac Mini M4 held to strictly `0` OS swap-outs, 12 GB RTX 2060 capped at `125.00 W` exact, and SOTA output budgets (`max_tokens = 131,072`).
- **Build From Source:** Each paper folder contains `main.tex`, `references.bib`, and a clean `arxiv_submission.tar.gz` (`main.tex`, `references.bib`, `main.bbl`, plus `figures/*.pdf` vector figures for Papers 3 and 5) compiling via `pdflatex` + `bibtex` with `0` undefined references and `0` overfull hboxes.
- **Prior Art:** Our work builds directly upon open research and systems foundations including QTIP, tqLLM, SealKV, StreamingLLM, TensorLean, FastKernels, Flash-GDN2, DFlash2, S-Code, 3D Gaussian Splatting, Orthogonal Procrustes / OFT, `llama.cpp/ggml`, and vLLM; complete citations appear in each paper's `references.bib`.
