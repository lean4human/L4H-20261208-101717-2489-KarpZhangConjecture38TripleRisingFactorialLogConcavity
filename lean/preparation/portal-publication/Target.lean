import Mathlib

/-- Karp and Zhang's Definition 1.1, including the interval-support condition. -/
def karpZhang38LogConcave (f : ℕ → ℝ) : Prop :=
  (∀ k, 0 ≤ f k) ∧
  (∃ k, f k ≠ 0) ∧
  (∀ k, 1 ≤ k → f (k - 1) * f (k + 1) ≤ f k ^ 2) ∧
  (∀ N, f N = 0 → (∀ i, f (N + i) = 0) ∨ (∀ i ≤ N, f (N - i) = 0))

/-- The rising-factorial weight, with degree zero set to zero. -/
noncomputable def karpZhang38Weight (n : ℕ) (t : ℝ) : ℝ :=
  if n = 0 then 0 else (ascPochhammer ℝ (3 * n)).eval t / ((3 * n - 1).factorial : ℝ)

/-- The degree-`m` Cauchy coefficient of the generalized Turánian in equation (2). -/
noncomputable def karpZhang38Coefficient (f : ℕ → ℝ) (μ α β : ℝ) (m : ℕ) : ℝ :=
  ∑ k ∈ Finset.range (m + 1), f k * f (m - k) *
    (karpZhang38Weight k (μ + α) * karpZhang38Weight (m - k) (μ + β) -
      karpZhang38Weight k μ * karpZhang38Weight (m - k) (μ + α + β))

/-- arXiv:2305.09029v3, Conjecture 3.8. -/
def wishpool_target_prop : Prop :=
  ∀ (f : ℕ → ℝ) (μ α β : ℝ) (m : ℕ),
    karpZhang38LogConcave f → 0 ≤ μ → 0 ≤ α → 0 ≤ β →
      0 ≤ karpZhang38Coefficient f μ α β m
