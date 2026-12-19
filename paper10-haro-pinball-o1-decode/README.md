# Paper 10: Bounded-Depth `O(log_16 L)` Context Screening, `0xEB` Host-KV Hysteresis, and Lock-Free On-GPU Particle Scheduling

**Full Title:** Bounded-Depth `O(log_16 L)` Context Screening, `0xEB` Host-KV Hysteresis, and Lock-Free On-GPU Particle Scheduling for Hybrid MoE Serving (`v1.1c`)  
**Author:** Marco P. Tenorio-Esparza ([MuTheta Lab](https://github.com/MuThetaLabs))  
**Contact:** `mtenorio@mutheta.dev` | Code: [MuThetaLabs/mih](https://github.com/MuThetaLabs/mih) | Preprints: [MuThetaLabs/papers](https://github.com/MuThetaLabs/papers) | **DOI:** [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25429266.svg)](https://doi.org/10.5281/zenodo.25429266) ([https://doi.org/10.5281/zenodo.25429266](https://doi.org/10.5281/zenodo.25429266))  
**Stage:** **Zenodo LIVE** (`10.5281/zenodo.25429266`) · Certified `v1.1c` (`READY_FOR_ARXIV`, `14` pages, `0.00 pt` overfull, `479,126 B` PDF `1b3374b8`, `25,515 B` 3-member `arxiv_submission.tar.gz` `cb8bd106`) with two inline vector TikZ figures (`main.pdf` / `paper10-haro-pinball-o1-decode.pdf`).

## Summary

We combine hierarchical `b=16` `LOP3.LUT` bitwise KV page screening (`0xC5`/`0xC3`) with `0xEB` Coda-sticky host-KV hysteresis, the lock-free `Haro-Pinball` on-GPU particle-queue MoE scheduler (`0xEA`/`0x80`/`0xCA`, `__match_any_sync` coalescing), `Haro-Coda` speculative host-KV amortization, and copy-on-write sleep-consolidated `.hctx` working memory, backed by `618` strictly constructive Lean `4.36.0` abstract specification declarations (`12` suites / `24` modules, `382` positive proofs + `236` kernel-inversion-rejected counterexamples, `0` `sorry`, `0` `Classical.choice`, `100%` `leanchecker -v` replayed; explicit TCB: hardware CUDA/PTX, Metal, NEON, and Verilog implementations lie outside the Lean TCB).

## Verified measurements

- **Live `35B` Hybrid MoE Serving (`Native Vision BF16` active, `0` OS swaps, `max_tokens = 131,072`):** On a `250.00 W` RTX 3090 (`165` `0`-spill `sm_86` kernels, `512/512` OFF parity & ON restart determinism), `0xEB` Coda-sticky hysteresis cures raw 1-bit `4M` churn and lifts `4M C=1` decode `+20.5%` (`170.46 -> 205.44 tok/s`, `70.07%` Coda hit / `3.34x` PCIe cut, `2.61x` scan cut), `256K C=4` to `340.52 agg` (`+8.1%`), and `1M C=2` to `138.00-140.39 tok/s/stream` (`>= 120`). On `125 W` `12 GB` RTX 2060, `144 MiB` Coda cache lifts `2M` `+28.21%` to `75.16 tok/s` (`9,708/9,708` exact `Splat-KV ON`). On `16 GB` Apple M4 (`0` OS swap-outs), `1M` (`1,042,008` tok) + Native Vision BF16 resident simultaneously reaches `205.18 tok/s` prefill, `26.154` T1 / `32.129` T2 `tok/s`, and `2.079 s` warm TTFT (`11.156 GiB` RSS), alongside standalone M4 Metal `1B` KV screening in `201.35 us` (`457.2x`) and `16.07 us` `0 B` VRAM guardrails.
- **Standalone CUDA Surrogates (`Vision: NOT_RUN`, `0` spills, `0 B` leak):** Bounded-depth `O(log_16 L)` `64K -> 1B` curve flatness `1.0076x` (`sm_86`) / `1.0151x` (`sm_89`, `2.588 -> 2.599 ms`, `0%` FN, empirical `64 MiB` `2.099x` PCIe cliff), synthetic `40L` spin-wait `Haro-Pinball` `C=64` HoL cut `7.798x` (`sm_86`, `1.025x` makespan) / `7.796x` (`sm_89`, `1.028x` makespan, `4.0x` coalescing), synthetic ideal `alpha=1.0` `Haro-Coda` `4.001x` PCIe / `3.651x` H2D+dot cut at `tau=4`, `Sleep .hctx` `0/16,384` `0xC5` violations & `131,072/131,072` `0` torn reads, `NSP-Swarm K=16` `13.0x` VRAM cut, `64 KiB` Virtual `PTE-Tuning` `48.71 us` switch, Hysteresis QoS `100.0%` thrash cut, and `748B` Dual-Codec `H=96/384` `+4.048 dB` @ `435.73 GB/s` L2-cache-resident on `3.93 MB` (cold-L2 `256 MiB` DRAM audit: `MIH1 170.17` vs `Q4_128 218.80 GB/s`).

## Public benchmark quality

Paper 10 reports mechanized Lean `4.36.0` abstract specification proofs, live multi-machine hardware throughput and latency, VRAM/PCIe budgets, SASS spill audits, and `0-ULP` / `512/512` bit-exact parity. Full-dataset matched-BF16 public quality evaluations of lossy KV pre-scoring remain open work tracked in `MuThetaLabs/haro`.

## Reproducibility and hardware envelope

- **Power & swap disclosures:** Home VM RTX 3090 enforced at `250.00 W`, Laptop RTX 4090 enforced at `80.000 W`, Edge `12 GB` RTX 2060 enforced at `125.0 W <= 150.0 W`, Apple M4 `0` OS swap-outs, and `max_tokens = 131,072`.
- **Build from source:** `pdflatex main.tex && bibtex main && pdflatex main.tex && pdflatex main.tex` compiles cleanly with `0` warnings and `0.00 pt` overfull hboxes.

## Provenance and notice

Licensed under **CC BY 4.0** (manuscript) and **Apache License 2.0** (Lean `4.36.0` specifications and kernels at [MuThetaLabs/mih](https://github.com/MuThetaLabs/mih)). Prior art includes Barnes-Hut, Proof-Carrying Code, Keccak, Lean 4, TensorLean, FlashAttention, Orca, PagedAttention, Sarathi-Serve, QTIP, SealKV, and `llama.cpp/ggml`.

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
