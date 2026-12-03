import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Weighted centering for the Gaussian Poincaré inequality

The weighted mean minimizes the squared deviation among constant centers.
This is the centering step of L4f3. The derivative estimate remains open.
-/

open MeasureTheory
namespace BLT

/-- A positive-mass weight has least squared deviation at its weighted mean. -/
theorem weighted_mean_minimizes_sq (g w : ℝ → ℝ)
    (hg : Integrable g) (hgw : Integrable (fun x => g x * w x))
    (hgw2 : Integrable (fun x => g x * w x ^ 2)) (hmass : 0 < ∫ x, g x) (c : ℝ) :
    (∫ x, g x * (w x - (∫ y, g y * w y) / (∫ y, g y)) ^ 2) ≤
      ∫ x, g x * (w x - c) ^ 2 := by
  have expand (a : ℝ) :
      (∫ x, g x * (w x - a) ^ 2) =
        (∫ x, g x * w x ^ 2) - (2*a) * (∫ x, g x * w x) + a^2 * (∫ x, g x) := by
    have hfun : (fun x => g x * (w x - a)^2) =
        fun x => (g x * w x^2 - (2*a)*(g x*w x)) + a^2*g x := by
      funext x; ring
    rw [hfun, integral_add (hgw2.sub (hgw.const_mul (2*a))) (hg.const_mul (a^2)),
      integral_sub hgw2 (hgw.const_mul (2*a))]
    simp only [integral_const_mul]
  rw [expand, expand]
  let G := ∫ x, g x
  let W := ∫ x, g x * w x
  let m := W / G
  change _ - (2*m)*W + m^2*G ≤ _ - (2*c)*W + c^2*G
  have hm : m * G = W := div_mul_cancel₀ W hmass.ne'
  rw [← hm]
  nlinarith [mul_nonneg hmass.le (sq_nonneg (m-c))]

/-- The squared change across an interval is bounded by its length times
the derivative energy. This includes both orientations of the interval. -/
theorem sq_sub_le_interval_deriv_energy (w : ℝ → ℝ) (hw : ContDiff ℝ 1 w) (a b : ℝ) :
    (w b - w a)^2 ≤ (b-a) * ∫ x in a..b, (deriv w x)^2 := by
  have ordered (a b : ℝ) (hab : a < b) :
      (w b - w a)^2 ≤ (b-a) * ∫ x in a..b, (deriv w x)^2 := by
    let c := (w b - w a) / (b-a)
    have hc : c * (b-a) = w b - w a := div_mul_cancel₀ _ (sub_ne_zero.mpr hab.ne')
    have hd := hw.continuous_deriv_one
    have hD := intervalIntegral.integral_deriv_eq_sub
      (fun x _ => hw.differentiable one_ne_zero x) (hd.intervalIntegrable a b)
    have h := intervalIntegral.integral_nonneg (f := fun x => (deriv w x - c)^2)
      hab.le (fun x _ => sq_nonneg _)
    have expand (x : ℝ) : (deriv w x - c)^2 =
        ((deriv w x)^2 - (2*c)*deriv w x) + c^2 := by ring
    simp_rw [expand] at h
    rw [intervalIntegral.integral_add
          (((hd.pow 2).sub (continuous_const.mul hd)).intervalIntegrable a b)
          (continuous_const.intervalIntegrable a b),
        intervalIntegral.integral_sub ((hd.pow 2).intervalIntegrable a b)
          ((continuous_const.mul hd).intervalIntegrable a b),
        intervalIntegral.integral_const_mul, hD, intervalIntegral.integral_const,
        smul_eq_mul, ← hc] at h
    rw [← hc]
    nlinarith only [mul_nonneg (sub_nonneg.mpr hab.le) h]
  rcases lt_trichotomy a b with hab | rfl | hba
  · exact ordered a b hab
  · simp
  · have h := ordered b a hba
    rw [intervalIntegral.integral_symm a b] at h
    nlinarith only [h]

end BLT
