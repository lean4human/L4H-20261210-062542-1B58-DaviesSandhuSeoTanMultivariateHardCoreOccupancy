import Mathlib

open scoped BigOperators

/-- Independent sets on the full vertex set of the graph. -/
def dsstHardCoreConfigurations {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] : Finset (Finset (Fin n)) :=
  (Finset.univ : Finset (Fin n)).powerset.filter
    (fun I => G.IsIndepSet (I : Set (Fin n)))

/-- Mean cardinality under the hard-core measure with vertex fugacities lam. -/
noncomputable def dsstHardCoreExpectedSize {n : ℕ} (G : SimpleGraph (Fin n))
    [DecidableRel G.Adj] (lam : Fin n → ℝ) : ℝ :=
  (∑ I ∈ dsstHardCoreConfigurations G, (I.card : ℝ) * ∏ v ∈ I, lam v) /
    (∑ I ∈ dsstHardCoreConfigurations G, ∏ v ∈ I, lam v)

/-- The conjectured occupancy bound for all strictly positive fugacities. -/
def wishpool_target_prop : Prop :=
  ∀ (n : ℕ) (G : SimpleGraph (Fin n)) [DecidableRel G.Adj] (lam : Fin n → ℝ),
    (∀ v, 0 < lam v) →
      (∑ v, lam v / (1 + (G.degree v + 1) * lam v)) ≤ dsstHardCoreExpectedSize G lam
