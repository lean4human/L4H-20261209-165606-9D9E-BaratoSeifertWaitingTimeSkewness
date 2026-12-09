import Mathlib.LinearAlgebra.Matrix.Block
import Mathlib.Analysis.Real.Sqrt

open scoped BigOperators Matrix

/-- Row-source generator killed at the marked product release. -/
noncomputable def BaratoSeifertWaitingTime.cemetery {m : ℕ}
    (k : Fin m → Fin m → ℝ) (p r : Fin m) : Matrix (Fin m) (Fin m) ℝ :=
  fun i j => if i = j then -(∑ l, if i = l then 0 else k i l)
    else if i = p ∧ j = r then 0 else k i j

/-- First-passage moment vectors, indexed by the initial state. -/
noncomputable def BaratoSeifertWaitingTime.moment {m : ℕ}
    (k : Fin m → Fin m → ℝ) (p r : Fin m) : ℕ → Fin m → ℝ :=
  Nat.rec (fun _ => 1)
    (fun n v => ((n + 1 : ℕ) : ℝ) • ((-(BaratoSeifertWaitingTime.cemetery k p r))⁻¹ *ᵥ v))

noncomputable def BaratoSeifertWaitingTime.variance {m : ℕ}
    (k : Fin m → Fin m → ℝ) (p r : Fin m) : ℝ :=
  BaratoSeifertWaitingTime.moment k p r 2 r - (BaratoSeifertWaitingTime.moment k p r 1 r)^2

noncomputable def BaratoSeifertWaitingTime.randomness {m : ℕ}
    (k : Fin m → Fin m → ℝ) (p r : Fin m) : ℝ :=
  BaratoSeifertWaitingTime.variance k p r / (BaratoSeifertWaitingTime.moment k p r 1 r)^2

noncomputable def BaratoSeifertWaitingTime.skewness {m : ℕ}
    (k : Fin m → Fin m → ℝ) (p r : Fin m) : ℝ :=
  (BaratoSeifertWaitingTime.moment k p r 3 r -
    3 * BaratoSeifertWaitingTime.moment k p r 1 r * BaratoSeifertWaitingTime.variance k p r -
    (BaratoSeifertWaitingTime.moment k p r 1 r)^3) /
    (Real.sqrt (BaratoSeifertWaitingTime.variance k p r))^3

def BaratoSeifertWaitingTime.IsNetwork {m : ℕ}
    (k : Fin m → Fin m → ℝ) (p r : Fin m) : Prop :=
  (∀ i j, i ≠ j → 0 ≤ k i j) ∧ 0 < k p r ∧
    ∀ i, Relation.ReflTransGen (fun i j => 0 < k i j) i p

/-- Does the unicyclic skewness threshold imply the unicyclic randomness threshold? -/
def wishpool_target_prop : Prop :=
  ∀ (m : ℕ) (k : Fin m → Fin m → ℝ) (p r : Fin m),
    BaratoSeifertWaitingTime.IsNetwork k p r →
    0 < BaratoSeifertWaitingTime.variance k p r →
    BaratoSeifertWaitingTime.skewness k p r ≤ 2 →
    BaratoSeifertWaitingTime.randomness k p r ≤ 1
