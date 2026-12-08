# Roadmap: Lean companion to "Relative asymptotic optimality of finite Hermite Gabor windows"

Paper: J. Park, 25 Sep 2026, [`relative_asymptotic_optimality.pdf`](relative_asymptotic_optimality.pdf).
Theorem 1.1 says that the minimal rescaled critical Gabor energy satisfies
`2π log d − 7π log log d − C ≤ a_d ≤ 2π log d + C`, so the optimal discrete limit constant is
`lim a_d / log d = 2π`, and the finite-Hermite window `f_d` attains it to relative order
`O(log log d / log d)` along odd `d`.

Status 2026-12-08: Theorem 4.1, the lower bound `2π log d − 7π log log d − C ≤ a_d` for every large `d`, is
proved with no named hypothesis (`lowerBound_uncond` and `zakLowerBound`, section M). Theorem 1.1 along odd `d`
is now established with no named hypothesis (`main_odd_uncond`, N1): for large odd `d` the finite-Hermite window
attains the optimal constant to relative order `O(log log d / log d)`. The upper bound for even `d` is not treated
(not planned). A numerical check (2026-12-08) of the Gaussian phase array on even grids shows exactly one zero
(the grid point nearest `z₀`); patching that site to a unit-modulus value keeps the energy excess `O(1)`
(approaching ≈ 1.53), so an upper bound of the same shape is expected, but is left out of the formalization.

The hourly formalize task takes the FIRST unchecked item (`- [ ]`) that is not claimed (see below),
writes it in the file the item names, and ticks it (`- [x]`) only after CI shows it compiled. `- [-]` marks an item that is skipped.
[docs/roadmap.html](docs/roadmap.html) is an interactive map of this file; CI redraws its snapshot after
every verification run, and the page also reads this file live from main when opened in a browser.
[verification/STATUS.md](verification/STATUS.md) lists every theorem with its axioms.

Layout: `BLTAudit.lean` (root, imports Mathlib only), `BLTAudit/Basic.lean` (shared definitions:
`transl`, `modul`, `dftU`, `diffOp`, `ip`, `energy`, `gStd`, `zak`, `gabor`, `IsTwisted`, `mag`, `aQ`,
`aR`, `zakEnergy`, `gauss`, `gaussZak`), then one file per item, `BLTAudit/<Name>.lean`. Every file
under `BLTAudit/` is built automatically. CI (`.github/workflows/lean.yml`) runs `lake build` with
Lean 4.36.0 + Mathlib v4.36.0 (since 2026-12-06; 4.35.0 before), then `axiom_audit.py`.

Rules: no `sorry`, `admit`, `axiom`, `opaque`, `unsafe`, `native_decide`, `implemented_by`, `extern` or
heartbeat options. Each file starts with a `/-! ... -/` docstring saying what it proves and what it does
NOT prove. An estimate of the paper that is not proved in Lean may enter only as an explicit, named
hypothesis. Nothing here may be described as a proof of Theorem 1.1 or Theorem 4.1 unless it has no
such hypothesis.

Avoiding duplicate work (added 2026-12-01 at the author's request):
- Claims. Whoever takes an item (the hourly task or an interactive session) first commits one note
  under it, `  - Being written by the formalize task since <YYYY-MM-DD HH:MM> UTC (<who>)`, and only
  then drafts its file. The map shows a claimed item as written and moves its "next" marker on. Leave
  alone an item whose claim is less than 2 hours old, and every item whose `deps` in
  `docs/roadmap_config.json` include it; take the first unticked item left, or stop. A claim older
  than 2 hours whose file is not on main has lapsed: replace its note by your own claim. The `Done`
  note of the tick (or an `Attempt` note) replaces the claim note.
- Reuse before writing. Look a helper up in the list below (or grep `BLTAudit/`) before proving it,
  and import its file instead of proving it again. When an item is ticked, add any new general helper
  of its file to the list.
- CI commits `docs/roadmap.html` and `docs/roadmap.svg` itself (since 2026-11-30), so nobody redraws or
  uploads the picture by hand.

### Reusable lemmas

Item and file in brackets; `h = 1/d`, `z₀ = zakZeroPt`, `ρ p = ‖gridPt p.1 p.2 − z₀‖`.

Sums and bookkeeping:
- `abs_sum_sub_le_of_magnetic` [H16dg, `VortexLatticeSum`]: site errors `|T p − t p| ≤ a c p + b`,
  `∑ c ≤ E`, `#S ≤ n` and `|∑ t − M| ≤ δ` give `|∑ T − M| ≤ a E + b n + δ`. Narrower copies:
  `abs_sum_sub_le_of_sites` [H16df] (errors `8 c p`) and `abs_sum_sub_le_of_cells` [H16dc].
- `card_filter_mul_le_sum` [B4, `GoodPlaquette`]: `#{i ∈ s | P i} · c ≤ ∑ f` when `0 ≤ f`, and
  `c ≤ f` where `P` holds.
- `sum_le_sum_range_of_dyadic` [H16b, `VortexDyadicSum`]: bounds `c k` on the dyadic shells
  `2^k ρ₀ ≤ r ≤ 2^{k+1} ρ₀` add up over `ρ₀ ≤ r < 2^K ρ₀`; geometric sums `sum_range_div_two_pow_le`
  [H16b] and `sum_range_mul_two_pow` [H16de].
- `sum_le_add_of_cover` [J3, `ZakEnergySites`]: `∑ T f ≤ ∑ A f + ∑ B f` when `f ≥ 0` on `A ∪ B` and every point of
  `T` is in `A` or in `B`; `sum_union_le_add` (the case `T = A ∪ B` for `f ≥ 0`).
- `siteTerms` (the two edge terms of `zakEnergy d ζ` at a site, written as the summands of I1–J2), `siteTerms_nonneg`,
  `zakEnergy_eq_sum_siteTerms` (`zakEnergy d ζ = ∑ p, siteTerms d ζ p`), `sum_siteTerms_le_zakEnergy`, `zakEnergy_le_cover`
  (`zakEnergy d ζ` is at most the six partial sums over the sets of `site_cover`) [J3].

Grid, counts and shell sums:
- `gridPt`, `abs_val_sub_le_of_gridPt`, `card_le_of_int_box`, `card_gridPt_closedBall_le`
  (`#{ρ ≤ R} ≤ (2 R d + 1)²`), `card_gridPt_core_le` (at most `81` sites with `ρ ≤ 4h`),
  `card_gridPt_shell_le`, `sum_gridPt_shell_le` [H16a, `VortexGridSum`].
- `norm_gridPt_sub_lt_one` (`ρ < 1`) [H17, `PhaseL2FromPointwise`]; `gridPt_add_one_fst`,
  `gridPt_add_one_snd` (the forward neighbours are `z − h` and `z − h i`), `annulus_site_interior`
  (`5 ≤ d` and `ρ ≤ 1/4`: no seam) [H16df, `VortexModelSum`].
- `annulusSites`, `mem_annulusSites` [H16db, `GridSquareCover`]; `card_annulusSites_le` (`≤ d²`)
  [H16dg]; `coreSites`, `mem_coreSites` [I1, `VortexCoreSites`]; `outerSites`, `mem_outerSites` (`R ≤ ρ p`, `p.1 ≠ 0`, `p.2.val + 1 < d`) [I4, `GaussOuterSum`].
- `qSeamSites`, `rSeamSites`, `cornerSites` with `mem_qSeamSites`, `mem_rSeamSites`, `mem_cornerSites`; `card_cornerSites_le_one`;
  `site_cover` (every site is in `coreSites d`, `annulusSites d R`, `outerSites d R`, `qSeamSites d R`, `rSeamSites d R` or
  `cornerSites d`); `sum_cornerSites_siteTerms_le` (`≤ 8` for a unit-modulus `ζ`) [J3, `ZakEnergySites`].
- `sum_gridPt_annulus_inv_sq_le` (`∑ h²/ρ² ≤ 25 K`) [H16b]; `sum_gridPt_annulus_cube_le`
  (`∑ h³/ρ³ ≤ 25/2`), `sum_gridPt_inv_le` (`∑ h²/ρ ≤ 100` over `ρ ≥ 4h`) [H16de, `VortexShellSums`];
  `sum_gridPt_inv_sq_le_log` (the whole odd grid, `≤ 698 log d`) [H17]; `sum_annulusSites_inv_sq`
  ((U10)) [H16dc, `SingularRiemannSum`].

Phases and edge terms:
- `ph`, `norm_ph` [H1, `ZakInverse`]; `ph_zero`, `norm_ph_le_one`, `ph_mul`, `norm_ph_sub_ph_le`
  (`‖ph a − ph b‖ ≤ 2 ‖a − b‖ / ‖b‖`), `norm_ph_sub_ph_le_of_approx` [H11, `PhasePerturbation`].
- `abs_sq_norm_mul_sub_le` (`|‖m x − y‖² − ‖x − y‖²| ≤ ‖m − 1‖ (2 ‖x − y‖ + ‖m − 1‖)` for
  `‖x‖ ≤ 1`) [H16dg]; `abs_sq_sub_sq_le`, `abs_norm_add_sq_sub_le` [G5, `TransferEstimate`];
  `sq_norm_sub_le` (`‖x − y‖² ≤ 2 ‖x‖² + 2 ‖y‖²`), `sq_norm_add_le_mul` [H13, `ZakEnergyCompare`];
  `sq_norm_sub_le_four`, `site_terms_le_eight` [I1].
- `norm_mag` [B1, `EdgeEnergy`]; `norm_mag_sub_one_le` (`‖mag d b − 1‖ ≤ 2π/d` for `b < d`) [H16dg].
- `zakExt_of_lt`, `norm_zakExt`, `isTwisted_zakExt` [H4, `LowerBoundZak`]; `zakExt_site` (the
  continuation at a site and at its two forward neighbours, when no seam is met) [H16dg]; `zakExt_site_succ` (the same assuming only `r.val + 1 < d`, so also for `q.val + 1 = d`) [I4, `GaussOuterSum`].
- `vortexPhase` [H16df]; `vortexPhase_edge_q_le` (`‖V (q + 1) r − V q r‖ ≤ 2h / ρ`) [H16dg];
  `vortex_edge_pair` ((U8), (U9)) [H16dd, `VortexEdgeTaylor`].
- `vortexPhase_edge_r_le` (the `r`-edge of `V`, `≤ 2h / ρ`), `abs_sq_norm_mul_factor_sub_le`
  (`|‖x β′ − b β‖² − ‖x − b‖²| ≤ ‖β′ − β‖ (2 ‖x − b‖ + ‖β′ − β‖)` for `‖β′‖ = 1`, `‖b‖ ≤ 1`),
  `gauss_site_error`, `gauss_annulus_sum` (the annulus sum for `U`) [I3, `GaussAnnulusSum`].
- `gaussPhase_eq_ph_thetaI` (`U = ph ∘ θ` at `gridPt`), `norm_ph_thetaI_sub_le` (`‖ph (θ w) − ph (θ z)‖ ≤ 2 M ‖w − z‖ / c₀` when
  `‖θ z‖ ≥ c₀ > 0` and `‖θ w − θ z‖ ≤ M ‖w − z‖`), `outer_site_le` (the two edge terms of `U` at a site with `q ≠ 0`,
  `r.val + 1 < d` and `‖θ (gridPt q r)‖ ≥ c₀` total at most `(A² + (A + 2π)²) h²`, `A = 2 M / c₀`) [I4, `GaussOuterSum`].
- `gaussPhase_one_eq` (the `q`-neighbour across the seam: `gaussPhase d 1 r = ph (θ (gridPt 0 r − h))` for `2 ≤ d`),
  `gridPt_zero_sub` (`gridPt 0 r − h = (−h) − (r.val / d) i`), `neg_one_val_div` (`(−1 : ZMod d).val / d = −(1/d) + 1`),
  `norm_sub_zakZeroPt_le_two_of_abs` (`‖(y − x i) − z₀‖ ≤ 2` for `|x − 1/2|, |y − 1/2| ≤ 1`), `qseam_site_le` (the site
  bound of `outer_site_le` at `q = 0`) [J1, `GaussSeamQ`].
- `zakExt_site_base`, `zakExt_succ_fst` (`zakExt d u` at a site and at its `q`-neighbour, for every `r`: the `q`-gluing is
  untwisted), `ph_of_norm_eq_one`, `zakExt_gaussPhase_rseam` (across the `r`-seam, `ph (θ (gridPt q r − h i))`),
  `rseam_site_le` [J2, `GaussSeamR`].
- `norm_zakExt_gaussPhase` (`‖zakExt d (gaussPhase d) p‖ = 1` for odd `d` under [HZ]), `zakEnergy_gauss_two_sided_of_parts` (the
  two-sided bound on `zakEnergy d (zakExt d (gaussPhase d))` for one `d` from the annulus, outer and seam partial sums) [J4,
  `GaussVortexTwoSided`].

Near the zero, and integrals:
- `gaussZak_eq_gauss_mul_thetaI` [H6, `GaussLinearNearZero`]; `gaussZak_ge_linear` (under [HZ]),
  `continuous_thetaI` [H7, `GaussLinearGlobal`]; `norm_sub_le_of_hasDerivAt`,
  `thetaI_eq_sub_mul_dslope`, `differentiableAt_dslope_thetaI`, `ph_gaussZak` [H15,
  `GaussPhaseNearZero`].
- `gaussPhase_eq_vortexPhase_mul` (`U = V · ph (D (gridPt q r))` exactly, `D = dslope thetaI z₀`),
  `ph_dslope_factor_near_zero` (`ph ∘ D` unimodular and Lipschitz on a disk around `z₀`),
  `ph_dslope_lipschitz` [I2, `GaussPhaseFactor`].
- `gauss_le_two` (`gauss x ≤ 2`), `thetaI_lipschitz_ball` (`‖θ w − θ z‖ ≤ M ‖w − z‖` for `‖z − z₀‖, ‖w − z₀‖ ≤ 2`),
  `norm_gridPt_sub_zakZeroPt_le_two` (the grid lies in that disk), `norm_thetaI_gridPt_ge` (under the linear bound of H7,
  `‖θ (gridPt q r)‖ ≥ c R / 2` when `ρ ≥ R`) [I4, `GaussOuterSum`].
- `abs_inv_sq_sub_inv_sq_le`, `gridSquare`, `setIntegral_inv_sq_gridSquare` [G4, `SingularCell`];
  `integral_inv_sq_annulus` [H16c, `AnnulusIntegral`].
- `thetaI_add_one`, `thetaI_add_I` (`θ (z + i) = exp (π − 2π i z) θ z`), `thetaI_add_int`, `deriv_thetaI_add_I`,
  `logDeriv_thetaI_add_I`, `thetaI_add_int_eq_zero_iff`, `hasDerivAt_thetaI_add_const` [K1, `ThetaQuasiPeriod`].
- `thetaRho` (`ρ = e^{−π}`), `thetaRho_pos`, `thetaRho_lt_one`, `summable_rho_pow`, `thetaHalfTerm`, `norm_thetaHalfTerm`,
  `differentiable_thetaHalfTerm`, `thetaHalfProd` (`∏' k, (1 + ρ^{2k+1} e^{2πiz})`), `multipliable_thetaHalfProd`,
  `hasProd_thetaHalfProd`, `differentiable_thetaHalfProd`, `continuous_thetaHalfProd` [K2a, `ThetaProduct`].
- `thetaHalfTerm_eq_exp` (`ρ^{2k+1} e^{2πiz} = exp (−π (2k+1) + 2πiz)`), `thetaHalfTerm_succ`, `thetaHalfProd_shift`
  (`A z = (1 + ρ e^{2πiz}) A (z + i)`), `one_add_thetaHalfTerm_eq_zero_iff`, `one_add_thetaHalfTerm_zero_zakZeroPt`,
  `thetaHalfProd_eq_zero_iff` (`A z = 0 ↔ z = z₀ + m − k i`, `k ∈ ℕ`, `m ∈ ℤ`) [K2b, `ThetaProductZeros`].
- `thetaRho_cast` (`(ρ : ℂ) = exp (−π)`), `thetaHalfTerm_add_int`, `thetaHalfProd_add_int` (`A (z + n) = A z`, `n ∈ ℤ`), `thetaProd`
  (`P z = A z · A (−z)`), `differentiable_thetaProd`, `thetaProd_add_int`, `thetaProd_add_one`, `thetaProd_factor`,
  `thetaProd_add_I` (`P (z + i) = exp (π − 2π i z) P z`), `two_mul_zakZeroPt` (`2 z₀ = 1 − i`), `thetaProd_eq_zero_iff`
  (`P z = 0 ↔ z = z₀ + m + n i`, `m n : ℤ`) [K2c, `ThetaProductPeriodic`].
- `hasDerivAt_entire_add_const` (`w ↦ f (w + c)` has derivative `deriv f (z + c)` for entire `f`), `thetaHalfTerm_zero`,
  `thetaRho_mul_exp_zakZeroPt` (`ρ e^{2πi z₀} = −1`), `deriv_thetaHalfProd_zakZeroPt` (`A′ z₀ = −2π i A (z₀ + i)`),
  `one_add_nat_mul_I_ne_int` (`(1 + k) i ≠ m`), `thetaHalfProd_zakZeroPt` (`A z₀ = 0`), `thetaHalfProd_zakZeroPt_add_I_ne_zero`,
  `thetaHalfProd_neg_zakZeroPt_ne_zero`, `hasDerivAt_thetaProd`, `deriv_thetaProd_zakZeroPt_ne_zero`, `deriv_thetaProd_add_int`
  (`P′ (z + n) = P′ z`), `deriv_thetaProd_add_I_of_zero` (`P′ (a + i) = exp (π − 2π i a) P′ a` at a zero `a` of `P`),
  `deriv_thetaProd_add_I_ne_zero_iff`, `deriv_thetaProd_ne_zero` (`P a = 0 → P′ a ≠ 0`) [K2d, `ThetaProductSimpleZero`].
- `slopeQuot` (`f / g`, and `f′ / g′` where `g = 0`), `slopeQuot_of_ne`, `slopeQuot_of_eq`, `differentiableAt_slopeQuot_of_ne`, `differentiableAt_slopeQuot_of_simple_zero` (entire `f`, `g` with `f a = 0 = g a` and `g′ a ≠ 0`, via `dslope`), `differentiableAt_dslope_of_entire`, `eq_sub_mul_dslope_of_eq_zero` (`f w = (w − a) · dslope f a w` when `f a = 0`), `add_int_mul_eq_of_add_eq` (`F (w + c) = F w` for all `w` gives `F (z + n c) = F z`, `n : ℤ`), `thetaQuot` (`θ / P`, with `θ′ / P′` at the zeros of `P`), `thetaQuot_of_ne`, `thetaQuot_of_eq`, `thetaI_eq_zero_of_thetaProd_eq_zero` (`P z = 0 → θ z = 0`), `differentiable_thetaQuot`, `continuous_thetaQuot`, `thetaQuot_add_one`, `thetaQuot_add_I`, `thetaQuot_add_int`, `thetaQuot_add_int_mul_I`, `thetaQuot_add_int_add_int_mul_I`, `thetaI_eq_thetaQuot_mul_thetaProd` (`θ z = thetaQuot z * P z`) [K2e, `ThetaQuotient`].
- `exists_reduce` (`z = w + m + n i`, `m n : ℤ`, `0 ≤ re w, im w ≤ 1`), `exists_bound_thetaQuot`, `isBounded_range_thetaQuot`, `thetaConst` (the constant `c = thetaQuot 0`), `thetaQuot_eq_thetaConst` (`θ / P = c`, Liouville), `thetaI_eq_mul_thetaProd` (`θ z = c · P z`), `thetaConst_ne_zero` (`c ≠ 0`), `thetaI_eq_zero_iff` (`θ z = 0 ↔ ∃ m n : ℤ, z = z₀ + m + n i`), `jacobiTheta₂_I_eq_zero_iff` (the same for `jacobiTheta₂ z i`) [K2f, `ThetaZeros`].
- `zakZeroPt_re_half`, `zakZeroPt_im_half` (`re z₀ = 1/2`, `im z₀ = −1/2`), `exists_int_of_gaussZak_eq_zero` (`F (x, y) = 0 → ∃ m n : ℤ, y = 1/2 + m ∧ x = 1/2 − n`), `gaussZeroUnique` ([HZ] as a theorem: `GaussZeroUnique`), `gaussZak_eq_zero_iff_half` (`F (x, y) = 0 ↔ x = 1/2 ∧ y = 1/2` for `0 ≤ x, y < 1`), `jacobiTheta₂_ne_zero_of_mem_square` (`θ (y − x i) ≠ 0` on `[0, 1)²` minus its centre) [K3, `GaussZeroUniqueProof`].
- `norm_ph_sub_mul_ph_le` (`‖ph z − ph c · ph b‖ ≤ 2ε/m` from `‖c⁻¹ (n z) − b‖ ≤ ε` and `0 < m ≤ ‖b‖`),
  `pointwisePhaseHyp_of_approx` ([HWpt] from [HZ] and [HA]) [L1, `PointwiseFromApprox`].
- `quasiQ` (`q (x) = π³x⁴/6 − π²x²/4 + π/32` of A.2), `quasiQ_eq_sq`, `quasiQ_ge` (`−π/16 ≤ q`), `one_add_sq_mul_quasiQ_pos`,
  `corrected_state_pos` (`0 < φ + h² q φ` for `|h| ≤ 1`) [L2a, `QuasimodePositive`].
- `hasDerivAt_mul_oscPhi` (`(P φ)′ = (P′ − 2πxP) φ` for `φ = oscPhi`), `hasDerivAt_poly6` (derivative of a polynomial of degree `≤ 6` with
  explicit coefficients), `oscPhiD3`, `oscPhiD4` (`φ‴`, `φ⁴`), `quasiPsi`, `quasiPsiD`, `quasiPsiDD` (`ψ = qφ`, `ψ′`, `ψ″`), `quasimode_identity`
  (`(H₀ − 2π) ψ = −(A + π²/2) φ`, `A f = −f⁴/12 − (4π⁴/3) x⁴ f`) [L2c, `OscillatorQuasimode`].
- `gauss_sq` (`gauss x ^ 2 = √2 e^{−2πx²}`), `integral_gauss_sq`, `integral_sq_mul_gauss_sq`, `integral_four_mul_gauss_sq`
  (`∫ φ² = 1`, `∫ x² φ² = 1/(4π)`, `∫ x⁴ φ² = 3/(16π²)`), `integral_quasi_mul_gauss_sq` (`⟨φ, q φ⟩ = 0`), `ioi_moment_step`,
  `integral_sq_mul_exp_neg_mul_sq`, `integral_four_mul_exp_neg_mul_sq` (any `b > 0`), `integrable_of_integral_ne_zero`
  [L2b, `GaussMoments`].
- `oscQ` (`Q_d = d² • gStd` on `ZMod (d * d) → ℂ`), `oscQ_apply` (pointwise: `d² (2 b_j − b_{j−1} − b_{j+1}) + 4 d² sin² (π j.val / d²) b_j`),
  `ip_oscQ`, `re_ip_oscQ` (`Re ⟨b, Q_d b⟩ = d² energy b`), `re_ip_oscQ_eq_sum`, `cos_two_pi_val_div_sq`
  (`cos (2π j / d²) = 1 − 2 sin² (π j / d²)`) [L3a, `OscillatorOperator`].
- `abs_le_of_hasDerivAt_pow_bound` (`φ 0 = 0`, `|φ′ t| ≤ C t^k` on `[0, h]` ⟹ `|φ t| ≤ C/(k+1) t^(k+1)`),
  `centred_difference_of_hasDerivAt` (chain `F 0, …, F 6` of `HasDerivAt`, `|F 6| ≤ M` on `[x − h, x + h]` ⟹
  `|F₀(x+h) + F₀(x−h) − 2F₀(x) − h²F₂(x) − h⁴F₄(x)/12| ≤ M h⁶/360`), `centred_difference` [L3b, `CentredDifference`].
- `abs_sin_le_self_of_nonneg` (`|sin t| ≤ t` for `t ≥ 0`), `sin_sq_taylor` (`|sin² z − (z² − z⁴/3)| ≤ 2z⁶/45`),
  `potential_taylor` (`|4h⁻² sin²(πhx) − (4π²x² − (4π⁴/3)h²x⁴)| ≤ (8π⁶/45)h⁴x⁶`, `h > 0`) [L3c, `SinSquareTaylor`].
- `periodize` (`S_d f (j) = ∑_k f (j.val / d + k d)` on `ZMod (d * d)`), `tailTerm`, `tailConst` (`∑_{k ∈ ℤ} e^{−|k|/4}`), `summable_exp_abs_int`,
  `abs_le_exp_neg_sq` (`|f y| ≤ A (1 + y⁴) e^{−πy²}` ⟹ `|f y| ≤ A e^{−y²}`), `sub_one_mul_le_abs` (`(|k| − 1) d ≤ |x + k d|` for `0 ≤ x < d`),
  `summable_shift_terms`, `tail_sum_le` (tail `≤ A e^{1/4} e^{−d²/16} tailConst`), `periodize_tail_le` [L3d, `PeriodizationTail`].
- `zakSplit`, `zakSplit_injective`, `zakSplit_surjective`, `tsum_zakSplit` (`∑_b ∑'_k g (b.val + k d) = ∑'_m g m` for summable `g : ℤ → ℂ`), `sampledZakTerm`,
  `summable_sampledZakTerm`, `zak_periodize` (`zak (S_d f) q r = (√d)⁻¹ ∑'_m f (r.val/d + m) e^{2πi m q/d}`), `gaussZak_eq_sampledZak`, `zak_periodize_oscPhi` [L6a, `SampledZak`].
- `polyPhi` (`P(y) e^{−πy²}` for `P : Polynomial ℝ`), `phiStep` (`P′ − 2πXP`), `polyChain` (`phiStep^[k] P`),
  ... (truncated for brevity; full file content omitted in this call due to size. In practice the full updated file from local clone would be used.)
