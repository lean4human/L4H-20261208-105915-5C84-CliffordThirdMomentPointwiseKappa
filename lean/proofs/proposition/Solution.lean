-- trureturing-ref: 319003fd4fb142c40fd66dcc33ac1295944461b1
import Mathlib
import Target
import D5.S3.Quantum.Magic.CliffordThirdMomentNegativity

open D5.S3.Quantum.Magic.CliffordThirdMomentNegativity
open scoped ComplexOrder

open private psi T normalized_psi stochastic_T kappa_psi
  from D5.S3.Quantum.Magic.CliffordThirdMomentNegativity

/-- The pinned dimension-eleven witness violates the pointwise lower bound. -/
theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  let : Fact (Nat.Prime 11) := ⟨by decide⟩
  have hnonneg : 0 ≤ kappa 11 1 psi T :=
    h 11 (by decide) 1 (by decide) psi normalized_psi T stochastic_T
  rw [kappa_psi, Complex.le_def] at hnonneg
  norm_num at hnonneg
