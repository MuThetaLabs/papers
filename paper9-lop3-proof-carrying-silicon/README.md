# Paper 9: Mechanized Lean 4 Specifications for Zero-VRAM GPU Bitwise Kernels and Synthesizable LUT3 RTL

**Full Title:** Mechanized Lean 4 Specifications for Zero-VRAM GPU Bitwise Kernels and Synthesizable `LUT3` RTL (`v1.1b`)  
**Author:** Marco P. Tenorio-Esparza ([MuTheta Lab](https://github.com/MuThetaLabs))  
**Contact:** `mtenorio@mutheta.dev` | Code: [MuThetaLabs/mih](https://github.com/MuThetaLabs/mih) | Preprints: [MuThetaLabs/papers](https://github.com/MuThetaLabs/papers) | **DOI:** [![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25429173.svg)](https://doi.org/10.5281/zenodo.25429173) ([https://doi.org/10.5281/zenodo.25429173](https://doi.org/10.5281/zenodo.25429173))  
**Stage:** **Zenodo LIVE** (`10.5281/zenodo.25429173`) · Certified `v1.1b` (`READY_FOR_ARXIV`, `14` pages, `0.00 pt` overfull, `471,942 B` PDF, `26,338 B` 3-member `arxiv_submission.tar.gz`) with inline vector TikZ figures (`main.pdf` / `paper9-lop3-proof-carrying-silicon.pdf`).

## Summary

We present a mechanized Lean `4.36.0` specification suite (`216` machine-checked declarations across eight suites: `128` positive proofs and `88` inverted negative checks, zero `sorry`, standard axioms only, `100%` `leanchecker -v` replay) modeling nine canonical three-input Boolean opcodes across NVIDIA PTX `LOP3.LUT`, Apple Metal, ARM NEON, and synthesizable FPGA `LUT3`/`LUT6` RTL, paired with a 32-bit aligned multi-target prototype emitter (`100,000` vectors = `9.6M` bits/backend, `0` mismatches across `.cu`/`.metal`/`.h`/`.v`) and hand-integrated kernels inside Haro Engine.

## Verified measurements

- **1-Billion-Token Hierarchical Binary KV Page Scorer (`0xC5`/`0xC3`/`0xEB`, `16.90 MiB` active working set backed by `476.84 MiB` flat leaf store):** Ada `L4` `18.64 us` (warm `48 MiB` L2, `ptxas -v` spill check only), Ampere `RTX 3090` (`250 W`) `26.30 us`, Turing `RTX 2060` (`125 W`) `74.20 us` (`568.96x` vs linearly extrapolated flat `d=256` FP16), Apple `M4` Metal `201.35 us` (`457.24x` vs linearly extrapolated flat `d=256` FP16; `4M` flat `20.54 us` / `18.14x`, `100M` flat `536.15 us` / `17.17x`).
- **Live `Qwen4-35B-A3B` Serving on `250.00 W` RTX 3090 (`0` spills across `165` hot kernels, `512/512` default-OFF parity & run-to-run restart determinism, Native Vision BF16 verified):**
  - Earlier raw unsticky `0xC5`/`0xC3` ablation: `64K` `253.35 -> 258.05 tok/s` (`1.52x` scan cut, `0%` `0xC5` pruning), `256K` `243.55 -> 262.33 tok/s` (`2.07x` scan cut, `0%` `0xC5` pruning), `1M` regressed via repeat loops (`224.41 -> 157.28` full / `208.66` loop-free, `0%` host RAM), `4M` regressed via Coda churn (`173.92 -> 154.28 tok/s`, Coda hit `63.30% -> 26.61%`, `56.3%` host-KV share).
  - Current `0xEB` Coda-sticky + dead-zone build: cures `1M` repeat loops (`217.08 -> 223.51 tok/s`, `+3.0%`, `1.79x` scan cut), lifts `4M` `C=1` decode `+20.5%` to **`205.44 tok/s`** vs `170.46 tok/s` baseline (Coda hit `67.87% -> 70.07%`, `2.61x` scan cut; `+ LDG.E.EF` `203.39 tok/s`, `70.78%` hit), lifts `256K C=4` aggregate `+8.1%` (`314.99 -> 340.52 tok/s`, `85.13 tok/s/stream`, `3.93x` scan cut), and keeps `1M C=2` above `120 tok/s/stream` (`140.39` vs `138.00 tok/s/stream`, `2.35x` scan cut). `256K C=1` (`252.41` vs `249.68 tok/s`) exposes `~3.6%` single-seed disjoint-prompt variance.
- **Zero-Weight-VRAM `151,936`-Vocab x `4`-Role Sampler Guardrail (`0x40`/`0x30`/`0xCA`, `144 B` I-cache, `607,744/607,744` exact, `0` cross-tenant bleed, tampered `0x40->0xFF` & `0x30->0xF0` rejected):** Standalone (`185.5 KiB` input planes, no FP32 logit write) `1.94 us` RTX 3090, `2.23 us` RTX 2060, `5.32 us` Ada L4, `16.07 us` Apple M4; live captured 35B CUDA-graph logit masking `7.64 us/step` (`270.56 -> 269.75 tok/s`, `-0.30%`, `+0.0 MiB` VRAM delta, non-adversarial baseline prompt).
- **Verified Auxiliary Microbenchmarks & Gate Scaling:** 32-way `0x10` swarm mask (`2.48 us` RTX 3090, `6.25 us` Ada L4, `2,097,152` branches, `0` diffs); 448-gate zero-VRAM kernel (`2.18 us` at `B=1`, `4.03 us` at `B=65,536`, `7,277.2 G gates/s`, `455` `LOP3.LUT` SASS, `24` regs). Gate-count sweep (`G=256..6,144`, `4..96 KiB`) scales linearly on both Ada L4 (`6.100 us/1K` marginal) and RTX 3090 (`4.56 us/1K`, `R^2=0.999999`) with no observed L1I cliff (SM L1I is `128 KiB`). Prototype emitter `fused_3stage.cu` compiles offline via `nvcc` + `cuobjdump --dump-sass` across `sm_75/80/86/89` to `21-22` regs, `0` spills, and `19` `LOP3.LUT` SASS.

## Public benchmark quality

This paper reports mechanized Lean `4.36.0` specifications, cross-vendor silicon timings, SASS spill audits, memory/power envelopes, and bit-exact parity. Matched-prompt multi-seed public long-context accuracy benchmarks (RULER, LongBench v2) evaluating lossy 1-bit KV pre-scoring remain open future work.

## Reproducibility and hardware envelope

- **Power & swap disclosures:** RTX 3090 enforced at `250.00 W` (`0` cap breaches across timed sessions, max `71.0 C`, `0` timed-cell swaps), RTX 2060 enforced at `125.0 W` (`<= 150 W` cap, `0` cell swaps through `2M`; `4M C=1` boot hit pinned host-RAM limit with `1,432` swap pages on Coda OFF), Ada L4 `0` swap (`ptxas -v` spill check only), Apple M4 `0` OS swap-outs.
- **Explicit TCB & exclusions:** Python code emission, hand-written Haro C++/CUDA/Metal kernels, and vendor compilers remain in the TCB; although emitted `.cu`/`.metal`/`.h`/`.v` artifacts pass 32-bit differential alignment (`100,000` vectors = `9.6M` bits, `0` mismatches), emitted `.metal`/NEON `.h` files and FPGA place-and-route timing remain unmeasured on hardware. Three flawed earlier microbenchmarks (buggy DFA harness, 32-bit-key L2-resident XOR cipher, and naive scalar FP16 MLP baseline) were excluded from `v1.1b`.

## Provenance and notice

Prior art includes Proof-Carrying Code, CompCert, Lean 4, TensorLean, Quest, SimHash, Outlines, XGrammar, DiffLogic, Keccak, PagedAttention, SealKV, and FastKernels.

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
