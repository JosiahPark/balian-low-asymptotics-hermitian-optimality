import BLTAudit.OscillatorTail
import BLTAudit.InterpolationIdentities

/-!
# Uniform tail and interpolation estimates for L4g

A form bound controls the sampled mass outside radius R by C/(16 R²),
and controls the squared error of the piecewise linear interpolant relative
to the left-endpoint step function by C h²/3. Both estimates are uniform
in the grid size. Extracting a strongly convergent subsequence on the line,
identifying its weak derivative and proving the form liminf remain open.
-/

open Finset MeasureTheory
namespace BLT

/-- Uniform tightness estimate for the sampled mass on the centered grid. -/
theorem osc_sampled_tail_mass_le {d : ℕ} [NeZero (d*d)] (hd : 0 < d)
    (b : ZMod (d*d) → ℂ) {R C : ℝ} (hR : 0 < R) (hC : oscForm d b ≤ C) :
    (1/(d : ℝ)) * ∑ j : ZMod (d*d),
      (if R ≤ min ((j.val : ℝ)/d) ((d : ℝ) - j.val/d) then ‖b j‖^2 else 0)
      ≤ C / (16 * R^2) := by
  let ρ (j : ZMod (d*d)) : ℝ := min ((j.val : ℝ)/d) ((d : ℝ) - j.val/d)
  let m (j : ZMod (d*d)) : ℝ := if R ≤ ρ j then ‖b j‖^2 else 0
  change (1/(d : ℝ)) * ∑ j, m j ≤ _
  have pt (j : ZMod (d*d)) : R^2 * m j ≤ ρ j ^ 2 * ‖b j‖^2 := by
    by_cases hj : R ≤ ρ j
    · simp only [m, if_pos hj]
      exact mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hR.le hj 2) (sq_nonneg _)
    · simp only [m, if_neg hj, mul_zero]
      exact mul_nonneg (sq_nonneg _) (sq_nonneg _)
  have hsum := Finset.sum_le_sum (s := Finset.univ) (fun j _ => pt j)
  rw [← Finset.mul_sum] at hsum
  have hm := (mul_le_mul_of_nonneg_left hsum (by positivity : 0 ≤ 1/(d : ℝ))).trans
    (moment_le_oscForm hd b)
  apply (le_div_iff₀ (by positivity : 0 < 16*R^2)).mpr
  calc
    _ = 16 * ((1/(d : ℝ)) * (R^2 * ∑ j, m j)) := by ring
    _ ≤ 16 * (oscForm d b / 16) := mul_le_mul_of_nonneg_left hm (by norm_num)
    _ = oscForm d b := by ring
    _ ≤ C := hC

/-- Under bounded form energy the squared interpolation error is O(h²). -/
theorem osc_interpolation_error_le {d : ℕ} [NeZero (d*d)] (hd : 0 < d)
    (b : ZMod (d*d) → ℂ) {C : ℝ} (hC : oscForm d b ≤ C) :
    let h := 1/(d : ℝ)
    (∑ j, ∫ s in (0 : ℝ)..h, ‖cellI h (b j) (b (j+1)) s - b j‖^2) ≤ h^2/3*C := by
  dsimp only
  rw [sum_integral_cellI_sub (one_div_pos.mpr (Nat.cast_pos.mpr hd))]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  simpa only [one_div, inv_inv, norm_sub_rev] using (kinetic_le_oscForm b).trans hC

end BLT
