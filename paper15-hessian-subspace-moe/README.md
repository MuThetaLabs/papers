# Hessian-Weighted Active-Subspace Clustering and Sub-2-Bit LOP3.LUT Residual Coding for Mixture-of-Experts Compression (`v1.1`)

- **Author:** Marco P. Tenorio-Esparza (MuTheta Lab, `mtenorio@mutheta.dev`)
- **Status:** `LIVE_ON_ZENODO` (`v1.1`) | `READY_FOR_ARXIV` (`cs.LG`, cross-list `cs.AR`, `cs.DC`, `cs.LO`)
- **DOI:** [https://doi.org/10.5281/zenodo.25579946](https://doi.org/10.5281/zenodo.25579946) (`10.5281/zenodo.25579946`)
- **Files:** [paper15-hessian-subspace-moe.pdf](paper15-hessian-subspace-moe.pdf) ([main.pdf](main.pdf), `13 pp`, `454,309 B`, SHA-256 `24920197a14356235f3f42511d77f7674820e9913565e84d5e9ec2fa7cf7b5a8`) | [main.tex](main.tex) | [references.bib](references.bib) | [arxiv_submission.tar.gz](arxiv_submission.tar.gz) (`102,826 B`, `5` files incl. `2` vector PDF figures, SHA-256 `1c499a616006ca25516ce991144e9f9bf4247319f215de299ac7bf893d068d6f`) | [lean/HessianSubspaceMoE.lean](lean/HessianSubspaceMoE.lean) (`30,278 B`, SHA-256 `c7dcba0250a03b7b7e618f3178397fdeb736d081c7d334852cf52716217aed99`, Apache-2.0)

## Verified summary (`v1.1` matched Blackwell frontier)

- **Full 40-layer Qwen4-35B-A3B BF16 matched frontier (Blackwell `sm_120`, `10,240` experts, `738` held-out tokens, `0` NaN/Inf, `80.55 GiB` peak VRAM, FWHT64 + damped LDLQ `lambda=0.50`):**
  - `BF16` (`16.000 bpw`, `60.000 GiB`): PPL `5.4960`, top-1 `100.00%` (`code 1.6346 / json 7.0488 / math 5.0537 / prose 47.7188`).
  - `INT4 g128` (`4.125 bpw`, `15.469 GiB`): PPL `5.5416` (`+0.0456`), top-1 `92.55%`.
  - `INT3 g128` (`3.125 bpw`, `11.719 GiB`): PPL `6.2761` (`+0.7801`), top-1 `85.77%`.
  - **`K=8, Scale-Inv H_out` (`2.404 bpw`, `9.014 GiB`):** PPL **`5.4943`** (`-0.0017` vs BF16, **`-0.0473` lower than `INT4` at `-41.7%` slab size**, `6.66x` below BF16, `code 1.6300 / json 7.2422 / math 4.9338 / prose 48.0547`, top-1 `89.30%`).
  - **`K=8, Proxy H_out` (`1.904 bpw`, `7.139 GiB` sub-2-bit):** PPL **`5.6685`** (`+0.1725` vs BF16, **`-0.6076` below `INT3` at `-39.1%` size**, replicated identically to 4 decimals across two independent Blackwell runs, `code 1.6221 / math 5.0499`, top-1 `85.50%`).
  - **`K=8, Proxy H_out` (`1.654 bpw`, `6.201 GiB` ultra sub-2-bit):** PPL **`6.2452`** (`+0.7492` vs BF16, **`-0.0309` lower than same-run `INT3` at `-47.1%` slab size**, `math 5.5274 / prose 62.4423`, top-1 `80.89%`).
  - Transparent companion arms: `K=16, Proxy H_out` (`2.417 bpw`, `9.063 GiB`): `5.6765` PPL; `K=8, Scale-Inv H_out` (`1.904 bpw`, `7.139 GiB`): `5.6986` PPL (`prose 50.4777`).
- **Fixed-`1.904`-bpw causal ablation (`7.139 GiB`):** Raw v1 (`6.7680` / `7.0085`) -> `+FWHT64` (`6.5662`, `-0.2018`) -> `+damp=0.01 LDLQ` (`7.1703`, `+0.6041` rank-deficient `1073/2048` Gram blowup) -> `H_in` mixed no-LDLQ (`6.4252`, `121` hi-tier in `L0..24`) -> proxy `H_out` no-LDLQ (`6.1282`, `-0.2970`, `1,262` hi-tier in `L0..24` = `10.4x`) -> `+damp=0.50 LDLQ` (`5.6685`, `-0.4597`). Scale-invariant routed-output score eliminates `(c W_up, W_down/c)` SwiGLU rescaling bias (`592` hi-tier in `L0..24`, `top10_overlap=55.27%`, Spearman `rho=0.5286` vs proxy `H_out`).
- **Mechanized Lean `4.36.0` (`Init`-only, zero Mathlib):** `115` named declarations (`86` theorems, `19` axiom-free, axiom union `{propext, Quot.sound}`, `0` `sorry`, `0` warnings, `leanchecker -v` exit `0`, `11/11` isolated mutants rejected, universal `BitVec 32` `0xE4` vs `0xCA` vs `0xA8`, exact `731/384 = 1.9036 bpw` / `7.1387 GiB` and `29/12 = 2.4167 bpw` / `9.0625 GiB`).

## Scope and limits

Full 40-layer results measure held-out perplexity and top-1 agreement across code/JSON/math/prose (not yet full downstream public QA/coding/vision evaluation on a compiled runtime binary). The 3-layer pilot used an interpolated `Qwen2.5-Coder-3B-Instruct` covariance spectrum; the standalone Blackwell `LOP3.LUT` microbenchmark ran faster than FP16 cuBLAS at `M=1` (`2.74x` on `down_512x2048`) but trailed INT4 `dp4a` latency across all 8 cells and showed `57,344 B` PyTorch eager matmul scratch allocation. Weak LDLQ damping (`0.01`) degrades perplexity under rank-deficient `1,073/2,048` Gram matrices, whereas `0.50` resolves it across all tested arms.

## License

Preprint: **CC BY 4.0**. Lean 4 proofs and code: **Apache License 2.0**.
