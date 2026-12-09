import Mathlib.Analysis.Matrix.PosDef
import Mathlib.Analysis.Convex.DoublyStochasticMatrix
import Mathlib.Tactic.NormNum.RealSqrt

open scoped Matrix BigOperators
open Matrix

/-- Real matrices with nonnegative entries and unit row and column sums. -/
def RotundoSchwonnekMub.DoublyStochastic {d : ℕ} (C : Matrix (Fin d) (Fin d) ℝ) : Prop :=
  C ∈ doublyStochastic ℝ (Fin d)

/-- The square root of the second Gram eigenvalue in descending order, with multiplicity. -/
noncomputable def RotundoSchwonnekMub.sigma2 {d : ℕ} (C : Matrix (Fin d) (Fin d) ℝ) : ℝ :=
  if h : 1 < d then
    Real.sqrt ((Matrix.isHermitian_conjTranspose_mul_self C).eigenvalues₀
      ⟨1, by simpa using h⟩)
  else 0

/-- The ordinary real ℓ_p norm for finite positive p. -/
noncomputable def RotundoSchwonnekMub.lpNorm {d : ℕ} (p : ℝ) (x : Fin d → ℝ) : ℝ :=
  (∑ i, |x i| ^ p) ^ (1 / p)

/-- The norm ratios of all nonzero real vectors. -/
noncomputable def RotundoSchwonnekMub.ratios {d : ℕ} (C : Matrix (Fin d) (Fin d) ℝ) (p q : ℝ) : Set ℝ :=
  {r | ∃ x : Fin d → ℝ, x ≠ 0 ∧
    r = RotundoSchwonnekMub.lpNorm q (C *ᵥ x) / RotundoSchwonnekMub.lpNorm p x}

/-- The mixed operator norm from ℓ_p to ℓ_q. -/
noncomputable def RotundoSchwonnekMub.opNorm {d : ℕ}
    (C : Matrix (Fin d) (Fin d) ℝ) (p q : ℝ) : ℝ :=
  sSup (RotundoSchwonnekMub.ratios C p q)

/-- Extended Mutually Unbiased Bases regime, arXiv:2303.11382v1, Conjecture 1. -/
def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) (C : Matrix (Fin d) (Fin d) ℝ) (μ lam : ℝ),
    2 ≤ d → RotundoSchwonnekMub.DoublyStochastic C → 0 < μ → μ < 1 →
    0 < lam → lam < 1 →
    RotundoSchwonnekMub.sigma2 C ^ 2 ≤ ((1 - μ) / μ) * ((1 - lam) / lam) →
    RotundoSchwonnekMub.opNorm C (1 / μ) (1 / (1 - lam)) = (d : ℝ) ^ (1 - lam - μ)
