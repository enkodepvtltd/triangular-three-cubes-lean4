# Parametric Pell Reductions for Sums of Three Cubes over Scaled Triangular Numbers

**Classification, an obstruction theorem, and a Lean 4 formalization.**

* **Author:** Russel Krishna, Enkode Developers and Technologies Private Limited
* **Status:** Preprint, 31 December 2026 (not yet peer reviewed)

## Overview

We study representations of the form:
$$x^3 + y^3 + z^3 = k \cdot T_n, \quad T_n = \frac{n(n+1)}{2}$$

The ansatz $(x, y, z) = (-m, -1, m+1)$ reduces this to the generalized Pell equation:
$$6(2m+1)^2 - k(2n+1)^2 = 6 - k$$

## Main Results

* **Pell closure:** If $k \neq 6s^2$ and one solution with $m, n \geq 0$ exists, there are infinitely many.
* **Classification:** For $1 \leq k \leq 50$, a solution with $n \leq 5000$ exists for every $k$ except $k = 24$.
* **Obstruction:** For $k = 6s^2$, $s > 1$, the equation has only finitely many integer solutions.
* **Bypass:** For $k = 24$, the triple $(-2m, -2, 2m+2)$ gives an infinite family through $(2n+1)^2 - 2(2m+1)^2 = -1$.

### Example ($k = 7$)

| $m$ | $n$ | $7 \cdot T_n$ |
| :--- | :--- | :--- |
| 13 | 12 | 546 |
| 350 | 324 | 368,550 |
| 9,099 | 8,424 | 248,402,700 |

## Repository Contents

| File | Description |
| :--- | :--- |
| `Triangular_Cubes_Lean4_Research_Paper_v2.pdf` | The paper |
| `proof.lean` | Lean 4 formalization (Mathlib, no `sorry`) |
| `classify_k.py` | Classification for $1 \leq k \leq 50$ |
| `shifted_ansatz.py` | Shifted families for $k = 24$ |
| `lakefile.toml`, `lake-manifest.json`, `lean-toolchain` | Pinned build configuration |

## Reproducing the Results

**Formal proofs** (requires `elan`):
```bash
lake exe cache get
lake build
Use code with caution.
Computations (Python 3, standard library only):
bash
python3 classify_k.py
python3 shifted_ansatz.py
Use code with caution.

Scope of the Formal Verification

• Checked in Lean: The implications from the Pell equations to the cube-sum identities, the unit-composition step and strict growth, the obstruction factorization, the $k = 24$ recurrence, and the mod 9 lemma for $k = 7$.
• Not formalized: Existence of Pell units, the divisor-counting finiteness argument and the $k = 24$ corollary, the parity lemma, completeness of the $k = 24$ family, and the computational table.

Limitations

The method uses a restricted ansatz. It gives no new results for constants such as 3 or 42, and does not resolve Heath-Brown's conjecture.

Citation

bibtex
@misc{krishna2026pell,
  author = {Russel Krishna},
  title  = {Parametric Pell Reductions for Sums of Three Cubes over Scaled Triangular Numbers: Classification, an Obstruction Theorem, and a Lean 4 Formalization},
  year   = {2026},
  note   = {Preprint}
}
Use code with caution.


Contact

office@enkodetechnologies.com
