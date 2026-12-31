Pell Reductions for Sums of Three Cubes over Scaled Triangular Numbers

Classification, an obstruction theorem, and a Lean 4 formalization.

Author: Russel Krishna, Enkode Developers and Technologies Private Limited
Status: Preprint, 31 December 2026 (not yet peer reviewed)

Overview

We study representations

x³ + y³ + z³ = k·Tₙ,    Tₙ = n(n+1)/2

The ansatz (x, y, z) = (−m, −1, m+1) reduces this to the generalized Pell equation

6(2m+1)² − k(2n+1)² = 6 − k
Main results
Pell closure: if k ≠ 6s² and one solution with m, n ≥ 0 exists, there are infinitely many.
Classification: for 1 ≤ k ≤ 50, a solution with n ≤ 5000 exists for every k except k = 24.
Obstruction: for k = 6s², s > 1, the equation has only finitely many integer solutions.
Bypass: for k = 24, the triple (−2m, −2, 2m+2) gives an infinite family through (2n+1)² − 2(2m+1)² = −1.
Example (k = 7)
m	n	7·Tₙ
13	12	546
350	324	368,550
9,099	8,424	248,402,700
Repository contents
File	Description
Triangular_Cubes_Lean4_Research_Paper_v2.pdf	The paper
proof.lean	Lean 4 formalization (Mathlib, no sorry)
classify_k.py	Classification for 1 ≤ k ≤ 50
shifted_ansatz.py	Shifted families for k = 24
lakefile.toml, lake-manifest.json, lean-toolchain	Pinned build configuration
Reproducing the results

Formal proofs (requires elan):

bash
lake exe cache get
lake build

Computations (Python 3, standard library only):

bash
python3 classify_k.py
python3 shifted_ansatz.py
Scope of the formal verification

Checked in Lean: the implications from the Pell equations to the cube-sum identities, the unit-composition step and strict growth, the obstruction factorization, the k = 24 recurrence, and the mod 9 lemma for k = 7.

Not formalized: existence of Pell units, the divisor-counting finiteness argument and the k = 24 corollary, the parity lemma, completeness of the k = 24 family, and the computational table.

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
License

Code: MIT. Paper: CC BY 4.0.

Contact

office@enkodetechnologies.com
