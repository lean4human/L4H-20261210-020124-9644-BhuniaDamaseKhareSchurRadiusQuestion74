import Mathlib

open Matrix WithLp
open scoped Matrix.Norms.L2Operator InnerProductSpace

/- The definitions are adapted from TrureTuring's BhuniaSchurRadius.lean
   at 127a4c4469f9961df7d842b65d95551a569210a7. -/

/-- The entrywise power of a complex matrix. -/
noncomputable def BhuniaSchurRadius74.schurPower {ι : Type*}
    (A : Matrix ι ι ℂ) (m : ℕ) : Matrix ι ι ℂ :=
  fun i j ↦ A i j ^ m

private noncomputable def BhuniaSchurRadius74.quadratic {ι : Type*}
    [Fintype ι] [DecidableEq ι] (A : Matrix ι ι ℂ) (x : EuclideanSpace ℂ ι) : ℂ :=
  ⟪x, (toEuclideanCLM (n := ι) (𝕜 := ℂ) A) x⟫_ℂ

/-- The numerical radius on the Euclidean unit sphere. -/
noncomputable def BhuniaSchurRadius74.numericalRadius {ι : Type*}
    [Fintype ι] [DecidableEq ι] (A : Matrix ι ι ℂ) : ℝ :=
  ⨆ x : Metric.sphere (0 : EuclideanSpace ℂ ι) 1, ‖BhuniaSchurRadius74.quadratic A x‖

/-- The coordinate equivalence sends the two block index sets to the original indices. -/
def BhuniaSchurRadius74.HasWeightedBlock {n : ℕ} (A : Matrix (Fin n) (Fin n) ℂ)
    (s : ℝ) : Prop :=
  ∃ (k : ℕ) (_ : 0 < k) (_ : k ≤ n)
    (q : Fin k ⊕ Fin (n - k) ≃ Fin n) (σ : Equiv.Perm (Fin k))
    (d : Fin k → ℂ) (B : Matrix (Fin (n - k)) (Fin (n - k)) ℂ),
    let Q : Matrix (Fin n) (Fin k ⊕ Fin (n - k)) ℂ := q.symm.toPEquiv.toMatrix
    (∀ i, ‖d i‖ = 1) ∧ ‖B‖ ≤ 1 ∧
      Qᴴ * A * Q = (s : ℂ) • fromBlocks (diagonal d * σ.permMatrix ℂ) 0 0 B

/-- Bhunia, Damase and Khare, arXiv:2501.03638v2, Question 7.4. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ), 2 ≤ n → ∀ (A : Matrix (Fin n) (Fin n) ℂ),
    (BhuniaSchurRadius74.numericalRadius A = ‖A‖ ∧
      ∀ m : ℕ, 0 < m →
        BhuniaSchurRadius74.numericalRadius (BhuniaSchurRadius74.schurPower A m) =
          BhuniaSchurRadius74.numericalRadius A ^ m) ↔
    (A = 0 ∨ BhuniaSchurRadius74.HasWeightedBlock A ‖A‖)
