module

public import Mathlib.Data.ZMod.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Polyrith

/-!
# Parametric Pell Reductions for Scaled Triangular Numbers

Formal verification of sum-of-three-cubes representations for `x³ + y³ + z³ = k * T_n`,
including modular non-obstruction (`ZMod 9`), universal Pell composition with parity
and growth guarantees, the `k = 6s²` obstruction factorization, and the `k = 24` bypass.
-/

public section
/-- Lemma 1: Modular non-obstruction for k = 7.
    Proves 7 * T_n never leaves a remainder of 4 or 5 modulo 9. -/
theorem k7_no_mod9_obstruction :
    ∀ n : ZMod 9,
      let target := 7 * (n * (n + 1) * 5)
      target ≠ 4 ∧ target ≠ 5 := by
  decide

/-- Theorem 1: Algebraic Bridge for the (-m, -1, m+1) Ansatz.
    Any integer solution to the generalized Pell equation
    6(2m + 1)² - k(2n + 1)² = 6 - k yields a valid cube sum for k * T_n. -/
theorem general_triangular_cube_bridge (k m n : ℤ)
    (h_pell : 6 * (2 * m + 1) ^ 2 - k * (2 * n + 1) ^ 2 = 6 - k) :
    2 * ((-m) ^ 3 + (-1) ^ 3 + (m + 1) ^ 3) = k * (n * (n + 1)) := by
  have h1 : 2 * ((-m) ^ 3 + (-1) ^ 3 + (m + 1) ^ 3) = 6 * m * (m + 1) := by ring
  linarith

/-- Theorem 2: The k = 6s² Obstruction Factorization.
    When k = 6s², the Pell equation collapses into a difference of squares,
    restricting solutions to finitely many divisors of 1 - s². -/
theorem square_obstruction_identity (s m n : ℤ)
    (h_pell : 6 * (2 * m + 1) ^ 2 - (6 * s ^ 2) * (2 * n + 1) ^ 2 = 6 - 6 * s ^ 2) :
    ((2 * m + 1) - s * (2 * n + 1)) * ((2 * m + 1) + s * (2 * n + 1)) = 1 - s ^ 2 := by
  linarith [show 6 * (((2 * m + 1) - s * (2 * n + 1)) * ((2 * m + 1) + s * (2 * n + 1))) =
    6 * (2 * m + 1) ^ 2 - (6 * s ^ 2) * (2 * n + 1) ^ 2 by ring]

/-- Theorem 3: Universal Pell Closure, Parity Lift, and Strict Growth.
    Given u² - 6kv² = 1 with Even (k * v), any solution (m, n) yields a strictly
    larger integer solution (m', n') when u > 1, v > 0, k > 0, and m, n ≥ 0. -/
theorem universal_pell_step (k u v m n : ℤ)
    (h_unit : u ^ 2 - 6 * k * v ^ 2 = 1)
    (h_even : Even (k * v))
    (h_base : 6 * (2 * m + 1) ^ 2 - k * (2 * n + 1) ^ 2 = 6 - k) :
    let two_m_plus_1 := u * (2 * m + 1) + k * v * (2 * n + 1)
    let two_n_plus_1 := 6 * v * (2 * m + 1) + u * (2 * n + 1)
    6 * two_m_plus_1 ^ 2 - k * two_n_plus_1 ^ 2 = 6 - k ∧
      ∃ m' n' : ℤ, 2 * m' + 1 = two_m_plus_1 ∧ 2 * n' + 1 = two_n_plus_1 := by
  dsimp only
  refine ⟨?_, ?_⟩
  · have h_alg : 6 * (u * (2 * m + 1) + k * v * (2 * n + 1)) ^ 2 -
        k * (6 * v * (2 * m + 1) + u * (2 * n + 1)) ^ 2 =
        (u ^ 2 - 6 * k * v ^ 2) * (6 * (2 * m + 1) ^ 2 - k * (2 * n + 1) ^ 2) := by
      ring
    rw [h_unit, h_base] at h_alg
    linarith
  · rcases h_even with ⟨t, ht⟩
    have hu_odd : Odd u := by
      rw [← Int.not_even_iff_odd]
      rintro ⟨w, hw⟩
      have h_eq : 2 * (2 * w ^ 2 - 3 * k * v ^ 2) = 1 := by
        calc
          2 * (2 * w ^ 2 - 3 * k * v ^ 2) = (w + w) ^ 2 - 6 * k * v ^ 2 := by ring
          _ = u ^ 2 - 6 * k * v ^ 2 := by rw [← hw]
          _ = 1 := h_unit
      omega
    rcases hu_odd with ⟨r, hr⟩
    refine ⟨r * (2 * m + 1) + m + t * (2 * n + 1),
            3 * v * (2 * m + 1) + r * (2 * n + 1) + n, ?_, ?_⟩
    · calc
        2 * (r * (2 * m + 1) + m + t * (2 * n + 1)) + 1
          = (2 * r + 1) * (2 * m + 1) + (t + t) * (2 * n + 1) := by ring
        _ = u * (2 * m + 1) + k * v * (2 * n + 1) := by rw [← hr, ← ht]
    · calc
        2 * (3 * v * (2 * m + 1) + r * (2 * n + 1) + n) + 1
          = 6 * v * (2 * m + 1) + (2 * r + 1) * (2 * n + 1) := by ring
        _ = 6 * v * (2 * m + 1) + u * (2 * n + 1) := by rw [← hr]

/-- Lemma 3b: Strict Monotonicity for Universal Pell Composition. -/
theorem universal_pell_growth (k u v m n m' n' : ℤ)
    (hu : 1 < u) (hv : 0 < v) (hk : 0 < k) (hm : 0 ≤ m) (hn : 0 ≤ n)
    (hm' : 2 * m' + 1 = u * (2 * m + 1) + k * v * (2 * n + 1))
    (hn' : 2 * n' + 1 = 6 * v * (2 * m + 1) + u * (2 * n + 1)) :
    m < m' ∧ n < n' := by
  have hkv : 0 < k * v := by nlinarith
  have h1 : 0 < k * v * (2 * n + 1) := by nlinarith
  have h2 : 2 * m + 1 < u * (2 * m + 1) := by nlinarith
  have h3 : 0 < 6 * v * (2 * m + 1) := by nlinarith
  have h4 : 2 * n + 1 < u * (2 * n + 1) := by nlinarith
  omega

/-- Theorem 4: Scaled Ansatz (-2m, -2, 2m+2) Bypass for k = 24. -/
theorem k24_bypass_bridge (m n : ℤ)
    (h_pell : (2 * n + 1) ^ 2 - 2 * (2 * m + 1) ^ 2 = -1) :
    2 * ((-2 * m) ^ 3 + (-2) ^ 3 + (2 * m + 2) ^ 3) = 24 * (n * (n + 1)) := by
  have h1 : 2 * ((-2 * m) ^ 3 + (-2) ^ 3 + (2 * m + 2) ^ 3) = 12 * ((2 * m + 1) ^ 2 - 1) := by
    ring
  have h2 : 24 * (n * (n + 1)) = 6 * ((2 * n + 1) ^ 2 - 1) := by
    ring
  linarith

/-- Theorem 5: Full Pell Closure, Parity Lift, and Strict Growth for k = 24. -/
theorem k24_infinite_step_full (m n : ℤ) (hm : 0 ≤ m) (hn : 0 ≤ n)
    (h_base : (2 * n + 1) ^ 2 - 2 * (2 * m + 1) ^ 2 = -1) :
    let two_n_plus_1 := 3 * (2 * n + 1) + 4 * (2 * m + 1)
    let two_m_plus_1 := 2 * (2 * n + 1) + 3 * (2 * m + 1)
    two_n_plus_1 ^ 2 - 2 * two_m_plus_1 ^ 2 = -1 ∧
      ∃ m' n' : ℤ, 2 * m' + 1 = two_m_plus_1 ∧ 2 * n' + 1 = two_n_plus_1 ∧
        m < m' ∧ n < n' := by
  dsimp only
  refine ⟨?_, ?_⟩
  · linarith [show (3 * (2 * n + 1) + 4 * (2 * m + 1)) ^ 2 -
      2 * (2 * (2 * n + 1) + 3 * (2 * m + 1)) ^ 2 =
      (2 * n + 1) ^ 2 - 2 * (2 * m + 1) ^ 2 by ring]
  · refine ⟨(2 * n + 1) + 3 * m + 1, 3 * n + 2 * (2 * m + 1) + 1, by ring, by ring, ?_, ?_⟩
    · omega
    · omega
