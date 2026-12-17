import Mathlib

noncomputable def Erdos837.edgeDensity (vertices edges : ℕ) : ℝ :=
  (edges : ℝ) / (Nat.choose vertices 3 : ℝ)

def Erdos837.HasDensityJump (α β : ℝ) (strict : Bool) : Prop :=
  ∀ (v : ℕ → ℕ), Filter.Tendsto v Filter.atTop Filter.atTop →
    ∀ G : (n : ℕ) → Finset (Finset (Fin (v n))),
      (∀ n, ∀ e ∈ G n, e.card = 3) →
      (if strict then
        α < Filter.atTop.liminf (fun n ↦ Erdos837.edgeDensity (v n) (G n).card)
      else
        α ≤ Filter.atTop.liminf (fun n ↦ Erdos837.edgeDensity (v n) (G n).card)) →
      ∃ S : (n : ℕ) → Finset (Fin (v n)),
        Filter.Tendsto (fun n ↦ (S n).card) Filter.atTop Filter.atTop ∧
        β < Filter.atTop.liminf (fun n ↦
          Erdos837.edgeDensity (S n).card ((G n).filter (fun e ↦ e ⊆ S n)).card)

def Erdos837.IsWeakDensityJump (α : ℝ) : Prop :=
  α ∈ Set.Icc 0 1 ∧ ∃ β : ℝ, α < β ∧
    Erdos837.HasDensityJump α β true ∧ ¬ Erdos837.HasDensityJump α β false

def wishpool_target_prop : Prop :=
  Erdos837.IsWeakDensityJump (2 / 9 : ℝ)
