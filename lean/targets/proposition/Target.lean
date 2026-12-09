import Mathlib.Algebra.Order.Archimedean.Real.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Fintype.Fin
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Sigma
import Mathlib.Data.Finset.Max
import Mathlib.Data.Fintype.Prod
import Mathlib.Geometry.Convex.ConvexSpace.Defs

open scoped BigOperators

/-- The two deterministic local response tables. -/
abbrev BolducJenningsColoring.Strategy (n m : ℕ) := (Fin n → Fin m) × (Fin n → Fin m)

/-- The referee samples an ordered pair with total diagonal probability p. -/
noncomputable def BolducJenningsColoring.inputWeight {n : ℕ}
    (p : ℝ) (xy : Fin n × Fin n) : ℝ :=
  if xy.1 = xy.2 then p / (n : ℝ) else (1 - p) / ((n : ℝ) * ((n : ℝ) - 1))

/-- The deterministic winning probability sums the weights of the winning pairs. -/
noncomputable def BolducJenningsColoring.detWin {n m : ℕ}
    (p : ℝ) (σ : BolducJenningsColoring.Strategy n m) : ℝ :=
  ∑ xy : Fin n × Fin n,
    if (xy.1 = xy.2 ↔ σ.1 xy.1 = σ.2 xy.2) then
      BolducJenningsColoring.inputWeight p xy
    else 0

/-- The response tables are sampled independently of the referee's input. -/
noncomputable def BolducJenningsColoring.mixedWin {n m : ℕ} (p : ℝ)
    (w : Convexity.StdSimplex ℝ (BolducJenningsColoring.Strategy n m)) : ℝ :=
  ∑ σ, w.weights σ * BolducJenningsColoring.detWin p σ

/-- The balanced sum of squares for s inputs and d colors, including the empty case. -/
def BolducJenningsColoring.B (d s : ℕ) : ℕ :=
  d * (s / d) ^ 2 + (2 * (s / d) + 1) * (s % d)

/-- The closed form for the greatest classical winning probability in §5.1. -/
def wishpool_target_prop : Prop :=
  ∀ (n m : ℕ) (p : ℝ), 2 ≤ m → m < n → 0 < p → p < (2 : ℝ) / ((m : ℝ) + 2) →
    let t := p * ((n : ℝ) - 1) / (1 - p)
    let lam := 1 + t
    let d := m - 2
    let s := min n (d * ⌈t / 2⌉₊)
    let score₁ := lam * (n : ℝ) - (BolducJenningsColoring.B m n : ℝ)
    let score₂ := lam * (s : ℝ) - (BolducJenningsColoring.B d s : ℝ)
    IsGreatest (Set.range (BolducJenningsColoring.mixedWin (n := n) (m := m) p))
      (1 - p + (1 - p) / ((n : ℝ) * ((n : ℝ) - 1)) * max score₁ score₂)