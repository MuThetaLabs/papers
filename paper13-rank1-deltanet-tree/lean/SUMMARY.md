# Rank-one state logs for Gated DeltaNet trees

**PASS.** Lean 4.36.0 checked 23 theorems in `RankOneTree.lean`. The independent module replay exited 0. Six injected false equalities failed as expected.

## What the proof establishes

- Every stored node has an earlier parent or the common initial matrix. The `Fin n` parent table allows arbitrary branching and shared prefixes.
- For a chronological path of length L, let g be the product of all decays. Let gᵢ be the product of decays strictly after i. Empty products equal one.
- The dense state equals `g S₀ + Σᵢ gᵢ uᵢ kᵢᵀ`. The implementation visits ancestors newest first. It multiplies by later decays without dividing by prefix products.
- For a key or query z, the log computes `g (S₀ z) + Σᵢ gᵢ uᵢ (kᵢᵀ z)`. The key uses the parent path. The output query includes the current record.
- A zero decay eliminates every older contribution. The reset node's own update survives. Two distinct subsequent multipliers can yield the same two zero prefix products.
- An arbitrary record table correct only along the winning path suffices for commit. The modeled write trace contains exactly d² output cells per head. Discarded siblings add zero output cells.
- Parent traversal returns the same convolution window as copying each bounded history, including arbitrary initial history. Width four uses at most three prior tokens. One 32-bit parent word suffices for fewer than 2³² stored nodes.

## Payload accounting

Each node covers 30 layers and 32 heads per layer at d = 128. One MiB is 1,048,576 bytes. The limit column assumes only the indicated payload occupies 24 GiB.

| Payload | Bytes/head | Bytes/node | MiB for 512 nodes | Maximum nodes in 24 GiB |
|---|---:|---:|---:|---:|
| FP32 dense clone | 65,536 | 62,914,560 | 30,720 | 409 |
| FP32 u, k, decay | 1,028 | 986,880 | 481.875 | 26,112 |
| FP16 u, k and FP32 decay | 516 | 495,360 | 241.875 | 52,022 |

For positive d, dividing dense bytes by full log bytes gives d²/(2d+1) for FP32 and d²/(d+1) for mixed storage. At d = 128 these exceed 63.75× and 127×. Keeping only u takes 512 bytes per head and saves a factor of 128 if k and the decay already exist elsewhere.

The algebra uses `Lean.Grind.CommRing` from `Init`. It makes no floating-point bit-parity claim. Mixed storage can change outputs. The counts exclude the shared root, parent indices, convolution inputs, routing, allocator overhead and scratch space. The model counts logical state writes. It does not measure device traffic, latency or a serving limit.

## Verification

The 58 named source declarations comprise 14 algebra, tree, commit and convolution theorems, 4 payload theorems, 5 adversarial theorems, 30 definitions, 2 abbreviations and 3 structures. The structural group includes the parent-word bound. Counts exclude generated declarations.

All theorem dependencies are contained in `{propext, Quot.sound}`. Three theorems are axiom-free. The compiler issued zero warnings. `RECEIPT.json` includes per-declaration dependencies, the replay transcript, and the isolated false-claim inputs and diagnostics.

| Injected change | Correct | Incorrect |
|---|---:|---:|
| Omit ancestor key products | 3 | 5 |
| Drop later decay | 6 | 2 |
| Divide zero prefixes | 6 | 0 |
| Return 3 for every zero pair | 4 on the second path | 3 |
| Read a sibling state | 2 | 9 |
| Read a sibling convolution history | [2, 0, 7, 8] | [2, 1, 0, 7] |

## Reproduce

Run from this directory with Lean 4.36.0 on the path. No package download is required.

```powershell
$env:LEAN_PATH = (Get-Location).Path
$env:LEAN_NUM_THREADS = '1'
$env:OMP_NUM_THREADS = '1'
$env:CUDA_VISIBLE_DEVICES = '-1'
lean -j1 -M1536 -o RankOneTree.olean RankOneTree.lean
leanchecker -v RankOneTree
```

The compiled module is a local replay byproduct. The source and two text records form the distribution.
