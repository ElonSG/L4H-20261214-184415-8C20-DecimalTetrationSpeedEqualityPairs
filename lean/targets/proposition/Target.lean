import Mathlib

/-- Decimal congruence speed at positive height `b`, as in Definition 2.1. -/
def DecimalSpeedAt (a b v : ℕ) : Prop :=
  1 ≤ b ∧ ∃ n : ℕ,
    Nat.ModEq (10 ^ n) (hyperoperation 4 a (b - 1)) (hyperoperation 4 a b) ∧
    ¬ Nat.ModEq (10 ^ (n + 1)) (hyperoperation 4 a (b - 1)) (hyperoperation 4 a b) ∧
    Nat.ModEq (10 ^ (n + v)) (hyperoperation 4 a b) (hyperoperation 4 a (b + 1)) ∧
    ¬ Nat.ModEq (10 ^ (n + v + 1)) (hyperoperation 4 a b) (hyperoperation 4 a (b + 1))

/-- A fixed value on a tail beginning at a positive height. -/
def DecimalConstantSpeed (a v : ℕ) : Prop :=
  ∃ B : ℕ, 1 ≤ B ∧ ∀ b : ℕ, B ≤ b → DecimalSpeedAt a b v

/-- The two local tests for a speed of at least `k`. -/
def DecimalThreshold (k x : ℕ) : Prop :=
  (2 ∣ x ∨ Nat.ModEq (2 ^ k) x 1 ∨ 2 ^ k ∣ x + 1) ∧
  (5 ∣ x ∨ Nat.ModEq (5 ^ k) (x ^ 4) 1)

def DecimalEqualityModulus (k : ℕ) : ℕ :=
  10 ^ (k + 1)

/-- The canonical residue pairs for equality at common speed `k`. -/
def DecimalEqualityResidues (k i j : ℕ) : Prop :=
  1 ≤ k ∧ i < DecimalEqualityModulus k ∧ j < DecimalEqualityModulus k ∧
    DecimalThreshold k i ∧ DecimalThreshold k j ∧ ¬ DecimalThreshold (k + 1) (i * j)

/-- The original equality at common speed `k`. -/
def DecimalSpeedEquality (q m k : ℕ) : Prop :=
  ∃ v w : ℕ, DecimalConstantSpeed q v ∧ DecimalConstantSpeed m w ∧
    DecimalConstantSpeed (q * m) k ∧ min v w = k

/-- Ripà–Di Pietro, Section 3. Classify all admissible pairs by their common speed. -/
def wishpool_target_prop : Prop :=
  ∀ q m : ℕ, 1 < q → 1 < m → ¬ 10 ∣ q * m →
    (∀ x : ℕ, (x = q ∨ x = m ∨ x = q * m) → ∃! v : ℕ, DecimalConstantSpeed x v) ∧
    ∀ k : ℕ, DecimalSpeedEquality q m k ↔
      DecimalEqualityResidues k (q % DecimalEqualityModulus k) (m % DecimalEqualityModulus k)
