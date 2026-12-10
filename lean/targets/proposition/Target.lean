import Mathlib

open PowerSeries Finset

def balaA119370IsSourceSeries (A : PowerSeries ℚ) : Prop :=
  constantCoeff A = 1 ∧ A = 1 + X * A ^ 2 + X ^ 2 * (A ^ 2 - A)

noncomputable def balaA119370Row (n : ℕ) : PowerSeries ℚ :=
  ∑ k ∈ range (n + 1), C ((n.choose k : ℚ) ^ 2) * (1 + X) ^ k

noncomputable def balaA119370Logarithm : PowerSeries ℚ :=
  mk fun m => ∑ n ∈ Icc 1 m, (1 / (n : ℚ)) * coeff (m - n) (balaA119370Row n)

noncomputable def balaA119370FormalExp (f : PowerSeries ℚ) : PowerSeries ℚ :=
  (exp ℚ).subst f

noncomputable def balaA119370Discriminant : PowerSeries ℚ :=
  (1 + X ^ 2) ^ 2 - 4 * X * (1 + X)

noncomputable def balaA119370PrintedBranch (S : PowerSeries ℚ) : PowerSeries ℚ :=
  (mk fun n => coeff (n + 1) ((1 + X ^ 2) - S)) * (2 * (1 + X))⁻¹

def wishpool_target_prop : Prop :=
  (∃! A : PowerSeries ℚ, balaA119370IsSourceSeries A) ∧
  constantCoeff balaA119370Logarithm = 0 ∧
  (∀ m n : ℕ, m < n → coeff m (C (1 / (n : ℚ)) * balaA119370Row n * X ^ n) = 0) ∧
  (∀ m j : ℕ, m < j → coeff m (balaA119370Logarithm ^ j) = 0) ∧
  (∀ m : ℕ, coeff m (balaA119370FormalExp balaA119370Logarithm) =
    ∑ j ∈ range (m + 1), (1 / (j.factorial : ℚ)) * coeff m (balaA119370Logarithm ^ j)) ∧
  ∀ A : PowerSeries ℚ, balaA119370IsSourceSeries A →
    A = 1 + X * balaA119370FormalExp balaA119370Logarithm ∧
    (∀ m : ℕ, coeff m A = coeff m (1 + X * balaA119370FormalExp balaA119370Logarithm)) ∧
    (∃! S : PowerSeries ℚ, constantCoeff S = 1 ∧ S ^ 2 = balaA119370Discriminant) ∧
    ∀ S : PowerSeries ℚ, constantCoeff S = 1 → S ^ 2 = balaA119370Discriminant →
      X ∣ (1 + X ^ 2) - S ∧ A = balaA119370PrintedBranch S
