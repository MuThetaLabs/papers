# Paper 8: MoE-to-Dense and Its Opposite

**Full Title:** MoE-to-Dense and Its Opposite: Zero-Materialization Quantized MMA, MVCC Cross-Stream Page Coalescing, Activation-Shipping Crossover Bounds, and Billion-Token Working Memory  
**Author:** Marco P. Tenorio-Esparza ([MuTheta Lab](https://github.com/MuThetaLabs))  
**Contact:** `mtenorio@mutheta.dev` | Code: [MuThetaLabs/mih](https://github.com/MuThetaLabs/mih) | **DOI:** [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25429120.svg)](https://doi.org/10.5281/zenodo.25429120) ([https://doi.org/10.5281/zenodo.25429120](https://doi.org/10.5281/zenodo.25429120))  
**Stage:** **Zenodo LIVE** (`10.5281/zenodo.25429120`) · Compiled PDF (`main.pdf` / `paper8-moe2dense-and-opposite.pdf`, 17 pages, 394,371 bytes) + clean `arxiv_submission.tar.gz` source bundle (30,296 bytes: `main.tex`, `references.bib`, `main.bbl`; 2 inline TikZ vector figures, 9 tables).

## Summary

We measured separate microbenchmarks, trace replays, analytical controller models, and live serving runs spanning two complementary sparse Mixture-of-Experts (MoE) operating regimes:

1. **MoE-to-Dense (high-multiplicity regime):** Zero-materialization `Mih-MMA v2/v3` kernels decode trellis-quantized weights inside GPU or Metal registers without writing temporary FP16 tiles to device memory; orthogonal blockwise `RMSNorm` folding cuts per-layer `WHT-128` calls from six to two in the specified graph; MVCC origin-key coalescing deduplicates shared cold KV page transfers; and matched slot/recurrent-state compaction scales concurrency across CUDA and Metal.
2. **Activation-shipping opposite (low-multiplicity regime):** Machine-checked Lean `4.36.0` proofs establish the byte crossover inequality `m < 3fw / (2a)` (final winning integer counts `191`, `575`, and `767` for 4-bit weights and BF16 activations; first non-winners `192`, `576`, and `768`) plus dual overlap conditions, while live component microbenchmarks show that host codec speed governs wall-time gains (`AVX2 Q4_128` reaches `2.57x` over PCIe Gen4 x8 weight pulls on `18.80 MB` experts while CPU-bound trellis decoding stays off).
3. **Addressable two-tier billion-token DRAM & upstream portability:** Two complementary host-DRAM representations hold one billion addressable tokens per tier simultaneously (`42.477 GB` = `39.560 GiB`, distinct from the separate active `4M` GPU serving stage), and porting standalone opt-in `-cts q8_0` GDN recurrent-state compaction (`3.765x`) onto upstream `llama.cpp` (`e3f4539`) doubles tested passing concurrency on a `24 GB` RTX 3090 from `C=32` to `C=64`.

## Verified measurements (separate protocols and scopes)

- **Lean `4.36.0` Formal Audits:** `53` core theorems (`42` positive + `11` negative counterexamples, `0 sorry`, `leanchecker` replayed; editorial partition `5/3, 7/1, 16/4, 7/2, 7/1`) plus a separate `63`-theorem modeled DDR4 memory-controller suite (`45` positive + `18` counterexamples, `18/18` inverted mutations rejected, `0 sorry`; modeled-only, zero live DDR4 measurements).
- **Standalone Rotating-Pool `Mih-MMA` (Table 2):** Laptop RTX 4090 `80 W` (`v2` base `M=1` `331.61 GB/s` = `84.8%` of `390.86 GB/s` measured / `57.6%` nominal; `v3` `39.18`/`39.52 TFLOP/s`, `28/28` `kv4` & `26/28` `kv6` vs BLAS; `34` bench / `205` linked zero-spill entries); Blackwell `96 GB` `sm_120` over `384.09 MiB` pool (`58` audited incl. `50` `v2`; `752.6 GB/s` = `51.41%` measured / `47.11%` nominal; `27/32` vs BLAS, `31/32` vs vector; companion `754.5 GB/s`; live Blackwell serving pairs remain withheld pending matched baseline/candidate receipts); RTX 3090 `250 W` (`73` bench / `48` linked zero-spill; `375.46 GB/s` = `44.7%` measured / `40.1%` nominal; companion `400.5 GB/s`); Apple M4 Metal (`55.8 GB/s` = `46.5%` of `120 GB/s` nominal bus; `1.44x-2.02x` vs Metal `v1`; offline folded `RMSNorm` `3.78x-3.96x`; CUDA spill audits do not cover Metal).
- **Live CUDA Serving & Upstream `llama.cpp` Portability (Tables 3 & 4):** RTX 3090 `250 W` (`C=32 x 64K` novel `103.56 -> 155.93 tok/s` = `1.506x`; `C=32` edit sweep 1 `112.51 -> 181.59` full & `116.78 -> 221.57` LF at `3.53x` coalescing; `C=48 x 512K` novel `72.51 -> 91.48` full; `C=64` edit `69.67 -> 88.97` LF; `1,668.04 GiB` = `1.7910 TB` saved across 8 enabled cells / `155.3M` requests; separate `11.13M`-request integrity gate verified `0` cross-gen leaks); Laptop RTX 4090 `80 W` (`1M` `v3` prefill `1,431.3 -> 2,436.1 tok/s` = `1.702x`, `-312.2 s` cold TTFT; matched `C=8` slot compaction `4.34x` from `266.2 -> 61.4 MiB/slot`; distinct `C=32` runs `92.44/143.96` with `hot=640`/`v0.6` and `94.03/139.70` with `hot=512`/`v0.9`; `C=2 x 1M` `72.81/73.87`, `C=3 x 512K` `89.31/88.07`, `C=4 x 512K` `82.67/76.95` with `40/40` model layers in VRAM and cold KV tiered in host RAM); Upstream `llama.cpp@e3f4539` `-cts q8_0` on RTX 3090 (`3.765x` standalone GDN `S` compaction `60.00 -> 15.94 MiB/slot`, doubles tested passing `C_max` `32 -> 64` at `438.74 tok/s` agg, `64/64` EOS, lossy `30/512` vs `f32`, `512/512` default-OFF, `0/832` erase diff).
- **Component Dual-Codec Crossover & Trace Replays (Tables 5 & 6):** Live laptop PCIe Gen4 x8 component timings (`835,584 B` to `18,800,640 B`) reach `2.57x` (`0.8553` vs `2.1985 ms`, `1,808x` byte cut) with AVX2 `Q4_128` (`19.58-34.56 GB/s`, max abs err `0.00097-0.00153`) while host `TQT-c2` stays OFF (`1.84-3.67 GB/s`, `0.259x-0.396x`); `40L` 8-token span overlap hits `1.478x` (`81.84%` DMA time fraction). Desktop `kv6` 1-row activation shipping runs `0.0866` vs `0.0983 ms` (`~1.14x`, `150x` fewer bytes, `0.00652` timed max abs err) and shadow overlap cuts DMA stall `84.4%-97.4%` (`1.17x-1.20x` total). On real `OLMoE-1B-7B` traces (L4), `S3_k8` cuts loads `34.1%` (`1.138x` wall), modeled hybrid speedups reach `5.93x`/`48.52x` (`r=8`), and `L->L+2` ridge lookahead (`0.7913 -> 0.8096`, `1.83` percentage points, placebo `0.1254`) missed promotion on this trace.
- **16 GB Apple Mac Mini M4 (Table 7):** Fixed 512-token probes reach `46.03 tok/s` (`11.1 s`, `1.518x` vs `30.32` drafter-free target) and single-stream contexts reach `1M` (`23.89 tok/s` turn 1, warm turn 2 hits cap; zero within-cell swaps, `+76` outside-cell session pages); zero-copy UMA microbenchmark completes an `18.80 MB` / `9.69 MB` expert in `200.48 us` on Metal (`232.27 us` `NEON-6T`) vs modeled `723.14 us` PCIe4 stall; compact `Vortex-D v1.0` (`-74.31 MiB` Metal trunk) multi-stream CoW reaches `C=10 x 64K` (`41.37 tok/s` agg, `10/10` EOS) and `C=3 x 512K` (`1.57M` live tokens, `33.55 tok/s` agg, `3/3` EOS; `C=4 x 512K` hits `0 MiB` free Metal; `+56` pages on aborted first `C=10` attempt, `0` within-cell swaps across completed cells).
- **Addressable Billion-Token DRAM (Table 8):** Simultaneous two-tier host allocation (`42.477 GB`, `5.896 ms` Tier-1 wake, `6.3 us` Tier-2 lookup; `6.212 TB` unshared cold-NVMe is arithmetic only) plus separate active `4M` GPU serving (`151.33 tok/s`, `29.48 s`).

## Public benchmark quality

In Section 4.7 (Table 9), a `111`-call six-suite partial-subset public pilot (`37` items x `3` modes from a `132`-entry BF16 bank; versioned corpus and scorer revisions listed in Section 4.7) observes `83.93%` (`kv6 ON`) vs `78.69%` BF16 bank (95% bootstrap CI `[-1.23, +11.55]` percentage points; item-clustered `[-1.07, +11.55]`), leaving quality equivalence unresolved; matched warm turn-2 TTFT drops `1.85x` on `kv6` (`324.46` to `175.20 ms`, OFF to ON) and `1.83x` on `kv5` (`325.24` to `178.00 ms`, OFF to ON). Full-dataset public benchmark evaluations against matched BF16 references remain tracked separately in `haro-oss-v11-rc1/BENCHMARKS.md`.

## Reproducibility and hardware envelope

- **Power & swap disclosures:** RTX 3090 enforced at `250.00 W` (zero within-cell swaps; broader multi-cell host window recorded `160` pages; in upstream `llama.cpp` testing, passing ladder and isolation cells recorded zero swap-outs, separate `f32`, `f16`, and `Q8` diagnostic runs recorded `4,330`, `4,383`, and `3,538` host swap-out pages, and the failed `f16` `C=64` cell recorded four), Laptop RTX 4090 enforced at `80.000 W` (`0` WDDM warnings), Apple M4 `0` within-cell swap delta (`+76` and `+56` outside-cell session pages disclosed), Blackwell standalone pool `384.09 MiB` (`3x` L2).
- **Build commands:**
```sh
pdflatex -interaction=nonstopmode main.tex
bibtex main
pdflatex -interaction=nonstopmode main.tex
pdflatex -interaction=nonstopmode main.tex
```

## Provenance and notice

Files in this folder: `main.pdf` / `paper8-moe2dense-and-opposite.pdf` (compiled 17-page PDF, 394,371 bytes), `main.tex` (manuscript with 2 inline TikZ vector figures and 9 tables), `references.bib` (complete bibliography), and `arxiv_submission.tar.gz` (clean 30,296-byte source bundle containing `main.tex`, `references.bib`, and `main.bbl`). Prior-art citations include `QTIP`, `QuIP#`, `AWQ`, `tqLLM`, `SealKV`, `StreamingLLM`, `vLLM`, `LMCache`, `Mooncake`, `MoE-Infinity`, `TensorLean`, `FastKernels`, and `llama.cpp/ggml` (`e3f4539`).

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
