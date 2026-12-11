import Mathlib

open scoped BigOperators ComplexOrder

def wishpool_target_prop : Prop :=
  ∀ n k : ℕ, 1 ≤ k → k < n → Nat.gcd n k = 3 →
    ∀ α β : ℂ, ‖α‖ ^ 2 + ‖β‖ ^ 2 = 1 →
      let shift : Matrix (Fin n) (Fin n) ℂ :=
        Matrix.of fun a b : Fin n => if a.val = (b.val + 1) % n then 1 else 0
      let diagonalPart (X : Matrix (Fin n) (Fin n) ℂ) :=
        Matrix.diagonal (Matrix.diag X)
      let tau (X : Matrix (Fin n) (Fin n) ℂ) :=
        ((n : ℂ) - (k : ℂ)) • diagonalPart X +
          (∑ i ∈ Finset.Icc 1 k,
            diagonalPart ((shift ^ i) * X * Matrix.conjTranspose (shift ^ i))) - X
      let fourier (r : ℕ) (j : Fin n) : ℂ :=
        Complex.exp (2 * (Real.pi : ℂ) * Complex.I * (r : ℂ) * (j.val : ℂ) / 3) /
          (Real.sqrt (n : ℝ) : ℂ)
      let v : Fin n → ℂ := fun j => α * fourier 1 j + β * fourier 2 j
      let feasible : Set ℝ :=
        {lam | 0 ≤ lam ∧ ∀ X : Matrix (Fin n) (Fin n) ℂ,
          X.PosSemidef →
            (tau X - (lam : ℂ) • Matrix.hadamard (Matrix.vecMulVec v (star v)) X).PosSemidef}
      let lower : ℝ := (n : ℝ) - (k : ℝ)
      let upper : ℝ := lower + ((n : ℝ) - 3) / ((n : ℝ) - (2 / 3 : ℝ) * (k : ℝ))
      ∃ maximum : ℝ, IsGreatest feasible maximum ∧ maximum ∈ Set.Icc lower upper
