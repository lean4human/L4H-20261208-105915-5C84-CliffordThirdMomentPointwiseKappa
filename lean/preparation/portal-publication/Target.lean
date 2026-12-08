import Mathlib.Analysis.Complex.Order
import Mathlib.Analysis.Complex.Norm
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.Data.ZMod.Basic

open Matrix
open scoped ComplexOrder

def cliffordStochasticLagrangian (d : ℕ)
    (T : Submodule (ZMod d) ((Fin 3 → ZMod d) × (Fin 3 → ZMod d))) : Prop :=
  (∀ p ∈ T, ∑ k, p.1 k * p.1 k - ∑ k, p.2 k * p.2 k = 0) ∧
    Module.finrank (ZMod d) T = 3 ∧ (fun _ => 1, fun _ => 1) ∈ T

noncomputable def cliffordTensorOperator (d n : ℕ)
    (T : Submodule (ZMod d) ((Fin 3 → ZMod d) × (Fin 3 → ZMod d))) :
    Matrix (Fin 3 → Fin n → ZMod d) (Fin 3 → Fin n → ZMod d) ℂ := by
  classical
  exact fun X Y => ∏ j, if ((fun k => X k j), (fun k => Y k j)) ∈ T then 1 else 0

def cliffordStateCube {d n : ℕ} (Psi : (Fin n → ZMod d) → ℂ) :
    Matrix (Fin 3 → Fin n → ZMod d) (Fin 3 → Fin n → ZMod d) ℂ :=
  fun X Y => ∏ k, Psi (X k) * star (Psi (Y k))

noncomputable def cliffordKappa (d n : ℕ) [NeZero d] (Psi : (Fin n → ZMod d) → ℂ)
    (T : Submodule (ZMod d) ((Fin 3 → ZMod d) × (Fin 3 → ZMod d))) : ℂ :=
  (cliffordTensorOperator d n T * cliffordStateCube Psi).trace

def wishpool_target_prop : Prop :=
  ∀ (d : ℕ) [Fact d.Prime], d ≠ 2 →
    ∀ (n : ℕ), 0 < n →
      ∀ (Psi : (Fin n → ZMod d) → ℂ), ∑ x, ‖Psi x‖ ^ 2 = 1 →
        ∀ T, cliffordStochasticLagrangian d T → 0 ≤ cliffordKappa d n Psi T
