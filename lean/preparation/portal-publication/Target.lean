import Mathlib

open PowerSeries

private def hardinA233141Bond (a b : Fin 6) : Prop :=
  a.val + b.val ≠ 5

private def hardinA233141FirstUse {n : ℕ} (A : Fin n × Fin 2 → Fin 6) : Prop :=
  ∀ p,
    ((A p = 2 ∨ A p = 3 ∨ A p = 4) →
      ∃ q, 2 * q.1.val + q.2.val < 2 * p.1.val + p.2.val ∧ A q = 1) ∧
    (A p = 3 → ∃ q, 2 * q.1.val + q.2.val < 2 * p.1.val + p.2.val ∧ A q = 2)

/-- Legal two-column arrays with the top left label fixed to zero. -/
def hardinA233141Legal {n : ℕ} (A : Fin n × Fin 2 → Fin 6) : Prop :=
  (∃ i : Fin n, i.val = 0 ∧ A (i, 0) = 0) ∧
  (∀ i, hardinA233141Bond (A (i, 0)) (A (i, 1))) ∧
  (∀ (i : Fin n) (h : i.val + 1 < n),
    let j : Fin n := ⟨i.val + 1, h⟩
    hardinA233141Bond (A (i, 0)) (A (j, 0)) ∧
      hardinA233141Bond (A (i, 1)) (A (j, 1)) ∧
      hardinA233141Bond (A (i, 1)) (A (j, 0))) ∧
  hardinA233141FirstUse A

/-- The anchor excludes height zero. -/
noncomputable def hardinA233141Count (n : ℕ) : ℕ := by
  classical
  exact (Finset.univ.filter (fun A : Fin n × Fin 2 → Fin 6 => hardinA233141Legal A)).card

/-- Barker's ordinary generating function in all degrees. -/
def wishpool_target_prop : Prop :=
  (PowerSeries.mk fun n => (hardinA233141Count n : ℚ)) =
    X * (2 - 34 * X + 93 * X ^ 2 - 22 * X ^ 3 + X ^ 4) *
      ((1 - X) * (1 - 18 * X + X ^ 2) * (1 - 6 * X + X ^ 2))⁻¹
