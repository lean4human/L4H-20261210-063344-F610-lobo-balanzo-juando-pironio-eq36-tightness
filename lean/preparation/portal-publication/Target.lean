import Mathlib

open scoped BigOperators ComplexOrder Matrix MatrixOrder InnerProductSpace
open Matrix Real WithLp RCLike

abbrev LossyQubitEq36.QubitMatrix := Matrix (Fin 2) (Fin 2) ℂ

noncomputable def LossyQubitEq36.blochMatrix (a : ℝ) (r : EuclideanSpace ℝ (Fin 3)) :
    LossyQubitEq36.QubitMatrix :=
  !![((a + r 2 : ℝ) : ℂ) / 2, ((r 0 : ℂ) - (r 1 : ℂ) * Complex.I) / 2;
      ((r 0 : ℂ) + (r 1 : ℂ) * Complex.I) / 2, ((a - r 2 : ℝ) : ℂ) / 2]

def LossyQubitEq36.IsPOVM {d : ℕ} {Ω : Type} [Fintype Ω]
    (M : Ω → Matrix (Fin d) (Fin d) ℂ) : Prop :=
  (∀ a, (M a).PosSemidef) ∧ ∑ a, M a = 1

/-- Settings 0 and 1 have outcome labels 0 (plus), 1 (minus), and 2 (no click). -/
noncomputable def LossyQubitEq36.effects (η : ℝ) (r : Fin 2 → EuclideanSpace ℝ (Fin 3))
    (b : Fin 3) (y : Fin 2) : LossyQubitEq36.QubitMatrix :=
  if b = 2 then (1 - η) • (1 : LossyQubitEq36.QubitMatrix)
  else η • LossyQubitEq36.blochMatrix 1 (if b = 0 then r y else -r y)

def LossyQubitEq36.G (y : Fin 2) : Finset (Fin 3) :=
  if y = 0 then {0, 1} else ∅

/-- Subtract the outcomes outside the guessed subset in Definition 2. -/
noncomputable def LossyQubitEq36.starPart
    (E : Fin 2 → Fin 3 → Fin 2 → LossyQubitEq36.QubitMatrix)
    (W : Fin 2 → LossyQubitEq36.QubitMatrix) (β : Fin 2) (y : Fin 2) :
    LossyQubitEq36.QubitMatrix :=
  W β - ∑ b ∈ (Finset.univ.filter (fun b => b ∉ LossyQubitEq36.G y)), E β b y

def LossyQubitEq36.GJointMeasurable (η : ℝ) (r : Fin 2 → EuclideanSpace ℝ (Fin 3)) : Prop :=
  ∃ (E : Fin 2 → Fin 3 → Fin 2 → LossyQubitEq36.QubitMatrix)
    (W : Fin 2 → LossyQubitEq36.QubitMatrix),
    (∀ y, LossyQubitEq36.IsPOVM (fun k : Fin 2 × Fin 3 => E k.1 k.2 y)) ∧
    (∀ β y, (∑ b, E β b y) = W β) ∧
    (∀ b y, LossyQubitEq36.effects η r b y = ∑ β, E β b y) ∧
    (∀ β y, (LossyQubitEq36.starPart E W β y).PosSemidef) ∧
    (∀ β y b, b ∈ LossyQubitEq36.G y →
      E β b y = if b = β.castSucc then LossyQubitEq36.starPart E W β y else 0)

/-- Necessity of Eq. (36) in arXiv:2605.16151v1. -/
def wishpool_target_prop : Prop :=
  ∀ (r₁ r₂ : EuclideanSpace ℝ (Fin 3)) (η : ℝ), ‖r₁‖ = 1 → ‖r₂‖ = 1 → 0 ≤ η → η ≤ 1 →
    LossyQubitEq36.GJointMeasurable η ![r₁, r₂] →
      η * (2 + ‖WithLp.toLp 2 (WithLp.ofLp r₁ ⨯₃ WithLp.ofLp r₂)‖) ≤ 2
