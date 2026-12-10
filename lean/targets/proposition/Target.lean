import Mathlib

open MeasureTheory
open scoped BigOperators ENNReal InnerProductSpace

noncomputable abbrev cauchyWindowMeasure : Measure ℝ :=
  volume.restrict (Set.Icc (-1 : ℝ) 1)
abbrev CauchyWindowL2 := Lp ℂ 2 cauchyWindowMeasure
abbrev CauchyWindowOperator := CauchyWindowL2 →L[ℂ] CauchyWindowL2

/-- The kernel of the scaled Cauchy operator on the Lebesgue unit window. -/
def CauchyWindowHasKernel (C : ℝ) (X : CauchyWindowOperator) : Prop :=
  ∀ f : CauchyWindowL2, ∀ᵐ u ∂cauchyWindowMeasure,
    (X f) u = ∫ v,
      ((C / (4 * Real.pi) : ℝ) : ℂ) *
        (1 - Complex.I * ((C * (u - v) / 2 : ℝ) : ℂ))⁻¹ * f v ∂cauchyWindowMeasure

def CauchyWindowIsPositiveContraction (X : CauchyWindowOperator) : Prop :=
  ‖X‖ ≤ 1 ∧
    ∀ f : CauchyWindowL2,
      let q := ⟪f, X f⟫_ℂ
      q.im = 0 ∧ 0 ≤ q.re

/-- The real spectral power, with the same eigenbasis as the positive operator. -/
def CauchyWindowIsSpectralPower (X Y : CauchyWindowOperator) (p : ℝ) : Prop :=
  ∃ (e : HilbertBasis ℕ ℂ CauchyWindowL2) (eigenvalue : ℕ → ℝ),
    ∀ n : ℕ,
      0 ≤ eigenvalue n ∧
      X (e n) = (eigenvalue n : ℂ) • e n ∧
      Y (e n) = (Real.rpow (eigenvalue n) p : ℂ) • e n

/-- An absolutely summable rank-one expansion of an operator. -/
def CauchyWindowRankOneExpansion (S : CauchyWindowOperator) (f g : ℕ → CauchyWindowL2) : Prop :=
  Summable (fun n => ‖f n‖ * ‖g n‖) ∧
    ∀ x : CauchyWindowL2, S x = ∑' n, ⟪g n, x⟫_ℂ • f n

def CauchyWindowIsTraceClass (S : CauchyWindowOperator) : Prop :=
  ∃ f g : ℕ → CauchyWindowL2, CauchyWindowRankOneExpansion S f g

/-- On trace-class operators the nuclear norm equals the Schatten 1-norm. -/
noncomputable def cauchyWindowTraceNorm (S : CauchyWindowOperator) : ℝ :=
  sInf {r : ℝ | ∃ f g : ℕ → CauchyWindowL2,
    CauchyWindowRankOneExpansion S f g ∧ r = ∑' n, ‖f n‖ * ‖g n‖}

/-- On a trace-class operator this diagonal sum is independent of the basis. -/
noncomputable def cauchyWindowTraceIn (e : HilbertBasis ℕ ℂ CauchyWindowL2)
    (S : CauchyWindowOperator) : ℂ :=
  ∑' n, ⟪e n, S (e n)⟫_ℂ

/-- Finite-parameter comparison of the exact Cauchy-window Gibbs states. -/
def wishpool_target_prop : Prop :=
  ∀ (A α : ℝ), 0 < A → 2 ≤ α →
    let D := A / α
    let Q := D / (2 * Real.pi)
    ∃ XA XD power : CauchyWindowOperator,
      CauchyWindowHasKernel A XA ∧ CauchyWindowHasKernel D XD ∧
      CauchyWindowIsPositiveContraction XA ∧ CauchyWindowIsPositiveContraction XD ∧
      CauchyWindowIsSpectralPower XA power α ∧
      CauchyWindowIsTraceClass XA ∧ CauchyWindowIsTraceClass XD ∧ CauchyWindowIsTraceClass power ∧
      ∀ e : HilbertBasis ℕ ℂ CauchyWindowL2,
        let T := (cauchyWindowTraceIn e power).re
        let ρ := ((T⁻¹ : ℝ) : ℂ) • power
        let σ := ((Q⁻¹ : ℝ) : ℂ) • XD
        let bound := 2 * Real.sqrt (1 - T / Q)
        cauchyWindowTraceIn e XA = ((A / (2 * Real.pi) : ℝ) : ℂ) ∧
        cauchyWindowTraceIn e XD = (Q : ℂ) ∧ cauchyWindowTraceIn e power = (T : ℂ) ∧
        0 < T ∧ T ≤ Q ∧
        CauchyWindowIsTraceClass (ρ - σ) ∧ cauchyWindowTraceNorm (ρ - σ) ≤ bound ∧
        ∀ B : CauchyWindowOperator,
          CauchyWindowIsTraceClass (B.comp ρ) ∧ CauchyWindowIsTraceClass (B.comp σ) ∧
          ‖cauchyWindowTraceIn e (B.comp ρ) - cauchyWindowTraceIn e (B.comp σ)‖ ≤
            bound * ‖B‖
