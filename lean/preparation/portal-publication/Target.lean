import Mathlib

open scoped BigOperators ComplexOrder MatrixOrder
open Matrix

/-- The sum of the off-diagonal moduli in the computational basis. -/
noncomputable def ludersQubitCoherence (ρ : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  ∑ i, ∑ j, if i = j then 0 else ‖ρ i j‖

/-- The output of a nonselective measurement using the positive square roots of its effects. -/
noncomputable def ludersQubitOutput {n : ℕ} (e : Fin n → Matrix (Fin 2) (Fin 2) ℂ)
    (ρ : Matrix (Fin 2) (Fin 2) ℂ) : Matrix (Fin 2) (Fin 2) ℂ :=
  ∑ i, CFC.sqrt (e i) * ρ * CFC.sqrt (e i)

/-- The length of the Bloch vector of a qubit state in the computational basis. -/
noncomputable def ludersQubitBlochLength (ρ : Matrix (Fin 2) (Fin 2) ℂ) : ℝ :=
  Real.sqrt ((ρ 0 0 - ρ 1 1).re ^ 2 + 4 * ‖ρ 0 1‖ ^ 2)

/-- The attained maximum and the extremal optimal gains for each finite outcome count. -/
def wishpool_target_prop : Prop :=
  ∀ (ρ : Matrix (Fin 2) (Fin 2) ℂ), (ρ.PosSemidef ∧ ρ.trace = 1) →
    ∀ (n : ℕ), 2 ≤ n →
      let s := ludersQubitCoherence ρ
      let optimum := (s + ludersQubitBlochLength ρ) / 2
      IsGreatest {c : ℝ | ∃ e : Fin n → Matrix (Fin 2) (Fin 2) ℂ,
        ((∀ i, (e i).PosSemidef) ∧ (∑ i, e i) = 1) ∧
          c = ludersQubitCoherence (ludersQubitOutput e ρ)} optimum ∧
      (optimum - s = 0 ↔ ρ 0 0 = ρ 1 1) ∧
      optimum - s ≤ 1 / 2 ∧
      (optimum - s = 1 / 2 ↔
        ρ = Matrix.diagonal ![1, 0] ∨ ρ = Matrix.diagonal ![0, 1])
