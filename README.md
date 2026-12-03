# Chebyshev psi lower bound in Lean 4

An explicit bound for the second Chebyshev function, formalized in Lean 4 with Mathlib. For every real $x$ between $10^{10}$ and $10^{12}$ inclusive, the proof shows

$$
x - \psi(x) \le 0.94\sqrt{x}.
$$

`Chebyshev.psi` is the prime-power sum $\psi(x) = \sum_{p^k\le x} \log p$. The bound gives an explicit lower estimate for this prime-counting function through one trillion.

## Lean theorem

```lean
theorem Conjectures.Cuts.Task8ee887b3d92e71b72a9fbd09 :
    ∀ (x1 : ℝ), (10 : ℝ) ^ (10 : ℕ) ≤ x1 →
      x1 ≤ (10 : ℝ) ^ (12 : ℕ) → x1 - Chebyshev.psi x1 ≤ 0.94 * √x1
```

[Proof source](lean/Conjectures/Cuts/Task8ee887b3d92e71b72a9fbd09.lean#L2440)

The proof combines the published bound through $10^{11}$ with a segmented sieve certificate for the upper interval. Each segment checks prime counts and first moments, which, together with certified logarithm bounds and interval composition, imply the inequality over the real interval.

## Reproduce the check

Install [Lean through Elan](https://github.com/leanprover/elan). The checked-in toolchain file selects Lean **4.36.0**, and the Lake manifest pins Mathlib to [`fc4f59e`](https://github.com/leanprover-community/mathlib4/commit/fc4f59e577feb1a4956671bc04ac18aaaf8cd842) and locks its transitive dependencies.

```bash
git clone https://github.com/LiYian2/chebyshev-psi-bound-lean.git
cd chebyshev-psi-bound-lean/lean
lake exe cache get
../scripts/verify.sh
```

The script builds the nine included Goldbach dependencies and the target proof from source, one module at a time. It then invokes `leanchecker` for an independent kernel replay of the target module. Allow at least 16 GB of RAM for the larger dependency builds.

The published proof is byte-for-byte identical to the source previously checked on Linux x86-64. With the imports already compiled, the target build took about 10.4 minutes and peaked at 8.8 GiB of RAM. The kernel replay took about 10 minutes and peaked at 8.1 GiB. The theorem's axioms are `propext`, `Classical.choice`, and `Quot.sound`.

Proof source SHA-256

```text
ef5a1fe81956056cdc3edd56a27a400e0dea54b09a3d4c180f02a2566cd3c3de
```

## Provenance and license

This is an independent publication of the locally verified proof prepared for [Goldbach cut `L-goldbach-cut-8ee887b3d92e71b72a9fbd09`](https://www.goldbach.tech/api/task?lemma=L-goldbach-cut-8ee887b3d92e71b72a9fbd09). Goldbach Desk superseded that task before issuing a Jenkins verdict for this proof.

The nine included Lean modules are unchanged copies of the published [Goldbach project](https://github.com/CGandGameEngineLearner/goldbach-proofs) sources at the commits below.

| Module | Role | Upstream commit |
| --- | --- | --- |
| `Task1a84cf0e5a18f577266c9f75` | Base certificate for the lower interval | [`b7f8748`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/b7f874857e6d79576ad4476a04b807492517ae2c) |
| `Task37c554ff148b52930367d702` | Continuation certificate for the lower interval | [`2c04473`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/2c0447399aed24d04651906592fdba4cf67e45cb) |
| `Taska94d632967570e9e5d4aeac8` | Chebyshev range bounds and logarithm enclosures | [`f2fde0c`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/f2fde0ca298aaeef471af5fa7eac0b23fe556a25) |
| `Task205278aa2a17617033c3bd76` | Segmented sieve and composable prefix checks | [`f9b2ca4`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/f9b2ca4fc1c23c13e501d7566cbfcc344c81c3a2) |
| `Task875e5842896d193009aad8d8` | Upper-interval prefix | [`5b207a3`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/5b207a3607ea342642d1290004ec80b50a065668) |
| `Task9517ac57ee2129528abaeb93` | Upper-interval prefix | [`bd33c39`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/bd33c3941beb57f59da0b63e7a0614343104e7cf) |
| `Task7009fae2c18e45438884b677` | Upper-interval prefix and final certificate machinery | [`986f38a`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/986f38afe49d756b00e9b69f2caf837753cba880) |
| `Taskc27cac43f8f4bdd17e27ee6b` | One-sided bound on $[10^{10},10^{11}]$ | [`d32e2e1`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/d32e2e18154abcd2ae2fa69e52d9fcfd05cf2fd6) |
| `Cut1e2d4359fe05a438a261b0dc` | Interval gluing lemma | [`d0fcd25`](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/d0fcd25e2f7ca4bf4cc37ff197282795d2bb9266) |

The main proof rechecks the middle certificate records published by KeWang0622 and uses the subdivision widths from their later certificate for the last interval. The final endpoint values were generated independently and are checked in Lean. [Middle certificate](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/c3d619fb8a5869681a80e3e471cd7deb3c799bef) · [Final certificate](https://github.com/CGandGameEngineLearner/goldbach-proofs/commit/8c2e12702cb1b2604af215f99ad837bed35c9621)

The proof and included Goldbach files are distributed under the [Apache License 2.0](LICENSE).

## 中文简介

本仓库给出第二切比雪夫函数（Chebyshev psi）的 Lean 4 形式化下界。对每个实数 $x \in [10^{10},10^{12}]$，均有 $x-\psi(x)\le 0.94\sqrt{x}$。证明使用分段筛证书，并由 Lean 内核检查。上面的复现命令会按锁定版本编译九个依赖和主证明，再用 `leanchecker` 重放主模块。
