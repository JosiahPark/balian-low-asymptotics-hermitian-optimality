# Roadmap: Lean companion to "Relative asymptotic optimality of finite Hermite Gabor windows"

Paper: J. Park, 25 Sep 2026, [`relative_asymptotic_optimality.pdf`](relative_asymptotic_optimality.pdf).
Theorem 1.1 says that the minimal rescaled critical Gabor energy satisfies
`2π log d − 7π log log d − C ≤ a_d ≤ 2π log d + C`, so the optimal discrete limit constant is
`lim a_d / log d = 2π`, and the finite-Hermite window `f_d` attains it to relative order
`O(log log d / log d)` along odd `d`.

Status 2026-12-08: Theorem 4.1, the lower bound `2π log d − 7π log log d − C ≤ a_d` for every large `d`, is
proved with no named hypothesis (`lowerBound_uncond` and `zakLowerBound`, section M). Theorem 1.1 along odd `d`
is established with no named hypothesis (`main_odd_uncond`, N1): for large odd `d` the finite-Hermite window
attains the optimal constant to relative order `O(log log d / log d)`. The upper bound for even `d` is proved too
(section O, 2026-12-08): the Gaussian phase array with its one zero on even grids replaced by `1` gives an admissible
window with energy at most `2π log d + C` for every large `d`. So Theorem 1.1 is proved as the paper states it
(`main_uncond`, O4): `2π log d − 7π log log d − C ≤ a_d ≤ 2π log d + C` for every large `d`, `a_d / log d → 2π`
over all `d`, and the relative optimality of `f_d` along odd `d`.

**Note on odd and even cases.** The two-sided bound and the limit `a_d / log d → 2π` hold for every large `d`
(O4): the lower bound from Theorem 4.1, the upper bound from the patched Gaussian window (O3). The statements
about the finite-Hermite window `f_d` are along odd `d` only (N1), as in the paper.

**Items the final proof does not use** (noted 2026-12-08 at the author's request). `BLTAudit/MainAllD.lean`
(Theorem 1.1, which includes Theorem 4.1 through N2 and Proposition 3.1 through K4) and `BLTAudit/GaussVortexAllD.lean`
(O5) import, directly or indirectly, 149 of the 167 files under `BLTAudit/`. The other 18 belong to 17 ticked items,
each marked "Not needed by the final proof": E1, E2, E3 (one-variable models of §4.2–4.3), G3 and J5 (discrete Stokes
for the degree lemma (L12), which section M does not use), A4e (linear independence of an orthonormal family), D2 (the
Perron–Frobenius step), L2b (the Gaussian moments), L4b (the interpolation identities (A1)), L4g1, L4g2, L4g3a, L4g3b,
L4g3c1, L4g3c2, L4g3c3 (compactness and the form liminf (A2)–(A3)), and L4h3 (the gap (A4) as stated: the eigenvector
approximation L5b4 uses the eigenvalue limits of L4h2 directly). They stay in the library; importing a file is a
coarser test than using a theorem, so the files that are imported are not all needed either.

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
- `zakExt_eq_of_eq` (the continuation reads the array at one site), `siteTerms_eq_of_not_mem`, `siteTerms_le_eight_of_unit`,
  `diffSites`, `touchedSites`, `sum_siteTerms_le_of_diff` (changing `k` sites of an array to a unit-modulus one raises any
  site sum by at most `24 k`), `intCast_val_zmod` (`((x.val : ℤ) : ZMod d) = x`) [O1, `SitePerturbation`]; `ph_eq_zero_iff`,
  `patchZero`, `norm_patchZero` (zero entries replaced by `1`), `natCast_eq_of_div_eq` [O2, `GaussPhasePatched`].
- `siteTerms_le_eight_of_norm_le` (each site costs at most `8` for an array of modulus at most `1`), `sum_siteTerms_le_of_diff_le`
  (O1's step for such an array), `diffSites_comm` [O5, `GaussVortexAllD`].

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
  explicit coefficients), `oscPhiD3`, `oscPhiD4` (`φ‴`, `φ⁗`), `quasiPsi`, `quasiPsiD`, `quasiPsiDD` (`ψ = qφ`, `ψ′`, `ψ″`), `quasimode_identity`
  (`(H₀ − 2π) ψ = −(A + π²/2) φ`, `A f = −f⁗/12 − (4π⁴/3) x⁴ f`) [L2c, `OscillatorQuasimode`].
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
- `polyPhi` (`P(y) e^{−πy²}` for `P : Polynomial ℝ`), `phiStep` (`P′ − 2πXP`), `polyChain` (`phiStep^[k] P`), `hasDerivAt_polyPhi`,
  `hasDerivAt_polyChain` (`(polyPhi (polyChain P k))′ = polyPhi (polyChain P (k+1))`), `polyPhi_centred_difference` (L3b for `polyPhi P`),
  `polyPhi_chain_succ_eq` (identify a chain step by `HasDerivAt.unique`), `qPoly`, `eval_qPoly` (`quasiQ` as a polynomial), `polyPhi_chain_one_four`,
  `polyPhi_chain_qPoly_two` (and the lower steps: `oscPhi … oscPhiD4`, `quasiPsi … quasiPsiDD` as chains) [L3e1, `PolyGaussChain`].
- `abs_pow_le_factorial_exp` (`|z|^n ≤ (1 + n!) e^{z²}`), `sq_le_two_mul_add_sq_add_two` (`y² ≤ 2 (y + s)² + 2` for `|s| ≤ 1`),
  `polyPhi_gauss_bound` (`|polyPhi P (y + s)| ≤ C e^{−y²}`, `|s| ≤ 1`), `polyPhi_abs_le`, `polyChain_gauss_bound` (one `C` for all
  `polyPhi (polyChain P k)`, `k ≤ 6`) [L3e2, `PolyGaussBound`].
- `abs_div_sq_sub_le` (divide the centred-difference bound by `h²`), `second_difference_of_chain_bound`, `gauss_second_difference`
  (`|(F (y+h) + F (y−h) − 2F y)/h² − F₂ y − h² F₄ y/12| ≤ C h⁴ e^{−y²}` for `F = polyPhi P`), `gauss_second_difference_coarse` (`≤ C h² e^{−y²}`
  without the `F₄` term) [L3e3a, `GaussSecondDifference`].
- `polyPhi_X_pow_mul` (`polyPhi (Xⁿ P) y = yⁿ polyPhi P y`), `pow_mul_polyPhi_bound`, `gauss_potential` (`4 h⁻² sin² (π h y)` against
  `polyPhi P`, to order `h⁴` and to order `h²`) [L3e3b, `GaussPotential`].
- `quasiU` (`φ + h² ψ`), `residualR`, `residualR_eq`, `pointwise_residual` (`|R h y| ≤ C h⁴ e^{−y²}`) [L3e3c, `PointwiseResidual`].
- `perOp` (`d² (2f − f(·−h) − f(·+h)) + 4d² sin²(π·/d) f`), `tsum_shift_int` (shift the index of `∑_k f (x + k D)` by `m`), `mod_div_eq`,
  `sin_sq_shift` (`sin² (π y / D)` is `D`-periodic), `val_add_one_div`, `val_sub_one_div` (`x_{j±1} = x_j ± h + m d`), `periodize_add_one`,
  `periodize_sub_one`, `tsum_perOp`, `periodize_perOp`, `oscQ_periodize` (`Q_d` of a periodization) [L3e4, `PeriodizedOperator`].
- `sampleWeight`, `exp_neg_sq_le_exp_neg` (`e^{−t²} ≤ e^{1/4} e^{−t}`), `exp_shift_le`, `abs_shift_tsum_le` (`∑_k |g (x + k d)| ≤ B e^{1/4} W(x) tailConst`),
  `tele_sum_up`, `tele_sum_down` (telescoping bounds for `(1/d) ∑_i e^{∓…}`), `sampleWeight_sum_le`, `sampledConst`, `sampled_gauss_sum` [L3e5,
  `SampledGaussSum`].
- `sampledNorm` (`√(h ∑_j ‖b j‖²)`), `quasiV` (`v_d`), `residualVec`, `summable_shift_of_gauss` (`|g| ≤ B e^{−y²}` gives summability along every
  `x + Dℤ`, `D ≥ 1`), `quasiU_gauss_bound`, `perOp_quasiU`, `residual_entry`, `oscillator_residual` (L3) [L3e6, `OscillatorResidual`].
- `oscForm` (`h ∑_j (d² ‖b j − b (j+1)‖² + 4d² sin² (π j.val / d²) ‖b j‖²) = h Re ⟨b, Q_d b⟩`, `oscForm_eq_re_ip`), `potential_ge_sq`
  (`16 min (x, D − x)² ≤ 4D² sin² (πx/D)` for `0 ≤ x ≤ D`), `node_potential_ge`, `kinetic_le_oscForm`, `moment_le_oscForm` [L4a, `OscillatorTail`].
- `integral_quad` (`∫₀^h (α + β s + γ s²) = α h + β h²/2 + γ h³/3`), `cellI` (`(1 − s/h) a + (s/h) b` on one cell), `hasDerivAt_cellI`,
  `integral_cellI` (`∫₀^h ‖cellI‖² = h (‖a‖² + ‖b‖² + Re (a conj b))/3`), `integral_cellI_sub`, and the sums over `ZMod N`: `sum_integral_cellJ`,
  `sum_integral_cellI_deriv`, `sum_integral_cellI`, `sum_integral_cellI_sub` (the identities (A1), left-endpoint `J`) [L4b, `InterpolationIdentities`].
- `inner_self_apply_eq_sum` (`⟪x, T x⟫ = ∑ μ_i ⟪b_i, x⟫²` for symmetric `T`), `norm_sq_eq_sum`, `mul_norm_sq_le_inner`, `mul_norm_sq_le_inner_of_orth`,
  `lowest_mul_norm_sq_le` (`λ₀ ‖x‖² ≤ ⟪x, T x⟫`), `second_mul_norm_sq_le_of_orth`, `exists_comb_orth`, `second_le_of_two` (min–max for `λ₁`) [L4c, `MinMaxSecond`].
- `val_neg_div` (`x_{−j} = −x_j + m d`), `periodize_neg` (`S_d f (−j) = S_d (f ∘ neg) (j)`, no summability needed), `sum_periodize_even_odd`
  (`∑_j S_d f (j) S_d g (j) = 0` for even `f`, odd `g`), `oscPhi_neg`, `oscPsi_neg`, `sum_periodize_oscPhi_oscPsi` [L4d1, `PeriodizeParity`].
- `block_sum_sq_ge` (`c ≤ |F|` on `d` consecutive nodes gives `c² ≤ h ∑_j F j²`), `oscPhi_bound`, `oscPsi_bound` (the L3d hypothesis with `A = 1`),
  `oscPhi_le_periodize`, `periodize_sub_center_le` (`|S_d f (j) − f (x_j)| ≤` the L3d tail near the origin), `sampled_norm_oscPhi_ge`, `psiThreshold`,
  `tail_small`, `oscPsi_node_ge`, `sampled_norm_oscPsi_ge` [L4d2, `SampledNormLower`].
- `polyPhi_X`, `polyPhi_chain_X_one`, `polyPhi_chain_X_two` (`xφ = polyPhi X` and its derivatives as chains), `perOp_polyPhi_coarse`
  (`perOp d F = −F″ + 4π² y² F + O(h² e^{−y²})` for `F = polyPhi P`), `abs_comb_le` (`|αX + βY| ≤ (M₁ + M₂)(|α| + |β|) E`), `oscCombo`, `comboResid`,
  `combo_residual`, `sq_tsum_le_of_gauss`, `sampled_sq_le` (`h ∑_j (∑' k, g (x_j + k d))² ≤ sampledConst · B²`), `abs_mean_mul_le` (weighted
  Cauchy–Schwarz `|w ∑ a r| ≤ M₁ M₂`), `sampled_form_bound` [L4d3, `SampledGram`].
- `inner_eigvec_eigvec`, `norm_sq_sub_smul_eq_sum` (`‖T x − Λ x‖² = ∑ (μ_i − Λ)² ⟪b_i, x⟫²`), `norm_sq_sub_eigvec_eq_sum`, `off_sq_sum_le`,
  `eigvec_approx` (`‖w − b_{i₀}‖ ≤ 2ε/δ`) [L5a, `EigvecApprox`].
- `sum_mul_gStdR_comm`, `gStdRL` (`G_N` on `EuclideanSpace ℝ (ZMod N)`), `gStdRL_isSymmetric`, `oscQR` (`Q_d` as a real operator), `oscQR_apply`,
  `oscQR_isSymmetric`, `re_ip_oscQ_eq_inner` (`Re ⟨u, Q_d v⟩ = ⟪u, oscQR d v⟫`), `re_ip_ofReal_eq_inner`, `norm_sq_eq_sum_sq` [L4e1, `OscillatorReal`].
- `perVec` (`S_d f` as a real vector), `finrank_oscR`, `periodize_oscCombo`, `perVec_combo`, `inner_perVec`, `form_bound_inner`, `le_add_div_of_mul_le`,
  `lowest_upper_abstract`, `second_upper_abstract` (min–max arithmetic), `sampled_eq_inner`, `lowest_upper` (`λ₀,d ≤ 2π + C h²`), `second_upper`
  (`λ₁,d ≤ 6π + C h²`) [L4e2, `OscillatorUpper`].
- `quasiVR`, `quasiWR` (the quasimode `w_d` as a real unit vector), `quasiU_ge_half` (`oscPhi/2 ≤ quasiU h` for `0 ≤ h ≤ 1`), `quasiU_le_periodize`,
  `sampled_norm_quasiU_ge`, `quasiV_residual_entry` (the complex residual of L3e6 is real), `quasimode_real` (`‖oscQR d w_d − Λ_d w_d‖ ≤ C h⁴`) [L5b1, `QuasimodeReal`].
- `oscI0` (the index `⟨d² − 1, _⟩` of the lowest eigenvalue of `oscQR d`), `oscB0` (Mathlib's unit eigenvector there), `oscB0s` (`± oscB0`, with
  `⟪± b₀, w_d⟫ ≥ 0`), `norm_oscB0`, `norm_oscB0s`, `inner_oscB0s_nonneg`; `quasimode_approx` (`‖w_d − ± b₀‖ ≤ C h⁴` for large odd `d`, from
  `OscLowerLimitsHyp`) [L5b2, `QuasimodeApprox`].
- `inner_oscQR_self` (`⟪u, oscQR d u⟫ = d² quadR u`), `inner_oscB0s_self` (`= λ₀,d` at `± b₀`), `isGround_oscB0s`, `quasiVR_pos`, `quasiWR_pos` (entries
  of `v_d`, `w_d` are positive), `oscB0s_eq_ground` (`± b₀` is the positive minimizer of D4c), `sampledNorm_sqrt_mul` (`‖√d · x‖_d = ‖x‖`), `ground_approx`
  (`‖w_d − w‖ ≤ C h⁴` for large odd `d`, from `OscLowerLimitsHyp`) [L5b3, `OscillatorEigenvector`].
- `oscLam0`, `oscLam1` (`λ₀,d`, `λ₁,d` of `oscQR d`), `OscLowerLimitsHyp`, `neZero_odd_sq` (instance `NeZero ((2k+1)(2k+1))`), `oscLam0_upper`, `oscLam1_upper`,
  `mul_inv_sq_le_of_ceil` (`C h² ≤ ε` for `d ≥ ⌈C/ε⌉₊ + 1`), `osc_gap_of_lower` (the gap under `OscLowerLimitsHyp`) [L4h1, `OscillatorGapCond`].
- `oscContinuumForm`, `osc_continuum_factorization`, `osc_continuum_lower` (factorization and the `2π` lower bound for real compactly supported C¹ functions) [L4f1, `OscillatorFactorization`].
- `ground_substitution_deriv`, `ground_substitution_energy`, `ground_substitution_mean`, `ground_substitution_converse` (the substitution `u = oscPhi · w` on the test class) [L4f2, `GroundSubstitution`].
- `weighted_mean_minimizes_sq`, `sq_sub_le_interval_deriv_energy`, `gauss_poincare` (sharp Gaussian Poincaré inequality on the test class) [L4f3, `GaussPoincare`].
- `osc_continuum_test_bounds` (the 2π form bound and the 6π bound under Gaussian orthogonality for real compactly supported C¹ functions) [L4f4, `OscillatorContinuumGap`].
- `oscPhysicalInterp` (the cyclic affine interpolant at a real coordinate), `oscPhysicalStep`, `oscCenteredStep` (the step function, zero off `[−d/2, d/2)`), `osc_sampled_tail_mass_le`, `osc_node_norm_sq_le`, `osc_physical_interp_norm_le`, `osc_physical_unit_increment_le`, `osc_physical_equicontinuous`, `osc_compact_subseq_of_increment_bound` (Arzelà–Ascoli from a value bound and a squared-increment bound), `osc_physical_global_limit`, `osc_centered_step_local_limit` (one subsequence, uniform on every `[−m, m]`), `osc_centered_step_memLp`, `osc_physical_step_cells_mass`, `osc_centered_tail_selection_le`, `osc_centered_cell_radius_le` [L4g1, `OscillatorCompactness`].
- `integrable_conj_mul_of_memLp`, `integrable_norm_mul_of_memLp` (`conj F · G` and `‖F‖ ‖G‖` are integrable for `F, G ∈ L²(ℝ)`), `integral_norm_mul_le_sqrt` (Cauchy–Schwarz `∫ ‖F‖ ‖G‖ ≤ √(∫ ‖F‖²) √(∫ ‖G‖²)`), `tendsto_integral_conj_mul_of_L2` (inner products of `L²`-convergent sequences converge), `osc_centered_step_inner_limit` [L4g3a, `OscillatorInnerLimit`].
- `l2_limit_of_local_uniform_of_tight` (for `f n → u` uniformly on every `[−m, m]`, `f n ∈ L²`, `‖f n x‖² ≤ M` and tails `∫_{|x| ≥ m} ‖f n‖² ≤ ε` uniformly in `n`: `MemLp u 2` and `∫ ‖f n − u‖² → 0`), `osc_centered_step_L2_limit` (L4g2), `osc_centered_step_tight`, `osc_centered_step_norm_sq_le`, `integral_le_tail_add_middle` (`∫ g ≤ ∫_{|x| ≥ m} g + ∫_{(−m, m]} g` for `g ≥ 0`), `integral_le_two_mul_add_two_mul` (`g ≤ 2a + 2c` a.e. gives `∫ g ≤ 2 ∫ a + 2 ∫ c`), `aecover_Ioc_neg_nat` (the intervals `(−i, i]` as an `AECover`), `setIntegral_Ioc_neg_nat_const`, `setIntegral_Ioc_neg_nat_le`, `norm_sub_sq_le_two_mul`, `norm_sub_sq_le_through`, `sq_le_two_mul_sq_add_two_mul_sq`; and the tail bound `osc_centered_physical_tail_le` with its cover `osc_centered_tail_cell_cover` [L4g2, `OscillatorL2Convergence`, `OscillatorCompactnessL2`].
- `quadSpline` (the `C¹` quadratic B-spline `∫_{s−1}^{s} hatFn`, supported in `[−1, 2]`), `hatFn`, `sum_hatFn_le_one`, `sum_quadSpline_le_one`, `sum_quadSpline_eq_one` (integer translates sum to `≤ 1`, and to `1` inside), `integral_hatFn_affine`, `integral_quadSpline_affine` (`∫ g (d x − a) dx = 1/d`) [L4h2a, `QuadSpline`]; `splineSum d M c` (`C¹`, compact support) with `splineSum_kinetic`, `splineSum_potential`, `splineSum_sq_lower`, and the weighted Cauchy–Schwarz `splineSum_weighted_sq_le` (`(∑ w a)² ≤ ∑ w a²` for `w ≥ 0`, `∑ w ≤ 1`) [L4h2b, `SplineTransfer`]; `sum_Icc_intCast_le` (sums of nonnegative terms over `[−M, M]` are at most the sums over `ZMod N` when `2M < N`), `sum_eq_sum_centredWindow`, `radius_intCast` (the circular radius of `(m : ZMod (d d))` is `|m|/d`), `sin_sq_intCast` [L4h2c, `CenteredWindow`]; `oscTransferHyp` (grid vectors to the `C¹` test class of L4f4) with `transferMap`, `cutR`, `oscT_formR_eq_inner` (`oscForm` of a real vector is `(1/d) ⟪b, oscQR d b⟫`) [L4h2d, `OscillatorTransfer`]; `osc_lower_limits` [L4h2e]; `osc_gap`, `osc_lam0_tendsto`, `osc_lam1_tendsto` (the gap (A4) with no named hypothesis) [L4h3, `OscillatorGap`]; `quasimode_approx_uncond`, `ground_approx_uncond` (the ground vector of `Q_d` within `C h⁴` of the quasimode, no named hypothesis) [L5b4, `OscillatorEigenvectorUncond`]; `zak_approx` ([HA], `ZakApproxHyp C` for some `C`, no named hypothesis), `isGround_groundR` (`g_d` is `IsGround`), `quasiVR_norm_sq_le` (`‖v_d‖² ≤ K d`), `zakApprox_zak_const_mul` (`zak (c · f) = c · zak f`) [L6d, `ZakApproxProof`]; `nonvanish_uncond`, `phase_l2_uncond`, `transferHyp_uncond`, `hermiteHyp_uncond`, `main_odd_of_zakLower` (Theorem 1.1 along odd `d` for `f_d` from [HLζ] alone) [L7, `DischargeHA`].
- `norm_zak_le` (`‖zak e q r‖ ≤ √(∑_j ‖e j‖²)`), `sqrt_mul_sampledNorm` (`√d · ‖e‖_d = √(∑_j ‖e j‖²)`), `norm_zak_le_sampledNorm`, `norm_natCast_mul_zak_le` (`‖d · zak e q r‖ ≤ d √d ‖e‖_d`) [L6b, `ZakSupBound`].
- `norm_sampledZakTerm` (`‖sampledZakTerm d f x q m‖ = |f (x + m)|`), `sampledZakTerm_quasiU`, `sampleWeight_le_two` (`sampleWeight D x ≤ 2`), `quasiPsi_shift_tsum_le` (`∑' m |quasiPsi (x + m)| ≤ B` on `[0, 1]`), `quasiV_zak_approx` (L6c) [L6c, `QuasimodeZak`].

Angles and the lower bound:
- `four_sin_half_sq`, `card_large_edges_mul_le_zakEnergy` [B4]; `edge_angle_sq_le`,
  `sum_edge_angle_sq_le` [G1, `EdgeAngleComparison`].
- `int_le_sq` (`q ≤ q ^ 2` for `q : ℤ`), `one_le_sum_sq_of_sum_eq_one` ((L15)), `gauge_link_le` ((L7)),
  `gauge_error_le` ((L11): `η⁻¹ d² δ² ≤ 36 π²` for `d ≥ 3`) [I5, `LowerBoundBookkeeping`].
- `cellInd` (`χ_D`), `sum_mul_cellInd_comp`, `stokes_cells` (discrete Stokes for any finite set of plaquettes),
  `stokes_cells_gauge`, `stokes_cells_zak` [J5, `CellularStokes`].

Step functions and test limits (L4g3):
- `stepInner_integral_period` (the integral over a centred period of the step function `x ↦ G (⌊x d⌋)` of any
  `G : ZMod (d * d) → E` is `(1/d) ∑_j G j`) [L4g3b, `OscillatorStepInner`].
- `testLim_diffQuot_uniform` (difference quotients of a `C¹` function with compact support converge uniformly),
  `testLim_abs_sin_sub_self_le` (`|sin θ − θ| ≤ |θ|³` for `|θ| ≤ 1`) [L4g3c2, `OscillatorTestLimits`].
- `dualForm_neg_re_mul_le`, `dualForm_re_conj_mul_le` (`−2 Re (z w) − ‖w‖² ≤ ‖z‖²`, `2 Re (conj z · w) − ‖w‖² ≤ ‖z‖²`)
  [L4g3c1, `OscillatorDualForm`].

Torus balls, growth and duality (section M):
- `torusDist` (Euclidean distance on `ℂ / (dℤ + dℤi)`), `torusDist_triangle`, `torusDist_eq_norm_of_lt` (equal to
  `‖z − w − λ‖` below `d/2`), `torusDist_torusMerge_left`/`_right` (merging two balls on the torus) [M3, `TorusBalls`].
- `exists_growthEpochs`, `GrowthEpochs.annuli_disjoint` (disjoint growing balls from any nonempty finite set of
  plaquettes, swept annuli disjoint) [M4, `BallGrowth`].
- `radLog_add_unitDir_sub` (FTC along unit segments for a Lipschitz radial profile), `integral_radLogGrad_sq`
  (`∫ |∇ log (b / clamp |z − c| a b)|² = 2π log (b/a)` over a period) [M5, `RadialLog`].
- `sum_edge_mul_dual_eq` (summation by parts on the torus against (L3)), `zakEnergy_ge_dual` (the dual lower bound
  `(1 − η²/12) ∑ (2 a X − X²) ≤ A_d` for a field vanishing on the large edges) [M8, `DiscreteDuality`].

## A. Finite Gabor and Zak analysis

Exact finite statements of §1–§2. Mathlib has the discrete Fourier transform on `ZMod N` but no Gabor
systems and no Zak transform.

- [x] A1. Unitary DFT: `ip (dftU f) (dftU g) = ip f g` for all `f g : ZMod N → ℂ`, hence Parseval
  `∑ k, ‖dftU f k‖ ^ 2 = ∑ j, ‖f j‖ ^ 2`, by orthogonality of the characters `ZMod.stdAddChar`.
  File `BLTAudit/UnitaryDFT.lean`.
  - Done 2026-11-20 04:12 UTC at 4f24a6c: `ip_dftU`, `parseval_dftU`, `sum_stdAddChar_mul`, `conj_stdAddChar`, `dft_norm_sq`, `sum_conj_stdAddChar_mul`
- [x] A2. Time–frequency relations: `transl (modul f) j = ZMod.stdAddChar 1 * modul (transl f) j`
  (that is, `T M = e^{2πi/N} M T`) and `transl (dftU f) = dftU (modul f)` (that is, `F* T F = M`).
  File `BLTAudit/TimeFrequency.lean`.
  - Done 2026-11-20 15:11 UTC at 43d02d6: `transl_modul`, `transl_dftU`, `dftU_sub`, `diffOp_dftU`
- [x] A3. Finite Zak transform for `N = d²`: `∑ q, ∑ r, ‖zak f q r‖ ^ 2 = ∑ j, ‖f j‖ ^ 2`;
  `zak (transl f) q r = zak f q (r + 1)` when `r.val + 1 < d`, and
  `zak (transl f) q r = ZMod.stdAddChar (-q) * zak f q 0` when `r.val + 1 = d` (the seam);
  `zak (modul f) q r = Complex.exp (2πi r.val / d²) * zak f (q + 1) r`.
  File `BLTAudit/FiniteZak.lean`. (split into A3a, A3b, A3c)
  - Split 2026-11-20: three separate index computations in `ZMod (d * d)`, too large for one file of about 150 lines. Nothing was attempted and `BLTAudit/FiniteZak.lean` was not written.
  - Done 2026-12-03 04:30 UTC (interactive session): every sub-item (A3a, A3b, A3c) is ticked, so this item is complete. Its statement is the conjunction of theirs, with the qualifications recorded in their Done notes. No new Lean file.
- [x] A3a. The finite Zak transform is unitary: for `f : ZMod (d * d) → ℂ`,
  `∑ q, ∑ r, ‖zak f q r‖ ^ 2 = ∑ j, ‖f j‖ ^ 2`, by Parseval (A1) on `ZMod d` in the variable `b` for
  each fixed `r`, and the bijection `(b, r) ↦ b.val * d + r.val` from `ZMod d × ZMod d` onto
  `ZMod (d * d)`. File `BLTAudit/FiniteZakUnitary.lean`.
  - Done 2026-11-20 17:37 UTC at 3403199: `parseval_zak`, `zak_eq_dftU`, `zakIndex_bijective`, `zakIndex_injective`, `zakIndex_lt`
- [x] A3b. Zak transform of a translate: for `f : ZMod (d * d) → ℂ` and `q r : ZMod d`,
  `zak (transl f) q r = zak f q (r + 1)` when `r.val + 1 < d`, and
  `zak (transl f) q r = ZMod.stdAddChar (-q) * zak f q 0` when `r.val + 1 = d` (the seam: reindex
  `b ↦ b + 1`; the term with `b.val + 1 = d` wraps around because `d * d = 0` in `ZMod (d * d)`).
  File `BLTAudit/FiniteZakTranslation.lean`.
  - Done 2026-11-20 17:50 UTC at 3579b28: `zak_transl_of_lt`, `zak_transl_seam`
- [x] A3c. Zak transform of a modulate:
  `zak (modul f) q r = Complex.exp (2πi r.val / d²) * zak f (q + 1) r`, where the factor is
  `mag d r.val` (the character of `ZMod (d * d)` at `b.val * d + r.val` is
  `e^{2πi b.val / d} · e^{2πi r.val / d²}`). File `BLTAudit/FiniteZakModulation.lean`.
  - Done 2026-11-20 18:05 UTC at 2917950: `zak_modul`, `stdAddChar_natCast`. The factor is stated as `Complex.exp (2 * π * I * r.val / d ^ 2)`; its identification with `mag d r.val` is not stated as a lemma.
- [x] A4. Critical Gabor criterion, sufficiency (§2): if `‖zak f q r‖ = 1 / d` for all `q r`, then the
  `d²` vectors `gabor f n m` (`n m < d`) are orthonormal for `ip`, hence a basis of `ℂ^{d²}`.
  File `BLTAudit/ZakCriterion.lean`. (split into A4a, A4b, A4c, A4d, A4e)
  - Split 2026-11-20: five separate steps (closed form of `gabor`, two index computations in `ZMod (d * d)`, a correlation identity on `ZMod d`, the orthonormality sum, linear independence with span), about 220 lines in all, too large for one file of about 150 lines. Nothing was attempted and no Lean file was written; `BLTAudit/ZakCriterion.lean` is now the file of A4d. The five statements below passed a numerical check for `d ≤ 5` on 2026-11-20.
  - Done 2026-12-03 04:30 UTC (interactive session): every sub-item (A4a, A4b, A4c, A4d, A4e) is ticked, so this item is complete. Its statement is the conjunction of theirs, with the qualifications recorded in their Done notes. No new Lean file.
- [x] A4a. Closed form of the Gabor vectors: for `f : ZMod N → ℂ`, `k : ℕ` and `j : ZMod N`,
  `(transl^[k] f) j = f (j + k)` and `(modul^[k] f) j = ZMod.stdAddChar (k * j) * f j`; hence for
  `f : ZMod (d * d) → ℂ` and all `n m : ℕ`,
  `gabor f n m j = ZMod.stdAddChar ((m * d : ℕ) * j) * f (j + (n * d : ℕ))` (the cross term
  `(m d)(n d)` vanishes because `d * d = 0` in `ZMod (d * d)`). File `BLTAudit/GaborFormula.lean`.
  - Done 2026-11-20 18:19 UTC at b615ca4: `gabor_apply`, `transl_iterate_apply`, `modul_iterate_apply`
- [x] A4b. Gabor vectors in Zak coordinates: for `b r : ZMod d` and `n m : ℕ`,
  `gabor f n m (zakIndex d (b, r)) = ZMod.stdAddChar ((m : ZMod d) * r) * f (zakIndex d (b + n, r))`,
  from A4a and the two index facts `zakIndex d (b, r) + (n * d : ℕ) = zakIndex d (b + n, r)` and
  `ZMod.stdAddChar ((m * d : ℕ) * zakIndex d (b, r)) = ZMod.stdAddChar ((m : ZMod d) * r)` (the first
  character is on `ZMod (d * d)`, the second on `ZMod d`). File `BLTAudit/GaborZakCoordinates.lean`.
  - Done 2026-11-20 18:37 UTC at 8735e2c: `gabor_zakIndex`, `zakIndex_add_natCast_mul`, `stdAddChar_mul_zakIndex`, `stdAddChar_natCast_mul_self`
- [x] A4c. Zak correlation identity: for `f : ZMod (d * d) → ℂ` and `r s t : ZMod d`, in `ℂ`,
  `∑ b, conj (f (zakIndex d (b + s, r))) * f (zakIndex d (b + t, r))`
  `= ∑ q, ZMod.stdAddChar ((s - t) * q) * ‖zak f q r‖ ^ 2`; hence, if `‖zak f q r‖ = 1 / d` for all
  `q`, the left side is `1 / d` when `s = t` and `0` otherwise (the DFT of `b ↦ g (b + s)` is
  `q ↦ ZMod.stdAddChar (-(s * q)) * dftU g q`; then A1 and the identification of `zak` with `dftU`
  in A3a). File `BLTAudit/ZakCorrelation.lean`.
  - Done 2026-11-20 18:46 UTC at 0014bf4: `zak_correlation`, `zak_correlation_of_norm`, `dftU_shift`. The right side is stated with `(‖zak f q r‖ : ℂ) ^ 2`.
- [x] A4d. Orthonormality, the statement of A4 without "basis": if `‖zak f q r‖ = 1 / d` for all `q r`,
  then for `n m n' m' < d`, `ip (gabor f n m) (gabor f n' m') = if n = n' ∧ m = m' then 1 else 0` (sum
  over `ZMod (d * d)` through the bijection of A3a, then A4b, A4c, and orthogonality of characters in
  `r`). File `BLTAudit/ZakCriterion.lean`.
  - Done 2026-11-20 19:57 UTC at c24ed5d: `ip_gabor_of_zak_norm`, `ip_gabor_eq_sum`, `ip_eq_sum_zakIndex`, `natCast_zmod_eq_iff_of_lt`
- [x] A4e. Basis: a family `v : ι → ZMod N → ℂ` with `ip (v i) (v j) = if i = j then 1 else 0` is
  linearly independent over `ℂ`; hence, under the hypothesis of A4, the family
  `fun p : Fin d × Fin d => gabor f p.1 p.2` is linearly independent and spans `ZMod (d * d) → ℂ`
  (it has `d * d = finrank` members; uses A4d). File `BLTAudit/GaborBasis.lean`.
  - Done 2026-11-20 20:22 UTC at 81f9fe1: `linearIndependent_gabor`, `span_gabor_eq_top`, `linearIndependent_of_ip_orthonormal`, `ip_sum_smul_right`, `ip_zero_right`. Linear independence and `span = ⊤` are two theorems; the family is not packaged as a Mathlib `Basis`.
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/GaborBasis.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [x] A5. Critical Gabor criterion, necessity: orthonormality of `{gabor f n m : n m < d}` forces
  `‖zak f q r‖ = 1 / d` for all `q r`, so admissible vectors correspond exactly to unit-modulus arrays
  `ζ = d • zak f`. File `BLTAudit/ZakCriterionConverse.lean`. (split into A5a, A5b, A5c)
  - Split 2026-11-20: three separate steps (Gabor inner products through `‖zak f q r‖ ^ 2`, a two-variable Fourier uniqueness statement on `ZMod d`, the conclusion with the equivalence), about 200 lines in all, too large for one file of about 150 lines. Nothing was attempted and no Lean file was written; `BLTAudit/ZakCriterionConverse.lean` is now the file of A5c. The three statements below passed a numerical check for `d ≤ 5` on 2026-11-20.
  - Done 2026-12-03 04:30 UTC (interactive session): every sub-item (A5a, A5b, A5c) is ticked, so this item is complete. Its statement is the conjunction of theirs, with the qualifications recorded in their Done notes. No new Lean file.
- [x] A5a. Gabor inner products through the Zak modulus, with no hypothesis on `f`: for
  `f : ZMod (d * d) → ℂ` and all `n m n' m' : ℕ`, `ip (gabor f n m) (gabor f n' m')`
  `= ∑ r, conj (ZMod.stdAddChar ((m : ZMod d) * r)) * ZMod.stdAddChar ((m' : ZMod d) * r)`
  `* ∑ q, ZMod.stdAddChar (((n : ZMod d) - n') * q) * ‖zak f q r‖ ^ 2` (`ip_gabor_eq_sum` of A4d, then
  `zak_correlation` of A4c); hence for `a c : ZMod d`, `ip (gabor f a.val 0) (gabor f 0 c.val)`
  `= ∑ r, ∑ q, ZMod.stdAddChar (c * r) * ZMod.stdAddChar (a * q) * ‖zak f q r‖ ^ 2`.
  File `BLTAudit/GaborZakModulus.lean`.
  - Done 2026-11-20 20:35 UTC at 85ee9d4: `ip_gabor_eq_sum_zak`, `ip_gabor_val_zero`. The right sides are stated with `(‖zak f q r‖ : ℂ) ^ 2`.
- [x] A5b. Two-variable Fourier uniqueness on `ZMod d`: if `W : ZMod d → ZMod d → ℂ` satisfies
  `∑ r, ∑ q, ZMod.stdAddChar (c * r) * ZMod.stdAddChar (a * q) * W q r = if a = 0 ∧ c = 0 then 1 else 0`
  for all `a c : ZMod d`, then `W q r = 1 / d ^ 2` for all `q r` (multiply by
  `ZMod.stdAddChar (-(c * r₀)) * ZMod.stdAddChar (-(a * q₀))`, sum over `a c`, and use
  `sum_stdAddChar_mul` of A1 in each variable). File `BLTAudit/FourierUniqueness.lean`.
  - Done 2026-11-20 21:58 UTC at 5013a3b: `fourier_uniqueness_two`, `sum_sum_stdAddChar_inversion`, `sum_stdAddChar_inversion`, `sum_sum_ite_zero`
- [x] A5c. Necessity, the statement of A5: if
  `ip (gabor f n m) (gabor f n' m') = if n = n' ∧ m = m' then 1 else 0` for all `n m n' m' < d`, then
  `‖zak f q r‖ = 1 / d` for all `q r` (A5a at `n = a.val`, `m = 0`, `n' = 0`, `m' = c.val`, then A5b
  with `W q r = ‖zak f q r‖ ^ 2`); hence, with A4d, orthonormality of the Gabor vectors is equivalent to
  `‖zak f q r‖ = 1 / d` for all `q r`, that is, to `‖d * zak f q r‖ = 1` for all `q r` (unit modulus of
  `ζ = d • zak f`). File `BLTAudit/ZakCriterionConverse.lean`.
  - Done 2026-11-20 23:45 UTC at 14316bd: `zak_norm_of_ip_gabor`, `ip_gabor_orthonormal_iff_zak_norm`, `ip_gabor_orthonormal_iff_unit_modulus`, `norm_natCast_mul_zak_eq_one_iff`, `zmod_val_eq_zero_iff`. The correspondence with unit-modulus arrays is proved as this equivalence only; that every unit-modulus array is `d • zak f` for some `f` (inverse Zak transform) is not stated.
- [x] A6. Standard form of `G_N` (§1): `energy f = (ip f (gStd f)).re` and `(ip f (gStd f)).im = 0`,
  that is, `D*D + F*D*DF` acts as `(4 − 2cos(2πj/N)) f(j) − f(j−1) − f(j+1)` (uses A1, A2).
  File `BLTAudit/GStandardForm.lean`.
  - Done 2026-11-21 00:35 UTC at ad4e270: `energy_eq_re_ip_gStd`, `im_ip_gStd`, `re_ip_gStd`, `sum_norm_sq_diffOp`, `sum_norm_sq_diffOp_dftU`, `norm_sq_one_sub_stdAddChar`, `stdAddChar_eq_exp_ofReal`, `sum_re_conj_mul_sub_one`, `sum_im_conj_mul_sub_one`, `complex_norm_sub_sq`, `sum_zmod_add_one`. Proved as an identity of quadratic forms; the operator identity `gStd f = D*D f + F*D*D F f` is not stated (the adjoints `D*`, `F*` are not defined). Also uses `stdAddChar_natCast` of A3c.
- [x] A7. Zak energy identity (§2): for `f : ZMod (d * d) → ℂ` and any `ζ : ℤ × ℤ → ℂ` with
  `ζ (q, r) = d * zak f q r` on `0 ≤ q, r < d` and the gluing `shift_q`, `shift_r` of `IsTwisted`,
  `d ^ 2 * energy f = zakEnergy d ζ` (uses A1–A3). Unit modulus is not needed. A numerical check of
  this identity for `d ≤ 7` passed on 2026-11-19; if a convention still fails in Lean, prove the
  corrected identity and record the difference in the docstring and in a note under this item.
  File `BLTAudit/ZakEnergyIdentity.lean`. (split into A7a, A7b, A7c)
  - Split 2026-11-21: three separate steps (the two halves of `energy` in Zak coordinates, the array `ζ` across the two seams, the sum over `ZMod d` as a sum over `range d` with the assembly), about 190 lines in all, too large for one file of about 150 lines. Nothing was attempted and no Lean file was written; `BLTAudit/ZakEnergyIdentity.lean` is now the file of A7c. The three statements below passed a numerical check for `d ≤ 6` on 2026-11-21.
  - Done 2026-12-03 04:30 UTC (interactive session): every sub-item (A7a, A7b, A7c) is ticked, so this item is complete. Its statement is the conjunction of theirs, with the qualifications recorded in their Done notes. No new Lean file.
- [x] A7a. Energy in Zak coordinates, with no array `ζ`: for `f g : ZMod (d * d) → ℂ` and
  `q r : ZMod d`, `zak (f - g) q r = zak f q r - zak g q r`;
  `∑ j, ‖diffOp f j‖ ^ 2 = ∑ q, ∑ r, ‖zak f q r - zak (transl f) q r‖ ^ 2` (`parseval_zak` of A3a at
  `f - transl f`); `∑ k, ‖diffOp (dftU f) k‖ ^ 2 = ∑ q, ∑ r, ‖zak f q r - zak (modul f) q r‖ ^ 2`
  (`diffOp_dftU` of A2, `parseval_dftU` of A1, then `parseval_zak` at `f - modul f`); hence
  `energy f = ∑ q, ∑ r, (‖zak f q r - zak (transl f) q r‖ ^ 2 + ‖zak f q r - zak (modul f) q r‖ ^ 2)`,
  all sums over `q r : ZMod d`. File `BLTAudit/EnergyZakCoordinates.lean`.
  - Done 2026-11-21 01:39 UTC at f9d12f1: `energy_eq_sum_zak`, `sum_norm_sq_diffOp_eq_zak`, `sum_norm_sq_diffOp_dftU_eq_zak`, `zak_sub`
- [x] A7b. The array `ζ` across the two seams: let `f : ZMod (d * d) → ℂ` and `ζ : ℤ × ℤ → ℂ` satisfy
  `ζ (q, r) = d * zak f q r` for naturals `q r < d`, `ζ (q + d, r) = ζ (q, r)` and
  `ζ (q, r + d) = Complex.exp (-2πi q / d) * ζ (q, r)` for integers `q r` (`shift_q` and `shift_r` of
  `IsTwisted`; unit modulus is not assumed). Then for naturals `q r < d`,
  `ζ (q, r + 1) = d * zak (transl f) q r` (A3b; at `r + 1 = d` by `shift_r` and
  `ZMod.stdAddChar (-(q : ZMod d)) = Complex.exp (-2πi q / d)`) and
  `mag d r * ζ (q + 1, r) = d * zak (modul f) q r` (A3c, whose factor is `mag d r`; at `q + 1 = d` by
  `shift_q`); hence `‖ζ (q, r + 1) - ζ (q, r)‖ ^ 2 = d ^ 2 * ‖zak f q r - zak (transl f) q r‖ ^ 2` and
  `‖mag d r * ζ (q + 1, r) - ζ (q, r)‖ ^ 2 = d ^ 2 * ‖zak f q r - zak (modul f) q r‖ ^ 2`.
  File `BLTAudit/ZakSeams.lean`.
  - Done 2026-11-21 01:57 UTC at 0abbc79: `zeta_r_succ`, `mag_mul_zeta_q_succ`, `norm_sq_zeta_r_edge`, `norm_sq_zeta_q_edge`, `stdAddChar_neg_natCast`, `zmod_val_natCast_of_lt`, `norm_sq_natCast_mul`. The gluing enters as two explicit hypotheses with the statements of `shift_q` and `shift_r`, not as `IsTwisted`; that an array `ζ` with the three properties exists is not stated.
- [x] A7c. The identity, the statement of A7: `∑ q : ZMod d, F q = ∑ k ∈ range d, F (k : ZMod d)` for
  `F : ZMod d → ℝ`; hence, under the hypotheses of A7b, `d ^ 2 * energy f = zakEnergy d ζ` (A7a, the
  reindexing in both variables, then A7b edge by edge). If a convention still fails in Lean, prove the
  corrected identity and record the difference in the docstring and in a note under this item.
  File `BLTAudit/ZakEnergyIdentity.lean`.
  - Done 2026-11-21 02:08 UTC at 1c05ccb: `zak_energy_identity`, `zak_energy_identity_of_isTwisted`, `sum_sum_zmod_eq_sum_range`, `sum_zmod_eq_sum_range`. No convention failed: the identity holds as stated in A7, with `ζ (q, r) = d * zak f q r` assumed for naturals `q r < d` and the gluing as the two hypotheses of A7b or as `IsTwisted d ζ`. That such an array `ζ` exists for a given `f` is not stated.

## B. Discrete phase topology

§4.1: the twisted boundary condition forces total integer charge one. Nothing like this is in Mathlib.

- [x] B1. Edge energy (L1): for `‖u‖ = ‖v‖ = 1`, `‖v − u‖ ^ 2 = 4 * sin (arg (v * conj u) / 2) ^ 2`;
  hence for unit-modulus `ζ`,
  `zakEnergy d ζ = ∑ q r < d, (4 sin²(aR ζ q r / 2) + 4 sin²(aQ d ζ q r / 2))`.
  File `BLTAudit/EdgeEnergy.lean`.
  - Done 2026-11-21 03:54 UTC at ffa15cb: `zakEnergy_eq_sum_sin_sq`, `zakEnergy_eq_sum_sin_sq_of_isTwisted`, `norm_sub_sq_eq_four_sin_sq`, `norm_sub_one_sq_of_norm_eq_one`, `norm_mag`, `norm_sq_edgeR`, `norm_sq_edgeQ`. Only unit modulus is used. The sum is over naturals `q r < d`, as in the definition of `zakEnergy`; the paper's sum over `q, r (mod d)` is the same once the periodicity of B2 is known.
- [x] B2. Plaquette identity (L3): for `IsTwisted d ζ` with `0 < d`, the edge numbers `aQ d ζ` and
  `aR ζ` are `d`-periodic in `q` and in `r`, and
  `aQ d ζ q r + aR ζ (q+1) r − aQ d ζ q (r+1) − aR ζ q r = −2π/d² + 2π n` for some `n : ℤ`.
  File `BLTAudit/PlaquetteCharge.lean`. (split into B2a, B2b)
  - Split 2026-11-21: two separate steps (four periodicity statements, two of which need the twist factors and the magnetic factor to cancel across the seam, and the plaquette identity through the product of the four edge phases), about 215 lines in all, too large for one file of about 150 lines. A draft was written but not committed, and no Lean file is on main; `BLTAudit/PlaquetteCharge.lean` is now the file of B2b.
  - Done 2026-12-03 04:30 UTC (interactive session): every sub-item (B2a, B2b) is ticked, so this item is complete. Its statement is the conjunction of theirs, with the qualifications recorded in their Done notes. No new Lean file.
- [x] B2a. Periodic edge numbers: for `IsTwisted d ζ` and integers `q r`, `aR ζ (q + d) r = aR ζ q r`,
  `aR ζ q (r + d) = aR ζ q r`, `aQ d ζ (q + d) r = aQ d ζ q r` and, if `0 < d`,
  `aQ d ζ q (r + d) = aQ d ζ q r` (in `r` the twist factor `e^{−2πiq/d}` meets its conjugate; for `aQ`,
  `mag d (r + d) = mag d r * e^{2πi/d}` and `e^{−2πi(q+1)/d} = e^{−2πiq/d} * e^{−2πi/d}`).
  File `BLTAudit/EdgePeriodicity.lean`.
  - Done 2026-11-21 05:19 UTC at ea468fb: `aR_add_period_q`, `aR_add_period_r`, `aQ_add_period_q`, `aQ_add_period_r`, `mag_add_period_mul_twist`, `norm_twist_factor`, `mag_twist_cancel`, `unit_mul_mul_conj`, `mul_conj_of_norm_eq_one`. Each periodicity is proved as an equality of the complex numbers under `Complex.arg`. The two factor identities of the hint are proved only in the combined form `mag d (r + d) * e^{-2πi(q+1)/d} = mag d r * e^{-2πiq/d}` (`mag_add_period_mul_twist`, for `0 < d`); shifts by integer multiples of `d` are not stated.
- [x] B2b. Plaquette identity (L3): for a unit-modulus `ζ : ℤ × ℤ → ℂ` (in particular under
  `IsTwisted d ζ`) and integers `q r`, there is `n : ℤ` with
  `aQ d ζ q r + aR ζ (q+1) r − aQ d ζ q (r+1) − aR ζ q r = −2π/d² + 2π n` (`exp (a * I) = w` for each
  unit edge phase `w` with `a = arg w`; the four phases multiply to
  `mag d r * conj (mag d (r + 1)) = e^{−2πi/d²}`; then `Complex.exp_eq_exp_iff_exists_int`). Neither
  the gluing nor `0 < d` is needed. File `BLTAudit/PlaquetteCharge.lean`.
  - Done 2026-11-21 10:20 UTC at 6533028: `plaquette_identity`, `plaquette_identity_of_isTwisted`, `arg_add_arg_sub_of_mul_eq`, `exists_int_of_exp_mul_I_eq`, `exp_arg_mul_I_of_norm_eq_one`, `mag_succ`, `plaquette_phase_algebra`, `norm_mul_conj_eq_one`. The right side is stated as `-(2 * π / d ^ 2) + 2 * π * n`. The integer `n` is only shown to exist for each `(q, r)`; it is not defined as a function of the plaquette. The phase product is used in the form `mag d (r + 1) = mag d r * exp ((2π / d²) * I)` (`mag_succ`), not with `conj (mag d (r + 1))`. Uses `norm_mag` of B1 and `mul_conj_of_norm_eq_one` of B2a.
- [x] B3. Total charge one (L4): for `IsTwisted d ζ` with `0 < d`, the plaquette integers of B2 over
  `0 ≤ q, r < d` sum to `1` (the oriented edge sums telescope by the periodicity of B2).
  File `BLTAudit/TotalCharge.lean`.
  - Done 2026-11-21 11:12 UTC at f640d86: `total_charge_one`, `sum_plaquette_int_eq_one`, `sum_plaquette_edges_eq_zero`, `plaquetteCharge_spec`, `plaquetteCharge_eq_of_identity`, `sum_range_int_telescope`, `sum_range_aQ_r_edge`, `sum_range_aR_q_edge`, `sum_range_const_add_mul`, `sum_sum_range_const_add_mul`. The plaquette integer is defined in this file as `plaquetteCharge d ζ q r` (the oriented sum of the four edge numbers plus `2π / d²`, divided by `2π` and rounded): for a unit-modulus array it satisfies (L3), and any integer that satisfies (L3) at `(q, r)` equals it. `sum_plaquette_int_eq_one` is the same statement for any integers `n q r` that satisfy (L3) on the square. The sum is over naturals `q r < d`. Of B2a only `aQ_add_period_r` and `aR_add_period_q` are used. That `plaquetteCharge d ζ` is `d`-periodic is not stated.
- [x] B4. Good plaquettes are neutral and large edges are few (§4.1, (L5)): if the four edge numbers of
  a plaquette have modulus `< η` and `4η + 2π/d² < 2π`, its integer is `0`; and for `0 < η ≤ π`,
  `#{edges with |a| ≥ η} * (4 sin²(η/2)) ≤ zakEnergy d ζ`. File `BLTAudit/GoodPlaquette.lean`.
  - Done 2026-11-21 15:11 UTC at 751049e: `plaquetteCharge_eq_zero_of_small`, `plaquette_int_eq_zero_of_small`, `card_large_edges_mul_le_zakEnergy`, `card_large_edges_le_div`, `card_largeEdgesR_mul_le`, `card_largeEdgesQ_mul_le`, `zakEnergy_eq_sum_product`, `card_filter_mul_le_sum`, `four_sin_half_sq_le_of_le_abs`, `four_sin_half_sq`, `int_eq_zero_of_four_small`, `abs_aR_le_pi`, `abs_aQ_le_pi`. Both statements are for a unit-modulus array; neither the gluing of `IsTwisted` nor `0 < d` is used. The integer is `plaquetteCharge d ζ q r` of B3 (`plaquette_int_eq_zero_of_small`: any integer that satisfies (L3) at `(q, r)`, with no hypothesis on `ζ`). The large edges are counted as `largeEdgesR d ζ η` and `largeEdgesQ d ζ η`, the positions `q r < d` whose `r`-edge or `q`-edge number has modulus `≥ η`: each positive edge of the square once, as in `zakEnergy`. The product bound holds for `0 ≤ η`; `η ≤ π` is used only for the quotient form `card_large_edges_le_div`. The rest of (L5), `#{large edges} ≤ C₁ log d / η²` and `#{bad plaquettes} ≤ 2 #{large edges}`, is not stated, nor that the four edges of a plaquette at a seam are edges of the square. Uses `zakEnergy_eq_sum_sin_sq` of B1 and `plaquetteCharge_spec` of B3.

## C. The Zak transform of the Gaussian

§3.1 and Appendix A.3. Mathlib has `jacobiTheta₂`; it has no Zak transform.

- [x] C1. Theta representation: `r ↦ gauss (x − r) * exp (2πi r y)` is summable over `ℤ`, and
  `gaussZak x y = 2^{1/4} e^{−πx²} * jacobiTheta₂ (y − x * I) I` (Mathlib's convention is
  `jacobiTheta₂ z τ = ∑ exp (2πi n z + πi n² τ)`). File `BLTAudit/ZakTheta.lean`.
  - Done 2026-11-21 16:36 UTC at 6b1be5d: `gaussZak_eq_theta`, `summable_gaussZak_term`, `hasSum_gaussZak_term`, `gaussZak_eq_gauss_mul_theta`, `hasSum_gaussZak_term_theta`, `gaussZak_term_eq`, `gaussZak_term_aux`, `ofReal_mul_exp_mul_exp_eq`. The constant is the real number `(2 : ℝ) ^ ((1 : ℝ) / 4) * Real.exp (-Real.pi * x ^ 2)` (that is, `gauss x`) cast to `ℂ`, and the theta function is taken at `z = y - x * I`, `τ = I`. Both statements follow from the termwise identity `gaussZak_term_eq` (complete the square) and Mathlib's `hasSum_jacobiTheta₂_term`; `hasSum_gaussZak_term` says that the series sums to `gaussZak x y`. Continuity or differentiability of `gaussZak` is not stated.
- [x] C2. Quasi-periodicity (U1): `gaussZak (x + 1) y = exp (2πi y) * gaussZak x y` and
  `gaussZak x (y + 1) = gaussZak x y`. File `BLTAudit/ZakGluing.lean`.
  - Done 2026-11-21 16:58 UTC at 2f275d1: `gaussZak_add_one_left`, `gaussZak_add_one_right`, `gaussZak_term_shift`, `exp_two_pi_int_mul_add_one`. The factor is stated as `Complex.exp (2 * π * I * y)`. Both statements are proved termwise from `hasSum_gaussZak_term` of C1 (in `x` after the reindexing `r = s + 1`); the theta representation itself is not used. Shifts by other integers are not stated, nor that the samples of `gaussZak` on a grid satisfy the gluing of `IsTwisted`.
- [x] C3. The Zak zero (A10, first part): `gaussZak (1/2) (1/2) = 0`, by pairing `r ↔ 1 − r` in the sum.
  File `BLTAudit/ZakZero.lean`.
  - Done 2026-11-21 17:19 UTC at 4803e98: `gaussZak_half_half`, `gaussZak_half_term_reflect`, `exp_reflect_half`, `gauss_neg`, `gauss_pos`, `jacobiTheta_zakZero`. Proved by reindexing the series of C1 (`hasSum_gaussZak_term`) with `r ↦ 1 − r` (`Equiv.subLeft 1` on `ℤ`): at `x = y = 1/2` the summand at `1 − r` is minus the summand at `r`, so the sum equals its own negative. `jacobiTheta_zakZero` is the same zero in Mathlib's notation, `jacobiTheta₂ (1/2 − (1/2) * I) I = 0` (through `gaussZak_eq_gauss_mul_theta` of C1; the two numbers `1/2` are real numbers cast to `ℂ`). That `(1/2, 1/2)` is the only zero in the unit square, that the zero is simple, and the zeros at the other half-integer points are not stated.
- [x] C4. Conformality at the zero (A10): `exp (πx²) * gaussZak x y` is a holomorphic function of
  `y − x * I` (from C1), hence `∂_y gaussZak = I * ∂_x gaussZak` at `(1/2, 1/2)`.
  File `BLTAudit/ZakConformal.lean`.
  - Done 2026-11-21 17:44 UTC at cb5e057: `deriv_gaussZak_snd_zero`, `hasDerivAt_gaussZak_fst_zero`, `hasDerivAt_gaussZak_snd_zero`, `exp_mul_gaussZak`, `exp_mul_gaussZak_holomorphic`, `hasDerivAt_gaussZak_fst`, `hasDerivAt_gaussZak_snd`, `hasDerivAt_gauss`, `im_I_pos`. The holomorphic statement is `e^{πx²} * gaussZak x y = Θ (y − x * I)` for all real `x y`, with the entire function `Θ z = 2^{1/4} * jacobiTheta₂ z I`. The conformality is stated for the two one-variable derivatives `deriv (fun t : ℝ => gaussZak (1/2) t) (1/2)` and `deriv (fun s : ℝ => gaussZak s (1/2)) (1/2)`, both of which exist (as `HasDerivAt`). The `x`-derivative at the zero is `zakA0 = gauss (1/2) * (jacobiTheta₂' (1/2 − (1/2) * I) I * (−I))`, defined in this file with Mathlib's `jacobiTheta₂'`; it is the number `A₀` of (A10), and the `y`-derivative is `I * zakA0`. The two partial derivatives are computed at every point; at the zero the term with `gauss'` vanishes by `jacobiTheta_zakZero` of C3. Joint differentiability of `gaussZak` on `ℝ²`, the expansion (U2) and `zakA0 ≠ 0` (C5) are not stated.
- [x] C5. Nonvanishing derivative (A10): with `A₀ = ∂ₓ gaussZak` at `(1/2, 1/2)`,
  `A₀ = −4π ∑_{k ≥ 0} (−1)^k (k + 1/2) gauss (k + 1/2)`, and this alternating series has strictly
  decreasing terms, so `A₀ ≠ 0`. File `BLTAudit/ZakDerivNonzero.lean`. (split into C5a, C5b, C5c, C5d)
  - Split 2026-11-21: four separate steps (the series of `A₀` over `ℤ` from Mathlib's series of `jacobiTheta₂'`, its folding to a series over `ℕ` by pairing `n ↔ 1 − n`, the positivity and strict decrease of the terms, the alternating-series bound with the conclusion), about 400 lines in all, too large for one file of about 150 lines. Nothing was attempted and no Lean file was written; `BLTAudit/ZakDerivNonzero.lean` is now the file of C5d. The four statements below passed a numerical check on 2026-11-21 (`zakA0 ≈ −3.38769`).
  - Done 2026-12-03 04:30 UTC (interactive session): every sub-item (C5a, C5b, C5c, C5d) is ticked, so this item is complete. Its statement is the conjunction of theirs, with the qualifications recorded in their Done notes. No new Lean file.
- [x] C5a. Series of `A₀` over `ℤ`: with `zakA0` of C4 (so that `∂ₓ gaussZak = zakA0` at `(1/2, 1/2)`),
  `HasSum (fun n : ℤ => 2 * π * n * (gauss (1/2 − n) * Complex.exp (2πi n (1/2)))) zakA0` in `ℂ`: the
  summand is `2πn` times the summand of `gaussZak (1/2) (1/2)` (Mathlib's `hasSum_jacobiTheta₂'_term`
  with `jacobiTheta₂'_term n z τ = 2πi n * jacobiTheta₂_term n z τ`, multiplied by
  `gauss (1/2) * (−I)`, then `gaussZak_term_eq` of C1). File `BLTAudit/ZakDerivSeries.lean`.
  - Done 2026-11-21 18:18 UTC at c80ecaa: `hasSum_zakA0`, `hasSum_deriv_gaussZak_fst_zero`, `summable_zakA0_term`, `zakA0_eq_tsum`, `zakA0_term_eq`, `hasSum_thetaDerivTerm`, `thetaDerivTerm_eq`. The summand is stated as `2 * π * n * (gauss (1/2 − n) * Complex.exp (2 * π * I * n * (1/2)))`, with `π`, `n` and the `1/2` of the exponent cast to `ℂ` (the `1/2` is a real number cast to `ℂ`, as in the summand of `gaussZak`). The series is Mathlib's series of `jacobiTheta₂'` at `1/2 − (1/2) * I`, multiplied by `gauss (1/2) * (−I)`; it is not obtained by differentiating the series of `gaussZak` term by term. `hasSum_deriv_gaussZak_fst_zero` is the same series with the sum written `deriv (fun s : ℝ => gaussZak s (1/2)) (1/2)` (`hasDerivAt_gaussZak_fst_zero` of C4). `Complex.exp (2πi n (1/2)) = (−1) ^ n` is not stated (C5b). Uses `gaussZak_term_eq` of C1 and `im_I_pos` of C4.
- [x] C5b. Folding to a series over `ℕ`: `Complex.exp (2πi n (1/2)) = (−1) ^ n` for `n : ℤ`, and
  `HasSum (fun k : ℕ => −(4π) * ((−1) ^ k * ((k + 1/2) * gauss (k + 1/2)))) zakA0`, each term a real
  number cast to `ℂ`; that is, `A₀ = −4π ∑_{k ≥ 0} (−1)^k (k + 1/2) gauss (k + 1/2)` (reindex the series
  of C5a by `n = m + 1`, split `ℤ` into `m = k` and `m = −(k + 1)` with `HasSum.of_nat_of_neg_add_one`
  and `Summable.comp_injective`; the terms at `n = k + 1` and `n = −k` add up to
  `−4π (−1)^k (k + 1/2) gauss (k + 1/2)` because `gauss` is even, `gauss_neg` of C3; uses C5a).
  File `BLTAudit/ZakDerivFold.lean`.
  - Done 2026-11-21 20:24 UTC at 6c0ffc0: `exp_half_int`, `hasSum_zakA0_nat`, `zakA0Term_fold`, `hasSum_zakA0Term`, `exp_half_succ`, `exp_half_neg`, `exp_nat_mul_pi_I`, `zakA0_eq_tsum_nat`, `hasSum_zakA0_re`. `exp_half_int` is stated with the `1/2` of the exponent a real number cast to `ℂ`, as in the summand of C5a, and with `(-1) ^ n` an integer power in `ℂ`. The term of the folded series is the real number `-(4 * π) * ((-1) ^ k * ((k + 1/2) * gauss (k + 1/2)))` cast to `ℂ`. The series of C5a is reindexed by `n = m + 1` and folded with Mathlib's `HasSum.nat_add_neg_add_one`, which pairs `n = k + 1` with `n = -k`; `HasSum.of_nat_of_neg_add_one` and `Summable.comp_injective` of the hint are not used. `zakA0Term n`, defined in this file, is the summand of the series of C5a. `hasSum_zakA0_re` is the same series of real numbers with sum `zakA0.re` (for C5d); that the imaginary part of `zakA0` is `0` is not stated. Uses `gauss_neg` of C3 and `hasSum_zakA0` of C5a.
- [x] C5c. The terms are positive and strictly decreasing: for `k : ℕ`, with
  `a k = (k + 1/2) * gauss (k + 1/2)`, `0 < a k` and `a (k + 1) < a k`
  (`gauss (t + 1) = exp (−π (2t + 1)) * gauss t`, and `exp (−2π (k + 1)) ≤ exp (−2π) < 1/3` because
  `1 + x ≤ exp x` and `3 < π`; then `(k + 3/2) / 3 ≤ k + 1/2`). File `BLTAudit/ZakDerivTerms.lean`.
  - Done 2026-11-21 20:42 UTC at e924783: `zakA0Coeff_pos`, `zakA0Coeff_succ_lt`, `zakA0Coeff_succ_le`, `strictAnti_zakA0Coeff`, `gauss_add_one`, `exp_neg_two_pi_lt`, `hasSum_zakA0_re_coeff`. The term `a k` is defined in this file as `zakA0Coeff k = (k + 1/2) * gauss (k + 1/2)`, a real number, with `k` cast from `ℕ`. `exp_neg_two_pi_lt` is `Real.exp (-(2 * π)) < 1/3`, and `gauss_add_one` holds for every real `t`. `strictAnti_zakA0Coeff` is the strict decrease as Mathlib's `StrictAnti`. `hasSum_zakA0_re_coeff` is `hasSum_zakA0_re` of C5b written with `zakA0Coeff`: `HasSum (fun k : ℕ => -(4 * π) * ((-1) ^ k * zakA0Coeff k)) zakA0.re` (for C5d). No numerical bound for `zakA0` is stated. Uses `gauss_pos` of C3 and `hasSum_zakA0_re` of C5b.
- [x] C5d. Alternating series and the statement of C5: if `a : ℕ → ℝ` satisfies `a (k + 1) ≤ a k` for
  all `k` and `HasSum (fun k => (−1) ^ k * a k) S`, then `a 0 − a 1 ≤ S` (the even partial sums are
  `∑_{j < m} (a (2j) − a (2j + 1))`, and they tend to `S`); hence, with the real parts of the series
  of C5b and with C5c, `zakA0 ≠ 0`. File `BLTAudit/ZakDerivNonzero.lean`.
  - Done 2026-11-21 21:21 UTC at f28752b: `le_hasSum_alternating`, `zakA0_ne_zero`, `hasSum_pairs`, `hasSum_alternating_zakA0Coeff`, `zakA0_re_le`, `zakA0_re_neg`, `deriv_gaussZak_fst_zero_ne_zero`, `deriv_gaussZak_snd_zero_ne_zero`. The bound is proved by summing the series in consecutive pairs (`hasSum_pairs`: `HasSum f S → HasSum (fun k => f (2 * k) + f (2 * k + 1)) S`, from Mathlib's `Summable.comp_injective` and `HasSum.even_add_odd`) and Mathlib's `le_hasSum`, not through the even partial sums of the hint; `HasSum` on `ℝ` is unconditional summation, so the regrouping is available. `zakA0_re_le` is `zakA0.re ≤ -(4 * π) * (zakA0Coeff 0 - zakA0Coeff 1)` and `zakA0_re_neg` is `zakA0.re < 0`; `zakA0 ≠ 0` follows from the real part alone. The last two theorems say that the one-variable derivatives of `gaussZak` at `(1/2, 1/2)` in `x` and in `y` are nonzero (they are `zakA0` and `I * zakA0` by C4). The upper bound `S ≤ a 0`, that `zakA0` is a real number, and any numerical value of `zakA0` are not stated. Uses `zakA0Coeff_succ_le`, `zakA0Coeff_succ_lt` and `hasSum_zakA0_re_coeff` of C5c, and `hasDerivAt_gaussZak_fst_zero`, `hasDerivAt_gaussZak_snd_zero` of C4.

## D. The finite oscillator and its ground state

§1 and Appendix A.1: `G_N` has a simple, strictly positive ground vector.

- [x] D1. Gaussian eigenfunctions of `H₀ = −∂² + 4π²x²` (Appendix A.1): `φ(x) = exp (−πx²)` satisfies
  `−φ'' + 4π²x²φ = 2πφ`, and `ψ = xφ` satisfies `−ψ'' + 4π²x²ψ = 6πψ`, as `HasDerivAt` statements.
  File `BLTAudit/OscillatorGaussian.lean`.
  - Done 2026-11-21 21:46 UTC at 2aa008f: `oscPhi_eigenfunction`, `oscPsi_eigenfunction`, `hasDerivAt_oscPhi`, `hasDerivAt_oscPhiD`, `hasDerivAt_oscPsi`, `hasDerivAt_oscPsiD`, `oscPhi_eigen`, `oscPsi_eigen`, `gauss_eq_mul_oscPhi`, `const_mul_oscPhi_eigenfunction`, `const_mul_oscPsi_eigenfunction`. Defined in this file: `oscPhi x = Real.exp (-π * x ^ 2)` and `oscPsi x = x * oscPhi x`, with their derivatives written out, `oscPhiD x = -(2πx) * oscPhi x`, `oscPhiDD x = (4π²x² − 2π) * oscPhi x`, `oscPsiD x = (1 − 2πx²) * oscPhi x` and `oscPsiDD x = (4π²x³ − 6πx) * oscPhi x`. Each of the two main theorems is a conjunction at a point `x`: two `HasDerivAt` statements (first and second derivative) and the equation with the second derivative written out, `-oscPhiDD x + 4π²x² * oscPhi x = 2π * oscPhi x` and `-oscPsiDD x + 4π²x² * oscPsi x = 6π * oscPsi x`. The paper's Gaussian in Appendix A.1 is the normalised `ϕ = 2^{1/4} e^{−πx²}`, that is `gauss`, not the `e^{−πx²}` of this item: `gauss_eq_mul_oscPhi` is `gauss x = 2^{1/4} * oscPhi x`, and the two `const_mul` theorems are the same statements for `c * oscPhi` and `c * oscPsi` with any real `c`. `H₀` is not defined as an operator, so "eigenfunction" means only the pointwise equation; the equations are not restated with Mathlib's `deriv`; that `ϕ` has norm one, that `ϕ` and `xϕ` are orthogonal, and that `2π` and `6π` are the two lowest eigenvalues of `H₀` are not stated.
- [x] D2. Perron–Frobenius step: for a real symmetric matrix `A` with nonpositive off-diagonal entries
  and `v : ι → ℂ`, `∑ i j, A i j * ‖v i‖ * ‖v j‖ ≤ (∑ i j, A i j * conj (v i) * v j).re`; so replacing
  a vector by its entrywise modulus does not raise the quadratic form. File `BLTAudit/PerronStep.lean`.
  - Done 2026-11-21 22:43 UTC at 1c55849: `perron_step`, `quadFormRe_norm_le`, `quadFormRe_norm`, `energy_norm_le`, `energy_le_of_norm`, `re_conj_mul_le_norm_mul`, `re_ofReal_mul_conj_mul`, `re_conj_mul_self`. Proved without the symmetry hypothesis, which the term-by-term argument does not need. Also proved for `G_N` itself: `energy (fun j => (‖f j‖ : ℂ)) ≤ energy f`.
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/PerronStep.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [x] D3. Positivity on the cycle: if `v : ZMod N → ℝ` is nonzero, entrywise nonnegative and
  `gStd` (applied to `v` as a complex vector) equals `λ • v` for a real `λ`, then `0 < v j` for every
  `j` (a zero entry forces its two neighbours to vanish, all the way around `ZMod N`).
  File `BLTAudit/GStdPositive.lean`.
  - Done 2026-11-21 22:48 UTC at 0f6ab65: `gStd_eigvec_pos`, `gStd_eigvec_pos'`, `gStd_eigvec_eq_zero_of_zero`, `gStd_eigvec_zero_succ`. The eigenvalue equation is stated pointwise, `gStd (fun i => (v i : ℂ)) j = μ * v j`, and as an equation of vectors in the primed version.
- [x] D4. Simple positive ground state (§1): among real vectors, the minimizers of `energy` on the unit
  sphere form a line spanned by an entrywise strictly positive vector (a minimizer's modulus is a
  minimizer by D2 and A6, hence strictly positive by D3; two orthogonal vectors cannot both have
  constant sign). File `BLTAudit/GroundState.lean`. (split into D4a, D4b, D4c)
  - Split 2026-11-21: three separate steps (a minimizer is an eigenvector, a minimizer exists, positivity with uniqueness up to sign), about 300 lines in all, too large for one file of about 150 lines. Nothing was attempted and no Lean file was written; `BLTAudit/GroundState.lean` is now the file of D4c. Below, "real unit vector" means `v : ZMod N → ℝ` with `∑ j, v j ^ 2 = 1`, and "minimizer" means a real unit vector `v` with `energy (fun j => (v j : ℂ)) ≤ energy (fun j => (u j : ℂ))` for every real unit vector `u`.
  - Done 2026-12-03 04:30 UTC (interactive session): every sub-item (D4a, D4b, D4c) is ticked, so this item is complete. Its statement is the conjunction of theirs, with the qualifications recorded in their Done notes. No new Lean file.
- [x] D4a. A minimizer is an eigenvector: if `v` is a minimizer and `λ = energy (fun j => (v j : ℂ))`, then
  `gStd (fun i => (v i : ℂ)) j = λ * v j` for every `j` (in the form of the hypothesis of D3). Route: by
  `re_ip_gStd` of A6, for real `u` the energy is the real quadratic form
  `∑ j, (4 − 2 cos(2πj/N)) * u j ^ 2 − 2 * ∑ j, u j * u (j + 1)`; it scales by `t ^ 2`, so
  `B u = energy u − λ ∑ j, u j ^ 2 ≥ 0` with `B v = 0`; expanding `B (v + t • w) ≥ 0` in `t` gives
  `∑ j, w j * ((gStd v) j − λ v j) = 0` for all `w`, and `w = gStd v − λ v` ends it.
  File `BLTAudit/GroundEigen.lean`.
  - Done 2026-11-21 23:07 UTC at f6310c2: `ground_eigen`, `gStdR_eq_of_min`, `cross_eq`, `eq_zero_of_forall_quad_nonneg`, `quadR_lower`, and in the helper file `BLTAudit/RealQuadForm.lean` (imported by `BLTAudit/GroundEigen.lean`; the two files together were about 270 lines, too long for one): `energy_ofReal`, `gStd_ofReal`, `quadR_expand`, `sum_sq_expand`, `quadR_smul`, `sum_sq_smul`, `sum_quad`. Defined there: `oscDiag N j = 4 − 2 cos(2πj/N)`, `quadR u = ∑ j, oscDiag N j * u j ^ 2 − 2 * ∑ j, u j * u (j + 1)` (the energy of a real vector, `energy_ofReal`) and `gStdR u j = oscDiag N j * u j − u (j − 1) − u (j + 1)` (`gStd` on real vectors, `gStd_ofReal`). The eigenvalue is `energy (fun i => (v i : ℂ))`, cast to `ℂ`. The minimizer hypothesis is over real unit vectors only, as in the item.
- [x] D4b. A minimizer exists: for `0 < N` there is a minimizer (the real unit sphere in
  `ZMod N → ℝ` is closed, bounded and nonempty, hence compact, and `u ↦ energy (fun j => (u j : ℂ))`
  is continuous, being the real quadratic form of D4a; then `IsCompact.exists_isMinOn`).
  File `BLTAudit/GroundExists.lean`.
  - Done 2026-11-21 23:18 UTC at 5981bce: `exists_minimizer`, `exists_minimizer_quadR`, `isCompact_unitSphereR`, `unitSphereR_nonempty`, `continuous_quadR`. `0 < N` is the instance `[NeZero N]`. Compactness is for the sup norm of `ZMod N → ℝ`: the sphere is closed and lies in the closed ball of radius `1`.
- [x] D4c. Simple positive ground state, the statement of D4: there is a minimizer `w` with `0 < w j`
  for every `j`, and every minimizer `v` is `w` or `−w`. Route: for a minimizer `v`, `j ↦ |v j|` is a
  minimizer (`energy_norm_le` of D2), hence an eigenvector (D4a), hence strictly positive
  (`gStd_eigvec_pos` of D3), so no minimizer has a zero entry; for two minimizers `v`, `w`, the vector
  `v 0 • w − w 0 • v` lies in the same eigenspace and vanishes at `0`, so it is zero (otherwise its
  normalization would be a minimizer with a zero entry), and unit length leaves `v = ± w`.
  File `BLTAudit/GroundState.lean`.
  - Done 2026-11-21 23:23 UTC at a21c7ef: `ground_state`, `isGround_unique`, `isGround_ne_zero`, `ne_zero_of_eig`, `isGround_abs`, `quadR_abs_le`, `quadR_eq_sum_mul_gStdR`, `gStdR_comb`. `IsGround v` (defined in this file) says that `v` minimizes `quadR` on the real unit sphere. That `j ↦ |v j|` is again a minimizer is proved directly (`quadR_abs_le`: `v j * v (j + 1) ≤ |v j| * |v (j + 1)|`), not through `energy_norm_le` of D2. `ground_state` is a single statement: a minimizer `w` with `0 < w j` for every `j`, and every minimizer is `w` or `-w`. Only real vectors are compared, as in the item.

## E. Tools for the vortex lower bound

§4.2–§4.3. One-variable and model versions of the steps of Theorem 4.1; the degree lemma on the twisted
torus and the ball growth as a whole are listed under "Not attempted here".

- [x] E1. Circle energy: if `θ` is `C¹` on `[0, 2π]` and `θ (2π) − θ 0 = 2π Q`, then
  `2π Q² ≤ ∫ φ in 0..2π, (deriv θ φ) ^ 2` (expand `∫ (θ' − Q)² ≥ 0`). File `BLTAudit/CircleEnergy.lean`.
  - Done 2026-11-22 00:21 UTC at c1c8eca: `circle_energy`, `interval_energy_lower`, `integral_sq_sub_const`. "`θ` is `C¹` on `[0, 2π]`" is read as: `θ : ℝ → ℝ` is differentiable at every point of the closed interval and `deriv θ` is continuous on it. `interval_energy_lower` is the same bound on any `[a, b]` with `a ≤ b`: `(b − a) Q² ≤ ∫ x in a..b, (deriv θ x) ^ 2` when `θ b − θ a = (b − a) Q`. `Q` is any real number.
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/CircleEnergy.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [x] E2. Annulus logarithm (L13): for `0 < r < s` and `g` interval-integrable on `[r, s]` with
  `2π Q² ≤ g ρ` there, `2π Q² * log (s / r) ≤ ∫ ρ in r..s, g ρ / ρ`. File `BLTAudit/AnnulusEnergy.lean`.
  - Done 2026-11-22 00:25 UTC at 0cf0fcb: `annulus_energy`, `annulus_log_lower`, `integral_const_mul_inv`, `inv_continuousOn_of_pos`. `annulus_log_lower` is the same bound with any real constant `c` in place of `2π Q²`; the lower bound `c ≤ g ρ` is assumed on the closed interval `[r, s]`.
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/AnnulusEnergy.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [x] E3. Bilinear interpolation (L8)–(L10) with zero gauge error: for corner values
  `θ₀₀ θ₁₀ θ₀₁ θ₁₁` and the bilinear interpolant `θ` on `[0,1]²`,
  `(∂ₓθ)² + (∂ᵧθ)² ≤ W x y := (1−y) b_bot² + y b_top² + (1−x) b_left² + x b_right²`, and
  `∫∫ W = (b_bot² + b_top² + b_left² + b_right²) / 2`. File `BLTAudit/BilinearInterp.lean`.
  - Done 2026-11-22 00:30 UTC at be37af2: `bilinInterp_energy`, `bilinInterp_grad_le`, `integral_bilinW`, `integral_zero_one_affine`, `sq_convex_comb_le`, `hasDerivAt_bilinInterp_x`, `hasDerivAt_bilinInterp_y`, `bilinInterp_corners`. `bilinInterp` and `bilinW` are defined in this file, with `b_bot = θ₁₀ − θ₀₀`, `b_top = θ₁₁ − θ₀₁`, `b_left = θ₀₁ − θ₀₀`, `b_right = θ₁₁ − θ₁₀`. `∂ₓθ` and `∂ᵧθ` are `deriv` of the one-variable slices, and `∫∫ W` is the iterated interval integral `∫ y in 0..1, ∫ x in 0..1, W x y`.
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/BilinearInterp.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [x] E4. Ball merging (§4.3): in a real normed space, if `‖c₁ − c₂‖ ≤ r₁ + r₂` with `0 < r₁`, `0 < r₂`,
  then `c = c₁ + (r₂ / (r₁ + r₂)) • (c₂ − c₁)` has `‖c − c₁‖ ≤ r₂`, `‖c − c₂‖ ≤ r₁`,
  `ball c₁ r₁ ∪ ball c₂ r₂ ⊆ ball c (r₁ + r₂)`, and `r₁ − ‖x − c₁‖ ≤ (r₁ + r₂) − ‖x − c‖` for all `x`.
  File `BLTAudit/BallMerge.lean`.
  - Done 2026-11-22 00:35 UTC at 3a0dc8f: `ball_merge`, `ball_union_subset_merge`, `merge_margin_left`, `merge_margin_right`, `norm_sub_le_of_left`, `norm_mergeCenter_sub_left`, `norm_mergeCenter_sub_right`. The center `c` is `mergeCenter c₁ c₂ r₁ r₂`, defined in this file as in the item. `merge_margin_right` is the same margin inequality for the second ball, `r₂ − ‖x − c₂‖ ≤ (r₁ + r₂) − ‖x − c‖`.
- [x] E5. Final arithmetic of Theorem 4.1, (L17)–(L19), from named real hypotheses only: for real
  `d ≥ 3` and `0 ≤ C`, if `2π log T ≤ (1 + C / log d) * A + K`, `T = d / √(log d) / S₀`,
  `0 < S₀ ≤ C₂ (log d)³` and `A ≤ C₀ log d`, then
  `2π log d − 7π log (log d) − (2π log C₂ + C * C₀ + K) ≤ A`. File `BLTAudit/LowerBoundArithmetic.lean`.
  - Done 2026-11-22 00:35 UTC at e59f6ae: `lower_bound_arithmetic`, `log_T_eq`, `pos_of_le_mul_pow`, `log_S₀_le`, `div_mul_le_of_le_mul`. The four inputs of the item are hypotheses of `lower_bound_arithmetic` (`hT`, `hTdef`, `hS₀` with `hS`, `hA`); `0 < C₂` is derived from `0 < S₀ ≤ C₂ (log d)³`. Nothing about where these inputs come from is proved.

## F. Assembly: Theorem 1.1 from named hypotheses

§5. The statement layer and the last step of the proof, in the style of a hypothesis ledger: the two
analytic halves enter as named hypotheses, and Lean checks what follows from them.

- [x] F1. Statement layer: `Admissible f` (the vectors `gabor f n m`, `n m < d`, are orthonormal for
  `ip`), `scaledEnergy f = d ^ 2 * energy f` and `aMin d = ⨅ f : {f // Admissible f}, scaledEnergy f`,
  with `0 ≤ aMin d` and `aMin d ≤ scaledEnergy f` for admissible `f`. Definitions and these two facts
  only. File `BLTAudit/Statements.lean`.
  - Done 2026-11-22 01:01 UTC at 3cf8c2c: `aMin_nonneg`, `aMin_le`, `bddBelow_scaledEnergy`, `scaledEnergy_nonneg`. `Admissible f` is the orthonormality hypothesis of A5c, for naturals `n m n' m' < d`; `aMin d` is Mathlib's `iInf` on `ℝ`, which is `0` for an empty family. That admissible windows exist, that the infimum is attained, and the link with `‖zak f q r‖ = 1 / d` (A4d, A5c) are not stated.
- [x] F2. Relative optimality from two named bounds (§5): for real sequences `A a : ℕ → ℝ` with
  `a d ≤ A d`, `[HU] A d ≤ 2π log d + C₁` and `[HL] 2π log d − 7π log (log d) − C₂ ≤ a d` for all large
  `d`, conclude `0 ≤ A d − a d ≤ 7π log (log d) + C₁ + C₂` eventually and
  `Tendsto (fun d => A d / a d) atTop (𝓝 1)`. File `BLTAudit/RelativeOptimality.lean`.
  - Done 2026-11-22 01:25 UTC at 20f3344: `relative_optimality`, `tendsto_div_log_of_bounds`, `tendsto_loglog_div_log`, `tendsto_log_div_self`, `tendsto_inv_log_nat`, `tendsto_log_nat`. "For all large `d`" is `∀ᶠ d in atTop` on `ℕ`, with `log d` the real logarithm of `(d : ℝ)`; `a d ≤ A d` is also assumed only for large `d`. `A d / a d → 1` is proved through `A d / log d → 2π` and `a d / log d → 2π` (`tendsto_div_log_of_bounds`, reused by F3). [HU] and [HL] are hypotheses of the theorem; neither is proved.
- [x] F3. The limit constant from the same two bounds: if eventually
  `2π log d − 7π log (log d) − C ≤ a d ≤ 2π log d + C`, then
  `Tendsto (fun d => a d / log d) atTop (𝓝 (2π))`. File `BLTAudit/LimitConstant.lean`.
  - Done 2026-11-22 01:29 UTC at b8cc459: `limit_constant`, `limit_constant_of_bounds`. Both follow from `tendsto_div_log_of_bounds` of F2 with `C₁ = C₂ = C`; the two bounds are hypotheses.
- [x] F4. Conditional main theorem: combine F1–F3 into one statement about `aMin` and a candidate family
  `f_d`, whose only hypotheses are `[HU]` (the trial bound (U4) with (U14)) and `[HL]` (the lower bound
  (L19)), each a named structure field tagged `/-- [HU] ... -/`, `/-- [HL] ... -/`.
  File `BLTAudit/MainConditional.lean`.
  - Done 2026-11-22 01:30 UTC at 018bb61: `main_conditional`, `main_bounds`, `aSeq_eq`, `ASeq_eq`. The two named hypotheses are the fields `HU` and `HL` of the structure `MainHypotheses f C₁ C₂` (defined in this file, with docstrings tagged [HU] and [HL]); neither is proved, so Theorem 1.1 is not proved: `main_conditional` derives its shape (the two-sided bound, `aMin d / log d → 2π`, and `scaledEnergy (f d) / aMin d → 1`) from [HU] and [HL] only. `aSeq d` and `ASeq f d`, defined in this file, are `aMin d` and `scaledEnergy (f d)` of F1 as real sequences, `0` at `d = 0`. [HU] is assumed for all large `d`; the paper's use of `f_d` along odd `d` is not modelled.

## G. Toward [HU] and [HL]: one-run model steps

§3.2–§3.3 and §4.1–§4.3. Model statements of single steps in the proofs of (U4), (U14) and (L19), each
small enough for one file. None of them proves [HU] or [HL], and F4 keeps both as named hypotheses.

- [x] G1. Edge-angle comparison (L10): `edge_angle_sq_le`: for real `a η` with `|a| ≤ η` and `η ≤ 1`,
  `a ^ 2 ≤ (1 + η ^ 2) * (4 * Real.sin (a / 2) ^ 2)`; hence for a finset `s` and `a : ι → ℝ` with
  `|a e| ≤ η ≤ 1` on `s`, `∑ e ∈ s, a e ^ 2 ≤ (1 + η ^ 2) * ∑ e ∈ s, 4 * Real.sin (a e / 2) ^ 2`
  (`four_sin_half_sq` of B4 gives `4 sin²(a/2) = 2 − 2 cos a`, and Mathlib's `Real.cos_bound` gives
  `cos a ≤ 1 − a²/2 + (5/96) a⁴` for `|a| ≤ 1`; then `(1 + η²)(1 − (5/48) a²) ≥ 1` when `a² ≤ η² ≤ 1`).
  The paper's constant `C` is `1` here. File `BLTAudit/EdgeAngleComparison.lean`.
  - Done 2026-11-23 04:10 UTC at 098586a: `edge_angle_sq_le`, `sum_edge_angle_sq_le`, `weighted_edge_angle_sq_le`, `edge_angle_sq_le_self`, `sq_sub_quartic_le_four_sin_half_sq`, `cos_le_quartic` (verified 363/363). Proved with `C = 1` as stated; `weighted_edge_angle_sq_le` (weights `0 ≤ w e ≤ 1`, the coefficients with which (L8) counts an edge) and `edge_angle_sq_le_self` (`η = |a|`) are extra. (L10) itself, which edges are good, and the identification of `∑ 4 sin²(a_e/2)` with `zakEnergy` are not stated. Uses `four_sin_half_sq` of B4 and Mathlib's `Real.cos_bound`.
- [x] G2. Defect count (L5), (L14): `defect_count`: for `0 ≤ η ≤ π`,
  `4 / π ^ 2 * η ^ 2 ≤ 4 * Real.sin (η / 2) ^ 2` (Mathlib's `Real.mul_le_sin` at `η / 2`); for finsets,
  `(L.biUnion inc).card ≤ 2 * L.card` when every `inc e` with `e ∈ L` has at most two elements
  (`Finset.card_biUnion_le`); hence for real `d ≥ 2`, `η = 1 / Real.log d`,
  `(L.card : ℝ) * (4 * Real.sin (η / 2) ^ 2) ≤ A` (the form of `card_large_edges_mul_le_zakEnergy` of B4)
  and `A ≤ C₀ * Real.log d`, `10 * ((L.biUnion inc).card : ℝ) ≤ 5 * π ^ 2 * C₀ * Real.log d ^ 3`: the bound
  `S₀ ≤ C₂ (log d)³` of (L14) with `C₂ = 5π² C₀`, in the form that `lower_bound_arithmetic` of E5 takes.
  Which edges are large and which plaquettes they meet is not modelled. File `BLTAudit/DefectCount.lean`.
  - Done 2026-11-26 05:05 UTC at 9307697: `defect_count`, `four_div_pi_sq_mul_sq_le`, `card_biUnion_le_two_mul`, `four_mul_sq_le_pi_sq_mul`, `four_mul_le_pi_sq_mul_log_cube`, `half_le_log_two`, `half_le_log_of_two_le`, `four_mul_card_large_edges_le` (verified 371/371). Proved as stated, with `C₂ = 5π² C₀`. `four_mul_card_large_edges_le` is extra: for a unit-modulus `ζ`, a natural `d ≥ 2` and `zakEnergy d ζ ≤ C₀ * Real.log d`, the large edges of B4 at `η = 1 / Real.log d` satisfy `4 * #{large edges} ≤ π² C₀ (log d)³`, the middle inequality of (L5) with `C₁ = π² C₀ / 4`. Only `η_d ≤ π` is used (the paper asks for `η_d < π/4`), so `d ≥ 2` is enough. That each large edge meets at most two plaquettes stays a hypothesis on `inc`. Uses `card_large_edges_mul_le_zakEnergy` of B4 and Mathlib's `Real.mul_le_sin`.
- [x] G3. Discrete Stokes on a rectangle, the rectangular case of the computation in (L12):
  `stokes_rect`: for `bq br : ℤ → ℤ → ℝ`, integers `q₀ r₀` and naturals `m n`,
  `∑ i ∈ range m, ∑ j ∈ range n, (bq (q₀+i) (r₀+j) + br (q₀+i+1) (r₀+j) − bq (q₀+i) (r₀+j+1) − br (q₀+i) (r₀+j))`
  `= ∑ i ∈ range m, (bq (q₀+i) r₀ − bq (q₀+i) (r₀+n)) + ∑ j ∈ range n, (br (q₀+m) (r₀+j) − br q₀ (r₀+j))`
  (telescope in each variable, `Finset.sum_range_sub`); hence if `aq ar : ℤ → ℤ → ℝ` and `n : ℤ → ℤ → ℤ`
  satisfy (L3), `aq q r + ar (q+1) r − aq q (r+1) − ar q r = −2π/d² + 2π * n q r` with `d : ℕ`, on the
  plaquettes of the rectangle, then for the local gauge `A′q q r = 2π (r − c) / d²`, `A′r = 0` (any real
  `c`, as in (L7)) the boundary sum of `bq = aq − A′q`, `br = ar` equals
  `2π * ∑ i ∈ range m, ∑ j ∈ range n, n (q₀+i) (r₀+j)`. The cellular chain of a disk, the degree of the
  interpolated map and Lemma 4.2 itself are not attempted. File `BLTAudit/DiscreteStokes.lean`.
  - Done 2026-11-29 20:01 UTC at aab1c28: `stokes_rect`, `stokes_rect_gauge`, `stokes_rect_gauge_eq_zero`, `plaquette_gauge_sum`, `gaugeQ_succ_sub`, `sum_range_sub_succ_shift`, `sum_range_succ_sub_shift`, `stokes_rect_edges`, `gauge_boundary_rect`, `sum_plaquette_gauge`, `stokes_rect_zak`, `stokes_rect_zak_eq_zero_of_small` (verified 383/383). Proved as stated. The sides of the rectangle are `m n : ℕ` and the plaquette integers are `N : ℤ → ℤ → ℤ` (the item uses `n` for both); the gauge is the definition `gaugeQ d c r = 2π (r − c) / d²`, and the right side is `2π` times the sum of `N`, taken in `ℤ` and cast. No property of `d` is used. The telescoping is proved by induction (`sum_range_sub_succ_shift`, `sum_range_succ_sub_shift`), not with `Finset.sum_range_sub`. Extra: `stokes_rect_edges` and `gauge_boundary_rect` (the two terms `−2π #D / d² + 2π ∑ n_p` and `−2π #D / d²` of the display in the proof of Lemma 4.2, for the rectangle, `#D = m n`); `sum_plaquette_gauge` (over any finite set of plaquettes on which (L3) holds, the gauged plaquette sums add up to `2π ∑ N`; that this is a sum over boundary edges is proved only for rectangles); `stokes_rect_zak` (for a unit-modulus `ζ`, the boundary sum of `aQ d ζ − gaugeQ d c`, `aR ζ` is `2π` times the sum of `plaquetteCharge d ζ` inside) and `stokes_rect_zak_eq_zero_of_small` (that sum is `0` when every plaquette of the rectangle is good in the sense of B4). The principal-branch identity `b_e = a_e − A′_e` for the gauged array `ζ′`, the bound (L7), chains that are not rectangles and the degree in (L12) are not stated. Uses `sum_range_const_add_mul` and `plaquetteCharge_spec` of B3 and `plaquetteCharge_eq_zero_of_small` of B4.
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/DiscreteStokes.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [x] G4. Cell step of the singular Riemann sum (U10): `inv_sq_cell`: for `z w : ℂ` and `0 < h` with
  `4 * h ≤ ‖z‖` and `‖w − z‖ ≤ h`, `|(‖w‖ ^ 2)⁻¹ − (‖z‖ ^ 2)⁻¹| ≤ 4 * h / ‖z‖ ^ 3` (`‖w‖` lies between
  `3‖z‖/4` and `5‖z‖/4`); hence for a measurable `Q ⊆ Metric.closedBall z h` with `volume Q < ⊤`,
  `|∫ w in Q, (‖w‖ ^ 2)⁻¹ − (volume Q).toReal * (‖z‖ ^ 2)⁻¹| ≤ 4 * h / ‖z‖ ^ 3 * (volume Q).toReal`
  (the zero `z₀` of (U10) is moved to `0`; a grid square of side `h` centred at `z` lies in
  `closedBall z h` and has measure `h²`). The shell count, the strips at the two circles and (U10) itself
  are not attempted. File `BLTAudit/SingularCell.lean`.
  - Done 2026-11-29 20:27 UTC at 2703912: `inv_sq_cell`, `setIntegral_inv_sq_cell`, `abs_inv_sq_sub_inv_sq_le`, `norm_mem_Icc_of_cell`, `integrableOn_inv_sq_cell`, `setIntegral_inv_sq_cell_of_subset` (verified 389/389). Proved as stated, with the constant `4`. `abs_inv_sq_sub_inv_sq_le` is the real inequality behind `inv_sq_cell` (`|(b²)⁻¹ − (a²)⁻¹| ≤ 4h / a³` for `0 < h`, `4h ≤ a`, `|b − a| ≤ h`), `norm_mem_Icc_of_cell` is `3‖z‖/4 ≤ ‖w‖ ≤ 5‖z‖/4`, and `integrableOn_inv_sq_cell` is the integrability of `w ↦ (‖w‖²)⁻¹` on the cell, which the integral bound needs. `setIntegral_inv_sq_cell_of_subset` is extra: the same bound without `volume Q < ⊤`, which follows from `Q ⊆ closedBall z h`. `volume` is Mathlib's Lebesgue measure of `ℂ`. Uses Mathlib's `abs_norm_sub_norm_le`, `IntegrableOn.of_bound`, `integral_sub`, `setIntegral_const` and `norm_setIntegral_le_of_norm_le_const`.
  - Added 2026-11-29 20:37 UTC at 78cd07b: `mem_gridSquare`, `measurableSet_gridSquare`, `gridSquare_subset_closedBall`, `volume_gridSquare`, `setIntegral_inv_sq_gridSquare` (verified 394/394). Extra: the remark of the item is now proved. `gridSquare z h` is the closed square of side `h` centred at `z`; it is measurable, lies in `closedBall z h` and, for `0 ≤ h`, has measure `h²` (from Mathlib's `Complex.volume_preserving_equiv_real_prod` and `Real.volume_Icc`). Hence, for `0 < h` and `4h ≤ ‖z‖`, `|∫ w in gridSquare z h, (‖w‖²)⁻¹ − h² / ‖z‖²| ≤ 4h³ / ‖z‖³`: the displayed inequality before (U10) for one grid square, with `z₀ = 0` and `C = 4`. Nothing is proved about the family of squares (overlaps, the shell count).
- [x] G5. Transfer estimate (U14), abstract form: `transfer_estimate`: in a normed additive group `V`,
  for additive maps `S₁ S₂ : V →+ V` with `‖S₁ x‖ = ‖x‖` and `‖S₂ x‖ = ‖x‖` for all `x`, put
  `E v = ‖S₁ v − v‖ ^ 2 + ‖S₂ v − v‖ ^ 2`; then `E δ ≤ 8 * ‖δ‖ ^ 2` and
  `|E (u + δ) − E u| ≤ 2 * Real.sqrt (E u) * Real.sqrt (E δ) + E δ` (from
  `|‖x‖ − ‖y‖| ≤ ‖x + y‖ ≤ ‖x‖ + ‖y‖` in each component and Cauchy–Schwarz in `ℝ²`); hence if
  `E u ≤ K * L`, `‖δ‖ ^ 2 ≤ K * h ^ 2 * L`, `0 ≤ K`, `0 ≤ L` and `0 ≤ h ≤ 1`, then
  `|E (u + δ) − E u| ≤ (4 * Real.sqrt 2 + 8) * K * h * L`, the shape `O(h log(1/h))` of (U14) with
  `L = log (1/h)`. The twisted shifts of (U3), the bound (U13) on `‖W − U‖` and (U4) are not attempted.
  File `BLTAudit/TransferEstimate.lean`.
  - Done 2026-11-29 20:46 UTC at da02184: `transfer_estimate`, `transferEnergy_le`, `abs_transferEnergy_add_sub_le`, `transferEnergy_nonneg`, `abs_sq_sub_sq_le`, `mul_add_mul_le_sqrt_mul_sqrt`, `abs_norm_add_sq_sub_le`, `map_add_sub_add`, `norm_map_sub_sq_le`, `transferEnergy_add_le` (verified 404/404). Proved as stated, for a seminormed additive commutative group `V` (so for any normed one). `E` is the definition `transferEnergy S₁ S₂ v = ‖S₁ v − v‖² + ‖S₂ v − v‖²`. The inequality `|E (u + δ) − E u| ≤ 2 √(E u) √(E δ) + E δ` (`abs_transferEnergy_add_sub_le`) holds for additive maps without the isometry hypotheses; these are used only for `E δ ≤ 8 ‖δ‖²` (`transferEnergy_le`). `transferEnergy_add_le` (`E (u + δ) ≤ K L + (4√2 + 8) K h L`) is extra. That the twisted shifts of (U3) are additive isometries is not stated, and (U13) and (U4) enter only as the hypotheses `‖δ‖² ≤ K h² L` and `E u ≤ K L`. Uses Mathlib's `norm_add_le`, `norm_sub_le`, `Real.abs_le_sqrt` and `Real.sqrt_le_iff`. The file was first pushed at f363de0; CI ran on da02184, which also tidies `BLTAudit/SingularCell.lean` (G4) without changing a statement.

## H. The milestone along odd `d` and the actual candidate

Added 2026-11-23 at the author's request (interactive session, not the hourly task). Goal: the
milestone `a_d / log d → 2π` along odd `d` from the Gaussian trial upper bound and the universal
lower bound, before the oscillator approximation; and a final statement aligned with the paper (the
actual candidate `f_d`, odd `d` only, and its `2π log d + O(1)` energy recorded separately). F4 stays
as it was; H3 is the ledger to shrink from now on. Its five inputs are [HZ], [HV], [HL] (enough
for the milestone) and [HN], [HE] (for `f_d`).
After H4–H10 (2026-11-23) the ledger reads: milestone from [HZ], [HV] (equivalently a bound on
`zakEnergy d (zakExt d (gaussPhase d))`, H5) and [HLζ] (Theorem 4.1 for twisted arrays, H4); for `f_d`
add [HA] (uniform Zak approximation, H10, which with [HZ] gives [HN]) and [HE]. Under [HZ],
`|F(x,y)| ≥ c · dist((x,y), z₀)` on the square (H7) and `|F| ≥ c/(2d)` on the odd grid (H9) are proved.
After H11–H14: `main_odd_reduced` derives Theorem 1.1 along odd `d` for `f_d` from [HZ], [HA], [HV₂]
(two-sided (3.3) for the explicit Gaussian phase array), [HW] (an `ℓ²` bound on `W − u₀ U`) and [HLζ].
After K3–K4, L6–L7 and M10 (2026-12-07) every input of this ledger is proved: [HZ] `gaussZeroUnique`,
[HV₂] `vortex2_uncond`, [HA] `zak_approx`, [HW] `transferHyp_uncond` and [HLζ] `zakLowerBound`.

- [x] H1. Inverse Zak transform and windows with a prescribed Zak array: `zakEquiv`, `zakInv`,
  `zak_zakInv` (`Z (Z⁻¹ G) = G`), `ph`, `norm_ph`, `zakInv_admissible` (a unit-modulus array `u` gives
  the admissible window `Z⁻¹ (d⁻¹ u)`), `le_aMin_of_forall`. File `BLTAudit/ZakInverse.lean`.
  - Done 2026-11-23 02:43 UTC at 2d31964 (verified 295/295).
- [x] H2. The actual windows: `groundR` (the positive unit ground vector of D4c, with
  `groundR_sq_sum`, `groundR_pos`, `groundR_min`), `hermiteCand d = Z⁻¹ (d⁻¹ ph (Z g_d))`, `hermiteFam`,
  `gaussPhase`, `gaussCand`; `hermiteCand_admissible` (no zero of `Z g_d` ⇒ admissible),
  `GaussZeroUnique`, `gaussZak_grid_ne_zero` and `gaussCand_admissible` (odd `d` and [HZ] ⇒
  admissible). File `BLTAudit/Candidates.lean`. A numerical check of these exact definitions gave
  `d² E − 2π log d = 0.29, 0.15, 0.047, −0.020, −0.037` at `d = 5, 7, 11, 21, 31` for both windows.
  - Done 2026-11-23 02:43 UTC at 2d31964 (verified 295/295).
- [x] H3. The odd-`d` ledger: structures `GaussianTrialHyp C` (fields [HZ] `zero_unique`, [HV]
  `vortex`), `LowerBoundHyp` ([HL], Theorem 4.1 window by window under `scaledEnergy f ≤ K log d`),
  `HermiteHyp C` ([HN] `nonvanish`, [HE] `energy_asymp`); `tendsto_odd_of_bounds`,
  `milestone_odd_bounds`, `milestone_odd` (`aSeq (2k+1) / log (2k+1) → 2π` from [HZ], [HV], [HL]
  only), `main_odd_conditional` (adds [HN], [HE]: `f_d` admissible, `|d² E(f_d) − 2π log d| ≤ C_H`,
  the bounds on `a_d`, `0 ≤ d² E(f_d) − a_d ≤ 7π log log d + O(1)`, both limits along odd `d`).
  File `BLTAudit/MainOdd.lean`.
  - Done 2026-11-23 02:43 UTC at 2d31964 (verified 295/295). Nothing here proves the milestone, Theorem 1.1 or Theorem 4.1: all five inputs are named hypotheses.
- [x] H4. [HL] in Zak coordinates: `lowerBound_of_zak`: let [HLζ] be the statement "for every `K`
  there are `C`, `D` such that for `d ≥ D` every `ζ` with `IsTwisted d ζ` and
  `zakEnergy d ζ ≤ K log d` has `2π log d − 7π log log d − C ≤ zakEnergy d ζ`" (Theorem 4.1 exactly as
  §4 states it); prove `[HLζ] → LowerBoundHyp`. For admissible `f`, build `ζ` from `d * zak f` by the
  two gluing rules (define `zakExt d u : ℤ × ℤ → ℂ` by `q ↦ q mod d` and the factor
  `exp (−2πi q ⌊r/d⌋ / d)`), show `IsTwisted d (zakExt ...)` using A5c (unit modulus), and use
  `zak_energy_identity_of_isTwisted` of A7c. File `BLTAudit/LowerBoundZak.lean`.
  - Done 2026-11-23 03:07 UTC at a11b7e1 (verified 309/309): `zakExt`, `twistFactor`, `isTwisted_zakExt`, `zakExt_of_lt`, `scaledEnergy_eq_zakEnergy`, `ZakLowerBoundHyp`, `lowerBound_of_zak`. The input [HL] of H3 may now be replaced by [HLζ].
- [x] H5. [HV] as a statement about the explicit phase array: `scaledEnergy_zakInv`: for
  unit-modulus `u`, `scaledEnergy (zakInv (fun q r => d⁻¹ * u q r)) = zakEnergy d (zakExt d u)` (H1,
  H4's `zakExt`, A7c); hence `vortex` of H3 is equivalent to a bound on
  `zakEnergy d (zakExt d (gaussPhase d))`, with no Fourier transform left. `vortex_iff_zakEnergy`.
  File `BLTAudit/GaussVortexZak.lean`.
  - Done 2026-11-23 03:07 UTC at a11b7e1 (verified 309/309): `scaledEnergy_zakInv`, `gaussCand_scaledEnergy_eq`, `vortex_iff_zakEnergy`, `zakEnergy_eq_sum_range`.
- [x] H6. Linear lower bound near the zero, the local half of `|F(z)| ≥ c |z − z₀|`: from C4 and C5
  (`hasDerivAt_gaussZak_fst`, `deriv_gaussZak_fst_zero_ne_zero`), there are `ρ > 0`, `c > 0` with
  `c * ‖(x − 1/2, y − 1/2)‖ ≤ ‖gaussZak x y‖` for `‖(x − 1/2, y − 1/2)‖ ≤ ρ` (differentiability of the
  holomorphic `Θ` of C4 at the zero, `HasDerivAt.isLittleO`). `gaussZak_ge_linear_near_zero`.
  File `BLTAudit/GaussLinearNearZero.lean`.
  - Done 2026-11-23 03:12 UTC at 95e8ecc (verified 317/317): `zakZeroPt`, `thetaI`, `thetaI_zakZeroPt`, `thetaI'_zakZeroPt_ne_zero`, `thetaI_ge_linear_near_zero`, `gauss_ge_of_abs_le`, `gaussZak_ge_linear_near_zero`, `norm_sub_zakZeroPt_sq`. The bound is stated with `‖(y − x i) − z₀‖` in `ℂ`; the constant is `(‖θ'(z₀)‖/2) · 2^{1/4} e^{−4π}`.
- [x] H7. The global half under [HZ]: `gaussZak_ge_linear`: assuming `GaussZeroUnique`, there is
  `c > 0` with `c * dist (x, y) (1/2, 1/2) ≤ ‖gaussZak x y‖` on `[0,1]²` (continuity of `gaussZak`
  from C1, compactness of `[0,1]² \ ball z₀ ρ`, H6 inside the ball; points with `x = 1` or `y = 1`
  through C2). File `BLTAudit/GaussLinearGlobal.lean`.
  - Done 2026-11-23 03:21 UTC at c453ac5 (verified 329/329): `gaussZak_ne_zero_of_closed`, `continuous_gaussZak_pair`, `continuous_thetaI`, `continuous_gauss`, `norm_sub_zakZeroPt_le_two`, `gaussZak_ge_linear`. On the closed square `[0,1]²`, with `GaussZeroUnique` as the hypothesis.
- [x] H8. [HZ] as a statement about `jacobiTheta₂`: `gaussZeroUnique_iff_theta`: by C1,
  `GaussZeroUnique` holds iff `jacobiTheta₂ z I ≠ 0` for every `z = y − x I` with `x y ∈ [0,1)`,
  `(x, y) ≠ (1/2, 1/2)` (the prefactor `gauss x` is positive, `gauss_pos` of C3). This isolates the
  Jacobi-triple-product input as a single statement about Mathlib's theta function.
  File `BLTAudit/GaussZeroTheta.lean`.
  - Done 2026-11-23 03:21 UTC at c453ac5 (verified 329/329): `gaussZak_eq_zero_iff`, `gaussZeroUnique_iff_theta`, `jacobiTheta₂_zakZeroPt`. Stated with `¬ (x = 1/2 ∧ y = 1/2)`.
- [x] H9. The grid lower bound under [HZ]: `odd_grid_abs_sub_half` (`|a/d − 1/2| ≥ 1/(2d)` for odd `d`),
  `odd_grid_norm_sub_zakZeroPt`, `gaussZak_grid_lower` (there is `c > 0` with `c/(2d) ≤ |F(r/d, (−q)/d)|`
  for every odd `d` and all `q r`), the quantitative form of `gaussZak_grid_ne_zero` of H2.
  File `BLTAudit/GaussGridLower.lean`.
  - Done 2026-11-23 03:27 UTC at 56398d6 (verified 332/332). The constant is `1/2` in place of the paper's `1/√2`.
- [x] H10. [HN] from the uniform Zak approximation: structure `ZakApproxHyp C` ([HA]: for large odd `d`
  there is `c_d ≠ 0` with `‖c_d⁻¹ · d · zak g_d q r − F(r/d, (−q)/d)‖ ≤ C/d²`, Lemma 3.1 with (3.4));
  `nonvanish_of_approx : [HZ] → [HA] → nonvanish`, `hermiteHyp_of_approx`.
  File `BLTAudit/NonvanishFromApprox.lean`.
  - Done 2026-11-23 03:31 UTC at 10fe472 (verified 334/334). The input [HN] of H3 is now replaced by [HA] (plus [HZ]).
- [x] H11. Phase perturbation: `norm_ph_sub_ph_le`: for `a b : ℂ` with `b ≠ 0`,
  `‖ph a − ph b‖ ≤ 2 * ‖a − b‖ / ‖b‖` (write `ph a − ph b = (a − b)/‖a‖ + b (1/‖a‖ − 1/‖b‖)` and use
  `|‖a‖ − ‖b‖| ≤ ‖a − b‖`; the case `a = 0` gives `‖ph a − ph b‖ = 1 ≤ 2‖b‖/‖b‖`). Hence
  `norm_ph_sub_ph_le_of_approx`: if `‖a − b‖ ≤ ε` and `m ≤ ‖b‖` with `0 < m`, then
  `‖ph a − ph b‖ ≤ 2 ε / m`; and `ph_mul_pos`: `ph (c * a) = ph c * ph a` for `c ≠ 0`, so a nonzero
  scalar `c_d` changes `ph` by a constant unimodular factor. File `BLTAudit/PhasePerturbation.lean`.
  - Done 2026-11-23 03:58 UTC at ec9f03f (verified 357/357): `ph_zero`, `norm_ph_le_one`, `ph_mul` (for all `c a`, not only `c ≠ 0`), `ph_natCast_mul`, `norm_ph_sub_ph_le`, `norm_ph_sub_ph_le_of_approx`.
- [x] H12. Energy of a constant phase change: `zakEnergy_const_mul`: for unimodular `u₀`,
  `zakEnergy d (fun p => u₀ * ζ p) = zakEnergy d ζ` (`‖u₀ (a − b)‖ = ‖a − b‖` edge by edge); and
  `scaledEnergy_const_mul` for windows: `scaledEnergy (fun j => u₀ * f j) = scaledEnergy f`. Hence
  the scalar `c_d` of [HA] does not change the energy of `hermiteCand d`. File `BLTAudit/EnergyConstPhase.lean`.
  - Done 2026-11-23 03:58 UTC at ec9f03f (verified 357/357), in `BLTAudit/ZakEnergyCompare.lean` together with H13: `zakEnergy_const_mul`, `zakExt_const_mul`, `zakExt_add`, `zakExt_neg`. The window form `scaledEnergy_const_mul` was not needed and is not stated.
- [x] H13. Zak-energy comparison, the concrete form of G5 for twisted arrays: `zakEnergy_sqrt_sub_le`:
  for `ζ ζ' : ℤ × ℤ → ℂ`, `|√(zakEnergy d ζ) − √(zakEnergy d ζ')| ≤ √(zakEnergy d (ζ − ζ'))` (the energy is
  the squared `ℓ²` norm of the edge-difference vector, which is linear in `ζ`; triangle inequality for
  the `ℓ²` norm on `Fin (2 d²) → ℂ` or `EuclideanSpace`), and `zakEnergy_le_eight_sum`:
  `zakEnergy d δ ≤ 8 * ∑ q ∈ range (d+1), ∑ r ∈ range (d+1), ‖δ (q, r)‖ ^ 2` from `‖a − b‖² ≤ 2‖a‖² + 2‖b‖²`
  (`mag` is unimodular). File `BLTAudit/ZakEnergyCompare.lean`.
  - Done 2026-11-23 03:58 UTC at ec9f03f (verified 357/357): `sq_norm_add_le_mul` (`‖x+y‖² ≤ (1+t)‖x‖² + (1+t⁻¹)‖y‖²`), `zakEnergy_add_le` (the same for `zakEnergy`, in place of the square-root triangle inequality), `sq_norm_sub_le`, `norm_zakExt_eq`, `zakEnergy_zakExt_le` (`A(zakExt u) ≤ 8 ∑ ‖u‖²` over `ZMod d`, not over `range (d+1)`). `norm_mag` is reused from `BLTAudit/EdgeEnergy.lean`.
- [x] H14. [HE] from [HV], [HA], [HZ] and a named pointwise phase bound: with `W = ph (d · zak g_d)` and
  `U = gaussPhase d`, H11 and H9 give `‖W q r − U q r‖ ≤ (4 C/c) / d` for large odd `d`; combine with
  H12, H13 and `vortex` to show `|scaledEnergy (hermiteCand d) − 2π log d| ≤ C'` requires the
  `O(h √log d)` bound on `‖W − U‖_{ℓ²}` (dyadic summation, §3.2). State that bound as the named input
  `[HW] : ∑ q r, ‖W q r − U q r‖² ≤ C h² log d` and prove `energy_asymp_of_W : [HV] → [HW] → [HA] →
  [HZ] → energy_asymp` (the field [HE] of H3), using H13 and `√(a) ≤ √(2π log d + C)`. The lower half
  `2π log d − C ≤ scaledEnergy (hermiteCand d)` comes from `milestone_odd_bounds` and `aMin_le` of F1.
  File `BLTAudit/EnergyFromTransfer.lean`.
  - Done 2026-11-23 03:58 UTC at ec9f03f (verified 357/357): `hermiteCand_scaledEnergy_eq`, `zakEnergy_compare`, `div_le_of_le_two_pi_log`, `energy_close_arith`, structure `TransferHyp C₁ C` ([HV₂] `vortex2`: two-sided (3.3) for the Gaussian phase; [HW] `phase_l2`: `∃ u₀` unimodular with `∑ ‖ph (zak g_d) − u₀ U‖² ≤ C log d / d²`), `energy_asymp_of_transfer` ([HV₂] + [HW] → [HE] with constant `3C₁ + 4π + 32|C|`; [HA] and [HZ] are not needed for this step), `gaussianTrialHyp_of_transfer`, `hermiteHyp_of_transfer`, `main_odd_reduced` (Theorem 1.1 along odd `d` for `f_d` from [HZ], [HA], [HV₂], [HW], [HLζ]). The one-sided [HV] of H3 is not enough for [HE]: the lower half needs (3.3) two-sided. A numerical check with `u₀ = 1` gives `d² ∑ ‖W − U‖² / log d ≈ 6e-5, 3e-5, 2.2e-5` at `d = 5, 15, 41`.

- [x] H15. The Gaussian phase near the zero, the first step of (3.3): `gaussPhase_near_zero`: with
  `z = y − x i` and `V(z) = ph (z − z₀)`, there are a unimodular `κ`, `ρ > 0` and `K` with
  `‖ph (gaussZak x y) − κ · V(z)‖ ≤ K ‖z − z₀‖` for `0 < ‖z − z₀‖ < ρ` (`V` or its conjugate)
  (from `thetaI_ge_linear_near_zero` of H6, `norm_ph_sub_ph_le` of H11 and the second-order Taylor bound
  of `θ` at `z₀`, `HasDerivAt` of `θ'`). Fix the exact unimodular constant and the orientation (`V` or
  its conjugate) by a numerical check first and record it in the docstring.
  File `BLTAudit/GaussPhaseNearZero.lean`.
  - Done 2026-11-29 21:25 UTC at ceadfe2: `gaussPhase_near_zero`, `gaussPhase_near_zero_neg_I`, `gaussKappa_eq_neg_I`, `ph_thetaI_near_zero`, `thetaI_taylor_near_zero`, `norm_ph_sub_ph_linear_le`, `norm_sub_le_of_hasDerivAt`, `norm_gaussKappa`, `ph_gaussZak`, `ph_ofReal_of_pos`, `ph_ofReal_of_neg`, `ph_neg_I`, `ph_zakA0`, `zakA0_im`, `zakA0_eq_ofReal`, `differentiable_thetaI`, `thetaI_eq_sub_mul_dslope`, `dslope_thetaI_zakZeroPt`, `differentiableAt_dslope_thetaI` (verified 423/423). Proved as stated, with `V` itself (not its conjugate) and `0 ≤ K`. The constant is the definition `gaussKappa = ph (θ'(z₀))`, and `gaussKappa_eq_neg_I` proves `κ = −i` exactly (`zakA0` is real and negative, C5); `gaussPhase_near_zero_neg_I` is the same bound with `−i` in place of `κ`. Numerical check before the proof: `θ'(z₀) ≈ −6.24799 i`, and the maximum of `‖ph F − (−i) ph (z − z₀)‖ / r` on circles `‖z − z₀‖ = r` is `3.151, 3.144, 3.142, 3.1416` at `r = 0.2, 0.1, 0.05, 0.01` (limit `π`), against `2/r` with the conjugate. In the paper's variable `s + i t = i · ((y − x i) − z₀)` this is `e^{iα} = a/|a| = −1` in (U6), and the theorem is the bound `|R_*(z)| ≤ C r` of (U6). The Taylor bound `‖θ z − (z − z₀) θ'(z₀)‖ ≤ M ‖z − z₀‖²` comes from Mathlib's `Complex.differentiableOn_dslope` (removable singularity) for the entire `θ`, not from a derivative of `θ'`; `thetaI_ge_linear_near_zero` of H6 was not needed. `ρ` and `K` are not explicit; the gradient bound `|∇R_*| ≤ C` of (U6), the grid and the edge sums are not stated, so nothing here proves (3.3), [HV] or [HV₂].
- [x] H16. The lattice sum of the model vortex, the main term of (3.3): `vortex_grid_sum`: for odd `d`,
  the Zak energy of the pure model phase `V` sampled on the odd grid around `z₀` (with the gauge of
  `zakExt`) restricted to the annulus `4h ≤ |z − z₀| ≤ R` equals `2π log (R/(4h)) + O(1)`; first state
  and prove only the cell step `inv_sq_cell` of G4 and the shell count `#{grid points with
  ρ ≤ |z − z₀| < 2ρ} ≤ C (ρ/h)²`. File `BLTAudit/VortexGridSum.lean`. (split into H16a, H16b, H16c, H16d)
  - Split 2026-11-29: the first step that the item names (the shell count, and the cell step of G4 summed over one shell) is H16a and is proved. What is left is recorded as H16b (the sum over the dyadic shells), H16c (the annulus integral) and H16d (the strips, (U8), (U9) and the statement `vortex_grid_sum`). `vortex_grid_sum` is not stated or proved anywhere yet.
  - Done 2026-12-03 04:30 UTC (interactive session): every sub-item (H16a, H16b, H16c, H16d) is ticked, so this item is complete. Its statement is the conjunction of theirs, with the qualifications recorded in their Done notes. No new Lean file.
- [x] H16a. The shell count (§3.2, after (U7)): with `h = 1/d`, `gridPt q r = (−q)/d − (r/d) i` (the point
  `z = y − x i` of `gaussPhase d q r`) and `z₀ = zakZeroPt`: `card_gridPt_shell_le`: for `h ≤ ρ`, a finset
  of grid indices with `‖gridPt − z₀‖ ≤ 2ρ` has at most `25 (ρ/h)²` elements; hence
  `sum_gridPt_shell_inv_sq_le` (`∑ h² / ‖gridPt − z₀‖² ≤ 25` over a shell `ρ ≤ ‖gridPt − z₀‖ ≤ 2ρ`) and
  `sum_gridPt_shell_cell_error_le` (for `4h ≤ ρ`, the cell errors of G4 over such a shell sum to at most
  `100 h / ρ`, the paper's `C 2^{-k}`). File `BLTAudit/VortexGridSum.lean`.
  - Done 2026-11-29 22:38 UTC at fa1a453: `card_gridPt_shell_le`, `card_gridPt_closedBall_le`, `card_gridPt_core_le`, `sum_gridPt_shell_le`, `sum_gridPt_shell_inv_sq_le`, `sum_gridPt_shell_cell_error_le`, `card_le_of_int_box`, `card_Icc_ceil_floor_le`, `abs_val_sub_le_of_gridPt` (verified 432/432). Proved as stated, with `C = 25` and for every `d ≥ 1` (oddness of `d` is not used). The shell is closed, `ρ ≤ ‖gridPt − z₀‖ ≤ 2ρ`, and the count uses only the outer bound. `gridPt` is a definition of this file; `‖gridPt q r − z₀‖` is the paper's `r_{m,n}` at `m = r`, `n = −q` (`norm_sub_zakZeroPt_sq` of H6). The count goes through integer boxes: at most `2L + 1` integers lie in `[x − L, x + L]` (`card_Icc_ceil_floor_le`, from Mathlib's `Int.card_Icc_of_le`), so at most `(2 R d + 1)²` grid points lie within `R` of `z₀` (`card_gridPt_closedBall_le`). Extra: `card_gridPt_core_le` (at most `81` grid points within `4h` of `z₀`, the paper's "only `O(1)` sites with `r < 4h`") and `sum_gridPt_shell_le` (`∑ f ≤ 25 (ρ d)² M` when `f ≤ M` on the shell, the form in which (U7) and (U8) use the count). The cell step is `setIntegral_inv_sq_gridSquare` of G4 for the square of side `h` centred at `gridPt − z₀`. Nothing is summed over the shells, so no bound here is uniform in `d` yet, and (U7)–(U10) and (3.3) are not proved.
- [x] H16b. The sum over the dyadic shells (§3.2, "by the same shells"): with `h = 1/d` and
  `r p = ‖gridPt p.1 p.2 − zakZeroPt‖`, for `K : ℕ` and a finset `S` of grid indices with `4 * h ≤ r p` and
  `r p < 2 ^ K * (4 * h)` on `S`: `sum_gridPt_annulus_cell_error_le` (the cell errors of G4 over `S` sum
  to at most `50`: induction on `K`, splitting off with `Finset.filter` the shell
  `2 ^ K * (4 * h) ≤ r p < 2 ^ (K + 1) * (4 * h)`, on which `sum_gridPt_shell_cell_error_le` of H16a with
  `ρ = 2 ^ K * (4 * h)` gives `100 / (ρ d) = 25 / 2 ^ K`; and `∑ k < K, 25 / 2 ^ k ≤ 50`) and
  `sum_gridPt_annulus_inv_sq_le` (`∑ p ∈ S, h ^ 2 / r p ^ 2 ≤ 25 * K`, from `sum_gridPt_shell_inv_sq_le`),
  the count `∑ h² / r² ≤ C log d` that H17 uses. File `BLTAudit/VortexDyadicSum.lean`.
  - Done 2026-11-29 23:28 UTC at 29b3ff3: `sum_gridPt_annulus_cell_error_le`, `sum_gridPt_annulus_inv_sq_le`, `sum_le_sum_range_of_dyadic`, `sum_range_div_two_pow`, `sum_range_div_two_pow_le`, `shell_cell_const_eq`, `le_two_pow_mul_self`, `one_le_two_pow_real` (verified 440/440). Proved as stated, for every `d ≥ 1` (oddness of `d` is not used) and uniformly in `K` and `S`; `4h` is written `4 / d`. The induction is the general lemma `sum_le_sum_range_of_dyadic` (if `∑_T f ≤ c k` on every finite set `T` inside the closed shell `2^k ρ₀ ≤ r ≤ 2 · 2^k ρ₀`, then `∑_S f ≤ ∑_{k<K} c k` on every finite set `S` with `ρ₀ ≤ r < 2^K ρ₀`), used with `c k = 25 / 2^k` and with `c k = 25`; `sum_range_div_two_pow` is `∑_{k<K} 25 / 2^k = 50 − 50 / 2^K`. Not proved here: that a `K` of size `log d` covers the whole grid (every grid point has `r < 1`, so `d ≤ 4 · 2^K` is enough), which with the conversion to `log d` is left to H17; the main term of (U10) is still not compared with the annulus integral, so (U10), (3.3), [HV], [HV₂] and [HW] are not proved.
- [x] H16c. The annulus integral of (U10): `integral_inv_sq_annulus`: for `0 < r₁ ≤ r₂`,
  `∫ w in {w : ℂ | r₁ ≤ ‖w‖ ∧ ‖w‖ < r₂}, (‖w‖ ^ 2)⁻¹ = 2 * π * Real.log (r₂ / r₁)` (polar coordinates:
  Mathlib's `Complex.polarCoord` and `Complex.integral_comp_polarCoord_symm`, then
  `∫ ρ in r₁..r₂, ρ⁻¹ = Real.log (r₂ / r₁)` as in E2). File `BLTAudit/AnnulusIntegral.lean`.
  - Done 2026-11-30 01:19 UTC at 5c56b32: `integral_inv_sq_annulus`, `polar_annulus_integrand`, `annulusBox_subset_target`, `measurableSet_annulus`, `integrableOn_inv_sq_annulus` (verified 453/453). Proved as stated, for `0 < r₁ ≤ r₂` (for `r₁ = r₂` both sides are `0`), with the zero `z₀` of (U10) moved to `0` as in G4. The proof applies Mathlib's `Complex.integral_comp_polarCoord_symm` to the indicator of the annulus (`polar_annulus_integrand`: on the target `(0, ∞) × (−π, π)` of `polarCoord`, `ρ` times that indicator at `ρ e^{iθ}` is the indicator of the box `[r₁, r₂) × (−π, π)` applied to `ρ⁻¹`), then `MeasureTheory.setIntegral_prod_mul` on the box and Mathlib's `integral_inv_of_pos`; nothing of E2 is used, and the file imports only the shared definitions. Extra: `integrableOn_inv_sq_annulus` (for `0 < r₁` and any `r₂`, `w ↦ (‖w‖²)⁻¹` is integrable on the annulus). Not proved here: any comparison of the lattice sum with this integral (the null overlaps of the grid squares, the strips at the two circles), which is H16d; so (U10), (3.3), [HV] and [HV₂] are still not proved.
- [x] H16d. What is left of H16: the squares of distinct grid points overlap only in null sets, and
  their union over `4h ≤ r < R` differs from the annulus only in strips of width `O(h)` at the two
  circles, which gives (U10) from H16b and H16c; (U8) and (U9) for the model phase `V`; then
  `vortex_grid_sum`. Too large for one file: split it when it is reached.
  File `BLTAudit/VortexLatticeSum.lean`. (split into H16da, H16db, H16dc, H16dd, H16de, H16df, H16dg)
  - Split 2026-11-30 by the hourly task, as the item itself asks. H16da and H16db compare the union of the grid squares with the annulus (null overlaps; the strips), H16dc is (U10), H16dd is (U8) and (U9) at one site, H16de has the two shell sums that H16b does not give, H16df is the unmagnetized model sum, and H16dg is `vortex_grid_sum` with the magnetic factor and the gauge of `zakExt`. Notation of all seven: `h = 1/d`, `ρ p = ‖gridPt p.1 p.2 − zakZeroPt‖` and `Q p = gridSquare (gridPt p.1 p.2 − zakZeroPt) (1/d)` for a grid index `p : ZMod d × ZMod d` (`gridPt` of H16a, `gridSquare` of G4); no statement needs `d` odd. Numerical check of the statements before the split, with these exact definitions, at `d = 25, 37, 45, 101, 301, 1001` and those of `R = 6/d, 9/d, 0.1, 0.25` with `6/d ≤ R ≤ 1/4`: `∑ h²/ρ² − 2π log (R d / 4)` lies in `[−0.19, −0.10]` (H16dc); the model edge sum minus `2π log (R d / 4)` lies in `[−0.17, −0.06]` (H16df) and, with the magnetic factor, in `[−0.13, 0.75]` (H16dg); `∑ h³/ρ³ ≤ 1.52` and `∑ h²/ρ ≤ 3.50` (H16de); on random samples the two quotients of H16dd are at most `0.87` (bound `4`) and `1.71` (bound `8`). The split itself proves nothing; `vortex_grid_sum` is still not stated or proved anywhere.
  - Done 2026-12-03 04:30 UTC (interactive session): every sub-item (H16da, H16db, H16dc, H16dd, H16de, H16df, H16dg) is ticked, so this item is complete. Its statement is the conjunction of theirs, with the qualifications recorded in their Done notes. No new Lean file.
- [x] H16da. Null overlaps of the grid squares (§3.2, before (U10)): `setIntegral_biUnion_gridSquare`:
  for a finset `S` of grid indices and `f : ℂ → ℝ` integrable on `Q p` for every `p ∈ S`,
  `∫ w in ⋃ p ∈ S, Q p, f w = ∑ p ∈ S, ∫ w in Q p, f w`. Steps: `volume_gridSquare_inter_eq_zero`: for
  `0 < h` and `z z' : ℂ` with `h ≤ |z.re − z'.re| ∨ h ≤ |z.im − z'.im|`,
  `volume (gridSquare z h ∩ gridSquare z' h) = 0` (the intersection lies in one line `w.re = c` or
  `w.im = c`, the preimage under `Complex.measurableEquivRealProd` of `{c} ×ˢ univ` or `univ ×ˢ {c}`,
  a null set by `Measure.prod_prod` and `Real.volume_singleton`); `gridPt_sep`: for `p ≠ p'`, the real
  parts or the imaginary parts of `gridPt p.1 p.2` and `gridPt p'.1 p'.2` differ by at least `1/d`
  (they are `(−q).val / d` and `−r.val / d`, and distinct naturals differ by at least `1`);
  `setIntegral_biUnion_of_null_inter`: the same additivity for any finite family of measurable sets
  with pairwise null intersections (induction on the finset with Mathlib's
  `MeasureTheory.integral_union_ae`). File `BLTAudit/GridSquareUnion.lean`.
  - Done 2026-11-30 04:29 UTC at 73c9ad0: `setIntegral_biUnion_gridSquare`, `volume_gridSquare_inter_eq_zero`, `gridPt_sep`, `setIntegral_biUnion_of_null_inter`, `volume_gridCell_inter_eq_zero`, `gridPt_re`, `gridPt_im`, `one_le_abs_natCast_sub`, `mem_reImBox`, `volume_reImBox`, `volume_reImBox_re_eq_zero`, `volume_reImBox_im_eq_zero`, `setIntegral_biUnion_gridSquare_inv_sq` (verified 466/466). Proved as stated, for every `d ≥ 1` (oddness of `d` is not used). `volume_gridSquare_inter_eq_zero` holds for every real `h` (the item asks `0 < h`; no sign condition is needed). The null set is a degenerate closed box `[c, c] × [a, b]` (`volume_reImBox`, from Mathlib's `Real.volume_Icc` as in `volume_gridSquare` of G4) in place of the line `{c} ×ˢ univ` of the item, and the induction uses Mathlib's `MeasureTheory.setIntegral_union₀` (`MeasureTheory.integral_union_ae`, the name in the item, is not in Mathlib v4.35.0). `volume_gridCell_inter_eq_zero` is `volume (Q p ∩ Q p') = 0` for `p ≠ p'`. Extra: `setIntegral_biUnion_gridSquare_inv_sq`, the case `f w = (‖w‖ ^ 2)⁻¹` for a finset of grid indices with `4/d ≤ ρ p`, where the integrability on each square is `integrableOn_inv_sq_cell` of G4: the form in which H16dc uses the step. Not proved here: which points the union of the squares contains (the strips, H16db), and any comparison of the lattice sum with the annulus integral; so (U10), (3.3), [HV] and [HV₂] are still not proved.
  - 2026-11-30 04:36 UTC: the CI run on the tick commit c54cc73 stopped before `lake build` (the runner could not resolve `releases.lean-lang.org`, so the Lean toolchain was not installed); the audit then reported 0 of 466 theorems and CI committed a FAIL status at e20dc44. No Lean file changed after the passing build at 73c9ad0 (466/466). The commit of this note makes CI run again.
- [x] H16db. The strips at the two circles (§3.2, before (U10)): `annulus_subset_biUnion_gridSquare`
  and `biUnion_gridSquare_subset_annulus`: with `annulusSites d R` the finset of the grid indices `p`
  with `4/d ≤ ρ p ∧ ρ p < R` (a definition of this file, with `mem_annulusSites`):
  `{w | 5/d ≤ ‖w‖ ∧ ‖w‖ < R − 1/d} ⊆ ⋃ p ∈ annulusSites d R, Q p` for `3 ≤ d` and `R ≤ 1/4`, and
  `⋃ p ∈ annulusSites d R, Q p ⊆ {w | 3/d ≤ ‖w‖ ∧ ‖w‖ < R + 1/d}`. The second is
  `gridSquare_subset_closedBall` of G4 and the triangle inequality. The first also needs
  `exists_gridSquare_mem`: for `3 ≤ d` and `‖w‖ ≤ 1/4` there is `p` with `w ∈ Q p` (take
  `(−p.1).val = ⌊(w.re + 1/2) d + 1/2⌋₊` and `p.2.val = ⌊(1/2 − w.im) d + 1/2⌋₊`, both `< d`; the centre
  of `Q p` is `((−p.1).val / d − 1/2) + (1/2 − p.2.val / d) i`). File `BLTAudit/GridSquareCover.lean`.
  - Done 2026-11-30 05:28 UTC at 55d9b88: `annulus_subset_biUnion_gridSquare`, `biUnion_gridSquare_subset_annulus`, `exists_gridSquare_mem`, `mem_annulusSites`, `exists_nat_div_near`, `gridPt_sub_zakZeroPt_re`, `gridPt_sub_zakZeroPt_im`, `zakZeroPt_re`, `zakZeroPt_im` (verified 475/475). Proved as stated: the first inclusion for `3 ≤ d` and `R ≤ 1/4`, the second for every `d ≥ 1` and every real `R` (oddness of `d` is not used). `annulusSites d R` is the filter of all grid indices by `4/d ≤ ρ p ∧ ρ p < R`. `exists_nat_div_near` is the rounding step of `exists_gridSquare_mem`: for `3 ≤ n` and `t ∈ [1/4, 3/4]` the natural number `a = ⌊t n + 1/2⌋₊` has `a < n` and `|t − a/n| ≤ 1/(2n)`; it is used with `t = w.re + 1/2` and `t = 1/2 − w.im`, and `gridPt_sub_zakZeroPt_re`, `gridPt_sub_zakZeroPt_im` give the centre of `Q p`. Numerical check before the proof, with these exact definitions: 117000 random points with `‖w‖ ≤ 1/4` at `3 ≤ d ≤ 39` and `d = 101, 300` lie in the square that the proof names, and both inclusions hold on random samples at `d = 3, 4, 5, 7, 12, 25, 37, 101` and those of `R = 6/d, 9/d, 0.1, 0.2, 0.25` with `R ≤ 1/4`. Not proved here: any integral or sum; the comparison of the lattice sum with the annulus integral is H16dc, so (U10), (3.3), [HV] and [HV₂] are still not proved.
- [x] H16dc. The singular Riemann sum (U10): `sum_annulusSites_inv_sq`: for `6/d ≤ R` and `R ≤ 1/4`,
  `|∑ p ∈ annulusSites d R, h ^ 2 / ρ p ^ 2 − 2π log (R d / 4)| ≤ 50 + 2π log 2` (`R d / 4 = R/(4h)`).
  Proof: the cell errors `|∫ w in Q p, (‖w‖²)⁻¹ − h² / ρ p ²|` sum to at most `50`
  (`sum_gridPt_annulus_cell_error_le` of H16b with `K = d`, since `ρ p < 1 ≤ 2 ^ d * (4/d)`); the sum
  of the integrals is the integral over the union (H16da); by H16db and Mathlib's
  `MeasureTheory.setIntegral_mono_set` that integral lies between the integrals over
  `5/d ≤ ‖w‖ < R − 1/d` and over `3/d ≤ ‖w‖ < R + 1/d`, which are `2π log ((R − h)/(5h))` and
  `2π log ((R + h)/(3h))` (`integral_inv_sq_annulus`, `integrableOn_inv_sq_annulus` of H16c); both are
  within `2π log 2` of `2π log (R/(4h))`, because `4 (R + h) ≤ 6 R` and `5 R ≤ 8 (R − h)`.
  File `BLTAudit/SingularRiemannSum.lean`.
  - Done 2026-11-30 06:32 UTC at 1883fa4: `sum_annulusSites_inv_sq`, `sum_setIntegral_annulusSites_bounds`, `annulus_log_bounds`, `annulusSites_dyadic`, `setIntegral_inv_sq_mono`, `abs_sum_sub_le_of_cells`, `natCast_le_two_pow` (verified 482/482). Proved as stated, for `6/d ≤ R` and `R ≤ 1/4` (together they force `24 ≤ d`; oddness of `d` is not used), with `h ^ 2 / ρ p ^ 2` written `(1 / d) ^ 2 / ‖gridPt p.1 p.2 − zakZeroPt‖ ^ 2`. `sum_setIntegral_annulusSites_bounds` is the middle step: `2π log ((R − h)/(5h)) ≤ ∑ p ∈ annulusSites d R, ∫ w in Q p, (‖w‖²)⁻¹ ≤ 2π log ((R + h)/(3h))` (H16da for the union, H16db for the two inclusions, `integral_inv_sq_annulus` and `integrableOn_inv_sq_annulus` of H16c for the two annuli); `annulus_log_bounds` (needs only `6/d ≤ R`) puts both ends within `2π log 2` of `2π log (R d / 4)`, and `abs_sum_sub_le_of_cells` adds the cell errors. H16b is used with `K = d` through `annulusSites_dyadic`: `ρ p < R ≤ 4 ≤ 2 ^ d * (4/d)` from `natCast_le_two_pow` (`d ≤ 2 ^ d`), so `norm_gridPt_sub_lt_one` of H17 is not needed. The monotonicity step `setIntegral_inv_sq_mono` (`∫ w in s, (‖w‖²)⁻¹ ≤ ∫ w in t, (‖w‖²)⁻¹` for `s ⊆ t`, integrable on `t`) tries Mathlib's `MeasureTheory.setIntegral_mono_set`, the name in the item, first, with `MeasureTheory.integral_mono_measure` as a fallback. The constant `50 + 2π log 2` is not optimized (the numerical check under H16d gives a difference in `[−0.19, −0.10]`). Not proved here: (U7)–(U9), the unmagnetized model sum (H16df) and `vortex_grid_sum` (H16dg), so (3.3), [HV] and [HV₂] are still not proved.
- [x] H16dd. (U8) and (U9) for the model phase at one site: `vortex_edge_pair`: for `0 < h` and
  `z : ℂ` with `4 * h ≤ ‖z‖`,
  `|‖ph (z − h) − ph z‖ ^ 2 + ‖ph (z − h * I) − ph z‖ ^ 2 − h ^ 2 / ‖z‖ ^ 2| ≤ 8 * h ^ 3 / ‖z‖ ^ 3`
  (`z` stands for `gridPt − z₀`, and `z − h`, `z − h i` are its two forward neighbours, H16df). From
  `sq_norm_ph_one_add_sub_one`: for `‖w‖ ≤ 1/4`, `|‖ph (1 + w) − 1‖ ^ 2 − w.im ^ 2| ≤ 4 * ‖w‖ ^ 3` (with
  `n = ‖1 + w‖`, `a = w.re`, `b = w.im`: `‖ph (1 + w) − 1‖² = 2 − 2 (1 + a)/n = 2 b² / (n (n + 1 + a))`,
  `n (n + 1 + a) ≥ 9/8` and `|2 − n (n + 1 + a)| ≤ (9/2) ‖w‖`), applied to `w = −h/z` and to `i w` with
  `ph_mul` of H11: this is (U8) for the two edges, `h |∂_j V|` being `|Im (η/z)|` for the edge `η`.
  Then `(Im w)² + (Im (i w))² = ‖w‖² = h² / ‖z‖²`, which is (U9). File `BLTAudit/VortexEdgeTaylor.lean`.
  - Done 2026-11-30 11:31 UTC at 425f0da: `vortex_edge_pair`, `sq_norm_ph_one_add_sub_one`, `abs_sub_sq_le_of_ph`, `abs_sub_le_of_mul_eq`, `norm_ph_mul_one_add_sub`, `sq_norm_sub_ofReal_norm`, `norm_ph_sub_one_mul`, `ph_mul_norm` (verified 490/490). Proved as stated, with the constants `4` and `8` of the item; `z − h` and `z − h * I` are written `z - (h : ℂ)` and `z - (h : ℂ) * Complex.I`. With `w = −h/z` the second edge uses `w * I` in place of `i w`, and `(w * I).im = w.re`. No division enters the identity: `norm_ph_sub_one_mul` (`‖ph u − 1‖ * ‖u‖ = ‖u − ‖u‖‖` for `u ≠ 0`, from `ph_mul_norm`: `ph u * ‖u‖ = u`) and `sq_norm_sub_ofReal_norm` (`‖u − ‖u‖‖² = 2 ‖u‖² − 2 ‖u‖ Re u`) give `X n² = 2 n² − 2 n (1 + a)` for `X = ‖ph (1 + w) − 1‖²`, and `abs_sub_sq_le_of_ph` is the real arithmetic of the item (`X · n (n + 1 + a) = 2 b²`, `n (n + 1 + a) ≥ 9/8`, `|2 − n (n + 1 + a)| ≤ (9/2) ‖w‖`), with `abs_sub_le_of_mul_eq` for the last step. `norm_ph_mul_one_add_sub` is `‖ph (z (1 + w)) − ph z‖ = ‖ph (1 + w) − 1‖` for `z ≠ 0` (`ph_mul` of H11, `norm_ph` of H1). Numerical check before the proof, on 400000 random samples: `|‖ph (1 + w) − 1‖² − (Im w)²| ≤ 0.22 · 4 ‖w‖³` and the left side of `vortex_edge_pair` is at most `0.22 · 8 h³ / ‖z‖³` (the constants are not optimized). Not proved here: that the two forward neighbours of a grid point are `z − h` and `z − h i` (H16df), any sum over sites, the magnetic factor and the gauge of `zakExt` (H16dg); so (U7), (3.3), [HV] and [HV₂] are still not proved.
- [x] H16de. The two shell sums that H16b does not give: `sum_gridPt_annulus_cube_le`: for `K` and
  `S` as in H16b (`4/d ≤ ρ p ∧ ρ p < 2 ^ K * (4/d)` on `S`), `∑ p ∈ S, h ^ 3 / ρ p ^ 3 ≤ 25 / 2` (one
  shell of radius `σ = 2 ^ k * (4/d)` gives `25 (σ d)² h³ / σ³ = (25/4) / 2 ^ k` by `sum_gridPt_shell_le`
  of H16a; then `sum_le_sum_range_of_dyadic` and `sum_range_div_two_pow_le` of H16b): the sum of (U8).
  And `sum_gridPt_inv_le`: for a finset `S` of grid indices with `4/d ≤ ρ p` on `S`,
  `∑ p ∈ S, h ^ 2 / ρ p ≤ 100` (one shell gives `25 (σ d)² h² / σ = 100 * 2 ^ k / d`; take
  `K = Nat.log 2 d`, so that `2 ^ K ≤ d < 2 ^ (K + 1)`, hence `ρ p < 1 < 2 ^ K * (4/d)` by
  `norm_gridPt_sub_lt_one` of H17 and `∑ k < K, 100 * 2 ^ k / d ≤ 100`): the paper's "`C ρ_k`, and
  `∑ ρ_k = O(R)`" after (U7), needed for the magnetic factor in H16dg.
  File `BLTAudit/VortexShellSums.lean`.
  - Done 2026-11-30 13:24 UTC at 8f74928: `sum_gridPt_annulus_cube_le`, `sum_gridPt_inv_le`, `shell_cube_const_eq`, `shell_inv_const_eq`, `shell_radius_mul_eq`, `sum_range_quarter_div_two_pow_le`, `sum_range_mul_two_pow` (verified 497/497). Proved as stated, with the constants `25/2` and `100` of the item, for every `d ≥ 1` (oddness of `d` is not used) and uniformly in `K` and `S`; `h ^ 3 / ρ p ^ 3` and `h ^ 2 / ρ p` are written `(1 / d) ^ 3 / ‖gridPt p.1 p.2 - zakZeroPt‖ ^ 3` and `(1 / d) ^ 2 / ‖gridPt p.1 p.2 - zakZeroPt‖`. Both sums use `sum_gridPt_shell_le` of H16a on the shell of radius `σ = 2 ^ k * (4/d)` and `sum_le_sum_range_of_dyadic` of H16b. `shell_cube_const_eq` and `shell_inv_const_eq` are the two shell constants, `25 (σ d)² h³ / σ³ = (1/4) · 25 / 2 ^ k` and `25 (σ d)² h² / σ = (100/d) · 2 ^ k`, proved for real `t ≠ 0`, `D ≠ 0` in place of `2 ^ k`, `d` with `div_eq_iff` and `ring` (`shell_radius_mul_eq`: `σ d = 4 · 2 ^ k`); `sum_range_quarter_div_two_pow_le` is `sum_range_div_two_pow_le` of H16b divided by `4`, and `sum_range_mul_two_pow` is `∑ k < K, c * 2 ^ k = c * (2 ^ K − 1)`. `sum_gridPt_inv_le` takes `K = Nat.log 2 d` as the item says (`2 ^ K ≤ d < 2 ^ (K + 1)`, `norm_gridPt_sub_lt_one` of H17), so it holds for every finite set of grid indices with `4/d ≤ ρ p`, with no outer radius. The constants are not optimized (the numerical check under H16d gives `1.52` and `3.50`). Not proved here: (U7), anything about the edges of the grid, the unmagnetized model sum (H16df) and the magnetic factor with `vortex_grid_sum` (H16dg); so (3.3), [HV] and [HV₂] are still not proved.
- [x] H16df. The unmagnetized model sum (§3.2, "the unmagnetized V-edge energy"): `vortex_model_sum`:
  with `vortexPhase d q r = ph (gridPt q r − zakZeroPt)` (the model phase `V` of (U6) on the grid, a
  definition of this file), for `6/d ≤ R` and `R ≤ 1/4`, the sum over `p ∈ annulusSites d R` of
  `‖vortexPhase d p.1 (p.2 + 1) − vortexPhase d p.1 p.2‖ ^ 2 + ‖vortexPhase d (p.1 + 1) p.2 − vortexPhase d p.1 p.2‖ ^ 2`
  differs from `2π log (R d / 4)` by at most `150 + 2π log 2`. Steps: `gridPt_add_one_fst`
  (`gridPt (q + 1) r = gridPt q r − 1/d` for `q ≠ 0`), `gridPt_add_one_snd`
  (`gridPt q (r + 1) = gridPt q r − (1/d) i` for `r.val + 1 < d`), `annulus_site_interior` (for `5 ≤ d`
  and `‖gridPt q r − zakZeroPt‖ ≤ 1/4`: `q ≠ 0`, `q.val + 1 < d` and `r.val + 1 < d`, from
  `abs_val_sub_le_of_gridPt` of H16a); then H16dd at every site, `sum_gridPt_annulus_cube_le` of H16de
  with `K = d` (the errors total at most `8 * 25/2 = 100`) and H16dc.
  File `BLTAudit/VortexModelSum.lean`.
  - Done 2026-11-30 15:48 UTC at 0e247db: `vortex_model_sum`, `vortex_site_error`, `annulus_site_interior`, `gridPt_add_one_fst`, `gridPt_add_one_snd`, `val_add_val_neg`, `val_neg_add_one`, `abs_sum_sub_le_of_sites` (verified 505/505). Proved as stated, with the constant `150 + 2π log 2` of the item, for `6/d ≤ R` and `R ≤ 1/4` (together they force `24 ≤ d`; oddness of `d` is not used). `vortexPhase d q r = ph (gridPt q r - zakZeroPt)` is a definition of this file, and `1/d` in the two neighbour identities is written `((1 / (d : ℝ) : ℝ) : ℂ)`, the form of `vortex_edge_pair` (H16dd) at `h = 1/d`. `gridPt_add_one_fst` rests on `val_neg_add_one` (`(−(q + 1)).val + 1 = (−q).val` for `q ≠ 0`), and `annulus_site_interior` gets `q.val + 1 < d` from `val_add_val_neg` (`q.val + (−q).val = d` for `q ≠ 0`); both are proved directly from Mathlib's `ZMod.val_add`, `ZMod.val_add_of_lt` and `ZMod.natCast_self`. `vortex_site_error` is H16dd at one site of the grid: for `5 ≤ d` and `4/d ≤ ρ ≤ 1/4` the two forward edge terms of `vortexPhase` differ from `h² / ρ²` by at most `8 h³ / ρ³`. `abs_sum_sub_le_of_sites` adds up: `sum_gridPt_annulus_cube_le` of H16de with `K = d` (through `annulusSites_dyadic` of H16dc) bounds the site errors by `8 · 25/2 = 100`, and `sum_annulusSites_inv_sq` (H16dc) gives `50 + 2π log 2`. Numerical check before the proof, with these exact definitions, at `d = 24, 25, 37, 45, 100, 101, 301, 1001` and those of `R = 6/d, 9/d, 0.1, 0.2, 0.25` with `6/d ≤ R ≤ 1/4`: the sum minus `2π log (R d / 4)` lies in `[−0.17, −0.06]` at the odd `d` and in `[0.11, 0.23]` at the even `d = 24, 100`; every site of the annulus has `q ≠ 0`, `q.val + 1 < d` and `r.val + 1 < d`; and the site error is at most `0.22 · 8 h³ / ρ³`. The constant is not optimized. Not proved here: the magnetic factor and the gauge of `zakExt`, hence `vortex_grid_sum` (H16dg); the comparison of the Gaussian phase with `V` in (U7); so (3.3), [HV] and [HV₂] are still not proved.
- [x] H16dg. `vortex_grid_sum`, the statement of H16: for `6/d ≤ R` and `R ≤ 1/4`, the terms of
  `zakEnergy d (zakExt d (vortexPhase d))` at the sites of the annulus, that is the sum over
  `p ∈ annulusSites d R` of `‖ζ (a, b + 1) − ζ (a, b)‖ ^ 2 + ‖mag d b * ζ (a + 1, b) − ζ (a, b)‖ ^ 2` with
  `ζ = zakExt d (vortexPhase d)`, `a = (p.1.val : ℤ)`, `b = (p.2.val : ℤ)`, differ from
  `2π log (R d / 4)` by at most `150 + 2π log 2 + 800 π + 4 π²`. Steps: `zakExt_vortexPhase_site`
  (`zakExt_of_lt` of H4 at `(a, b)`, `(a, b + 1)` and `(a + 1, b)`: no seam is met, by
  `annulus_site_interior` of H16df); `norm_mag_sub_one_le` (`‖mag d b − 1‖ ≤ 2π/d` for `0 ≤ b < d`);
  `abs_sq_norm_mul_sub_le` (`|‖m * x − y‖² − ‖x − y‖²| ≤ ‖m − 1‖ * (2 * ‖x − y‖ + ‖m − 1‖)` for `‖x‖ ≤ 1`);
  `‖ph (z − h) − ph z‖ ≤ 2h / ‖z‖` (`norm_ph_sub_ph_le` of H11). So the magnetic factor changes one site
  by at most `8π h² / ρ p + 4π² h²`; `sum_gridPt_inv_le` of H16de, the count of at most `d²` sites and
  H16df finish. The annulus is `4h ≤ ρ p < R` as in the paper, not `≤ R`. This is (U8)–(U10) for the
  model phase with the magnetic part of (U7); the comparison of the Gaussian phase with `V` in (U7),
  the core sites and the sites outside the disk are not part of H16.
  File `BLTAudit/VortexLatticeSum.lean`.
  - Done 2026-11-30 21:21 UTC at 89fbfef: `vortex_grid_sum`, `vortex_magnetic_site`, `vortexPhase_edge_q_le`, `norm_mag_sub_one_le`, `abs_sq_norm_mul_sub_le`, `zakExt_site`, `card_annulusSites_le`, `abs_sum_sub_le_of_magnetic` (verified 513/513). Proved as stated, with the constant `150 + 2π log 2 + 800 π + 4 π²` of the item, for `6/d ≤ R` and `R ≤ 1/4` (oddness of `d` is not used); `a` and `b` are written `(p.1.val : ℤ)` and `(p.2.val : ℤ)`. `zakExt_site` is the step `zakExt_vortexPhase_site` of the item, for any array `u`: for `q.val + 1 < d` and `r.val + 1 < d`, `zakExt d u` at `(a, b)`, `(a, b + 1)` and `(a + 1, b)` is `u q r`, `u q (r + 1)` and `u (q + 1) r` (`zakExt_of_lt` of H4). `norm_mag_sub_one_le` (`‖mag d b − 1‖ ≤ 2π/d` for `b < d`) comes from Mathlib's `Real.norm_exp_I_mul_ofReal_sub_one_le`; `abs_sq_norm_mul_sub_le` is the step of the item with the same right side; `vortexPhase_edge_q_le` is `‖V (q + 1) r − V q r‖ ≤ 2h / ρ` from `norm_ph_sub_ph_le` of H11 and `gridPt_add_one_fst` of H16df; `vortex_magnetic_site` bounds the change at one site by `8π h² / ρ + 4π² h²`; `card_annulusSites_le` is the count `#(annulusSites d R) ≤ d²`; `abs_sum_sub_le_of_magnetic` is the bookkeeping (`8π · 100` from `sum_gridPt_inv_le` of H16de, `4π² h² · d²`, and `150 + 2π log 2` from `vortex_model_sum` of H16df). Numerical check before the proof, with these exact definitions, at `d = 24, 25, 37, 45, 100, 101, 301` and those of `R = 6/d, 9/d, 0.1, 0.2, 0.25` with `6/d ≤ R ≤ 1/4`: the sum minus `2π log (R d / 4)` lies in `[−0.13, 0.74]` at the odd `d` and in `[0.12, 1.01]` at the even `d = 24, 100`, and every site error is at most `0.25` times the bound of `vortex_magnetic_site`. The constant is not optimized. With H16da–H16dg the statement of H16 is proved for the model phase `V`. Not proved here: the comparison of the Gaussian phase with `V` in (U7), the core sites `ρ < 4h`, the sites with `ρ ≥ R` and the seam edges of the square; so (3.3), [HV], [HV₂] and [HW] are still not proved.
- [x] H17. [HW] from [HA], [HZ] and a pointwise phase bound with the `1/r` profile: state
  [HWpt] `‖ph (zak g_d q r) − u₀ U q r‖ ≤ K h² / dist(grid point, z₀)` and prove
  `phase_l2_of_pointwise : [HWpt] → [HW]` from the dyadic count `∑_{grid} h²/dist² ≤ C log d` (the same
  shell count as H16). File `BLTAudit/PhaseL2FromPointwise.lean`.
  - Done 2026-11-29 23:54 UTC at 8c34e0d: `phase_l2_of_pointwise`, `transferHyp_of_pointwise`, `sum_gridPt_inv_sq_le_log`, `sum_gridPt_inv_sq_le`, `natLog_mul_log_two_le`, `inv_sq_gridPt_le_four`, `one_div_two_mul_le_norm_gridPt`, `norm_gridPt_sub_lt_one` (verified 448/448). Proved as stated, with the constant `698 K²` in [HW]. [HWpt] is the definition `PointwisePhaseHyp K` of this file, used only as a hypothesis: for large odd `d` a unimodular `u₀` with `‖ph (zak g_d q r) − u₀ · gaussPhase d q r‖ ≤ K h² / ‖gridPt q r − z₀‖` (`gridPt` and `z₀ = zakZeroPt` of H16a). The dyadic count is `∑_{q,r} h² / ‖gridPt q r − z₀‖² ≤ 324 + 25 log₂ d ≤ 698 log d` for odd `d ≥ 2`: at most 81 sites lie within `4h` (`card_gridPt_core_le` of H16a), each term is at most `4` because `‖gridPt − z₀‖ ≥ 1/(2d)` on the odd grid (H9), and the rest lies in `log₂ d` dyadic shells (`sum_gridPt_annulus_inv_sq_le` of H16b), since every grid point is within `1` of `z₀`. Neither [HA] nor [HZ] is used, although the item names them. `transferHyp_of_pointwise` is extra: [HV₂] and [HWpt] give `TransferHyp C₁ (698 K²)`, the input of `main_odd_reduced` (H14), so along odd `d` Theorem 1.1 for `f_d` follows from [HZ], [HA], [HV₂], [HWpt] and [HLζ]; none of these is proved, and [HWpt] (the pointwise transfer (U12)) is new. Written in an interactive session, not by the hourly task.

## I. Toward [HV₂] and [HL]: the Gaussian phase array, and bookkeeping of §4.2–§4.3

Added 2026-11-30 by the hourly task (no unticked item was left). [HV₂] is the two-sided (3.3) for
`zakEnergy d (zakExt d (gaussPhase d))`; H16 proved its main term for the model phase `V`. I1–I4 take
the Gaussian phase `U = gaussPhase d` through the regions of the proof of (U4): the core `ρ ≤ 4h`, the
annulus `4h ≤ ρ < R`, and the sites with `ρ ≥ R` away from the seams. I5 adds three arithmetic steps of
§4.2–§4.3. Notation as in H16d: `h = 1/d`, `z₀ = zakZeroPt`, `ρ p = ‖gridPt p.1 p.2 − z₀‖`, and "the two
edge terms of `zakEnergy d ζ` at `p`" are
`‖ζ (a, b + 1) − ζ (a, b)‖ ^ 2 + ‖mag d b * ζ (a + 1, b) − ζ (a, b)‖ ^ 2` with `a = (p.1.val : ℤ)` and
`b = (p.2.val : ℤ)`. None of these items proves [HV₂], [HU] or [HL].

- [x] I1. The core sites (§3.2, "only O(1) sites with r < 4h"): `core_sites_sum_le`: for any
  `ζ : ℤ × ℤ → ℂ` with `‖ζ p‖ = 1` for all `p`, the two edge terms of `zakEnergy d ζ`, summed over the
  sites with `ρ p ≤ 4/d`, total at most `648` (at most `81` sites by `card_gridPt_core_le` of H16a, and
  each term is at most `4`, using `norm_mag` of B1). File `BLTAudit/VortexCoreSites.lean`.
  - Done 2026-11-30 23:57 UTC at b7a8d0b: `core_sites_sum_le`, `sum_site_terms_le_of_core`, `mem_coreSites`, `site_terms_le_eight`, `sq_norm_sub_le_four` (verified 518/518). Proved as stated, for every `d ≥ 1` (oddness of `d` is not used) and every `ζ` with `‖ζ p‖ = 1` (no gluing is used). `coreSites d`, a definition of this file, is the finset of the sites with `ρ p ≤ 4/d` (closed, so it contains the paper's sites `ρ < 4h`, and with `annulusSites d R` of H16db it covers every site with `ρ < R`); `sum_site_terms_le_of_core` is the bound over any finite set of such sites. Each of the two terms is at most `4` (`sq_norm_sub_le_four`, with `norm_mag` of B1 for the magnetic factor), and `card_gridPt_core_le` of H16a gives at most `81` sites. Not proved here: the sites with `ρ ≥ 4h` for the Gaussian phase (I3, I4) and the seam edges; so (U4), (3.3), [HV₂] and [HU] are still not proved.
- [x] I2. The Gaussian phase is the model phase times a Lipschitz unimodular factor ((U5)–(U6) with the
  gradient bound): with `D = dslope thetaI zakZeroPt` (entire, `D z₀ = θ′(z₀) ≠ 0`),
  `gaussPhase_eq_vortexPhase_mul`: `gaussPhase d q r = vortexPhase d q r * ph (D (gridPt q r))` for all
  `q r` (`ph_gaussZak` and `thetaI_eq_sub_mul_dslope` of H15, `ph_mul` of H11, `vortexPhase` of H16df);
  and `ph_dslope_lipschitz`: there are `ρ₀ > 0` and `L ≥ 0` with `‖ph (D z) − ph (D w)‖ ≤ L ‖z − w‖`
  whenever `‖z − z₀‖ < ρ₀` and `‖w − z₀‖ < ρ₀` (Mathlib's `ContDiffAt.exists_lipschitzOnWith` for `D`,
  which is `ContDiff` as a holomorphic function; `‖D‖ ≥ ‖θ′(z₀)‖ / 2` near `z₀` by
  `norm_sub_le_of_hasDerivAt` of H15; `norm_ph_sub_ph_le` of H11). File `BLTAudit/GaussPhaseFactor.lean`.
  - Done 2026-12-01 01:14 UTC at 79ca178: `gaussPhase_eq_vortexPhase_mul`, `ph_dslope_factor_near_zero`, `ph_dslope_lipschitz` (verified 521/521). Proved as stated. The factorization is exact for every `d ≥ 1` and all `q r` (at a grid point equal to `z₀` both sides are `0`). `ph_dslope_factor_near_zero` is the stronger form that I3 needs: on the disk `‖z − z₀‖ < ρ₀` the factor `ph (D z)` also has modulus `1`. `D` is `ContDiff` by Mathlib's `Differentiable.contDiff` (holomorphic functions), Lipschitz near `z₀` by `ContDiffAt.exists_lipschitzOnWith`, and at least `‖θ′(z₀)‖ / 2` near `z₀` by continuity; `L = 4 K / ‖θ′(z₀)‖` for a Lipschitz constant `K` of `D`, and `ρ₀`, `K`, `L` are not explicit. Not proved here: the edge comparison over the annulus (I3), the sites away from the zero (I4) and the seam edges, so (U4), (U7), (3.3), [HV₂] and [HU] are still not proved.
- [x] I3. The annulus for the Gaussian phase ((U7)–(U10) for `U`): `gauss_annulus_sum`: there are
  `R₀ > 0` and `C` such that for every `d` and `6/d ≤ R ≤ R₀`, the two edge terms of
  `zakEnergy d (zakExt d (gaussPhase d))` summed over `annulusSites d R` differ from `2π log (R d / 4)`
  by at most `C`. Steps: `R₀ = min (1/4) (ρ₀ / 2)` with `ρ₀` and `L` of I2, so that a site and its two
  forward neighbours lie within `ρ₀` of `z₀`; `zakExt_site` of H16dg on both arrays; an edge of `U`
  differs in length from the same edge of `V` by at most `L h` (`‖m a β′ − b β‖` and `‖m a − b‖` differ
  by at most `‖β′ − β‖` when `‖β′‖ = 1` and `‖b‖ ≤ 1`; square with `abs_sq_sub_sq_le` of G5), and an
  edge of `V` is at most `2h / ρ` (`vortexPhase_edge_q_le` of H16dg, the `r`-edge the same way), so a
  site changes by at most `8 L h² / ρ + 4π L h² + 2 L² h²`; then `abs_sum_sub_le_of_magnetic`,
  `card_annulusSites_le` and `vortex_grid_sum` of H16dg and `sum_gridPt_inv_le` of H16de, with `C = 150 + 2π log 2 + 800π + 4π² + 800 L + 4π L + 2 L²`.
  File `BLTAudit/GaussAnnulusSum.lean`.
  - Done 2026-12-01 01:36 UTC at 0e2eef2: `gauss_annulus_sum`, `gauss_site_error`, `vortexPhase_edge_r_le`, `abs_sq_norm_mul_factor_sub_le` (verified 525/525). Proved as stated, with `R₀ = min (1/4) (ρ₀ / 2)` and `C = 150 + 2π log 2 + 800π + 4π² + 800 L + 4π L + 2 L²` for the `ρ₀`, `L` of `ph_dslope_factor_near_zero` (I2), which are not explicit; oddness of `d` is not used. `gauss_site_error` compares the two edge terms of `zakExt d U` and `zakExt d V` at one site with `4h ≤ ρ ≤ 1/4` and `ρ + h < ρ₀` (bound `8 L h² / ρ + (4π L + 2 L²) h²`); the sum then uses `abs_sum_sub_le_of_magnetic`, `card_annulusSites_le` and `vortex_grid_sum` of H16dg and `sum_gridPt_inv_le` of H16de. `abs_sq_norm_mul_factor_sub_le` is the edge comparison of the item, from `abs_sq_sub_sq_le` of G5. Not proved here: the sites with `ρ ≥ R` (I4) and the seam edges, so (U4), (3.3), [HV₂] and [HU] are still not proved.
- [x] I4. The sites outside the disk, away from the seams (§3.2, "on basepoints outside B_R(z₀)"),
  under [HZ]: `gauss_outer_sum_le`: assuming `GaussZeroUnique` (H2), for every `0 < R` there is `C` such
  that for every `d`, the two edge terms of `zakEnergy d (zakExt d (gaussPhase d))` summed over the sites
  with `R ≤ ρ p`, `p.1 ≠ 0` and `p.2.val + 1 < d` total at most `C`. Steps: `ph (gaussZak x y) = ph (θ z)`
  (`ph_gaussZak` of H15); `‖θ z‖ ≥ c ρ / 2^{1/4}` at the sites (`gaussZak_ge_linear` of H7 and
  `gauss x ≤ 2^{1/4}`); a bound `M` for `‖θ′‖` on the closed ball of radius `2` around `z₀`
  (compactness), so each edge of `U` is at most `2^{5/4} M h / (c R)` (`norm_ph_sub_ph_le` of H11 and
  the mean value inequality); the magnetic factor adds at most `2π h` (`norm_mag_sub_one_le` of H16dg);
  at most `d²` sites (`Finset.card_le_univ`, as in `card_annulusSites_le` of H16dg). The seam edges (`p.1 = 0` or `p.2.val + 1 = d`, where the gluing (U1) and the twist
  of `zakExt` enter) are not part of this item. File `BLTAudit/GaussOuterSum.lean`.
  - Done 2026-12-01 02:31 UTC at a5a3dd2: `gauss_outer_sum_le`, `gauss_outer_sum_le_of_sites`, `outer_site_le`, `zakExt_site_succ`, `norm_thetaI_gridPt_ge`, `norm_ph_thetaI_sub_le`, `thetaI_lipschitz_ball`, `gauss_le_two`, `gaussPhase_eq_ph_thetaI`, `norm_gridPt_sub_zakZeroPt_le_two`, `mem_outerSites` (verified 536/536). Proved as stated, with `GaussZeroUnique` (H2) as a hypothesis only; oddness of `d` is not used. `outerSites d R`, a definition of this file, is the finset of the sites with `R ≤ ρ p`, `p.1 ≠ 0` and `p.2.val + 1 < d`; `gauss_outer_sum_le_of_sites` is the same bound over any finite set of such sites. The constant is `C = A² + (A + 2π)²` with `A = 4 M / (c R)`, `c` of `gaussZak_ge_linear` (H7) and `M` a Lipschitz constant of `θ` on the disk `‖z − z₀‖ ≤ 2` (`thetaI_lipschitz_ball`: `deriv θ` is continuous, hence bounded on the compact disk; not explicit). The lower bound used is `‖θ (gridPt q r)‖ ≥ c R / 2` (from `gauss ≤ 2`), weaker than the plan's `c ρ / 2^{1/4}` but enough. `zakExt_site_succ` replaces `zakExt_site` of H16dg here: it needs only `r.val + 1 < d`, so the sites with `q.val + 1 = d` are covered (the `q`-gluing is untwisted). Not proved here: the seam edges (`p.1 = 0` or `p.2.val + 1 = d`), so (U4), (3.3), [HV₂] and [HU] are still not proved.
- [x] I5. Three arithmetic steps of §4.2–§4.3 for [HL]: `one_le_sum_sq_of_sum_eq_one` ((L15): integers
  `Q i` with `∑ i ∈ s, Q i = 1` have `1 ≤ ∑ i ∈ s, Q i ^ 2`, since `Q ≤ Q²` for integers);
  `gauge_link_le` ((L7): for real `r r₀ R` and `0 < d` with `|r − r₀| ≤ R + 2`,
  `|2π (r − r₀) / d²| ≤ 2π (R + 2) / d²`); `gauge_error_le` ((L11): for real `d ≥ 3`, `η = 1 / log d`,
  `R_d = d / √(log d)` and `δ = 2π (R_d + 2) / d²`, `η⁻¹ * d² * δ² ≤ 36 π²`, because
  `η⁻¹ d² δ² = 4π² (1 + 2 √(log d) / d)²` and `√(log d) ≤ d`). The degree lemma (L12) and the ball growth
  are not part of this item. File `BLTAudit/LowerBoundBookkeeping.lean`.
  - Done 2026-12-01 06:27 UTC at db39670: `one_le_sum_sq_of_sum_eq_one`, `gauge_link_le`, `gauge_error_le`, `int_le_sq` (verified 540/540). Proved as stated, as statements about integers and real numbers only; `gauge_error_le` takes `η`, `R_d` and `δ` as variables with their defining equations, for real `d ≥ 3`, and `int_le_sq` is the helper `q ≤ q ^ 2` for `q : ℤ`. Not proved here: that the plaquette integers are the `Q i` of (L15), that the links of (L7) are those of an actual array, the degree lemma (L12), the ball growth (L14)–(L16) and (L19), so [HL] and Theorem 4.1 are still not proved (H3 and H14 keep them as named hypotheses).

## J. [HV₂] from [HZ]: the seam edges and the assembly of (U4); the cellular chain of (L12)

Added 2026-12-01 by the hourly task (no unticked item was left). I1, I3 and I4 bound the two edge
terms of `zakEnergy d (zakExt d (gaussPhase d))` on the core, the annulus and the outer sites away from
the seams. J1 and J2 add the seam sites, J3 writes the Zak energy as a sum over the sites with a cover by
these sets, and J4 assembles them into [HV₂], the field `vortex2` of `TransferHyp` (H14), under [HZ]
alone. J5 is the combinatorial half of the degree lemma (L12): discrete Stokes for any finite set of
plaquettes. Notation as in section I. In a numerical check on 2026-12-01 the seam formulas of J1 and
J2 held for `d = 5, 7, 9`, and `|zakEnergy d (zakExt d (gaussPhase d)) − 2π log d| < 0.06` for
`d = 11, 21, 41, 81`. None of these items proves [HZ], [HU], [HL], Theorem 4.1 or Theorem 1.1.

- [x] J1. The `q`-seam sites (§3.2, "the only seams are identified by the smooth, exact gluing (U1)"),
  under [HZ]: `gauss_qseam_sum_le`: assuming `GaussZeroUnique` (H2), for every `0 < R` there is `C` such
  that for every `d` and every finite set `S` of sites with `R ≤ ρ p`, `p.1 = 0` and `p.2.val + 1 < d`,
  the two edge terms of `zakEnergy d (zakExt d (gaussPhase d))` summed over `S` total at most `C`. Steps:
  for `2 ≤ d`, `gaussPhase d 1 r = ph (θ (gridPt 0 r − h))` (`(−1 : ZMod d).val = d − 1`,
  `gaussZak_add_one_right` of C2 at `y = −1/d`, `ph_gaussZak` of H15), a point within `2` of `z₀`; then
  the bound of `outer_site_le` (I4) goes through with this point in place of `gridPt (q + 1) r`: the
  neighbours by `zakExt_site_succ` (I4) and `gridPt_add_one_snd` (H16df), the edges by
  `gaussPhase_eq_ph_thetaI`, `thetaI_lipschitz_ball`, `norm_ph_thetaI_sub_le` and `norm_thetaI_gridPt_ge`
  of I4 with `gaussZak_ge_linear` of H7, the magnetic factor by `norm_mag_sub_one_le` (H16dg); at most
  `d²` sites. For `d = 1` no site has `p.2.val + 1 < d`. File `BLTAudit/GaussSeamQ.lean`.
  - Done 2026-12-01 17:45 UTC at 49a6e8f: `gauss_qseam_sum_le`, `qseam_site_le`, `gaussPhase_one_eq`, `gridPt_zero_sub`, `neg_one_val_div`, `norm_sub_zakZeroPt_le_two_of_abs` (verified 546/546). Proved as stated, with `GaussZeroUnique` (H2) as a hypothesis only; oddness of `d` is not used. The constant is `C = A² + (A + 2π)²` with `A = 4 M / (c R)`, `c` of `gaussZak_ge_linear` (H7) and `M` of `thetaI_lipschitz_ball` (I4), as in I4, and `d²` bounds the number of sites (there are at most `d`, so the sum is even `O(1/d)`; not stated). `gaussPhase_one_eq` is the seam step: for `2 ≤ d`, `gaussPhase d 1 r = ph (θ (gridPt 0 r − h))`, from `(−1 : ZMod d).val / d = −(1/d) + 1` (`neg_one_val_div`, via `val_add_val_neg` of H16df), `gaussZak_add_one_right` of C2 and `ph_gaussZak` of H15; `norm_sub_zakZeroPt_le_two_of_abs` puts the new point `gridPt 0 r − h` (outside the unit square) in the disk of radius `2` where `θ` is Lipschitz. `qseam_site_le` is `outer_site_le` of I4 with that point in place of `gridPt (q + 1) r`. Not proved here: the `r`-seam sites (J2), the corner `(0, d − 1)` and the assembly (J3, J4), so (U4), (3.3), [HV₂] and [HU] are still not proved.
- [x] J2. The `r`-seam sites, under [HZ]: `gauss_rseam_sum_le`: assuming `GaussZeroUnique`, for every
  `0 < R` there is `C` such that for every `d` and every finite set `S` of sites with `R ≤ ρ p`,
  `p.1 ≠ 0` and `p.2.val + 1 = d`, the two edge terms of `zakEnergy d (zakExt d (gaussPhase d))` summed
  over `S` total at most `C`. Steps: `zakExt d u (q.val, d) = twistFactor d q.val 1 * u q 0` (the
  definition of `zakExt`, H4), and for `u = gaussPhase d` this is `ph (θ (gridPt q r − h i))` with
  `r.val = d − 1` (`gaussZak_add_one_left` of C2 at `x = 0`, `y = (−q).val / d`, where
  `exp (2πi y) = twistFactor d q.val 1` since `(−q).val = d − q.val` for `q ≠ 0` by `ZMod.neg_val`;
  `ph_mul` of H11, `ph_gaussZak` of H15), a point within `2` of `z₀`; the `q`-edge is untwisted
  (`zakExt d u (q.val + 1, r.val) = u (q + 1) r` for every `r`, as in the third part of
  `zakExt_site_succ` of I4, whose proof does not use `r.val + 1 < d`) with
  `gridPt (q + 1) r = gridPt q r − h` (`gridPt_add_one_fst` of H16df); then the two edges as in
  `outer_site_le` of I4. File `BLTAudit/GaussSeamR.lean`.
  - Done 2026-12-01 18:27 UTC at 7fc798d: `gauss_rseam_sum_le`, `rseam_site_le`, `zakExt_gaussPhase_rseam`, `twistFactor_one_eq_exp`, `gridPt_rseam_sub`, `gaussPhase_zero_right`, `zakExt_site_base`, `zakExt_succ_fst`, `ph_of_norm_eq_one` (verified 555/555). Proved as stated, with `GaussZeroUnique` (H2) as a hypothesis only; oddness of `d` is not used, and the constant is that of I4 and J1. `zakExt_gaussPhase_rseam` is the seam step: for `q ≠ 0` and `r.val + 1 = d`, `zakExt d (gaussPhase d) (q.val, r.val + 1) = ph (θ (gridPt q r − h i))`, from `twistFactor d q.val 1 = e^{2πi (−q).val / d}` (`twistFactor_one_eq_exp`, via `val_add_val_neg` of H16df), `gaussZak_add_one_left` of C2 at `x = 0` and `ph_of_norm_eq_one`; `zakExt_succ_fst` is the untwisted `q`-gluing for every `r`, and the new point lies within `2` of `z₀` by `norm_sub_zakZeroPt_le_two_of_abs` of J1. Written in an interactive session. Not proved here: the corner `(0, d − 1)` and the assembly (J3, J4), so (U4), (3.3), [HV₂] and [HU] are still not proved.
- [x] J3. The Zak energy as a sum over the sites, and a cover of the sites: `siteTerms d ζ p` (a
  definition, the two edge terms of `zakEnergy d ζ` at `p`); `zakEnergy_eq_sum_siteTerms`:
  `zakEnergy d ζ = ∑ p : ZMod d × ZMod d, siteTerms d ζ p` (unfold `zakEnergy`, then
  `sum_sum_zmod_eq_sum_range` of A7c read backwards with `zmod_val_natCast_of_lt` of A7b, and
  `Fintype.sum_prod_type'`); `sum_le_add_of_cover`: for `f ≥ 0` on `A ∪ B` and every point of `T` in `A`
  or in `B`, `∑ p ∈ T, f p ≤ ∑ p ∈ A, f p + ∑ p ∈ B, f p` (`Finset.sum_union_inter`,
  `Finset.sum_le_sum_of_subset_of_nonneg`); the finsets `qSeamSites d R` (`R ≤ ρ p`, `p.1 = 0`,
  `p.2.val + 1 < d`), `rSeamSites d R` (`R ≤ ρ p`, `p.1 ≠ 0`, `p.2.val + 1 = d`) and `cornerSites d`
  (`p.1 = 0`, `p.2.val + 1 = d`) with their membership lemmas; `card_cornerSites_le_one`
  (`ZMod.val_injective`); and `site_cover`: for every real `R`, every site lies in `coreSites d` (I1),
  `annulusSites d R` (H16db), `outerSites d R` (I4), `qSeamSites d R`, `rSeamSites d R` or
  `cornerSites d` (`p.2.val + 1 ≤ d` by `ZMod.val_lt`). File `BLTAudit/ZakEnergySites.lean`.
  - Done 2026-12-01 20:25 UTC at dd223e6: `zakEnergy_eq_sum_siteTerms`, `site_cover`, `zakEnergy_le_cover`, `sum_le_add_of_cover`, `sum_union_le_add`, `card_cornerSites_le_one`, `sum_cornerSites_siteTerms_le`, `sum_siteTerms_le_zakEnergy`, `siteTerms_nonneg`, `mem_qSeamSites`, `mem_rSeamSites`, `mem_cornerSites` (verified 592/592). Proved as stated, for every `d` with `NeZero d` and every `ζ` (no unit modulus, no gluing, no oddness); `siteTerms`, `qSeamSites`, `rSeamSites` and `cornerSites` are definitions of this file, and `siteTerms d ζ p` is written exactly as the summands of I1, I3, I4, J1 and J2, so their sums are sums of `siteTerms` by definition. Beyond the item: `zakEnergy_le_cover` bounds `zakEnergy d ζ` by the six partial sums of `siteTerms` over the sets of `site_cover` (from `sum_union_le_add`, the case `T = A ∪ B` of `sum_le_add_of_cover`), `sum_siteTerms_le_zakEnergy` is the lower bound by any set of sites, and `sum_cornerSites_siteTerms_le` bounds the corner by `8` for a unit-modulus `ζ` (`site_terms_le_eight` of I1). Not proved here: the assembly of these bounds into the two-sided (3.3) (J4), so (U4), [HV₂] and [HU] are still not proved.
- [x] J4. [HV₂] from [HZ], the assembly of (U4) for the Gaussian phase array: `vortex2_of_zeroUnique`:
  assuming `GaussZeroUnique`, there are `C₁` and `D` such that
  `|zakEnergy d (zakExt d (gaussPhase d)) − 2π log d| ≤ C₁` for every odd `d ≥ D`, in the form of the
  field `vortex2` of `TransferHyp` (H14); and `transferHyp_of_zeroUnique`: [HZ] and [HWpt]
  (`PointwisePhaseHyp K`, H17) give `TransferHyp C₁ (698 K²)` for some `C₁` (`transferHyp_of_pointwise`
  of H17). Steps: `R₀` and the constant of `gauss_annulus_sum` (I3), `R = R₀` and `D ≥ 6 / R₀`; for odd
  `d` the array is unimodular (`gaussZak_grid_ne_zero` of H2, `norm_ph` of H1, `norm_zakExt` of H4); the
  lower bound from the annulus sites alone (`zakEnergy_eq_sum_siteTerms` of J3, nonnegative terms); the
  upper bound by `site_cover` and `sum_le_add_of_cover` (J3) with `core_sites_sum_le` (I1),
  `gauss_annulus_sum` (I3), `gauss_outer_sum_le_of_sites` (I4), J1, J2, and for the corner
  `site_terms_le_eight` (I1) with `card_cornerSites_le_one` (J3); finally
  `log (R₀ d / 4) = log d + log (R₀ / 4)`. File `BLTAudit/GaussVortexTwoSided.lean`.
  - Done 2026-12-02 02:32 UTC at 9aaae01: `vortex2_of_zeroUnique`, `transferHyp_of_zeroUnique`, `gaussianTrialHyp_of_zeroUnique`, `zakEnergy_gauss_two_sided_of_parts`, `norm_zakExt_gaussPhase` (verified 597/597). Proved as stated, with `GaussZeroUnique` (H2) as a hypothesis only; oddness of `d` enters only through the unit modulus of the array (`norm_zakExt_gaussPhase`). `vortex2_of_zeroUnique` gives `C₁` and `D` with `|zakEnergy d (zakExt d (gaussPhase d)) − 2π log d| ≤ C₁` for every odd `d ≥ D`, with `R = R₀` of I3, `D > 6 / R₀` and `C₁ = 2π |log (R₀ / 4)| + |C_A| + 656 + |C_O| + |C_Q| + |C_R|` (not explicit, since the constants of I3, I4, J1 and J2 are not); `zakEnergy_gauss_two_sided_of_parts` is the bound for one `d` from the annulus, outer and seam partial sums (the core costs at most `648` by I1, the corner at most `8` by J3). Beyond the item: `gaussianTrialHyp_of_zeroUnique`, [HZ] alone gives `GaussianTrialHyp C₁` of H3 (that is, [HV] follows from [HZ]). Not proved here: [HZ] (K2, K3), [HA] (section L), [HW] or [HWpt], and [HLζ] (section M), so [HU], [HL], Theorem 4.1 and Theorem 1.1 are still not proved unconditionally.
- [x] J5. Discrete Stokes for any finite set of plaquettes, the cellular chain `D_C` of the proof of
  Lemma 4.2 (L12): with `χ_D e = if e ∈ D then 1 else 0`, `stokes_cells`: for `bq br : ℤ → ℤ → ℝ` and
  finsets `D E` of `ℤ × ℤ` such that `E` contains `p`, `(p.1, p.2 + 1)` and `(p.1 + 1, p.2)` for every
  `p ∈ D`, `∑ p ∈ D, (bq p.1 p.2 + br (p.1 + 1) p.2 − bq p.1 (p.2 + 1) − br p.1 p.2)` equals
  `∑ e ∈ E, (bq e.1 e.2 * (χ_D e − χ_D (e.1, e.2 − 1)) + br e.1 e.2 * (χ_D (e.1 − 1, e.2) − χ_D e))`
  (each of the four sums rewritten over `E` with `Finset.sum_ite_mem` or `Finset.sum_nbij'`; an edge whose
  two plaquettes are both in `D` or both outside it has coefficient `0`, so only the edges of `∂D` count);
  and `stokes_cells_gauge`: if `aq ar` and integers `N` satisfy (L3) on `D`, the same boundary sum of
  `bq q r = aq q r − gaugeQ d c r`, `br = ar` is `2π ∑ p ∈ D, N p.1 p.2` (`sum_plaquette_gauge` of G3),
  and for a unit-modulus `ζ`, with `aQ d ζ` and `aR ζ`, it is `2π ∑ p ∈ D, plaquetteCharge d ζ p.1 p.2`
  (`plaquetteCharge_spec` of B3). The interpolated map, its degree and the homology of `∂D_C` with the
  circle are not part of this item. File `BLTAudit/CellularStokes.lean`.
  - Done 2026-12-01 18:35 UTC at 807ab8c: `stokes_cells`, `stokes_cells_gauge`, `stokes_cells_zak`, `sum_mul_cellInd_comp`, `cellInd_sub_eq_zero_of_iff`, `cellInd_of_mem`, `cellInd_of_notMem` (verified 562/562). Proved as stated; `χ_D` is the definition `cellInd D` of this file, and the form for a unit-modulus `ζ` is the separate theorem `stokes_cells_zak` (as `stokes_rect_zak` in G3). `sum_mul_cellInd_comp` rewrites `∑ e ∈ E, f e * χ_D (σ e)` as `∑ p ∈ D, f (τ p)` for mutually inverse shifts `σ τ`; `cellInd_sub_eq_zero_of_iff` says that an edge whose two plaquettes are both in `D` or both outside it has coefficient `0`. Drafted by a subagent of an interactive session. Not proved here: the principal-branch identity `b_e = a_e − A′_e`, the good collar, the interpolated map and its degree, so (L12), Lemma 4.2, [HL] and Theorem 4.1 are still not proved.
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/CellularStokes.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.

## K. Removing [HZ]: the zeros of the Gaussian Zak transform

Added 2026-12-01 at the author's request, with his difficulty estimates (8–15 more lemmas for this
branch). Target: `θ z = 0 ↔ z ∈ z₀ + ℤ + ℤ i` for `θ = thetaI = jacobiTheta₂ (·) i` and
`z₀ = zakZeroPt = 1/2 − i/2` (the same lattice coset as `(1 + i)/2 + ℤ + ℤ i`); with
`gaussZeroUnique_iff_theta` (H8) this is [HZ]. Branches K, L and M can run in parallel; within a branch
the items are in order. None of these items is proved yet.

- [x] K1. Theta quasi-periodicity and logarithmic derivative (estimated difficulty: moderate):
  `thetaI_add_one`: `θ (z + 1) = θ z` (Mathlib's `jacobiTheta₂_add_left`); `thetaI_add_I`:
  `θ (z + i) = exp (π − 2πi z) * θ z` (`jacobiTheta₂_add_left'` at `τ = i`); the derivatives
  `deriv θ (z + 1) = deriv θ z` and `deriv θ (z + i) = exp (π − 2πi z) * (deriv θ z − 2πi θ z)`
  (`differentiable_thetaI` of H15, chain rule); `logDeriv_thetaI_add_one` and `logDeriv_thetaI_add_I`
  (`logDeriv θ (z + i) = logDeriv θ z − 2πi` where `θ z ≠ 0`, Mathlib's `logDeriv`); and
  `thetaI_add_int_eq_zero_iff`: `θ (z + m + n i) = 0 ↔ θ z = 0` for integers `m n`.
  File `BLTAudit/ThetaQuasiPeriod.lean`.
  - Done 2026-12-01 18:41 UTC at 961db9d: `thetaI_add_one`, `thetaI_add_I`, `hasDerivAt_thetaI_add_const`, `deriv_thetaI_add_one`, `deriv_thetaI_add_I`, `logDeriv_thetaI_apply`, `logDeriv_thetaI_add_one`, `logDeriv_thetaI_add_I`, `thetaI_add_I_eq_zero_iff`, `thetaI_add_nat`, `thetaI_add_int`, `thetaI_add_nat_mul_I_eq_zero_iff`, `thetaI_add_int_mul_I_eq_zero_iff`, `thetaI_add_int_eq_zero_iff` (verified 576/576). Proved as stated, from Mathlib's `jacobiTheta₂_add_left` and `jacobiTheta₂_add_left'` at `τ = i`, with the factor written `Complex.exp (π − 2π i z)`; `logDeriv θ (z + 1) = logDeriv θ z` needs no hypothesis. Drafted by a subagent of an interactive session. Not proved here: where the zeros of `θ` are (K2) and [HZ] (K3), so nothing toward [HU], [HL] or Theorem 1.1.
- [x] K2. The zeros of `θ` (estimated difficulty: high; split when attempted): `thetaI_eq_zero_iff`:
  `θ z = 0 ↔ ∃ m n : ℤ, z = z₀ + m + n i`. Route of A.3: with `ρ = e^{−π}` and `w = e^{2πi z}`, `θ` is
  the Laurent series `L (w) = ∑ ρ^{r²} w^r` (C1); the product `P (w) = ∏_{k ≥ 1} (1 + ρ^{2k−1} w)(1 + ρ^{2k−1} w⁻¹)`
  converges on `ℂ*`, both satisfy `f (ρ² w) = ρ⁻¹ w⁻¹ f (w)`, comparing Laurent coefficients gives
  `L = P / c₀` with `c₀ > 0`, and the zeros of `P` are those of its factors. Alternative: the argument
  principle on the boundary of a period cell with K1, if Mathlib has it. The zero is simple (`θ′ z₀ ≠ 0`,
  C5 and H6). File `BLTAudit/ThetaZeros.lean`. (split into K2a, K2b, K2c, K2d, K2e, K2f)
  - Split 2026-12-02 by the hourly task (the item asks for a split when attempted). Route: the product of A.3 in the variable `z`, without Laurent series. `P (z) = A (z) A (−z)` with `A (z) = ∏_{k ≥ 0} (1 + ρ^{2k+1} e^{2πiz})`, `ρ = e^{−π}`, has the quasi-periodicity of `θ` (K1) and simple zeros exactly at `z₀ + ℤ + ℤ i`; so `θ / P` extends to an entire function periodic in `1` and `i`, constant by Liouville, and `θ = c P` with `c ≠ 0`. Nothing was attempted and no Lean file was written; `BLTAudit/ThetaZeros.lean` is now the file of K2f. A numerical check on 2026-12-02 gave `|θ (z) − c A (z) A (−z)| < 1e-13` with `c = ∏_{m ≥ 1} (1 − ρ^{2m})` (the Jacobi triple product), and the shift identities of K2b and K2c to within `1e-8`, at three points. The product tools are in Mathlib at the pinned version: `multipliable_one_add_of_summable` and `tprod_one_add_ne_zero_of_summable` (`Mathlib/Analysis/SpecialFunctions/Log/Summable.lean`), `tprod_of_exists_eq_zero`, `tprod_eq_zero_mul'`, `hasProdLocallyUniformlyOn_of_forall_compact`, `Summable.hasProdUniformlyOn_nat_one_add`, `HasProdLocallyUniformlyOn.differentiableOn`, with the worked pattern of `ModularForm.multipliableLocallyUniformlyOn_one_sub_pow`, `ModularForm.differentiableOn_tprod_one_sub_pow` and `ModularForm.eta_tprod_ne_zero` (`Mathlib/NumberTheory/ModularForms/DedekindEta.lean`); `Complex.differentiableOn_dslope` (removable singularities), `Differentiable.apply_eq_apply_of_bounded` (Liouville), `jacobiTheta_eq_jacobiTheta₂` and `norm_jacobiTheta_sub_one_le`.
  - Done 2026-12-03 04:30 UTC (interactive session): every sub-item (K2a, K2b, K2c, K2d, K2e, K2f) is ticked, so this item is complete. Its statement is the conjunction of theirs, with the qualifications recorded in their Done notes. No new Lean file.
- [x] K2a. The half product converges and is entire: with `ρ = Real.exp (−π)`,
  `thetaHalfProd z = ∏' k : ℕ, (1 + ρ ^ (2 k + 1) * cexp (2π i z))` (a definition);
  `multipliable_thetaHalfProd` (for every `z`: `multipliable_one_add_of_summable`, the norms are
  `ρ ‖cexp (2π i z)‖ (ρ²)^k`, a geometric series); and
  `differentiable_thetaHalfProd : Differentiable ℂ thetaHalfProd` (on a compact `K`,
  `‖cexp (2π i z)‖ ≤ M` by continuity, so the terms are dominated by `M ρ^{2k+1}`;
  `hasProdLocallyUniformlyOn_of_forall_compact` on `Set.univ` with
  `Summable.hasProdUniformlyOn_nat_one_add`, then `HasProdLocallyUniformlyOn.differentiableOn`, as
  Mathlib's `ModularForm.multipliableLocallyUniformlyOn_one_sub_pow` and
  `ModularForm.differentiableOn_tprod_one_sub_pow` do for `∏ (1 − q^{n+1})`). File
  `BLTAudit/ThetaProduct.lean`.
  - Done 2026-12-02 04:12 UTC at 3a134fd: `differentiable_thetaHalfProd`, `hasProdLocallyUniformlyOn_thetaHalfProd`, `multipliable_thetaHalfProd`, `hasProd_thetaHalfProd`, `continuous_thetaHalfProd`, `differentiable_thetaHalfTerm`, `summable_norm_thetaHalfTerm`, `norm_thetaHalfTerm`, `summable_rho_pow`, `thetaRho_pos`, `thetaRho_lt_one` (verified 608/608). Proved as stated; `thetaRho` (`ρ = Real.exp (−π)`), `thetaHalfTerm k z` (`ρ ^ (2k+1) * cexp (2π i z)`, with the power taken in `ℝ` and cast to `ℂ`) and `thetaHalfProd z = ∏' k : ℕ, (1 + thetaHalfTerm k z)` are definitions of this file. Multipliability at each `z` is Mathlib's `multipliable_one_add_of_summable`; locally uniform convergence on `ℂ` uses `hasProdLocallyUniformlyOn_of_forall_compact` with `Summable.hasProdUniformlyOn_nat_one_add` and the bound `‖e^{2πiz}‖ ≤ M` on each compact set; holomorphy is `TendstoLocallyUniformlyOn.differentiableOn` with `Differentiable.fun_finsetProd` for the partial products. The file imports only `BLTAudit.Basic`. Not proved here: the shift identity and the zeros of the half product (K2b) and the rest of K2, so neither the zeros of `θ` nor [HZ].
- [x] K2b. Shift and zeros of the half product: `thetaHalfProd_shift`:
  `thetaHalfProd z = (1 + ρ * cexp (2π i z)) * thetaHalfProd (z + i)` (`tprod_eq_zero_mul'` with the
  multipliability of K2a, and `cexp (2π i (z + i)) = ρ² cexp (2π i z)`);
  `one_add_rho_pow_mul_exp_eq_zero_iff`: `1 + ρ^{2k+1} cexp (2π i z) = 0 ↔ ∃ m : ℤ, z = z₀ + m − k i`
  (write `−ρ^{−(2k+1)} = cexp ((2k+1) π + π i)` and use `Complex.exp_eq_exp_iff_exists_int`); and
  `thetaHalfProd_eq_zero_iff`: `thetaHalfProd z = 0 ↔ ∃ k : ℕ, ∃ m : ℤ, z = z₀ + m − k i`
  (`tprod_of_exists_eq_zero` one way, `tprod_one_add_ne_zero_of_summable` the other, as in
  `ModularForm.eta_tprod_ne_zero`). File `BLTAudit/ThetaProductZeros.lean`.
  - Done 2026-12-02 04:38 UTC at ee2f666: `thetaHalfProd_shift`, `thetaHalfProd_eq_zero_iff`, `one_add_thetaHalfTerm_eq_zero_iff`, `thetaHalfTerm_succ`, `thetaHalfTerm_eq_exp`, `one_add_thetaHalfTerm_zero_zakZeroPt` (verified 614/614). Proved as stated, with `ρ` written `(thetaRho : ℂ)` and `z₀ = zakZeroPt`; the zeros are stated as `z = zakZeroPt + m − k * I` with `k : ℕ`, `m : ℤ`. `thetaHalfTerm_eq_exp` writes `ρ^{2k+1} e^{2πiz}` as `exp (−π (2k+1) + 2πiz)` (`Real.exp_nat_mul`, `Complex.ofReal_exp`), from which `thetaHalfTerm_succ` (`thetaHalfTerm (k + 1) z = thetaHalfTerm k (z + i)`, the form of `e^{2πi (z + i)} = ρ² e^{2πiz}` used for the shift) and the zero condition follow by `Complex.exp_eq_exp_iff_exists_int` and `linear_combination` with `I² = −1`; the shift is `tprod_eq_zero_mul'`; the zeros of the product use `tprod_of_exists_eq_zero` and `tprod_one_add_ne_zero_of_summable`. `one_add_thetaHalfTerm_zero_zakZeroPt` (`1 + ρ e^{2πiz₀} = 0`, beyond the item) is for K2d. Not proved here: the full product, its quasi-periodicity and zeros (K2c) and the rest of K2, so neither the zeros of `θ` nor [HZ].
- [x] K2c. The product has the quasi-periodicity of `θ`:
  `thetaProd z = thetaHalfProd z * thetaHalfProd (−z)` (a definition), `differentiable_thetaProd`;
  `thetaProd_add_one`; `thetaProd_add_I`: `thetaProd (z + i) = cexp (π − 2π i z) * thetaProd z`, the
  factor of `thetaI_add_I` (K1) (from `thetaHalfProd_shift` of K2b at `z` and at `−z − i`:
  `(1 + ρ w) thetaProd (z + i) = (1 + ρ⁻¹ w⁻¹) thetaProd z` with `w = cexp (2π i z)`, and
  `1 + ρ⁻¹ w⁻¹ = cexp (π − 2π i z) (1 + ρ w)`; where `1 + ρ w = 0` both sides are `0`, by the same two identities); and
  `thetaProd_eq_zero_iff`: `thetaProd z = 0 ↔ ∃ m n : ℤ, z = z₀ + m + n i` (K2b for both factors;
  `−z = z₀ + m − k i ↔ z = z₀ + (−m − 1) + (k + 1) i`). File `BLTAudit/ThetaProductPeriodic.lean`.
  - Done 2026-12-02 05:37 UTC at 7d3ec4b: `differentiable_thetaProd`, `thetaHalfTerm_add_int`, `thetaHalfProd_add_int`, `thetaProd_add_int`, `thetaProd_add_one`, `thetaRho_cast`, `thetaProd_factor`, `thetaProd_add_I`, `two_mul_zakZeroPt`, `thetaProd_eq_zero_iff` (verified 624/624). Proved as stated, with `thetaProd z = thetaHalfProd z * thetaHalfProd (-z)` a definition of this file and the zeros written `z = zakZeroPt + m + n * I`, `m n : ℤ`. `thetaProd_add_I` needs no case split: `thetaHalfProd_shift` (K2b) at `z` and at `−z − i`, with `thetaProd_factor` (`1 + ρ e^{2πi (−z − i)} = exp (π − 2π i z) (1 + ρ e^{2πiz})`, where `ρ = exp (−π)` is `thetaRho_cast`), gives `thetaProd (z + i) = exp (π − 2π i z) · thetaProd z`. Beyond the item: the `ℤ`-periodicity `thetaProd_add_int` (for the induction of K2d) and `two_mul_zakZeroPt` (`2 z₀ = 1 − i`). The file imports `BLTAudit.ThetaProductZeros` only and does not mention `θ`. Not proved here: simplicity of the zeros (K2d), the quotient `θ / thetaProd` (K2e), `θ = c · thetaProd` and the zeros of `θ` (K2f), so neither [HZ] nor anything toward [HU], [HL] or Theorem 1.1.
- [x] K2d. The zeros of the product are simple: `deriv_thetaProd_ne_zero`:
  `thetaProd a = 0 → deriv thetaProd a ≠ 0`. Steps: at `z₀`,
  `deriv thetaHalfProd z₀ = −2π i · thetaHalfProd (z₀ + i)` (differentiate `thetaHalfProd_shift` of K2b;
  `ρ cexp (2π i z₀) = −1`), and `thetaHalfProd (z₀ + i)`, `thetaHalfProd (−z₀)` are not `0` (K2b), so
  the product rule gives `deriv thetaProd z₀ ≠ 0`; at a zero `a`,
  `deriv thetaProd (a + 1) = deriv thetaProd a` and
  `deriv thetaProd (a + i) = cexp (π − 2π i a) * deriv thetaProd a` (differentiate the identities of
  K2c, as `deriv_thetaI_add_I` of K1 does for `θ`); then induction on `m` and `n` (`Int.induction_on`)
  over `a = z₀ + m + n i`. File `BLTAudit/ThetaProductSimpleZero.lean`.
  - Done 2026-12-02 06:29 UTC at 854d879: `deriv_thetaProd_ne_zero`, `deriv_thetaProd_zakZeroPt_ne_zero`, `deriv_thetaHalfProd_zakZeroPt`, `hasDerivAt_thetaProd`, `deriv_thetaProd_add_int`, `deriv_thetaProd_add_I_of_zero`, `deriv_thetaProd_add_I_ne_zero_iff`, `deriv_thetaProd_zakZeroPt_add_int_mul_I_ne_zero`, `hasDerivAt_entire_add_const`, `thetaHalfTerm_zero`, `thetaRho_mul_exp_zakZeroPt`, `one_add_nat_mul_I_ne_int`, `thetaHalfProd_zakZeroPt`, `thetaHalfProd_zakZeroPt_add_I_ne_zero`, `thetaHalfProd_neg_zakZeroPt_ne_zero` (verified 639/639). Proved as stated: `thetaProd a = 0 → deriv thetaProd a ≠ 0`. At `z₀`, `deriv thetaHalfProd z₀ = −2π i · thetaHalfProd (z₀ + i)` (differentiate `thetaHalfProd_shift` of K2b, where `ρ e^{2πi z₀} = −1`), and `thetaHalfProd (z₀ + i)`, `thetaHalfProd (−z₀)` are not `0` because `(1 + k) i` is never an integer (the zeros of K2b), so `deriv thetaProd z₀ = A′ (z₀) A (−z₀) ≠ 0`; at a zero `a` of the product, `deriv thetaProd (a + 1) = deriv thetaProd a` and `deriv thetaProd (a + i) = exp (π − 2π i a) · deriv thetaProd a` (differentiate `thetaProd_add_int` and `thetaProd_add_I` of K2c, using `thetaProd a = 0`), and `Int.induction_on` carries the nonvanishing along `z₀ + n i`, then `deriv_thetaProd_add_int` along `z₀ + m + n i`. The file imports `BLTAudit.ThetaProductPeriodic` only and does not mention `θ`. Not proved here: the quotient `θ / thetaProd` (K2e), `θ = c · thetaProd` and the zeros of `θ` (K2f), so neither [HZ] nor anything toward [HU], [HL] or Theorem 1.1.
- [x] K2e. The quotient `θ / P` is entire and doubly periodic:
  `thetaQuot z = if thetaProd z = 0 then deriv thetaI z / deriv thetaProd z else thetaI z / thetaProd z`
  (a definition); `differentiable_thetaQuot`: where `thetaProd z ≠ 0`, `thetaQuot = thetaI / thetaProd`
  on a neighbourhood (`ContinuousAt.eventually_ne`); at a zero `a` of `thetaProd`, `thetaI a = 0`
  (`thetaI_zakZeroPt` of H6 and `thetaI_add_int_eq_zero_iff` of K1), and
  `thetaQuot = dslope thetaI a / dslope thetaProd a` on a neighbourhood of `a` (`sub_smul_dslope`,
  `dslope_same`, and `dslope thetaProd a ≠ 0` near `a` by K2d and continuity), differentiable at `a` by
  `Complex.differentiableOn_dslope` (as in `differentiableAt_dslope_thetaI` of H15); and
  `thetaQuot_add_one`, `thetaQuot_add_I` (`thetaI` and `thetaProd` have the same multipliers, K1 and
  K2c, and at the zeros so do their derivatives, `deriv_thetaI_add_I` of K1 and the step of K2d). File
  `BLTAudit/ThetaQuotient.lean`.
  - Done 2026-12-02 07:02 UTC at 9c4223f: `differentiable_thetaQuot`, `thetaQuot_add_one`, `thetaQuot_add_I`, `thetaI_eq_zero_of_thetaProd_eq_zero`, `differentiableAt_slopeQuot_of_ne`, `differentiableAt_slopeQuot_of_simple_zero`, `thetaQuot_of_ne`, `thetaQuot_of_eq`, `thetaQuot_add_int`, `thetaQuot_add_int_mul_I`, `thetaQuot_add_int_add_int_mul_I`, `thetaI_eq_thetaQuot_mul_thetaProd`, `continuous_thetaQuot` (verified 657/657). Proved as stated, with one change of form: `thetaQuot` is defined as `slopeQuot thetaI thetaProd`, where `slopeQuot f g z = if g z = 0 then deriv f z / deriv g z else f z / g z` is the general quotient (so the roadmap's `if` formula is `thetaQuot_of_eq` and `thetaQuot_of_ne`). Entire-ness: where `thetaProd z ≠ 0`, `thetaQuot = thetaI / thetaProd` on a neighbourhood (`ContinuousAt.eventually_ne`); at a zero `a`, `thetaI a = 0` (`thetaI_eq_zero_of_thetaProd_eq_zero`: `thetaProd_eq_zero_iff` of K2c, `thetaI_add_int_eq_zero_iff` of K1, `thetaI_zakZeroPt` of H6) and `slopeQuot = dslope thetaI a / dslope thetaProd a` on a neighbourhood (for `w ≠ a` where `dslope thetaProd a w ≠ 0`, `thetaProd w = (w − a) · dslope thetaProd a w ≠ 0`; `dslope thetaProd a a = deriv thetaProd a ≠ 0` by `deriv_thetaProd_ne_zero` of K2d), differentiable at `a` by `Complex.differentiableOn_dslope`. Periodicity: `thetaQuot_add_I` uses `thetaI_add_I` and `thetaProd_add_I` (the same multiplier `exp (π − 2π i z)`, cancelled by `mul_div_mul_left`) where `thetaProd z ≠ 0`, and `deriv_thetaI_add_I` of K1 with `deriv_thetaProd_add_I_of_zero` of K2d at a zero (where `thetaI z = 0` kills the term `−2π i θ z`); `thetaQuot_add_one` likewise with `deriv_thetaI_add_one` and `deriv_thetaProd_add_int`. Beyond the item, for K2f: the shifts by integers `thetaQuot (z + m + n i) = thetaQuot z`, continuity, and `thetaI z = thetaQuot z * thetaProd z` for all `z`. The file imports `BLTAudit.ThetaProductSimpleZero` and `BLTAudit.ThetaQuasiPeriod`. Not proved here: that `thetaQuot` is bounded or constant, `θ = c · thetaProd` with `c ≠ 0` and the zeros of `θ` (K2f), so neither [HZ] nor anything toward [HU], [HL] or Theorem 1.1.
- [x] K2f. The zeros of `θ`, the statement of K2: `thetaQuot` is bounded (continuous and periodic in `1`
  and `i`, so bounded by its maximum on the compact square `[0, 1] × [0, 1]`,
  `IsCompact.exists_bound_of_continuousOn`, after reducing `z` by `⌊re z⌋` and `⌊im z⌋`), hence
  constant, `= c`, by Liouville (`Differentiable.apply_eq_apply_of_bounded`); `thetaI_eq_mul_thetaProd`:
  `thetaI z = c * thetaProd z` for all `z` (where `thetaProd z = 0` both sides vanish, by K2c and K1);
  `c ≠ 0`, because `thetaI 0 = jacobiTheta i ≠ 0` (`jacobiTheta_eq_jacobiTheta₂` and
  `norm_jacobiTheta_sub_one_le`: `‖θ (i) − 1‖ ≤ 2 e^{−π} / (1 − e^{−π}) < 1`); and `thetaI_eq_zero_iff`:
  `thetaI z = 0 ↔ ∃ m n : ℤ, z = zakZeroPt + m + n * I` (`thetaProd_eq_zero_iff` of K2c). File
  `BLTAudit/ThetaZeros.lean`.
  - Done 2026-12-02 07:33 UTC at 4e75a16: `thetaI_eq_zero_iff`, `thetaI_eq_mul_thetaProd`, `thetaQuot_eq_thetaConst`, `thetaConst_ne_zero`, `exists_bound_thetaQuot`, `isBounded_range_thetaQuot`, `exists_reduce`, `jacobiTheta₂_I_eq_zero_iff` (verified 665/665). Proved as stated, with `c` the definition `thetaConst = thetaQuot 0`. `exists_reduce` writes every `z` as `w + m + n i` with `m n : ℤ` and `0 ≤ re w, im w ≤ 1` (`w = (re z − ⌊re z⌋) + (im z − ⌊im z⌋) i`); `exists_bound_thetaQuot` bounds `thetaQuot` by its maximum on the compact square (`IsCompact.exists_bound_of_continuousOn` for `(x, y) ↦ thetaQuot (x + y i)` on `[0, 1] × [0, 1]`, `continuous_thetaQuot` of K2e) and `thetaQuot_add_int_add_int_mul_I` of K2e; `thetaQuot_eq_thetaConst` is Liouville (`Differentiable.apply_eq_apply_of_bounded`, with `differentiable_thetaQuot` of K2e); `thetaI_eq_mul_thetaProd` is `thetaI_eq_thetaQuot_mul_thetaProd` of K2e with `thetaQuot z = c` (so where `thetaProd z = 0` both sides vanish). One change of route: `c ≠ 0` (`thetaConst_ne_zero`) is not shown from `thetaI 0 = jacobiTheta i ≠ 0` and `norm_jacobiTheta_sub_one_le`, but from `thetaI'_zakZeroPt_ne_zero` of H6: if `c = 0` then `thetaI` is the zero function, so `hasDerivAt_thetaI` gives `jacobiTheta₂' z₀ i = 0`, a contradiction; no estimate of `jacobiTheta` is needed. `thetaI_eq_zero_iff` is `thetaProd_eq_zero_iff` of K2c with `c ≠ 0` one way and `thetaI_eq_zero_of_thetaProd_eq_zero` of K2e the other, and `jacobiTheta₂_I_eq_zero_iff` is the same statement for Mathlib's `jacobiTheta₂ z i`. The file imports `BLTAudit.ThetaQuotient` only. Not proved here: the value of `c` (the Jacobi triple product constant), nor [HZ] (K3: that `y − x i = z₀ + m + n i` with `0 ≤ x, y < 1` forces `m = n = 0`, and the bridge `gaussZeroUnique_iff_theta` of H8), so nothing toward [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] K3. [HZ] unconditionally (estimated difficulty: low): `gaussZeroUnique : GaussZeroUnique`, from K2
  and `gaussZeroUnique_iff_theta` (H8): for `0 ≤ x, y < 1`, `y − x i = z₀ + m + n i` forces `m = n = 0`.
  File `BLTAudit/GaussZeroUniqueProof.lean`.
  - Done 2026-12-02 15:36 UTC at 533e247: `gaussZeroUnique`, `exists_int_of_gaussZak_eq_zero`, `gaussZak_eq_zero_iff_half`, `jacobiTheta₂_ne_zero_of_mem_square`, `zakZeroPt_re_half`, `zakZeroPt_im_half` (verified 671/671). Proved as stated: [HZ] (`GaussZeroUnique`) is now a theorem. `exists_int_of_gaussZak_eq_zero` takes the real and imaginary parts of `y − x i = z₀ + m + n i`, which `thetaI_eq_zero_iff` (K2f) gives from `gaussZak_eq_zero_iff` (H8) for any real `x y`: `y = 1/2 + m` and `x = 1/2 − n` with `m n : ℤ`. `gaussZeroUnique` then uses `0 ≤ x, y < 1` to get `−1 < m < 1` and `−1 < n < 1` (`linarith` and `exact_mod_cast`), so `m = n = 0` by `omega` and `x = y = 1/2`. Beyond the item: `gaussZak_eq_zero_iff_half` (`F (x, y) = 0 ↔ (x, y) = (1/2, 1/2)` on `[0, 1)²`, the converse being `gaussZak_half_half` of C3) and `jacobiTheta₂_ne_zero_of_mem_square` (the right-hand side of `gaussZeroUnique_iff_theta` of H8). `zakZeroPt_re_half` and `zakZeroPt_im_half` restate `zakZeroPt_re` and `zakZeroPt_im` of the grid-square file under new names, so as not to import that file. The file imports `BLTAudit.ThetaZeros`, `BLTAudit.GaussZeroTheta` and `BLTAudit.ZakZero`. Not proved here: K4 (`GaussZeroUnique` is still a hypothesis in the statements of H3, H14, H17 and J4), [HA] (section L) and [HLζ] (section M), so nothing toward [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] K4. Discharge [HZ] (estimated difficulty: low): the statements of H3, H14, H17 and J4 with the
  hypothesis `GaussZeroUnique` removed (`gaussZeroUnique` of K3); in particular [HV₂] unconditionally
  (`vortex2_of_zeroUnique` of J4) and `main_odd_reduced` (H14) from [HA], [HW] and [HLζ] alone.
  File `BLTAudit/DischargeHZ.lean`.
  - Done 2026-12-02 16:36 UTC at 9fb0eeb: `gaussCand_admissible_odd`, `vortex2_uncond`, `gaussianTrialHyp_uncond`, `aMin_le_odd_uncond`, `milestone_odd_of_lowerBound`, `milestone_odd_of_zak`, `nonvanish_of_approx_uncond`, `pointwisePhaseHyp_of_approx_uncond`, `transferHyp_of_pointwise_uncond`, `main_odd_reduced_uncond`, `main_odd_of_approx_uncond` (verified 682/682). Proved as stated: each theorem is the earlier one (H2, H3, H10, H14, J4, L1) applied to `gaussZeroUnique` (K3). With no named hypothesis: [HV₂] (`vortex2_uncond`), `GaussianTrialHyp C₁` of H3 (`gaussianTrialHyp_uncond`), admissibility of the Gaussian trial window for odd `d`, and the trial bound `aMin d ≤ 2π log d + C` for large odd `d` (`aMin_le_odd_uncond`, beyond the item). From the remaining named hypotheses only: the milestone `aSeq (2k+1) / log (2k+1) → 2π` from [HL] alone or [HLζ] alone (`milestone_odd_of_lowerBound`, `milestone_odd_of_zak`, with `lowerBound_of_zak` of H4); `main_odd_reduced_uncond` from [HA], [HW] and [HLζ]; and `main_odd_of_approx_uncond`, the conclusion of `main_odd_of_approx` (L1) from [HA] and [HLζ] alone, since [HV₂] is now `vortex2_uncond`. Committed through the web editor because the upload page's commit job failed twice (GitHub returned 404 for the job). Not proved here: [HA] (section L) and [HLζ] or [HL] (section M), so neither Theorem 1.1 nor Theorem 4.1 is proved; the upper bound is only along odd `d`.

## L. Removing [HA] and [HWpt]: the finite-Hermite transfer (Appendix A.1–A.2)

Added 2026-12-01 at the author's request, with his difficulty estimates (20–40 more lemmas for this
branch). L1 is independent of the rest and comes first; L2–L6 prove the uniform Zak approximation [HA]
(`ZakApproxHyp`, H10) from the finite oscillator. Notation of A.1: `h = 1/d`, nodes `x_j = j h`, the
sampled norm `‖b‖_d² = h ∑_j |b_j|²`, `Q_d` the operator of A.1 with form
`h ∑_j (h⁻² |b_{j+1} − b_j|² + V_d (x_j) |b_j|²)`, `V_d (x) = 4 h⁻² sin² (π h x)`, `H₀ = −∂² + 4π² x²`,
`φ = gauss`. None of these items is proved yet.

- [x] L1. [HWpt] from [HA] and [HZ] (estimated difficulty: moderate): `pointwisePhaseHyp_of_approx`:
  assuming `GaussZeroUnique` and `ZakApproxHyp C`, `PointwisePhaseHyp K` (H17) holds with `K = 2C / c`,
  `c` of `gaussZak_ge_linear` (H7). Steps: with `a = c_d⁻¹ · d · zak g_d q r` and
  `b = F (r/d, (−q)/d)`, `‖a − b‖ ≤ C h²` ([HA]) and `‖b‖ ≥ c ρ` with `ρ = ‖gridPt q r − z₀‖ > 0` on the
  odd grid (H7, `odd_grid_norm_sub_zakZeroPt` of H9), so `‖ph a − ph b‖ ≤ 2 C h² / (c ρ)`
  (`norm_ph_sub_ph_le` of H11); `ph a = ph (c_d⁻¹) · ph (zak g_d q r)` (`ph_mul` of H11, `ph` of a positive
  real is `1`) and `gaussPhase d q r = ph b`, so `u₀ = ph c_d` works. Also `transferHyp_of_approx`: [HZ],
  [HA] and [HV₂] give `TransferHyp C₁ (698 K²)` (`transferHyp_of_pointwise` of H17), and
  `main_odd_of_approx`: `main_odd_reduced` (H14) from [HZ], [HA], [HV₂] and [HLζ]. The dyadic sum is not
  redone: `phase_l2_of_pointwise` (H17) already turns the pointwise bound into [HW].
  File `BLTAudit/PointwiseFromApprox.lean`.
  - Done 2026-12-01 19:21 UTC at f78896e: `pointwisePhaseHyp_of_approx`, `transferHyp_of_approx`, `main_odd_of_approx`, `norm_ph_sub_mul_ph_le` (verified 580/580). Proved as stated: `PointwisePhaseHyp (2 C / c)` with `c` of `gaussZak_ge_linear` (H7), the threshold `D` of [HA] and `u₀ = ph c_d`; `ρ > 0` on the odd grid by `one_div_two_mul_le_norm_gridPt` (H17). `norm_ph_sub_mul_ph_le` is the pointwise step, a general helper (`‖ph z − ph c · ph b‖ ≤ 2ε/m` from `‖c⁻¹ (n z) − b‖ ≤ ε` and `0 < m ≤ ‖b‖`, via `norm_ph_sub_ph_le_of_approx` of H11). `main_odd_of_approx` is the conclusion of `main_odd_reduced` (H14) with `C = 698 K²`: along odd `d`, Theorem 1.1 for `f_d` follows from [HZ], [HA], [HV₂] and [HLζ], no longer from [HW] or [HWpt]. Drafted by a subagent of an interactive session. Not proved here: [HA] (L2–L6), [HZ] (K2, K3), [HV₂] (J3, J4) and [HLζ] (section M).
- [x] L2. The corrected approximate ground state (A.2) (estimated difficulty: high): with
  `q (x) = π³x⁴/6 − π²x²/4 + π/32`, `ψ = q φ` and `A f = −f⁗/12 − (4π⁴/3) x⁴ f` (corrected 2026-12-02 from `π⁴/3`, see L2c), the continuum identities
  `(H₀ − 2π) ψ = −(A + π²/2) φ`, `∫ x² φ² = 1/(4π)`, `∫ x⁴ φ² = 3/(16π²)`, `⟨φ, ψ⟩ = 0`, and
  `q ≥ −π/16`, so `φ + h² ψ > 0` for `h ≤ 1` (`OscillatorGaussian` of D1 for `H₀ φ = 2π φ`).
  File `BLTAudit/OscillatorQuasimode.lean`. (split into L2a, L2b, L2c)
  - Split 2026-12-02 18:25 UTC by the formalize task: three independent parts (a polynomial bound, Gaussian moments, a fourth-order differential identity) are too much for one file checked without a compiler.
  - Done 2026-12-03 04:30 UTC (interactive session): every sub-item (L2a, L2b, L2c) is ticked, so this item is complete. Its statement is the conjunction of theirs, with the qualifications recorded in their Done notes. No new Lean file.
- [x] L2a. Positivity of the corrected state (estimated difficulty: low): `quasiQ x = π³x⁴/6 − π²x²/4 + π/32`,
  `quasiQ_ge : −π/16 ≤ quasiQ x` (with `u = π x² ≥ 0`, `quasiQ = π (u²/6 − u/4 + 1/32) = π ((u − 3/4)²/6 − 1/16)`),
  and `gauss x + h² (quasiQ x * gauss x) > 0` for `|h| ≤ 1` (`1 + h² q ≥ 1 − π/16 > 0`, `Real.pi_lt_four`,
  `gauss` positive). File `BLTAudit/QuasimodePositive.lean`.
  - Done 2026-12-02 19:33 UTC at e0f693d: `quasiQ_eq_sq`, `quasiQ_ge`, `quasiQ_eq_min`, `one_add_sq_mul_quasiQ_pos`, `corrected_state_pos`, `corrected_state_pos_inv` (verified 688/688). Proved as stated, with `gauss` of Basic for `φ` and `gauss_pos` of C3; `quasiQ_eq_min` (equality where `π x² = 3/4`) shows the bound `−π/16` is sharp, and `corrected_state_pos_inv` is the case `h = 1/d`, `1 ≤ d`. The file imports `BLTAudit.ZakZero`. Not proved here: the Gaussian moments and `⟨φ, ψ⟩ = 0` (L2b), the quasimode identity (L2c), and nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L2b. Gaussian moments and orthogonality (estimated difficulty: moderate): for `gauss` of Basic,
  `∫ gauss² = 1`, `∫ x² gauss² = 1/(4π)`, `∫ x⁴ gauss² = 3/(16π²)` (`gauss x ^ 2 = √2 e^{−2πx²}`;
  Mathlib's `integral_gaussian` and its moment formulas, or integration by parts), hence
  `⟨φ, ψ⟩ = ∫ quasiQ · gauss² = 0` (`π³/6 · 3/(16π²) − π²/4 · 1/(4π) + π/32 = 0`; `quasiQ` of L2a).
  File `BLTAudit/GaussMoments.lean`.
  - Done 2026-12-02 19:52 UTC at 679bb0c: `integral_gauss_sq`, `integral_sq_mul_gauss_sq`, `integral_four_mul_gauss_sq`, `integral_quasi_mul_gauss_sq`, `gauss_sq`, `integral_sq_mul_exp_neg_mul_sq`, `integral_four_mul_exp_neg_mul_sq`, `ioi_moment_step`, `ioi_moment_two`, `ioi_moment_four`, `abs_rpow_four`, `sqrt_two_mul_sqrt_pi_div`, `integrable_of_integral_ne_zero` (verified 701/701 in the CI run on 679bb0c, whose Build and Axiom audit steps passed; only its status commit lost a race with the L2a tick, so STATUS.json is rewritten by the next run). Proved as stated. The moments come from Mathlib's `integral_rpow_mul_exp_neg_mul_rpow` with `p = 2` through the recursion `ioi_moment_step` (`∫_{x>0} x^{s+2} e^{−bx²} = (s+1)/(2b) ∫_{x>0} x^s e^{−bx²}`, by `Real.Gamma_add_one` and `Real.rpow_sub`), started from `integral_gaussian_Ioi` and moved to the whole line by `integral_comp_abs`, so no value of `Γ(1/2)` and no integration by parts is needed; the whole-line forms hold for every `b > 0` (`∫ x² e^{−bx²} = √(π/b)/(2b)`, `∫ x⁴ e^{−bx²} = 3√(π/b)/(4b²)`). Integrability of `x^k gauss²` is read off from the nonzero integrals (`integrable_of_integral_ne_zero`, via `integral_undef`). In `integral_quasi_mul_gauss_sq` the polynomial is written out (`π ^ 3 * x ^ 4 / 6 - π ^ 2 * x ^ 2 / 4 + π / 32`, literally the body of `quasiQ` of L2a), because L2a was being written concurrently; the file imports only `BLTAudit.Basic`. Not proved here: the quasimode identity (L2c), the residual bound (L3) and the rest of section L, so nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/GaussMoments.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [x] L2c. The quasimode identity (estimated difficulty: moderate): with `ψ = quasiQ · φ` and `φ = e^{−πx²}`
  (`oscPhi` of D1; linear, so `gauss` follows), explicit `HasDerivAt` chains for `ψ, ψ′` and for
  `φ′, φ″, φ‴` (D1 gives `φ′, φ″`), and the pointwise identity
  `−ψ″ + 4π²x²ψ − 2πψ = φ⁗/12 + (4π⁴/3) x⁴ φ − (π²/2) φ` (corrected from `π⁴/3`), i.e. `(H₀ − 2π) ψ = −(A + π²/2) φ`.
  File `BLTAudit/OscillatorQuasimode.lean`.
  - Done 2026-12-02 20:34 UTC at 60c91f7: `quasimode_identity`, `quasiA_oscPhi`, `quasiH0_psi`, `quasimode_identity_const_mul`, `hasDerivAt_oscPhiDD`, `hasDerivAt_oscPhiD3`, `hasDerivAt_quasiPsi`, `hasDerivAt_quasiPsiD`, `hasDerivAt_mul_oscPhi`, `hasDerivAt_poly6` (verified 711/711). The statement as first written was false: with `A f = −f⁗/12 − (π⁴/3) x⁴ f` the two sides differ by `π⁴x⁴φ`. The paper's (A5) has `−(4/3) π⁴ x⁴ f` (from `4h⁻² sin²(πhx) = 4π²x² − (4/3) π⁴ h² x⁴ + O(h⁴)`), and its displayed formulas `A φ = (−(8/3)π⁴x⁴ + 4π³x² − π²) φ` and `(H₀ − 2π) ψ = ((8/3)π⁴x⁴ − 4π³x² + π²/2) φ` hold with it; the identity is proved with `4/3`, and the item text above and L2 are corrected. Explicit polynomials: `φ‴ = (12π²x − 8π³x³) φ` (`oscPhiD3`), `φ⁗ = (12π² − 48π³x² + 16π⁴x⁴) φ` (`oscPhiD4`), `ψ′` (`quasiPsiD`) and `ψ″` (`quasiPsiDD`), all checked symbolically before the build. `quasimode_identity_const_mul` gives it for `c φ`, so for `gauss = 2^{1/4} φ`. The first build failed in `hasDerivAt_poly6` (`HasDerivAt.mul` states the product as `c * d` in the function ring, which `ring` cannot read), fixed with `Pi.mul_apply` at 60c91f7. The file imports `BLTAudit.OscillatorGaussian` and `BLTAudit.QuasimodePositive`. Not proved here: the expansion (A5) and the residual bound (A6) (L3), and nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L3. The residual bound (A5)–(A6) (estimated difficulty: high; split when attempted): for the
  periodized samples `v_d = S_d (φ + h² ψ)`, `S_d f (j) = ∑_k f (x_j + k d)`, and `Λ_d = 2π − π² h² / 2`,
  `‖(Q_d − Λ_d) v_d‖_d ≤ C h⁴` (Taylor remainders for the centred second difference and for
  `sin² z = z² − z⁴/3 + O(z⁶)`, Schwartz tails of the periodization); `Q_d` related to `gStd` (A6).
  File `BLTAudit/OscillatorResidual.lean`. (split into L3a, L3b, L3c, L3d, L3e)
  - Split 2026-12-02 20:25 UTC by the formalize task: four independent ingredients (the operator `Q_d` and (A6), a Taylor bound for the centred second difference, the expansion of `sin²`, the tails of the periodization) and their assembly are too much for one file of about 150 lines. Nothing was attempted and no Lean file was written.
  - Done 2026-12-03 04:30 UTC (interactive session): every sub-item (L3a, L3b, L3c, L3d, L3e) is ticked, so this item is complete. Its statement is the conjunction of theirs, with the qualifications recorded in their Done notes. No new Lean file.
- [x] L3a. The discrete operator (A6) (estimated difficulty: low): `oscQ d b = (d ^ 2 : ℂ) • gStd b` on
  `ZMod (d * d) → ℂ` (so `Q_d = h⁻² G_N`, `N = d²`), its pointwise form
  `oscQ d b j = d² (2 b j − b (j − 1) − b (j + 1)) + 4 d² sin² (π j.val / d²) b j` (`4 − 2 cos 2t = 2 + 4 sin² t`), i.e.
  `h⁻² (2 b_j − b_{j−1} − b_{j+1}) + V_d (x_j) b_j` with `x_j = j.val / d`, and its quadratic form
  `re (ip b (oscQ d b)) = d² energy b` (`energy_eq_re_ip_gStd` of A6), which is `h⁻¹` times the form
  `h ∑ (h⁻² |b_{j+1} − b_j|² + V_d (x_j) |b_j|²)` of A.1. File `BLTAudit/OscillatorOperator.lean`.
  - Done 2026-12-02 21:26 UTC at d956513: `oscQ_apply`, `ip_oscQ`, `re_ip_oscQ`, `im_ip_oscQ`, `re_ip_oscQ_eq_sum`, `cos_two_pi_val_div_sq` (verified 717/717). Proved as stated, with `oscQ d b = (d : ℂ)^2 • gStd b` for `[NeZero (d * d)]`; `re_ip_oscQ_eq_sum` writes `Re ⟨b, Q_d b⟩` as `∑_j (d² |b_j − b_{j+1}|² + 4 d² sin² (π j.val / d²) |b_j|²)` (via `sum_norm_sq_diffOp_dftU` of A6), the form of A.1 divided by `h`, and `im_ip_oscQ` shows the form is real. The file imports `BLTAudit.GStandardForm`. Not proved here: the spectrum of `Q_d` (L4), the residual bound (L3b–L3e), and nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L3b. The centred second difference (estimated difficulty: moderate): for `f : ℝ → ℝ` with
  `ContDiff ℝ 6 f` and `|iteratedDeriv 6 f| ≤ M` on `[x − h, x + h]`, `0 ≤ h`,
  `|f (x + h) + f (x − h) − 2 f x − h² f″ x − h⁴ f⁗ x / 12| ≤ M h⁶ / 360` (Taylor with Lagrange remainder on each
  side, Mathlib's `taylor_mean_remainder_lagrange`; the odd terms cancel). File `BLTAudit/CentredDifference.lean`.
  - Done 2026-12-02 21:58 UTC at 3bf115a: `centred_difference`, `centred_difference_of_hasDerivAt`, `abs_le_of_hasDerivAt_pow_bound` (verified 720/720). Proved as stated (`f″`, `f⁗` written `iteratedDeriv 2 f x`, `iteratedDeriv 4 f x`), but without `taylor_mean_remainder_lagrange`: `abs_le_of_hasDerivAt_pow_bound` (`φ 0 = 0` and `|φ′ t| ≤ C t^k` on `[0, h]` give `|φ t| ≤ C/(k+1) t^(k+1)`, by monotonicity) is applied six times to `g (t) = f (x + t) + f (x − t) − 2 f x − t² f″ x − t⁴ f⁗ x / 12`. `centred_difference_of_hasDerivAt` is the same bound for an explicit chain `F 0, …, F 6` of `HasDerivAt` (the form L3e needs, with the chains of L2c); `centred_difference` derives it from `ContDiff ℝ 6 f` via `ContDiff.differentiable_iteratedDeriv`. The file imports only `BLTAudit.Basic`. Not proved here: bounds on the sixth derivatives of `φ`, `ψ`, and L3c–L3e, so nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L3c. The expansion of the potential (estimated difficulty: low): `|sin z ^ 2 − (z² − z⁴/3)| ≤ 2 z⁶ / 45`
  for every real `z` (`sin² z = (1 − cos 2z)/2` and the Lagrange remainder of `cos` at order 6), hence for
  `h > 0` and `V x = 4 h⁻² sin² (π h x)`: `|V x − (4π² x² − (4π⁴/3) h² x⁴)| ≤ (8π⁶/45) h⁴ x⁶`.
  File `BLTAudit/SinSquareTaylor.lean`.
  - Done 2026-12-02 22:29 UTC at 68395e6: `sin_sq_taylor`, `sin_sq_taylor_nonneg`, `potential_taylor`, `abs_sin_le_self_of_nonneg`, `abs_sinT4_le`, `hasDerivAt_sinT0`–`hasDerivAt_sinT3` (verified 729/729). Proved as stated, with `V x` written `4 / h ^ 2 * Real.sin (Real.pi * h * x) ^ 2` for `h > 0`, and without `cos`'s Lagrange remainder: `abs_le_of_hasDerivAt_pow_bound` of L3b is applied five times along the chain `g = sin² t − t² + t⁴/3`, …, `g⁗ = 16 sin² t ≤ 16 t²` (`sinT0`–`sinT4`) for `t ≥ 0`, and `z < 0` follows by evenness; `abs_sin_le_self_of_nonneg` (`|sin t| ≤ t`, `t ≥ 0`) comes from the same lemma with `k = 0`. The file imports `BLTAudit.CentredDifference`. Not proved here: the periodization (L3d), the residual bound (L3e), and nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L3d. Tails of the periodization (estimated difficulty: moderate): `periodize d f j = ∑' k : ℤ, f (j.val / d + k d)`
  for `j : ZMod (d * d)`; for `f` with `|f x| ≤ A (1 + x⁴) e^{−πx²}` the series is summable, and the terms with
  `|j.val / d + k d| > d/2` add up to at most `C A e^{−c d²}` with explicit `C, c > 0` (compare with a geometric
  series; Mathlib's `summable_exp_neg_mul_sq`-type bounds or `Real.exp` monotonicity). File
  `BLTAudit/PeriodizationTail.lean`.
  - Done 2026-12-02 23:31 UTC at 866ad77: `periodize_tail_le`, `tail_sum_le`, `summable_shift_terms`, `tailTerm_le`, `tailTerm_nonneg`, `abs_term_le`, `abs_le_exp_neg_sq`, `summable_exp_abs_int`, `tailConst_pos`, `sq_ge_of_far`, `sq_ge_all`, `sub_one_mul_le_abs`, `weight_le_exp`, `one_add_pow_four_le_exp`, `exp_abs_natCast_div`, `exp_abs_neg_natCast_div` (verified 745/745). Proved as stated, with explicit constants `c = 1/16` and `C = e^{1/4} tailConst`, `tailConst = ∑_{k ∈ ℤ} e^{−|k|/4} > 0`: for `A ≥ 0`, `d ≥ 1` and `|f y| ≤ A (1 + y⁴) e^{−πy²}`, the series of `periodize d f j` is summable and the terms with `|x_j + k d| > d/2` (in absolute value, `tailTerm`) add up to at most `A e^{1/4} e^{−d²/16} tailConst`. The general forms `summable_shift_terms`, `tail_sum_le` hold for any real `x ∈ [0, d)`. Route: `1 + y⁴ ≤ e^{2y²}` and `π > 3` give `|f y| ≤ A e^{−y²}` (`abs_le_exp_neg_sq`); `|x + k d| ≥ (|k| − 1) d` (`sub_one_mul_le_abs`) and `|x + k d| > d/2` give `(x + k d)² ≥ d²/16 + |k|/4 − 1/4` (`sq_ge_of_far`); `∑ e^{−|k|/4}` is summable by splitting ℤ into two geometric series. The first build (2606478) failed on two names absent from this Mathlib (`Real.exp_lt_one`, `le_or_lt`), fixed at 866ad77. The file imports only `BLTAudit.Basic`. Not proved here: the residual bound (L3e), bounds on derivatives of the periodization, and nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L3e. The residual bound, the statement of L3 (estimated difficulty: high; split when attempted):
  `‖(Q_d − Λ_d) v_d‖_d ≤ C h⁴` for `v_d = periodize d (φ + h² ψ)` and `Λ_d = 2π − π² h²/2`, from the quasimode identity
  (L2c), L3a–L3d and the boundedness of `x^k φ⁽ⁿ⁾` and `x^k ψ⁽ⁿ⁾`. File `BLTAudit/OscillatorResidual.lean`. (split into L3e1, L3e2, L3e3, L3e4, L3e5, L3e6)
  - Split 2026-12-02 23:45 UTC (interactive run): the bound needs derivative chains of φ and ψ to order six, Gaussian bounds for them, the pointwise expansion, the passage of the periodization through `Q_d` and a sampled-norm sum, too much for one file of about 150 lines. Nothing was attempted and no Lean file was written; `BLTAudit/OscillatorResidual.lean` is now the file of L3e6. Notation below: `h = 1/d`, `x_j = j.val / d`, `u = oscPhi + h² quasiPsi` (`φ = oscPhi` of D1, `ψ = quasiPsi` of L2c; `gauss = 2^{1/4} φ` follows by linearity).
  - Done 2026-12-03 04:30 UTC (interactive session): every sub-item (L3e1, L3e2, L3e3, L3e4, L3e5, L3e6) is ticked, so this item is complete. Its statement is the conjunction of theirs, with the qualifications recorded in their Done notes. No new Lean file.
- [x] L3e1. Polynomial–Gaussian derivative chains (estimated difficulty: moderate): for `P : Polynomial ℝ`,
  `polyPhi P y = P.eval y * oscPhi y`, `phiStep P = Polynomial.derivative P − 2π X P`, `hasDerivAt_polyPhi`:
  `HasDerivAt (polyPhi P) (polyPhi (phiStep P) y) y` (`hasDerivAt_mul_oscPhi` of L2c with `Polynomial.hasDerivAt`), and for
  `polyChain P k = phiStep^[k] P` the chain `∀ k < 6, ∀ t, HasDerivAt (F k) (F (k + 1) t) t` with `F k = polyPhi (polyChain P k)`, in the
  form of `centred_difference_of_hasDerivAt` (L3b); identify `polyPhi 1 = oscPhi`, `polyPhi (polyChain 1 2) = oscPhiDD`,
  `polyPhi (polyChain 1 4) = oscPhiD4` and `polyPhi qPoly = quasiPsi`, `polyPhi (polyChain qPoly 2) = quasiPsiDD` for the polynomial
  `qPoly` of `quasiQ` (L2a). File `BLTAudit/PolyGaussChain.lean`.
  - Done 2026-12-03 01:00 UTC at bece8e8: `hasDerivAt_polyPhi`, `hasDerivAt_polyChain`, `polyChain_chain`, `polyPhi_centred_difference`, `polyPhi_chain_succ_eq`, `polyChain_zero`, `polyChain_succ`, `polyPhi_one`, `polyPhi_chain_one_one`, `polyPhi_chain_one_two`, `polyPhi_chain_one_three`, `polyPhi_chain_one_four`, `eval_qPoly`, `polyPhi_qPoly`, `polyPhi_chain_qPoly_one`, `polyPhi_chain_qPoly_two` (verified 761/761, first build). Proved as stated, with `phiStep P = derivative P − C (2π) X P`; `hasDerivAt_polyChain` holds for every `k`, and `polyPhi_centred_difference` is L3b applied to `F k = polyPhi (polyChain P k)` (the bound `M` on `polyPhi (polyChain P 6)` stays a hypothesis, for L3e2). The identifications with `oscPhi, …, oscPhiD4` and `quasiPsi, quasiPsiD, quasiPsiDD` come from the chains of D1 and L2c by uniqueness of derivatives (`polyPhi_chain_succ_eq`, `HasDerivAt.unique`), so no polynomial is expanded. The file imports `BLTAudit.OscillatorGaussian`, `BLTAudit.QuasimodePositive`, `BLTAudit.OscillatorQuasimode` and `BLTAudit.CentredDifference`. Not proved here: Gaussian bounds (L3e2), L3e3–L3e6, and nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1. (A first run on 2026-12-03 claimed the item at 00:13 UTC and lost the browser before uploading; the file was pushed at 00:54 UTC in the same session.)
- [x] L3e2. Gaussian bounds for polynomial–Gaussians (estimated difficulty: moderate): for every `P : Polynomial ℝ` there is
  `C ≥ 0` with `|polyPhi P (y + s)| ≤ C e^{−y²}` for all `y` and `|s| ≤ 1` (`(y + s)² ≥ y²/2 − 1`, `|P.eval z| ≤ (∑ |aᵢ|)(1 + |z|)^n`,
  and `(1 + |y|)^n e^{−(π/2 − 1) y²}` bounded, e.g. from `Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero`). Uses `polyPhi` of L3e1.
  File `BLTAudit/PolyGaussBound.lean`.
  - Done 2026-12-03 01:35 UTC at efb90ae: `abs_pow_le_factorial_exp`, `abs_pow_mul_oscPhi_le`, `sq_le_two_mul_add_sq_add_two`, `polyPhi_gauss_bound`, `polyPhi_abs_le`, `polyChain_gauss_bound` (verified 767/767, first build). Proved as stated, with the explicit constant `C = ∑_{i ≤ natDegree P} |coeff i| (1 + i!) e²`, and by a different route than the hint: `|z|^n ≤ (1 + n!) e^{z²}` (`Real.pow_div_factorial_le_exp`), then `e^{z²} e^{−πz²} ≤ e^{−2z²}` (`π ≥ 3`) and `y² ≤ 2 (y + s)² + 2` for `|s| ≤ 1`. `polyChain_gauss_bound` gives one constant for `polyPhi (polyChain P k)`, `k ≤ 6` (the bound L3e3 needs for the chains of L3e1). The file imports `BLTAudit.PolyGaussChain`. Not proved here: L3e3–L3e6, and nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L3e3. The pointwise residual (estimated difficulty: high; split when attempted): with
  `R h y = −h⁻² (u (y + h) + u (y − h) − 2 u y) + (4 h⁻² sin² (π h y) − (2π − π² h²/2)) u y`, there is `C` with `|R h y| ≤ C h⁴ e^{−y²}` for
  `0 < h ≤ 1` and all `y`: `centred_difference_of_hasDerivAt` (L3b) on the chains of L3e1 for `φ` and `ψ`, `potential_taylor` (L3c), the
  orders `h⁰` and `h²` cancel by `oscPhi_eigen` (D1) and `quasimode_identity` (L2c), and the `h⁴` terms and remainders are bounded by
  L3e2. File `BLTAudit/PointwiseResidual.lean`. (split into L3e3a, L3e3b, L3e3c)
  - Split 2026-12-03 02:10 UTC (hourly task): the residual needs Gaussian-weighted second-difference expansions for `φ` and `ψ`, a Gaussian-weighted potential expansion and the cancellation of orders `h⁰` and `h²`, too much for one file of about 150 lines. Nothing was attempted; `BLTAudit/PointwiseResidual.lean` is now the file of L3e3c.
  - Done 2026-12-03 04:30 UTC (interactive session): every sub-item (L3e3a, L3e3b, L3e3c) is ticked, so this item is complete. Its statement is the conjunction of theirs, with the qualifications recorded in their Done notes. No new Lean file.
- [x] L3e3a. Gaussian second differences (estimated difficulty: moderate): for every `P : Polynomial ℝ` there is `C ≥ 0` with
  `|h⁻² (F (y + h) + F (y − h) − 2 F y) − F₂ y − h² F₄ y / 12| ≤ C h⁴ e^{−y²}` for `0 < h ≤ 1` and all `y`, where `F = polyPhi P`,
  `F₂ = polyPhi (polyChain P 2)`, `F₄ = polyPhi (polyChain P 4)`: `polyPhi_centred_difference` (L3e1) with `M = C e^{−y²}` from
  `polyChain_gauss_bound` (L3e2, `k = 6`, `s ∈ [−h, h]`), then divide by `h²`. Also the coarser `|h⁻² (…) − F₂ y| ≤ C′ h² e^{−y²}` (the
  `F₄` term bounded by `polyChain_gauss_bound` at `s = 0`). File `BLTAudit/GaussSecondDifference.lean`.
  - Done 2026-12-03 03:00 UTC at f0ebb28 (file added at c8a2cd7): `gauss_second_difference`, `gauss_second_difference_coarse`, `second_difference_of_chain_bound`, `abs_div_sq_sub_le` (verified 795/795; this file compiled on its first build). Proved as stated, with `(…) / h²` for `h⁻² (…)`: the fine form with constant `C/360` and the coarse form with `C/360 + C/12`, `C` from `polyChain_gauss_bound` (L3e2). Route as in the item: `polyPhi_centred_difference` (L3e1) with `M = C e^{−y²}` on `[y − h, y + h]`, then `abs_div_sq_sub_le` divides by `h²`. The file imports `BLTAudit.PolyGaussChain` and `BLTAudit.PolyGaussBound`. Not proved here: L3e3b, L3e3c, L3e6, and nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L3e3b. Gaussian-weighted potential (estimated difficulty: moderate): with `V h y = 4 h⁻² sin² (π h y)` and `F = polyPhi P`, there is
  `C ≥ 0` with `|(V h y − (4π² y² − (4π⁴/3) h² y⁴)) F y| ≤ C h⁴ e^{−y²}` and `|(V h y − 4π² y²) F y| ≤ C h² e^{−y²}` for `0 < h ≤ 1`:
  `potential_taylor` (L3c), `y⁶ F y = polyPhi (X⁶ * P) y` and `y⁴ F y = polyPhi (X⁴ * P) y` bounded by `polyPhi_gauss_bound` (L3e2, `s = 0`).
  File `BLTAudit/GaussPotential.lean`.
  - Done 2026-12-03 03:00 UTC at f0ebb28 (file added at c8a2cd7): `gauss_potential`, `pow_mul_polyPhi_bound`, `polyPhi_X_pow_mul` (verified 795/795; this file compiled on its first build). Proved as stated, both bounds with the one constant `C = (8π⁶/45) C₆ + (4π⁴/3) C₄`, where `C₆`, `C₄` bound `|y⁶ F y|`, `|y⁴ F y|` (`polyPhi_X_pow_mul`: `y^n polyPhi P y = polyPhi (Xⁿ P) y`, then `polyPhi_abs_le` of L3e2). The file imports `BLTAudit.PolyGaussChain`, `BLTAudit.PolyGaussBound` and `BLTAudit.SinSquareTaylor`. Not proved here: L3e3c, L3e6, and nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L3e3c. The pointwise residual, the statement of L3e3 (estimated difficulty: moderate once L3e3a–L3e3b are done): with `R h y` as in L3e3
  and `u = oscPhi + h² quasiPsi`, `|R h y| ≤ C h⁴ e^{−y²}` for `0 < h ≤ 1`: L3e3a for `P = 1` (fine form) and `P = qPoly` (coarse form,
  identified through `polyPhi_one`, `polyPhi_chain_one_two`, `polyPhi_chain_one_four`, `polyPhi_qPoly`, `polyPhi_chain_qPoly_two` of L3e1),
  L3e3b, and the cancellation of orders `h⁰` and `h²` by `oscPhi_eigen` (D1) and `quasimode_identity` (L2c), with
  `Λ = 2π − π² h²/2`. File `BLTAudit/PointwiseResidual.lean`.
  - Done 2026-12-03 03:00 UTC at f0ebb28: `pointwise_residual`, `residualR_eq` (verified 795/795, first build). Proved as stated, with `u = quasiU h = oscPhi + h² quasiPsi` and `R = residualR h y = −(u (y + h) + u (y − h) − 2 u y) / h² + (4 / h² · sin² (π h y) − (2π − π² h²/2)) u y`. `residualR_eq` writes `R` exactly as `−a − h² b + c + h² e + h⁴ (π²/2) ψ` (the errors of L3e3a for `P = 1` fine and `P = qPoly` coarse, and of L3e3b for `P = 1` and `P = qPoly`); orders `h⁰` and `h²` cancel by `linear_combination oscPhi_eigen y + h² · quasimode_identity y`. With L3e3a–L3e3c done, the statement of L3e3 is proved (`pointwise_residual`). The file imports `BLTAudit.OscillatorGaussian`, `BLTAudit.OscillatorQuasimode`, `BLTAudit.PolyGaussChain`, `BLTAudit.PolyGaussBound`, `BLTAudit.GaussSecondDifference` and `BLTAudit.GaussPotential`. Not proved here: the sampled residual bound L3e6, and nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L3e4. The periodization through `Q_d` (estimated difficulty: moderate): for `f : ℝ → ℝ` with
  `∀ x, Summable (fun k : ℤ => f (x + k d))` and `1 ≤ d`, `oscQ d (fun j => (periodize d f j : ℂ)) j = ∑' k : ℤ, (D f) (x_j + k d)` with
  `(D f) y = d² (2 f y − f (y − h) − f (y + h)) + 4 d² sin² (π y / d) f y`: the neighbours `j ± 1` in `ZMod (d * d)` sit at `x_j ± h` up to a
  shift of `k` (at the wraparound `x_{j±1} = x_j ± h ∓ d`), `sin² (π y / d)` is `d`-periodic, the potential of `oscQ_apply` (L3a) is
  `4 d² sin² (π x_j / d)`, and `tsum` is linear on summable families. Uses `periodize` of L3d. File `BLTAudit/PeriodizedOperator.lean`.
  - Done 2026-12-03 03:00 UTC at f0ebb28: `oscQ_periodize`, `periodize_perOp`, `tsum_perOp`, `periodize_add_one`, `periodize_sub_one`, `val_add_one_div`, `val_sub_one_div`, `tsum_shift_int`, `sin_sq_shift`, `mod_div_eq` (verified 795/795). Proved as stated, with `D f = perOp d f`. `val_add_one_div` and `val_sub_one_div` give `x_{j±1} = x_j ± h + m d` for some `m : ℤ` (also across the wraparound of `ZMod (d * d)`); `tsum_shift_int` removes the shift by `m d` (via `Equiv.addRight`). The first build (c8a2cd7) failed in `val_add_one_div` and `val_sub_one_div`: `push_cast` turned the cast to `ℤ` of a natural quotient into an integer division, so the two sides no longer matched. Fixed at f0ebb28 by generalizing the quotient before casting. The file imports `BLTAudit.OscillatorOperator` and `BLTAudit.PeriodizationTail`. Not proved here: any bound on `perOp d f`, L3e6, and nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L3e5. Sampled sums of Gaussian-dominated periodizations (estimated difficulty: moderate): for `|g y| ≤ B e^{−y²}` (all `y`) and
  `1 ≤ d`, `∀ x, Summable (fun k : ℤ => g (x + k d))`, and with an absolute constant `K`,
  `h ∑_{j : ZMod (d * d)} (∑' k : ℤ, |g (x_j + k d)|)² ≤ K B²` (`∑_k e^{−(x + k d)²} ≤ c e^{−dist(x, dℤ)²}`, then a Riemann-type bound
  `h ∑_{m ∈ ℤ} e^{−2 (m h)²} ≤ c′`; `summable_exp_abs_int` of L3d may help). File `BLTAudit/SampledGaussSum.lean`.
  - Done 2026-12-03 03:00 UTC at f0ebb28 (file added at c8a2cd7): `sampled_gauss_sum`, `sampleWeight_sum_le`, `abs_shift_tsum_le`, `exp_shift_le`, `exp_neg_sq_le_exp_neg`, `tele_term_up`, `tele_term_down`, `tele_sum_up`, `tele_sum_down` (verified 795/795; this file compiled on its first build). Proved in a stronger form: the summability hypothesis is not needed (the series of `|g (x + k d)|` converges by comparison), and `K = sampledConst = 2 (e^{1/4} tailConst)² e^{1/4} (e + 1)`. Route (not the item's): `e^{−(x + k d)²} ≤ e^{1/4} W(x) e^{−|k|/4}` with `W(x) = e^{−x²} + e^{−(d − x)²}` for `0 ≤ x ≤ d` (`int_le_sq` of I5), so `(∑_k |g|)² ≤ 2 (B e^{1/4} tailConst)² W(x)`; then `e^{−t²} ≤ e^{1/4} e^{−t}` and two telescoping sums give `(1/d) ∑_j W(x_j) ≤ e^{1/4} (e + 1)`. The file imports `BLTAudit.PeriodizationTail`, `BLTAudit.ZakEnergyIdentity` and `BLTAudit.LowerBoundBookkeeping`. Not proved here: L3e6, and nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L3e6. The residual bound, the statement of L3 (estimated difficulty: moderate once L3e3–L3e5 are done): with
  `sampledNorm d b = √(h ∑_j ‖b j‖²)`, `v_d j = (periodize d u j : ℂ)` and `Λ_d = 2π − π² h²/2`, there are `C, D` with
  `sampledNorm d (oscQ d v_d − (Λ_d : ℂ) • v_d) ≤ C h⁴` for `d ≥ D`: by L3e4 the `j`-th entry is `∑' k, R h (x_j + k d)` (the summands are
  `d² (…) + V u − Λ_d u = R h`), then L3e3 and L3e5. File `BLTAudit/OscillatorResidual.lean`.
  - Done 2026-12-03 03:33 UTC at 56c25b9: `oscillator_residual`, `residual_entry`, `perOp_quasiU`, `quasiU_gauss_bound`, `summable_shift_of_gauss` (verified 800/800, first build). Proved in a slightly stronger form: `D = 1` (every `d ≥ 1`), with `C = √sampledConst · C₀`, `C₀` from `pointwise_residual`; `Λ_d` is written `2π − π² (1/d)²/2` and `v_d = quasiV d`. `perOp_quasiU` gives `perOp d u = R h + Λ_d u` exactly for `h = 1/d`, so the `j`-th entry is `∑' k, R h (x_j + k d)` (`residual_entry`, through `oscQ_periodize`); then `sampled_gauss_sum` (L3e5) with the bound of L3e3. The summability of `u` and `R h` along every coset `x + dℤ` (needed by `oscQ_periodize`) comes from `abs_shift_tsum_le` after moving `x` into `[0, d)` (`summable_shift_of_gauss`). With L3e1–L3e6 done, the statement of L3 is proved. The file imports `BLTAudit.OscillatorOperator`, `BLTAudit.OscillatorGaussian`, `BLTAudit.OscillatorQuasimode`, `BLTAudit.PolyGaussChain`, `BLTAudit.PolyGaussBound`, `BLTAudit.PointwiseResidual`, `BLTAudit.PeriodizationTail`, `BLTAudit.PeriodizedOperator` and `BLTAudit.SampledGaussSum`. Not proved here: the spectral gap L4, L5–L7, and nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [-] L4. Uniform spectral separation (A4) (estimated difficulty: very high; split when attempted): for
  large odd `d` every eigenvalue of `Q_d` other than the lowest stays at distance at least a fixed
  `δ > 0` from `Λ_d`, from `λ₀,d → 2π` and `λ₁,d → 6π`: the interpolation identities (A1), the tail bound
  (A2), lower semicontinuity (A3), the upper bounds from sampled `φ` and `x φ`, and the first two
  eigenvalues of `H₀` (`a = ∂ + 2πx`, `H₀ = a* a + 2π`). File `BLTAudit/OscillatorGap.lean`. (split into L4a, L4b, L4c, L4d, L4e, L4f, L4g, L4h)
  - The statement of L4 is proved 2026-12-07 03:05 UTC (interactive Claude session, at the author's request): `osc_gap` (L4h3) gives the gap with `δ = 2π` for large odd `d`, with `λ₀,d → 2π` and `λ₁,d → 6π`, and no named hypothesis. The item stays open only because L4g (L4g3b, L4g3c, the paper's compactness and lower-semicontinuity statements) is open; the gap does not use L4g.
  - Split 2026-12-03 03:50 UTC (interactive session; Josiah chose the paper's route, with the finite parts first): (A4) needs the finite form bounds and interpolation identities (A1)–(A2), the easy half of min–max for the second eigenvalue, sampled Gram and form limits for `φ` and `xφ`, the first two eigenvalues of `H₀`, and the compactness and lower-semicontinuity step (A3). That is far too much for one file. The finite parts come first (L4a–L4e). L4f and L4g need tools this Mathlib lacks: `H¹` and distributional ODE theory for `H₀`, and a Rellich-type compactness theorem. Nothing was attempted; `BLTAudit/OscillatorGap.lean` is now the file of L4h. Notation: `h = 1/d`, `x_j = j.val / d` for `j : ZMod (d * d)`, `ρ (x) = min x (d − x)` (the distance of `x ∈ [0, d)` to `dℤ`), `‖b‖_d² = h ∑_j ‖b j‖²` (`sampledNorm` of L3e6), `φ = oscPhi`, `S_d = periodize`.
- [x] L4a. The form and its tail bound (estimated difficulty: moderate): `oscForm d b = h ∑_j (d² ‖b j − b (j + 1)‖² + 4 d² sin² (π j.val / d²) ‖b j‖²)`
  (`= h · Re ⟨b, Q_d b⟩` by `re_ip_oscQ_eq_sum` of L3a); `potential_ge_sq`: `16 ρ (x)² ≤ 4 d² sin² (π x / d)` for `0 ≤ x < d`
  (`sin t ≥ 2t/π` on `[0, π/2]`, e.g. `Real.mul_le_sin`, and `sin² (π x / d) = sin² (π (d − x) / d)`); hence `kinetic_le_oscForm`
  (`h ∑_j d² ‖b j − b (j + 1)‖² ≤ oscForm d b`) and `moment_le_oscForm` (`h ∑_j ρ (x_j)² ‖b j‖² ≤ oscForm d b / 16`), the finite part of (A2).
  File `BLTAudit/OscillatorTail.lean`.
  - Done 2026-12-03 04:03 UTC at cc4a78a: `oscForm_eq_re_ip`, `potential_ge_sq`, `node_potential_ge`, `kinetic_le_oscForm`, `moment_le_oscForm` (verified 805/805, first build). Proved as stated, for complex `b`. `potential_ge_sq` holds for any real `D > 0` and `0 ≤ x ≤ D`: by `Real.sin_pi_sub` reduce to `ρ = min x (D − x) ≤ D/2`, then `Real.mul_le_sin`. The file imports `BLTAudit.OscillatorOperator`. Not proved here: the interpolation identities (L4b), the integral form of (A2), compactness (L4g) or anything about eigenvalues; nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L4b. The interpolation identities (A1) (estimated difficulty: moderate): on the cell `[x_j, x_j + h]` let
  `I b (x_j + s) = (1 − s/h) b j + (s/h) b (j + 1)` and `J b = b j`. Per cell, as interval integrals over `s ∈ [0, h]`:
  `∫ ‖J b‖² = h ‖b j‖²`, `∫ ‖(I b)′‖² = h⁻¹ ‖b (j + 1) − b j‖²`, `∫ ‖I b‖² = h (‖b j‖² + ‖b (j + 1)‖² + Re (b j · conj (b (j + 1))))/3` and
  `∫ ‖I b − J b‖² = (h/3) ‖b (j + 1) − b j‖²`. Summed over `j : ZMod (d * d)` (the last cell joins across the seam), these give
  the paper's `‖J_d b‖² = ‖b‖_d²`, `∫ |(I_d b)′|² = K_d`, `‖I_d b‖² = ‖b‖_d² − (h²/6) K_d` and `‖I_d b − J_d b‖² = (h²/3) K_d`,
  with `K_d = h ∑_j h⁻² ‖b (j + 1) − b j‖²`. (The paper writes `h²/12` in the last identity, which is the value for the centred
  Voronoi cells it uses for `J_d`. With `J b = b j` on `[x_j, x_j + h)` the constant is `h²/3`. Prove the version that holds, and
  record which convention it uses.) File `BLTAudit/InterpolationIdentities.lean`.
  - Done 2026-12-03 04:45 UTC at b56b226: `integral_quad`, `integral_cellJ`, `hasDerivAt_cellI`, `integral_cellI_deriv`, `integral_cellI`, `integral_cellI'`, `integral_cellI_sub`, `sum_integral_cellJ`, `sum_integral_cellI_deriv`, `sum_integral_cellI`, `sum_integral_cellI_sub` (verified 816/816, first build). Proved for every `h > 0` and every `ZMod N` with `[NeZero N]` (so for `h = 1/d`, `N = d²`), as per-cell interval integrals in the local variable `s ∈ [0, h]`, with `cellI h a b s = (1 − s/h) a + (s/h) b` and `K = h ∑_j h⁻² ‖b (j + 1) − b j‖²`. Convention: the left-endpoint step function `J b = b j` on `[x_j, x_j + h)`, so `‖I b − J b‖² = (h²/3) K`; the paper's `h²/12` is the value for its centred cells. The file imports `BLTAudit.GStandardForm` (A6, for `sum_zmod_add_one`). Not proved here: the step functions as functions on `ℝ` or the circle, compactness and lower semicontinuity (L4g), anything about eigenvalues (L4c–L4h); nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/InterpolationIdentities.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [x] L4c. The second eigenvalue, the easy half of min–max (estimated difficulty: moderate): for a symmetric linear map `T` on a
  finite-dimensional real inner product space, with `LinearMap.IsSymmetric.eigenvalues` and `eigenvectorBasis` (Mathlib), sorted
  `λ₀ ≤ λ₁ ≤ …`: `⟪x, T x⟫ ≥ λ₀ ‖x‖²`; `⟪x, T x⟫ ≥ λ₁ ‖x‖²` when `x` is orthogonal to a `λ₀`-eigenvector; and for every
  two-dimensional subspace `V`, `λ₁ ≤ sup {⟪x, T x⟫ : x ∈ V, ‖x‖ = 1}` (if the dimension is at least 2). Pure linear algebra,
  with no oscillator. File `BLTAudit/MinMaxSecond.lean`.
  - Done 2026-12-03 05:23 UTC at e58133b: `second_le_of_two`, `second_mul_norm_sq_le_of_orth`, `lowest_mul_norm_sq_le`, `second_le_eigenvalues`, `mul_norm_sq_le_inner`, `mul_norm_sq_le_inner_of_orth`, `exists_comb_orth`, `inner_self_apply_eq_sum`, `norm_sq_eq_sum`, `inner_eigvec_apply` (verified 826/826, first build). Proved as stated, with Mathlib's eigenvalues, which are sorted in DECREASING order: `λ₀ = eigenvalues ⟨n − 1, _⟩` and `λ₁ = eigenvalues ⟨n − 2, _⟩`. The two-dimensional subspace is the span of two linearly independent vectors `u, v`, and the supremum appears as one `x = α u + β v ≠ 0` with `λ₁ ‖x‖² ≤ ⟪x, T x⟫`. The proof expands `x` in the eigenvector basis and picks `x` orthogonal to the lowest eigenvector. The file imports only `BLTAudit.Basic`. Not proved here: anything about `Q_d` (L4e, L4h); nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [-] L4d. The sampled Gram matrix and form of `φ` and `xφ` (estimated difficulty: high; split when attempted): for
  `f, g ∈ {φ, xφ}`, `⟨S_d f, S_d g⟩_d → ⟨f, g⟩_{L²}` and `⟨S_d f, Q_d S_d g⟩_d → ⟨f, H₀ g⟩` (`= 2π ⟨f, g⟩` and `6π ⟨f, g⟩` on `φ` and `xφ`;
  `⟨φ, xφ⟩ = 0`), with an explicit rate `O(h)`. Route: a Riemann-sum bound `|h ∑_{m ∈ ℤ} F (m h) − ∫ F| ≤ C h` for `F` with `F`,
  `F′` Gaussian-dominated (mean value on each cell), the products of periodizations (cross terms `k ≠ k′` are `O(e^{−c d²})` by
  L3d), `oscQ_periodize` (L3e4) with the expansions of L3e3a–L3e3b, and the Gaussian moments of L2b. File `BLTAudit/SampledGram.lean`. (split into L4d1, L4d2, L4d3)
  - Split 2026-12-03 05:35 UTC (interactive session). L4e needs less than the limits stated here, and that weaker need avoids Riemann sums and integrals over `ℝ` altogether. For `g = α φ + β xφ`: the parity `j ↦ −j` makes `⟨S_d φ, S_d (xφ)⟩_d = 0` exactly; `‖S_d φ‖_d²` and `‖S_d (xφ)‖_d²` have explicit positive lower bounds; and `H₀ g = 2πα φ + 6πβ xφ` (D1) together with `Q_d S_d g = S_d (perOp d g)` (L3e4) and `perOp d g − H₀ g = O(h²)` (L3e3a–L3e3b) give `⟨S_d g, Q_d S_d g⟩_d ≤ (6π + C h²) ‖S_d g‖_d²`. So L4d is replaced by the three items below. The convergence `⟨S_d f, S_d g⟩_d → ⟨f, g⟩_{L²}` is not needed and is not stated. Nothing was attempted; `BLTAudit/SampledGram.lean` is now the file of L4d3.
- [x] L4d1. Parity of periodizations (estimated difficulty: moderate): `periodize_neg`: for `j : ZMod (d * d)` and `f` with
  `∀ x, Summable (fun k : ℤ => f (x + k d))`, `periodize d f (−j) = periodize d (fun y => f (−y)) j` (`x_{−j} = −x_j + m d` for some
  `m : ℤ`, as in `val_sub_one_div` of L3e4, then `tsum_shift_int` and the reindexing `k ↦ −k`). Hence, for even `f` and odd `g`,
  `∑_j periodize d f j · periodize d g j = 0` (the sum is invariant under `j ↦ −j` and changes sign), in particular
  `⟨S_d φ, S_d (xφ)⟩_d = 0` for `φ = oscPhi`, `xφ = oscPsi` (D1). File `BLTAudit/PeriodizeParity.lean`.
  - Done 2026-12-03 06:00 UTC at 92d8edb: `val_neg_div`, `periodize_neg`, `sum_periodize_even_odd`, `oscPhi_neg`, `oscPsi_neg`, `sum_periodize_oscPhi_oscPsi` (verified 832/832, first build). Proved in a stronger form: `periodize_neg` needs no summability hypothesis (a shift of the summation index and `k ↦ −k` are bijections of `ℤ`, so `tsum` is unchanged even for non-summable series). `val_neg_div` gives `x_{−j} = −x_j + m d` for some `m : ℤ`, also at `j = 0`. The file imports `BLTAudit.OscillatorGaussian`, `BLTAudit.PeriodizationTail` and `BLTAudit.PeriodizedOperator`. Not proved here: L4d2, L4d3, anything about eigenvalues; nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L4d2. Lower bounds for the sampled norms (estimated difficulty: moderate): `h ∑_j (periodize d oscPhi j)² ≥ e^{−2π}` for
  `d ≥ 1` (all terms of `S_d φ` are positive, so `S_d φ ≥ φ` at the nodes; the `d` nodes `x_j ∈ [0, 1)` have `φ (x_j)² ≥ e^{−2π}`), and
  `h ∑_j (periodize d oscPsi j)² ≥ c₁ > 0` for `d ≥ D` (at the nodes `x_j ∈ [1/2, 1)`, `S_d (xφ) = xφ + (tail ≤ C e^{−d²/16})` by L3d,
  and `x φ (x) ≥ e^{−π}/2` there). File `BLTAudit/SampledNormLower.lean`.
  - Done 2026-12-03 06:20 UTC at ef84246: `block_sum_sq_ge`, `oscPhi_bound`, `oscPsi_bound`, `oscPhi_le_periodize`, `periodize_sub_center_le`, `sampled_norm_oscPhi_ge`, `psiK`, `psiThreshold`, `tail_small`, `oscPsi_node_ge`, `sampled_norm_oscPsi_ge` (verified 841/841, first build). Proved with explicit constants: `(e^{−π})² = e^{−2π} ≤ h ∑_j (S_d φ (j))²` for `d ≥ 1`, and `(e^{−4π}/2)² ≤ h ∑_j (S_d (xφ) (j))²` for `d ≥ psiThreshold = ⌈32 e^{1/4} e^{4π} tailConst⌉₊ + 4`. Route for `xφ` (not the item's): the `d` nodes `x_j ∈ [1, 2)` (`j = d + i`, `i < d`) instead of `[1/2, 1)`, where `xφ ≥ e^{−4π}`; `periodize_sub_center_le` bounds `|S_d f (j) − f (x_j)|` by the L3d tail for `d ≥ 4` and `0 ≤ x_j < 2`, and `tail_small` makes that tail at most `e^{−4π}/2`. `block_sum_sq_ge` turns a lower bound on `d` consecutive nodes into one for `h ∑_j`. The file imports `BLTAudit.OscillatorGaussian` and `BLTAudit.PeriodizationTail`. Not proved here: L4d3, anything about eigenvalues; nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L4d3. The sampled form of `α φ + β xφ` (estimated difficulty: moderate): with `g = α φ + β xφ` and `v = (periodize d g ·)`,
  `|Re ⟨v, Q_d v⟩_d − (2π α ⟨v, S_d φ⟩_d + 6π β ⟨v, S_d (xφ)⟩_d)| ≤ C h² (α² + β²)` for `d ≥ 1`, with `‖·‖_d` the sampled norm:
  `oscQ_periodize` (L3e4), `perOp d g − H₀ g = O(h²)` with a Gaussian bound (L3e3a coarse form for `P = 1` and `P = X`, L3e3b coarse
  form, `oscPhi_eigen` and `oscPsi_eigen` of D1), `sampled_gauss_sum` (L3e5) and Cauchy–Schwarz. File `BLTAudit/SampledGram.lean`.
  - Done 2026-12-03 06:40 UTC at 45b147e: `oscCombo`, `comboResid`, `polyPhi_X`, `polyPhi_chain_X_one`, `polyPhi_chain_X_two`, `perOp_polyPhi_coarse`, `abs_comb_le`, `combo_residual`, `sq_tsum_le_of_gauss`, `sampled_sq_le`, `abs_mean_mul_le`, `sampled_form_bound` (verified 851/851, first build). Proved as stated for every `d ≥ 1` and all real `α, β`, with `g = oscCombo α β`, `v j = (periodize d g j : ℂ)`, `⟨a, b⟩_d = (1/d) ip a b` and real parts on all three inner products (the vectors are real); the constant is `C = 2 · sampledConst · (A₁ + A₂) · C_r`. Route as in the item: `perOp_polyPhi_coarse` (L3e3a and L3e3b, coarse forms, for `P = 1` and `P = X`) with `oscPhi_eigen`, `oscPsi_eigen` gives `combo_residual` (`|perOp d g − (2πα φ + 6πβ xφ)| ≤ C_r (|α| + |β|) h² e^{−y²}`); `oscQ_periodize` (L3e4) writes the difference as `h ∑_j v_j r_j`; `abs_mean_mul_le` (Cauchy–Schwarz) and `sampled_sq_le` (from `sampled_gauss_sum`, L3e5) bound it. The file has 257 lines (over the usual 150). It imports `BLTAudit.OscillatorOperator`, `BLTAudit.OscillatorGaussian`, `BLTAudit.PolyGaussChain`, `BLTAudit.PolyGaussBound`, `BLTAudit.GaussSecondDifference`, `BLTAudit.GaussPotential`, `BLTAudit.PeriodizationTail`, `BLTAudit.PeriodizedOperator`, `BLTAudit.SampledGaussSum` and `BLTAudit.OscillatorResidual`. Not proved here: the eigenvalue upper bounds (L4e), the gap (L4h); nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L4e. The upper bounds (estimated difficulty: moderate once L4c–L4d are done): for large `d`, `λ₀,d ≤ 2π + C h` and
  `λ₁,d ≤ 6π + C h`, where `λ₀,d ≤ λ₁,d` are the two lowest eigenvalues of `Q_d` (on real vectors, as in D4): L4c on the span of
  `S_d φ` and `S_d (xφ)`, which is two-dimensional for large `d` by L4d. File `BLTAudit/OscillatorUpper.lean`. (split into L4e1, L4e2)
  - Done 2026-12-03 07:56 UTC (interactive session): every sub-item (L4e1, L4e2) is ticked, so this item is complete, with `C h²` in place of the `C h` asked (`lowest_upper`, `second_upper`), for `d ≥ 1` and `d ≥ psiThreshold` respectively. No new Lean file.
  - Split 2026-12-03 07:05 UTC (interactive session). The repository has `Q_d` only as a map on `ZMod (d * d) → ℂ` (`oscQ`, L3a) and its real form `gStdR` (D4a), not as a symmetric linear map on a real inner product space, which L4c needs for Mathlib's eigenvalues. So the operator comes first. With L4d3 the error is `C h²`, better than the `C h` asked. Nothing was attempted; `BLTAudit/OscillatorUpper.lean` is now the file of L4e2.
- [x] L4e1. `Q_d` as a symmetric real operator (estimated difficulty: moderate): `oscQR d`, the linear map on
  `EuclideanSpace ℝ (ZMod (d * d))` given by `d² gStdR`; `oscQR_isSymmetric` (`∑_j x_j (gStdR y)_j = ∑_j (gStdR x)_j y_j`, by the shifts
  `j ↦ j ± 1`); `inner_oscQR`: `⟪u, oscQR d u⟫ = Re ⟨u, Q_d u⟩` for the complex vector of `u` (`gStd_ofReal` of D4a, `ip_oscQ` of L3a),
  and `‖u‖² = ∑_j u_j²`. File `BLTAudit/OscillatorReal.lean`.
  - Done 2026-12-03 07:22 UTC at 544b3f3: `sum_mul_gStdR_comm`, `gStdRL`, `gStdRL_apply`, `gStdRL_isSymmetric`, `oscQR`, `oscQR_apply`, `oscQR_isSymmetric`, `re_ip_oscQ_eq_inner`, `re_ip_ofReal_eq_inner`, `norm_sq_eq_sum_sq` (verified 864/864, first build). Proved as stated, for real `u, v` in both slots: `Re ⟨u, Q_d v⟩ = ⟪u, oscQR d v⟫`; `gStdRL N` is `G_N` on `EuclideanSpace ℝ (ZMod N)` for every `N` with `[NeZero N]`, and `oscQR d = d² • gStdRL (d * d)`. Symmetry comes from `sum_mul_gStdR_comm` (reindex by `Equiv.subRight 1` and `Equiv.addRight 1`), then `IsSymmetric.smul`. The file imports `BLTAudit.RealQuadForm` (D4a) and `BLTAudit.OscillatorOperator` (L3a). Not proved here: anything about the eigenvalues of `oscQR d` (L4e2, L4h); nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L4e2. The upper bounds (estimated difficulty: moderate): for large `d`, with `λ₀,d`, `λ₁,d` the two lowest eigenvalues of
  `oscQR d` (L4e1), `λ₀,d ≤ 2π + C h²` (`lowest_mul_norm_sq_le` of L4c with `S_d φ`) and `λ₁,d ≤ 6π + C h²` (`second_le_of_two` of L4c
  on the span of `S_d φ` and `S_d (xφ)`, linearly independent by L4d1–L4d2, and `sampled_form_bound` of L4d3; the cross term vanishes by
  L4d1). File `BLTAudit/OscillatorUpper.lean`.
  - Done 2026-12-03 07:56 UTC at 169c789 (file added at 733e9da): `perVec`, `perVec_apply`, `finrank_oscR`, `periodize_oscCombo`, `perVec_combo`, `inner_perVec`, `form_bound_inner`, `le_add_div_of_mul_le`, `lowest_upper_abstract`, `second_upper_abstract`, `sampled_eq_inner`, `lowest_upper`, `second_upper` (verified 876/876). Proved with `C h²`: `lowest_upper` (`λ₀,d ≤ 2π + C h²` for every `d ≥ 1`, constant `C e^{2π}` with `C` of L4d3) and `second_upper` (`λ₁,d ≤ 6π + C h²` for `d ≥ psiThreshold` of L4d2, constant `4 C e^{8π}`), where `λ₀,d = μ ⟨d² − 1, _⟩` and `λ₁,d = μ ⟨d² − 2, _⟩` are Mathlib's eigenvalues of `oscQR d` (L4e1). The arithmetic is separated into `lowest_upper_abstract` and `second_upper_abstract`, valid in any real inner product space. The first build (733e9da) failed: `inner_perVec` and `sampled_eq_inner` lacked the instance `[NeZero (d * d)]`, so `Fintype (ZMod (d * d))` and the inner product could not be found (this broke the whole build for one run); fixed at 169c789. The file imports `BLTAudit.MinMaxSecond`, `BLTAudit.PeriodizeParity`, `BLTAudit.SampledNormLower`, `BLTAudit.SampledGram` and `BLTAudit.OscillatorReal`. Not proved here: the lower bounds (L4f, L4g) or the gap (L4h); nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [-] L4f. The first two eigenvalues of `H₀` (estimated difficulty: very high; split when attempted): in a stated class of
  functions (for example `u` with `u, u′, x u ∈ L²`, enough for the limits produced in L4g), `q₀ (u) = ∫ |u′|² + 4π² x² |u|² ≥ 2π ‖u‖²`
  (from `q₀ (u) = ‖u′ + 2πx u‖² + 2π ‖u‖²`), and `q₀ (u) ≥ 6π ‖u‖²` when `⟨u, φ⟩ = 0` (the paper's argument through
  `H₀ a = a (H₀ − 4π)` and the cutoff estimate). Mathlib has no `H¹` or distributional ODE theory: when this is attempted, either
  prove it in the class where the argument goes through, or record exactly what is missing. File `BLTAudit/OscillatorContinuumGap.lean`. (split into L4f1, L4f2, L4f3, L4f4)
  - Split 2026-12-03 07:20 UTC (hourly task): the item needs an integration by parts on `ℝ`, the ground-state substitution, a sharp weighted
  Poincaré inequality and the passage to the class of L4g, too much for one file of about 150 lines. Route, avoiding `H¹` and Hermite
  completeness: for real `u` write `u = φ w` (`φ = oscPhi > 0`, `a φ = φ′ + 2πx φ = 0`), so `u′ + 2πx u = φ w′`; then
  `q₀ (u) − 2π ‖u‖² = ∫ φ² w′²` and `⟨u, φ⟩ = ∫ φ² w`, and the second bound is the Gaussian Poincaré inequality for the weight
  `φ² = e^{−2πx²}` (variance `1/(4π)`): `∫ φ² w′² ≥ 4π ∫ φ² w²` when `∫ φ² w = 0`. For the gap (A4) in L4h any constant `c > 0` in place
  of `4π` already gives a fixed `δ > 0`; the sharp `4π` is needed only for `λ₁,d → 6π`. Nothing was attempted;
  `BLTAudit/OscillatorContinuumGap.lean` is now the file of L4f4. Class used below: real `u : ℝ → ℝ`, `C¹` with compact support
  (`ContDiff ℝ 1 u`, `HasCompactSupport u`), integrals as Bochner integrals over `ℝ`.
- [x] L4f1. The ground-state factorization (estimated difficulty: moderate): for real `u`, `C¹` with compact support,
  `∫ u′² + 4π² x² u² = ∫ (u′ + 2πx u)² + 2π ∫ u²`, hence `q₀ (u) ≥ 2π ∫ u²`. Route: pointwise
  `(u′ + 2πx u)² = u′² + 4π² x² u² + 2π x (u²)′`, and `∫ x (u²)′ = −∫ u²` by integration by parts on an interval `[−R, R]` containing the
  support (`intervalIntegral.integral_mul_deriv_eq_deriv_mul`, then `intervalIntegral.integral_of_le` and the vanishing outside), with the
  integrability of continuous compactly supported functions (`Continuous.integrable_of_hasCompactSupport`). File `BLTAudit/OscillatorFactorization.lean`.
  - Done in [verification run 347](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47150451195) at 2718731: the build and axiom audit passed (878/878). The factorization and lower bound hold for real compactly supported C¹ functions.
- [x] L4f2. The ground-state substitution (estimated difficulty: moderate): for `w` real, `C¹` with compact support and `u = oscPhi · w`:
  `u′ + 2πx u = oscPhi · w′` pointwise (`hasDerivAt_oscPhi` of D1), so by L4f1 `q₀ (u) − 2π ∫ u² = ∫ oscPhi² w′²`, and
  `∫ u · oscPhi = ∫ oscPhi² w`; conversely every `u` of the class is `oscPhi · (u / oscPhi)` with `u / oscPhi` of the class
  (`oscPhi > 0`). File `BLTAudit/GroundSubstitution.lean`.
  - Done in [verification run 349](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47153201618) at ad1c64c: build and axiom audit passed (882/882). Division by the positive Gaussian gives the converse on the same real compactly supported C¹ class.
- [x] L4f3. The Gaussian Poincaré inequality (estimated difficulty: very high; split when attempted): for `w` real, `C¹` with compact support,
  with `γ = oscPhi²` and `m = ∫ γ w / ∫ γ`: `4π ∫ γ (w − m)² ≤ ∫ γ w′²`. Possible routes: the one-dimensional covariance or Muckenhoupt
  argument with `G (x) = γ (x)⁻¹ ∫_{−∞}^x γ (w − m)` (an explicit ODE solution, so no distribution theory), or the commutator identity
  `(L w)′ = L (w′) + 4π w′` for `L w = −w″ + 4πx w′`. A proof with some explicit `c > 0` in place of `4π` is worth recording as a weaker
  version (it suffices for the gap of L4h, not for `λ₁,d → 6π`). File `BLTAudit/GaussPoincare.lean`.
  - Done at fecc11d: `gauss_poincare` proves the sharp 4π inequality for real compactly supported C¹ functions. Build and axiom audit passed (885/885) in [run 361](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47173085452).
- [x] L4f4. The statement of L4f in the class (estimated difficulty: moderate once L4f1–L4f3 are done): for real `u`, `C¹` with compact
  support, `q₀ (u) ≥ 2π ∫ u²`, and `q₀ (u) ≥ 6π ∫ u²` when `∫ u · oscPhi = 0` (L4f2 with `w = u / oscPhi`, then L4f3 with `m = 0`). The
  docstring must record that the limits produced in L4g are not known to lie in this class: extending the bounds to `u ∈ L²` with
  `u′, x u ∈ L²` needs a density argument (or `H¹`) that this Mathlib lacks. File `BLTAudit/OscillatorContinuumGap.lean`.
  - Done at 5669456 in [run 368](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47177375497): `osc_continuum_test_bounds` proves both bounds on the real compactly supported C¹ class. The build and axiom audit passed (886/886). Extension to the limiting form domain remains open.
- [-] L4g. Compactness and lower semicontinuity (A2)–(A3) (estimated difficulty: very high; split when attempted): for real
  `‖·‖_d`-unit vectors `b_d` with `oscForm d (b_d) ≤ C`, the step functions `J_d b_d` (extended by zero off the circle) have a
  subsequence converging in `L² (ℝ)` to some `u`, with `q₀ (u) ≤ liminf oscForm d (b_d)`, and limits of inner products of two such
  families equal the `L²` inner products of their limits. Uses L4a and L4b. Mathlib has no Rellich–Kondrachov theorem: when this is
  attempted, record what is missing. File `BLTAudit/OscillatorCompactness.lean`. (split into L4g1, L4g2, L4g3)
  - Split 2026-12-06 17:56 UTC (interactive session, at the author's request). What `BLTAudit/OscillatorCompactness.lean` proves so far (the runs listed below) is local: bounds, equicontinuity and one subsequence converging uniformly on bounded intervals. It is now L4g1 and is ticked; the two open parts of the statement are L4g2 (convergence in `L² (ℝ)`) and L4g3 (the form liminf and the inner products). Codex's claim of 2026-12-03 moved to L4g2. No Lean file was changed.
  - Verified partial result at e9fd2a7 ([run 374](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47187156612), 888/888): `osc_sampled_tail_mass_le` bounds the sampled tail by `C/(16 R²)` and `osc_interpolation_error_le` bounds the squared interpolation error by `C h²/3`. Extraction of a strongly convergent subsequence, identification of its weak derivative, the form liminf and convergence of inner products remain open.
  - [Run 384](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47194273514) verified 892/892 declarations at `cdb2c89`. For a shift of `k` cells, `osc_grid_translate_le` bounds the squared sampled L² change by `C (k/d)²`. For `k ≤ d²`, `osc_grid_point_shift_le` bounds the squared change at each node by `C k/d`, giving a uniform one-half Hölder estimate at grid nodes.
  - [Run 391](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47205695105) verified `osc_cell_increment_le` at `dbf2c61`. On each affine interpolation cell, the squared increment is at most `C (t-s)` for `0 ≤ t-s ≤ 1/d`.
  - [Run 398](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47210251694) verified `osc_cross_cell_increment_le` at `2ce8b4d`. Across two partial cells and up to one period of intervening grid edges, squared variation is at most three times the form bound times the forward path length.
  - [Run 405](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47215231301) verified `osc_exists_small_node` and `osc_node_norm_sq_le` at `2abec29`. With sampled mass at most one and oscillator form at most `C`, every node has squared norm at most `2(1+C)`, independently of the grid size.
  - [Run 413](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47238637656) verified `osc_cell_norm_le` at `67e7212`. Throughout each affine cell, the modulus is at most `√(2(1+C))` when the sampled mass is at most one and the oscillator form is at most `C`.
  - At `0d03a76`, the build and axiom audit in [run 420](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47397447199) passed for `osc_compact_subseq_of_increment_bound`. On a fixed compact metric domain, a uniform value bound and a uniform squared increment bound proportional to distance yield a uniformly convergent subsequence. Realizing the grid interpolants on intervals and obtaining one subsequence on the whole line remain open.
  - [Run 424](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47400884597) verified `osc_physical_interp_norm_le` at `fd90eb2`. The cyclic affine interpolant `oscPhysicalInterp` is defined for every real coordinate, with modulus at most `√(2(1+C))` under the sampled mass and energy bounds. The physical-coordinate increment estimate and the whole-line L² limit remain open.
  - [Run 431](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47404290879) verified `osc_physical_same_cell_increment_le` at `2788f40`. For physical points `x ≤ y` in the same cell, the squared interpolant increment is at most `C (y-x)`. The different-cell estimate follows below.
  - [Run 435](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47413455795) verified `osc_physical_cross_cell_increment_le` at `c40510d`. For cells whose integer indices differ by `1+k`, with `k ≤ d²`, squared variation is at most `3 C (y-x)`, including paths across the cyclic seam.
  - [Run 440](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47418672254) verified `osc_physical_unit_increment_le` at `549a362`. For `0 ≤ y-x ≤ 1`, the squared physical increment is at most `3 C (y-x)` independently of grid size, with no cell-index hypothesis.
  - [Run 449](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47458190971) verified `osc_physical_equicontinuous` at `645572a`. Any sequence of positive grid sizes and corresponding grid vectors with a common form bound gives an equicontinuous family of physical interpolants on the real line.
  - [Run 455](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47465154466) verified `osc_physical_interval_subseq` at `022f1bf`. Under common energy and sampled mass bounds (mass at most one), the physical interpolants converge uniformly along a subsequence on any fixed compact interval. The subsequence may depend on the interval. Whole-line extraction, strong L² convergence and the limiting energy bound remain open.
  - [Run 462](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47469791594) verified `osc_physical_exhaustion_subseq` at `2df0627`. With positive grid sizes, a common oscillator energy bound and sampled mass at most one, one strictly increasing subsequence converges uniformly on every `[-m,m]` for natural `m`. A single global L² limit and the energy liminf remain open.
  - [Run 469](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47472525287) verified `osc_physical_global_limit` at `a765540`. Uniqueness of pointwise limits identifies the interval limits on overlaps. One global function on ℝ is the uniform limit on every exhaustion interval along the same subsequence. Strong L² convergence and the form liminf remain open.
  - [Run 476](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47475278817) verified `osc_physical_step_error_sq_le` at `8587bc9`. At every real coordinate, the squared difference between the periodic left-endpoint step interpolant and the affine interpolant is at most `C/d`. The centered zero extension and whole-line L² convergence remain open.
  - [Run 483](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47478549395) verified `osc_centered_step_eventually_eq` at `3fcba59`. The step function extended by zero outside `[-d/2,d/2)` agrees with the periodic step function throughout any fixed bounded interval for all sufficiently large grid periods. Whole-line L² convergence and the form liminf remain open.
  - [Run 490](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47480435515) verified `osc_centered_step_local_limit` at `c9a9cda`. For positive grid periods tending to infinity, sampled mass at most one and uniformly bounded oscillator energy, the centered step functions and affine interpolants converge along one subsequence to the same limit uniformly on bounded intervals. Whole-line L² convergence and the form liminf remain open.
  - [Run 496](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47501999760) verified `osc_centered_step_memLp` at `f41f724`. Every centered zero-extended step function on a nonzero grid belongs to L²(ℝ) for Lebesgue measure, with no mass or energy hypothesis. Uniform integrated tail control and strong L² convergence remain open.
  - [Run 502](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47551188818) verified `osc_physical_step_cell_mass` at `e5bb2e5`. On each half-open physical cell of width `1/d`, the integral of the squared step modulus is exactly its sampled mass, including for negative cell indices. Summing over the centered tails remains open.
  - [Run 509](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47553269392) verified `osc_physical_step_cells_mass` at `2b89eff`. The integral of squared step modulus over any finite union of full physical cells equals the sum of their sampled masses. Controlling cells cut by the centered tail boundary remains open.
  - [Run 518](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47556372877) verified `osc_centered_partial_cell_mass_le` at `e8a7bb7`. On any measurable portion of a single grid cell inside the centered period, the integral of the squared centered step modulus is at most the full sampled cell mass. A uniform bound for the sum over all tail cells remains open.
  - [Run 520](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47558163907) verified `osc_centered_partial_cells_mass_le` at `d175238`. For finitely many distinct integer-indexed cells, the mass over the union of measurable pieces inside the centered period is bounded by the sum of the full sampled cell masses. The remaining tail estimate requires relating the covering indices to the discrete moment bound.
  - [Run 529](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47576292110) verified `osc_centered_tail_selection_le` at `e02af0d`. For measurable pieces of finitely many centered cells with distinct residues and sampled radii at least `R > 0`, their total squared mass is at most `C/(16 R²)` under a form bound `C`. Covering the entire physical tail, including the periodic seam, remains open.
  - [Run 534](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47577598193) verified `osc_centered_cell_radius_le` at `fadb705` (916/916). For every positive integer `d` and `−d/2 ≤ x < d/2`, the sampled circular radius of the cell containing `x` is at least `|x| − 1/d`, including at the periodic seam. Summing the full tail while accounting for repeated residues at the seam remains open.
- [x] L4g1. Local compactness of the interpolants (estimated difficulty: high): for grid sizes `d_n → ∞` and vectors `b_n` with
  `oscForm (d_n) (b_n) ≤ C` and sampled mass `h ∑_j ‖b_n j‖² ≤ 1`: the affine interpolants `oscPhysicalInterp` are bounded by
  `√(2 (1 + C))` and equicontinuous on `ℝ` (squared increments `≤ 3 C |y − x|` for `|y − x| ≤ 1`), and along one subsequence they and
  the centred step functions `oscCenteredStep` (zero off `[−d/2, d/2)`) converge to one function `u`, uniformly on every `[−m, m]`;
  each centred step function is in `L² (ℝ)`, and the mass of measurable pieces of finitely many cells with distinct residues and
  sampled radius `≥ R` is at most `C/(16 R²)`. File `BLTAudit/OscillatorCompactness.lean`.
  - Done 2026-12-06 17:56 UTC (split from L4g; the file was written by Codex in runs 374–534, last at fadb705, and is verified on main): `osc_sampled_tail_mass_le`, `osc_interpolation_error_le`, `cyclic_shift_sq_le`, `osc_grid_translate_le`, `cyclic_point_shift_sq_le`, `osc_grid_point_shift_le`, `osc_cell_increment_le`, `osc_cross_cell_increment_le`, `osc_exists_small_node`, `osc_node_norm_sq_le`, `osc_cell_norm_le`, `osc_compact_subseq_of_increment_bound`, `osc_physical_interp_norm_le`, `osc_physical_same_cell_increment_le`, `osc_physical_cross_cell_increment_le`, `osc_physical_unit_increment_le`, `osc_physical_equicontinuous`, `osc_physical_interval_subseq`, `osc_physical_exhaustion_subseq`, `osc_physical_global_limit`, `osc_physical_step_error_sq_le`, `osc_centered_step_eventually_eq`, `osc_centered_step_local_limit`, `osc_centered_step_memLp`, `osc_physical_step_cell_mass`, `osc_physical_step_cells_mass`, `osc_centered_partial_cell_mass_le`, `osc_centered_partial_cells_mass_le`, `osc_centered_tail_selection_le`, `osc_centered_cell_radius_le`. The run notes under L4g say what each one states. Not proved here: convergence in `L² (ℝ)` (L4g2), the form liminf and the convergence of inner products (L4g3); nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/OscillatorCompactness.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [x] L4g2. Convergence in `L² (ℝ)` (estimated difficulty: very high): under the hypotheses of L4g1, a tail bound uniform in `n`,
  `∫_{|x| ≥ R} ‖oscCenteredStep (b_n) x‖² ≤ C′/(R − 1)²` for `R > 1` (cover the physical tail by cells with `osc_centered_cell_radius_le`
  and bound their mass with `osc_centered_tail_selection_le`; at the periodic seam a residue can occur twice, which costs at most a
  factor 2), hence `u ∈ L² (ℝ)` and the centred step functions converge to `u` in `L² (ℝ)` along the subsequence of
  `osc_centered_step_local_limit` (uniform convergence on `[−m, m]` and the tail bound). Uses L4g1.
  File `BLTAudit/OscillatorCompactnessL2.lean`.
  - Done 2026-12-06 20:29 UTC at 6914a69 (interactive Claude session, at the author's request; second file `BLTAudit/OscillatorL2Convergence.lean`): `osc_centered_step_L2_limit`, `l2_limit_of_local_uniform_of_tight`, `osc_centered_step_tight`, `osc_centered_step_norm_sq_le`, `integral_le_tail_add_middle`, `integral_le_two_mul_add_two_mul`, `aecover_Ioc_neg_nat`, `setIntegral_Ioc_neg_nat_const`, `setIntegral_Ioc_neg_nat_le`, `norm_sub_sq_le_two_mul`, `norm_sub_sq_le_through`, `sq_le_two_mul_sq_add_two_mul_sq` ([run 593](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47697233794), verified 974/974, first build, on Lean 4.36.0). Proved as stated, for complex `b_n`: `osc_centered_step_L2_limit` gives `φ` and `u` with the local uniform convergence of `osc_centered_step_local_limit`, `MemLp u 2 volume` and `∫ ‖oscCenteredStep (b (φ n)) x − u x‖² → 0`. The convergence is stated for the Bochner integral of the squared distance; nothing is stated about `eLpNorm` or the space `Lp`. Route: the abstract `l2_limit_of_local_uniform_of_tight` (locally uniform convergence, the common pointwise bound `2 (1 + C)` and uniformly small tails make the sequence Cauchy for the integrated squared distance, and the intervals `(−i, i]` carry the bounds to the limit, with no Fatou lemma). The tail bound of this item is the note of run 576 below. Not proved: the form liminf and the inner products (L4g3). Codex's claim of 18:07 UTC covered the tail bound; its later branch `verification/l4g2-difference-tail` (a tail bound for differences, not merged) is not used here.
  - [Run 576](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47686559195) verified `osc_centered_tail_cell_cover` and `osc_centered_physical_tail_le` at `004b0ed` (952/952; second build: run 571 failed on two proof steps, which an interactive Claude session fixed at the author's request without changing a statement). For every positive grid size `d`, form bound `C` and `R > 1`, the squared mass of the centered step function on `{|x| ≥ R}` is at most `C/(8 (R − 1)²)`. The far cells are split at zero into two finite sets with distinct residues in each, so a residue that occurs twice at the periodic seam is counted once per side. `u ∈ L² (ℝ)` and convergence in `L² (ℝ)` along the subsequence remain open.
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/OscillatorCompactnessL2.lean` and `BLTAudit/OscillatorL2Convergence.lean` are not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [-] L4g3. Lower semicontinuity and inner products (estimated difficulty: very high; split when attempted): for the limit `u` of
  L4g2, `q₀ (u) ≤ liminf oscForm (d_n) (b_n)` (this needs a weak derivative of `u`: the difference quotients of the interpolants are
  bounded in `L²`; Mathlib has no Rellich–Kondrachov theorem and no `H¹ (ℝ)`, so record what is missing), and for two such families
  the sampled inner products converge to the `L²` inner product of their limits. Uses L4g2.
  File `BLTAudit/OscillatorLowerSemicont.lean`. (split into L4g3a, L4g3b, L4g3c)
  - Split 2026-12-07 01:40 UTC (interactive session, at the author's request): the convergence of inner products follows from L4g2 by Cauchy–Schwarz and needs no derivative, the identity between sampled and integral inner products is a count of cells, and only the form liminf needs a weak derivative. Nothing was attempted; `BLTAudit/OscillatorLowerSemicont.lean` is now the file of L4g3c.
- [x] L4g3a. Inner products of `L²`-convergent families (estimated difficulty: moderate): if `f_n → u` and `g_n → v` in `L² (ℝ)` (the
  integrals of `‖f_n − u‖²` and `‖g_n − v‖²` tend to `0`, all four functions in `MemLp · 2`), then `∫ conj (f_n) g_n → ∫ conj (u) v`
  (Cauchy–Schwarz, `integral_mul_norm_le_Lp_mul_Lq`); applied to the centred step functions of two families that converge along a
  common subsequence (the common subsequence is a hypothesis). Uses L4g2. File `BLTAudit/OscillatorInnerLimit.lean`.
  - Done 2026-12-07 01:47 UTC at 5c57cbb (interactive session, at the author's request): `integrable_conj_mul_of_memLp`, `integrable_norm_mul_of_memLp`, `integral_norm_mul_le_sqrt`, `tendsto_integral_conj_mul_of_L2`, `osc_centered_step_inner_limit` (verified 979/979, first build). Proved as stated: for `f_n, g_n, u, v ∈ L²(ℝ)` with `∫ ‖f_n − u‖² → 0` and `∫ ‖g_n − v‖² → 0`, `∫ conj (f_n) g_n → ∫ conj (u) v`, with the explicit error `√(∫ ‖f_n − u‖²) √(2 ∫ ‖g_n − v‖² + 2 ∫ ‖v‖²) + √(∫ ‖u‖²) √(∫ ‖g_n − v‖²)` (Cauchy–Schwarz from `integral_mul_norm_le_Lp_mul_Lq`); `osc_centered_step_inner_limit` applies it to `oscCenteredStep`. The common subsequence of two families is a hypothesis. The file imports `BLTAudit.OscillatorL2Convergence` (L4g2). Not proved here: L4g3b, L4g3c; nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/OscillatorInnerLimit.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [x] L4g3b. Sampled and integral inner products (estimated difficulty: moderate): for `d ≥ 1` and `b c : ZMod (d * d) → ℂ`,
  `∫ conj (oscCenteredStep b x) · oscCenteredStep c x = (1/d) ∑_j conj (b j) · c j` (the cells of `[−d/2, d/2)`; for odd `d` the two cells
  cut at `±d/2` have the same residue and together have length `1/d`); with L4g3a, the sampled inner products of two families converge to
  `∫ conj (u) v`. Uses L4g1 and L4g3a. File `BLTAudit/OscillatorStepInner.lean`.
  - Done 2026-12-08 03:20 UTC at 18f167a ([run 647](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47977004585), verified 1517/1517; interactive Claude session, at the author's request, taking over the claim of 01:20 UTC, which had pushed nothing): `stepInner_integral_period` (the cell count: for any `G : ZMod (d * d) → E`, `∫_{−d/2}^{d/2} G (⌊x d⌋) = (1/d) ∑_j G j`, since the step function is `d`-periodic and `[0, d)` is `d²` cells of length `1/d`; this also covers the two half cells at `±d/2` for odd `d`), `osc_centered_step_inner` (`∫ conj (oscCenteredStep b x) · oscCenteredStep c x = (1/d) ∑_j conj (b j) · c j`), `osc_sampled_inner_limit` (with L4g3a, the sampled inner products of two families converge to `∫ conj (u) v`). First build (run 643).
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/OscillatorStepInner.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [-] L4g3c. The form liminf (estimated difficulty: very high; split when attempted): for the limit `u` of
  L4g2, `q₀ (u) ≤ liminf oscForm (d_n) (b_n)` (this needs a weak derivative of `u`: the difference quotients of the interpolants are
  bounded in `L²`; Mathlib has no Rellich–Kondrachov theorem and no `H¹ (ℝ)`, so record what is missing). Uses L4g2.
  File `BLTAudit/OscillatorLowerSemicont.lean`. (split into L4g3c1, L4g3c2, L4g3c3)
  - Split 2026-12-08 01:20 UTC (interactive Claude session, at the author's request). The liminf is taken in dual form, which needs no weak derivative. For test functions `φ` (`C¹`, compact support) and `ψ` (continuous, compact support) put `Λ (u; φ, ψ) = −2 Re ∫ conj (u) φ′ − ∫ ‖φ‖² + 2 Re ∫ conj (u) · 2π x ψ − ∫ ‖ψ‖²`. Since `‖a‖² ≥ 2 Re (conj (a) w) − ‖w‖²` pointwise, `Λ (u; φ, ψ) ≤ q₀ (u) = ∫ ‖u′‖² + 4π² x² ‖u‖²` when `u` has a weak derivative in `L²`, and the supremum of `Λ` over `φ, ψ` is `q₀ (u)`. L4g3c1–L4g3c3 are to prove `Λ (u; φ, ψ) ≤ liminf oscForm (d_n) (b_n)` for every `φ, ψ`. Not an item, and not proved: that this supremum equals `q₀ (u)` on the form domain and is `+∞` off it. That needs `H¹ (ℝ)` (weak derivatives, density of test functions), which this Mathlib lacks. Nothing was attempted yet; `BLTAudit/OscillatorLowerSemicont.lean` is now the file of L4g3c3.
- [x] L4g3c1. The form as an integral, and its dual bound at fixed `d` (estimated difficulty: high): with the periodic step function
  `S = oscPhysicalStep b`, `h = 1/d` and the step amplitude `s_d (x) = 2 d sin (π ⌊x d⌋ / d²)` (`oscStepAmp`, of L4g3c2),
  `oscForm d b = ∫_{[−d/2, d/2)} (d² ‖S (x) − S (x + h)‖² + s_d (x)² ‖S (x)‖²)` (the cell count of L4g3b); hence, for continuous `φ, ψ`
  that vanish off `[−M, M]` with `M + 1 < d/2`,
  `−2 Re ∫ conj (oscCenteredStep b) · d (φ (x) − φ (x − h)) − ∫ ‖φ‖² + 2 Re ∫ conj (oscCenteredStep b) · s_d ψ − ∫ ‖ψ‖² ≤ oscForm d b`
  (the pointwise inequality above and the translation invariance of the integral). Uses L4g3b and L4g3c2.
  File `BLTAudit/OscillatorDualForm.lean`.
  - Done 2026-12-08 03:20 UTC at 18f167a ([run 647](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47977004585), verified 1517/1517; interactive Claude session, at the author's request, taking over the claim of 01:20 UTC, which had pushed nothing): `oscForm_eq_integral` (`oscForm d b = ∫_{[−d/2, d/2]} (d² ‖S (x) − S (x + 1/d)‖² + s_d (x)² ‖S (x)‖²)`, from the cell count of L4g3b and `dualForm_sin_sq_floor`: `sin² (π k / d²)` depends only on `k mod d²`) and `osc_dual_bound` (the dual bound as stated, for continuous `φ, ψ` vanishing off `[−M, M]` with `M + 1 < d/2`: the translation `x ↦ x + 1/d` moves the difference onto the step function, and `dualForm_neg_re_mul_le`, `dualForm_re_conj_mul_le` give the pointwise bound by the form integrand on `[−M, M]`, where the centred and periodic steps agree).
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/OscillatorDualForm.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [x] L4g3c2. The limits on the test side (estimated difficulty: moderate): for `d_n → ∞`, `∫ ‖d_n (φ (x) − φ (x − 1/d_n)) − φ′ (x)‖² → 0`
  for `φ` of class `C¹` with compact support, and `∫ ‖s_{d_n} (x) ψ (x) − 2π x ψ (x)‖² → 0` for continuous `ψ` with compact support
  (uniform convergence on a common bounded support). File `BLTAudit/OscillatorTestLimits.lean`.
  - Done 2026-12-08 03:20 UTC at 18f167a ([run 647](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47977004585), verified 1517/1517; interactive Claude session, at the author's request, taking over the claim of 01:20 UTC, which had pushed nothing): `oscStepAmp` (`s_d (x) = 2 d sin (π ⌊x d⌋ / d²)`), `abs_oscStepAmp_sub_le` (`|s_d (x) − 2π x| ≤ (2π + 2π³ (R + 1)³)/d` on `|x| ≤ R` when `π (R + 1) ≤ d`, from `|sin θ − θ| ≤ |θ|³`), `osc_stepAmp_L2_limit`, `testLim_diffQuot_uniform` (the difference quotients of a `C¹` function with compact support converge to `φ′` uniformly, by the mean value inequality and the uniform continuity of `φ′`) and `osc_diffQuot_L2_limit`. One fix after the first build (run 644).
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/OscillatorTestLimits.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [x] L4g3c3. The form liminf in dual form (estimated difficulty: moderate once L4g3c1 and L4g3c2 are done): for `d_n → ∞` and
  `oscCenteredStep (b_n) → u` in `L² (ℝ)`, `Λ (u; φ, ψ) ≤ liminf oscForm (d_n) (b_n)` for every `φ` of class `C¹` and continuous `ψ`, both
  with compact support (`Λ` as in the split note of L4g3c); for the families of L4g2, along its subsequence. The statement with
  `q₀ (u)` in place of the supremum of `Λ` is not proved (it needs `H¹ (ℝ)`). Uses L4g2, L4g3a, L4g3c1, L4g3c2.
  File `BLTAudit/OscillatorLowerSemicont.lean`.
  - Done 2026-12-08 03:20 UTC at 18f167a ([run 647](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47977004585), verified 1517/1517; interactive Claude session, at the author's request, taking over the claim of 01:20 UTC, which had pushed nothing): `oscDualFunctional` (`Λ (u; φ, ψ)`), `osc_dualApprox_tendsto` (the left side of L4g3c1 converges to `Λ (u; φ, ψ)`, by L4g3a and L4g3c2), `osc_dual_liminf` (for every `ε > 0`, `Λ (u; φ, ψ) − ε ≤ oscForm (d_n) (b_n)` for all large `n`), `osc_dual_le_liminf` (`Λ (u; φ, ψ) ≤ liminf oscForm (d_n) (b_n)` when the forms are bounded), `osc_dual_le_bound` and `osc_L2_limit_dual_bound` (for the families of L4g2, along its subsequence: `Λ (u; φ, ψ) ≤ C` for all test functions). Not proved, as the item says: the statement with `q₀ (u)` in place of the supremum of `Λ`, which needs `H¹ (ℝ)`.
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/OscillatorLowerSemicont.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [-] L4h. The gap (A4), the statement of L4 (estimated difficulty: moderate once L4a–L4g are done): `λ₀,d → 2π` and `λ₁,d → 6π`
  along odd `d` (L4e for the upper bounds; L4f and L4g, applied to the first two eigenvectors and their orthogonal limits, for the
  lower bounds), hence for large odd `d` every eigenvalue of `Q_d` other than the lowest is at least `Λ_d + δ` for a fixed `δ > 0`.
  File `BLTAudit/OscillatorGap.lean`. (split into L4h1, L4h2, L4h3)
  - Done 2026-12-07 03:05 UTC (interactive Claude session): every sub-item (L4h1, L4h2, L4h3) is ticked, so this item is complete: the gap (A4), `osc_gap` with `osc_lam0_tendsto` and `osc_lam1_tendsto` (L4h3), holds with no named hypothesis. No new Lean file.
  - Split 2026-12-06 07:20 UTC (hourly task). The upper bounds are done (L4e: `lowest_upper`, `second_upper`), but the lower limits need
  the open compactness step L4g, which an interactive session (Codex) is writing, and the extension of L4f4 to the limit class. So the
  arithmetic of the gap, which needs neither, is separated from the lower limits. Nothing was attempted; `BLTAudit/OscillatorGap.lean` is
  now the file of L4h3.
- [x] L4h1. The gap from the lower limits as a named hypothesis (estimated difficulty: moderate): with `μ` the eigenvalues of `oscQR d`
  (L4e1; Mathlib sorts them decreasingly, so `λ₀,d = μ ⟨d² − 1, _⟩`, `λ₁,d = μ ⟨d² − 2, _⟩`, as in L4e2) and a named hypothesis
  `OscLowerLimitsHyp`: for every `ε > 0`, for all large odd `d`, `λ₀,d ≥ 2π − ε` and `λ₁,d ≥ 6π − ε`. Prove from it and `lowest_upper`,
  `second_upper` (L4e2): `λ₀,d → 2π` and `λ₁,d → 6π` along odd `d`, and a fixed `δ > 0` (for example `δ = 2π`) and `D` with
  `λ₀,d + δ ≤ μ i` for every odd `d ≥ D` and every `i ≠ ⟨d² − 1, _⟩` (`μ` is antitone, so `μ i ≥ λ₁,d`), the gap hypothesis of
  `eigvec_approx` (L5a). The docstring must say that the lower limits are assumed, not proved. File `BLTAudit/OscillatorGapCond.lean`.
  - Done 2026-12-06 11:36 UTC at 7ddfe8f: `oscLam0_upper`, `oscLam1_upper`, `mul_inv_sq_le_of_ceil`, `oscLam0_conv`, `oscLam1_conv`, `oscLam0_tendsto`, `oscLam1_tendsto`, `osc_gap_of_lower` (verified 924/924, first build). Proved as stated from the named hypothesis `OscLowerLimitsHyp` (for every `ε > 0` there is `D` with `λ₀,d ≥ 2π − ε` and `λ₁,d ≥ 6π − ε` for odd `d ≥ D`), with `oscLam0 d = μ ⟨d² − 1, _⟩`, `oscLam1 d = μ ⟨d² − 2, _⟩`: `|λ₀,d − 2π|, |λ₁,d − 6π| ≤ ε` for large odd `d` (and as limits of `k ↦ λ_{2k+1}`), and the gap `λ₀,d + 2π ≤ μ i` for `i ≠ ⟨d² − 1, _⟩` and odd `d ≥ D`, the hypothesis of `eigvec_approx` with `δ = 2π`. The lower limits are assumed, not proved (L4h2). The file imports `BLTAudit.MinMaxSecond` (L4c), `BLTAudit.OscillatorReal` (L4e1) and `BLTAudit.OscillatorUpper` (L4e2). Nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [-] L4h2. The lower limits (estimated difficulty: very high; waits for L4g — leave it while L4g is claimed or open): `OscLowerLimitsHyp`
  of L4h1, from L4g applied to the normalized first two eigenvectors (and their orthogonal limits) and from the bounds of L4f4 extended
  to the limit class of L4g (L4f4 records that this extension needs a density argument or `H¹`, missing from this Mathlib; record what
  is still missing when attempted). File `BLTAudit/OscillatorLowerLimits.lean`. (split into L4h2a, L4h2b, L4h2c, L4h2d, L4h2e)
  - Done 2026-12-07 03:05 UTC (interactive Claude session): every sub-item (L4h2a–L4h2e) is ticked, so this item is complete: `osc_lower_limits : OscLowerLimitsHyp` (L4h2e), by the `C¹` transfer of the split note and not through L4g. No new Lean file beyond those of the sub-items.
  - Split and re-routed 2026-12-07 02:00 UTC (interactive Claude session, at the author's request: "max resources on L4"). The lower limits do not need the compactness step L4g3 or an extension of L4f4 to a limit class. A grid vector `b` can be carried, linearly, into the test class of L4f4 itself: cut it off at radius `2R` (fixed `R`, far from the periodic seam), lift it to an integer sequence `c`, and take `T b (x) = ∑_m c_m χ (d x − m)` with `χ` the quadratic B-spline (`χ (s) = ∫_{s−1}^{s} hat`, which is `C¹` with `χ′ (s) = hat (s) − hat (s − 1)`). Because the hats and the B-splines are partitions of unity, Jensen's inequality gives `∫ (T b)′² ≤` the discrete kinetic energy and `∫ 4π² x² (T b)² ≤` the discrete potential energy up to `O(R²/d² + 1/d)`, the cut-off costs `O(1/R)` of the form (tail bound of L4a), and `∫ (T b)² ≥ ‖b‖_d² − O(1/R² + 1/d²) q_d (b)`. L4f4 applied to `T b₀` and to the combination of `T b₀`, `T b₁` orthogonal to `oscPhi` then gives `λ₀,d ≥ 2π − ε` and `λ₁,d ≥ 6π − ε` for every large `d` (not only odd `d`), with no limit, subsequence, weak derivative or density argument. So this item no longer waits for L4g; L4g3 stays open as a statement of its own (the paper's route), and nothing here uses it. Nothing was attempted yet; `BLTAudit/OscillatorLowerLimits.lean` is now the file of L4h2e. Notation as in L4h1: `μ` the eigenvalues of `oscQR d`, `λ₀,d = oscLam0 d`, `λ₁,d = oscLam1 d`, `q_d = oscForm`, `ρ` the circular radius.
- [x] L4h2a. The quadratic B-spline (estimated difficulty: moderate): `hatFn t = max 0 (1 − |t|)` and `quadSpline s = ∫_{s−1}^{s} hatFn`; `quadSpline` is `C¹` with derivative `hatFn s − hatFn (s − 1)`, lies in `[0, 1]`, vanishes off `(−1, 2)`, has integral `1` (also after `x ↦ d x − a`: `1/d`), and the integer translates of `hatFn` and of `quadSpline` sum to at most `1`, with `∑_{m=a}^{b} quadSpline (s − m) = 1` for `a + 1 ≤ s ≤ b`. File `BLTAudit/QuadSpline.lean`.
  - Done 2026-12-07 03:05 UTC at 8f2af23 ([run 607](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47738648556), verified 1147/1147; the file first built at 778af3c, [run 604](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47735051038)) (interactive Claude session, at the author's request: "max resources on L4"; drafted by subagents of that session): `hatFn`, `quadSpline`, `continuous_hatFn`, `hatFn_nonneg`, `hatFn_le_one`, `hatFn_eq_zero`, `hatFn_ne_zero`, `hasDerivAt_quadSpline`, `deriv_quadSpline`, `contDiff_quadSpline`, `continuous_quadSpline`, `quadSpline_nonneg`, `quadSpline_le_one`, `quadSpline_eq_zero`, `quadSpline_ne_zero`, `hasCompactSupport_quadSpline`, `integral_hatFn`, `integral_quadSpline`, `integral_hatFn_affine`, `integral_quadSpline_affine`, `sum_hatFn_le_one`, `sum_quadSpline_le_one`, `sum_quadSpline_eq_one`, and 34 helpers (among them `hatPrim x = ∫_0^x hatFn` with its values, `quadSpline_eq_prim_sub`, the explicit pieces `quadSpline_eq_left`, `quadSpline_eq_mid`, `quadSpline_eq_right` on `[−1, 0]`, `[0, 1]`, `[1, 2]`, `quadSpline_integral_poly` and the telescoping sums `quadSpline_telescope`, `quadSpline_sum_Icc_telescope`). Proved as stated. Route: `hatPrim` is computed on four regions and lies in `[−1/2, 1/2]`; `quadSpline s = hatPrim s − hatPrim (s − 1)`, so the derivative comes from `Continuous.integral_hasStrictDerivAt`; both partition-of-unity sums come from one telescoping lemma over `Icc a (a + n)` (for the hats through `hatFn t = hatFnCdf t − hatFnCdf (t − 1)`). Not proved here: anything about grid vectors; nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L4h2b. Spline sums of integer sequences (estimated difficulty: high): for `d > 0`, `M : ℕ` and `c : ℤ → ℝ` vanishing for `|m| ≥ M − 2`, `splineSum d M c x = ∑_{|m| ≤ M} c m · quadSpline (d x − m)` is `C¹` with compact support, `∫ (splineSum′)² ≤ d ∑_m (c (m + 1) − c m)²`, `∫ 4π² x² splineSum² ≤ (1/d) ∑_m c_m² · 4π² ((|m| + 2)/d)²`, and `∫ splineSum² ≥ (1/d) ∑_m c_m² − (10/d) ∑_m (c (m + 1) − c m)²` (weighted Cauchy–Schwarz with the partitions of unity of L4h2a). Uses L4h2a. File `BLTAudit/SplineTransfer.lean`.
  - Done 2026-12-07 03:05 UTC at 8f2af23 ([run 607](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47738648556), verified 1147/1147; second build: [run 605](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47737133853) failed on one chain-rule step, `HasDerivAt.comp` with an expected function not written as a composition, fixed at ab540e1) (interactive Claude session, at the author's request: "max resources on L4"; drafted by subagents of that session): `splineSum`, `contDiff_splineSum`, `continuous_splineSum`, `hasCompactSupport_splineSum`, `deriv_splineSum`, `splineSum_kinetic`, `splineSum_potential`, `splineSum_sq_lower`, and 26 helpers (among them the weighted Cauchy–Schwarz `splineSum_weighted_sq_le`: `(∑ w a)² ≤ ∑ w a²` for `w ≥ 0`, `∑ w ≤ 1`; the index shift `splineSum_sum_shift`; `splineSumLocalVar` with `splineSum_localVar_sum_le`). Proved as stated, with the constant `10/d` of route 1 (`∑_m χ_m (c_m − u)² ≤ ∑_{|m−k| ≤ 2} χ_m χ_k (c_m − c_k)²`). Not proved here: the transfer of grid vectors (L4h2d); nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L4h2c. The centred window of `ZMod N` (estimated difficulty: low): `m ↦ (m : ZMod N)` is injective on `[−M, M]` when `2M < N` (so sums of nonnegative terms over `[−M, M]` are at most the sums over `ZMod N`), sums over `ZMod N` are sums over the window `[−⌊N/2⌋, N − ⌊N/2⌋)`, and for `N = d²` and `2|m| ≤ d²` the circular radius of `(m : ZMod N)` is `|m|/d` and `sin² (π (m : ZMod N).val / d²) = sin² (π |m| / d²)`. File `BLTAudit/CenteredWindow.lean`.
  - Done 2026-12-07 03:05 UTC at 8f2af23 ([run 607](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47738648556), verified 1147/1147; the file first built at 778af3c, run 604) (interactive Claude session, at the author's request: "max resources on L4"; drafted by subagents of that session): `intCast_injOn_Icc`, `sum_Icc_intCast_le`, `centredWindow`, `sum_eq_sum_centredWindow`, `two_mul_abs_le_of_mem_centredWindow`, `radius_intCast`, `sin_sq_intCast`, and helpers `window_eq_of_intCast_eq`, `window_injOn`, `window_card`, `window_natCast_pos`, `window_val_eq_of_dvd`, `window_val_of_nonneg`, `window_val_of_neg`, `window_val_real_eq`. Proved as stated; `sin_sq_intCast` uses `sin_sq_shift` (L3e4). Nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L4h2d. The transfer of grid vectors (estimated difficulty: high): `OscTransferHyp` (defined in L4h2e's first file): for every `ε > 0` and all large `d` there is a linear map `T` from real grid vectors to real `C¹` functions with compact support such that `q₀ (T b) ≤ q_d (b) + ε (‖b‖_d² + q_d (b))` and `∫ (T b)² ≥ ‖b‖_d² − ε (‖b‖_d² + q_d (b))`, with `T b = splineSum d M (cut-off of b)` as in the split note. Uses L4a, L4e1, L4h2b, L4h2c. File `BLTAudit/OscillatorTransfer.lean`.
  - Done 2026-12-07 03:05 UTC at 8f2af23 ([run 607](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47738648556), verified 1147/1147, first build) (interactive Claude session, at the author's request: "max resources on L4"; drafted by subagents of that session): `oscTransferHyp`, with `cutR`, `cutSeq`, `cutM`, `formR`, `transferMap` and 50 helpers (prefix `oscT_`; among them `oscT_formR_eq_inner` (`formR d b = (1/d) ⟪b, oscQR d b⟫`), `oscT_formR_eq` (kinetic plus potential part), `oscT_kinetic_sum`, `oscT_potential_sum`, `oscT_mass_sum`, `oscT_upper`, `oscT_lower`). Proved as stated, with `T = transferMap d R` for `R` with `1 ≤ R` and `4 ≤ R ε` and `D = ⌈16 R⌉₊ + ⌈800 R²/ε⌉₊`; the sine error is taken as `π⁴ R² h²` (larger than the `5π⁴R²/(12 d²)` of the split note, with integer coefficients). The file imports `BLTAudit.SplineTransfer`, `BLTAudit.CenteredWindow`, `BLTAudit.OscillatorLowerFromTransfer`, `BLTAudit.OscillatorTail`, `BLTAudit.OscillatorReal`, `BLTAudit.EdgeAngleComparison` and `BLTAudit.OscillatorFactorization`. Nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L4h2e. The lower limits, the statement of L4h2 (estimated difficulty: moderate): `osc_lower_limits_of_transfer`: `OscTransferHyp` implies `OscLowerLimitsHyp` (L4f4 on `T b₀` gives `λ₀,d ≥ 2π − ε`; on the nonzero combination of `T b₀`, `T b₁` orthogonal to `oscPhi`, whose Rayleigh quotient is at most `λ₁,d`, it gives `λ₁,d ≥ 6π − ε`); and `osc_lower_limits : OscLowerLimitsHyp` with L4h2d. Uses L4c, L4f4, L4h1, L4h2d. Files `BLTAudit/OscillatorLowerFromTransfer.lean` and `BLTAudit/OscillatorLowerLimits.lean`.
  - Done 2026-12-07 03:05 UTC at 8f2af23 ([run 607](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47738648556), verified 1147/1147; `OscillatorLowerFromTransfer` first built at 778af3c, run 604) (interactive Claude session, at the author's request: "max resources on L4"; drafted by subagents of that session): `OscTransferHyp`, `osc_lower_limits_of_transfer`, `osc_lower_limits`, and helpers `oscLowerT_arith`, `oscLowerT_scaled`, `oscLowerT_integrable_mul_oscPhi`, `oscLowerT_orth_coeffs`, `oscLowerT_lam0`, `oscLowerT_apply_comb`, `oscLowerT_integral_comb`, `oscLowerT_lam1`. Proved as stated: `osc_lower_limits : OscLowerLimitsHyp` has no named hypothesis (it is `osc_lower_limits_of_transfer oscTransferHyp`), and the bounds hold for every `d ≥ D`, odd or not. Nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L4h3. The statement of L4 (estimated difficulty: low once L4h1 and L4h2 are done): L4h1 with the hypothesis discharged by L4h2,
  so the gap of L4 holds with no named hypothesis. File `BLTAudit/OscillatorGap.lean`.
  - Done 2026-12-07 03:05 UTC at 8f2af23 ([run 607](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47738648556), verified 1147/1147, first build) (interactive Claude session, at the author's request: "max resources on L4"; drafted by subagents of that session): `osc_lam0_conv`, `osc_lam1_conv`, `osc_lam0_tendsto`, `osc_lam1_tendsto`, `osc_gap`: the statements of `oscLam0_conv`, `oscLam1_conv`, `oscLam0_tendsto`, `oscLam1_tendsto`, `osc_gap_of_lower` (L4h1) with `OscLowerLimitsHyp` discharged by `osc_lower_limits` (L4h2). So the gap (A4) of L4 holds with no named hypothesis: `λ₀,d → 2π`, `λ₁,d → 6π` along odd `d`, and for large odd `d` every eigenvalue of `oscQR d` other than the lowest is at least `λ₀,d + 2π`. Not proved here: L4g3b and L4g3c (still open, and not used), L5b4 (which can now discharge `OscLowerLimitsHyp` in L5b3); nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
  - Not needed by the final proof (noted 2026-12-08 at the author's request): `BLTAudit/OscillatorGap.lean` is not imported, directly or indirectly, by `MainAllD` (Theorem 1.1) or `GaussVortexAllD` (O5), so the proofs of Theorem 1.1, Theorem 4.1 and Proposition 3.1 do not use it.
- [-] L5. Quantitative eigenvector approximation (A7) (estimated difficulty: high): an abstract step for a
  real symmetric operator with a simple lowest eigenvalue, unit ground vector `h`, the rest of the
  spectrum at distance `≥ δ` from `Λ`, and a unit `w` with `‖(Q − Λ) w‖ ≤ ε` and `⟨w, h⟩ ≥ 0`:
  `‖w − h‖ ≤ C ε / δ`; then with L3, L4 and the positive ground vector of D4c,
  `‖h_d − w_d‖_d ≤ C h⁴`, `w_d = v_d / ‖v_d‖_d`. File `BLTAudit/OscillatorEigenvector.lean`. (split into L5a, L5b)
  - Done 2026-12-07 03:45 UTC (interactive Claude session): every sub-item (L5a, L5b) is ticked, so this item is complete: the eigenvector approximation (A7), `ground_approx_uncond` (L5b4), holds with no named hypothesis. No new Lean file.
  - Split 2026-12-03 06:25 UTC (interactive session). The abstract step is pure linear algebra and needs none of L4, so it is separated from the application, which needs the gap L4h. (L4e waits for L4d3, which the hourly task is writing; L4f and L4g need tools Mathlib lacks.) Nothing was attempted; `BLTAudit/OscillatorEigenvector.lean` is now the file of L5b.
- [x] L5a. The abstract eigenvector step (estimated difficulty: moderate): for a symmetric linear map `T` on a finite-dimensional
  real inner product space with Mathlib's eigenvalues `μ_i` and orthonormal eigenvector basis `b_i` (as in L4c), an index `i₀` and
  `δ > 0` with `Λ + δ ≤ μ_i` for every `i ≠ i₀`, and a unit `w` with `‖T w − Λ w‖ ≤ ε` and `⟨b_{i₀}, w⟩ ≥ 0`: `‖w − b_{i₀}‖ ≤ 2 ε / δ`
  (expand `w` in the basis; the components off `i₀` have square sum `s ≤ ε²/δ²`, and `(1 − ⟨b_{i₀}, w⟩)² ≤ s`). File
  `BLTAudit/EigvecApprox.lean`.
  - Done 2026-12-03 07:05 UTC at 09a5897: `inner_eigvec_eigvec`, `norm_sq_sub_smul_eq_sum`, `norm_sq_sub_eigvec_eq_sum`, `off_sq_sum_le`, `eigvec_approx` (verified 856/856, first build). Proved as stated, for any index `i₀` (not only the lowest), with no assumption on `μ_{i₀}`: the gap hypothesis is `Λ + δ ≤ μ_i` for `i ≠ i₀`. Route as in the item: `‖w‖² = c² + s`, `‖w − b_{i₀}‖² = (c − 1)² + s` and `δ² s ≤ ‖T w − Λ w‖²` (`off_sq_sum_le`), with `c = ⟨b_{i₀}, w⟩ ∈ [0, 1]`, so `‖w − b_{i₀}‖² ≤ 2 s ≤ 2 ε²/δ²`. The file imports `BLTAudit.MinMaxSecond` (L4c). Not proved here: anything about `Q_d` (L5b); nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [-] L5b. The ground vector of `Q_d` (estimated difficulty: high): with L5a, L3 (`oscillator_residual`), the gap L4h and the
  positive ground vector of D4c, `‖h_d − w_d‖_d ≤ C h⁴`, `w_d = v_d / ‖v_d‖_d`. File `BLTAudit/OscillatorEigenvector.lean`. (split into L5b1, L5b2, L5b3, L5b4)
  - Done 2026-12-07 03:45 UTC (interactive Claude session): every sub-item (L5b1–L5b4) is ticked, so this item is complete: `ground_approx_uncond` (L5b4) gives `‖h_d − w_d‖_d ≤ C h⁴` along odd `d` with no named hypothesis. No new Lean file.
  - Split 2026-12-06 12:55 UTC (hourly task). L4g is claimed by an interactive session (Codex) and L4h2 waits for it, so this was the
  first item open to the hourly task, but it joins four steps, too many for one file of about 150 lines: moving the residual of L3
  (complex, `sampledNorm`) to the real operator `oscQR d` of L4e1 together with a lower bound for `‖v_d‖_d`; applying `eigvec_approx`
  (L5a), whose gap must hold above `Λ_d = 2π − π² h²/2` and not only above `λ₀,d`; identifying Mathlib's lowest eigenvector, up to sign,
  with the positive minimizer of D4c; and removing the lower limits, which so far enter only as `OscLowerLimitsHyp` (L4h1). Nothing was
  attempted; `BLTAudit/OscillatorEigenvector.lean` is now the file of L5b3.
- [x] L5b1. The normalized quasimode in real form (estimated difficulty: moderate): `quasiVR d : EuclideanSpace ℝ (ZMod (d * d))`, the
  real vector `j ↦ periodize d (quasiU (1/d)) j` of `quasiV` (L3e6), and `w_d = ‖quasiVR d‖⁻¹ • quasiVR d`: there are `C, D` with
  `‖w_d‖ = 1` and `‖oscQR d w_d − Λ_d • w_d‖ ≤ C h⁴` for `d ≥ D`, `Λ_d = 2π − π² h²/2`. Route: `oscQ d (quasiV d)` is the complex vector
  of `oscQR d (quasiVR d)` (`oscQR_apply`, L4e1), so `sampledNorm d r / sampledNorm d v = ‖r‖ / ‖v‖` (the factor `√h` cancels);
  `oscillator_residual` (L3e6) bounds the numerator, and `h ∑_j v_d (j)² ≥ c > 0` for `d ≥ D` comes from `v_d ≥ S_d φ − h² |S_d (qφ)|`
  with `sampled_norm_oscPhi_ge` (L4d2), or directly from the positivity `corrected_state_pos_inv` (L2a) and `oscPhi_le_periodize`
  (L4d2) on one block. File `BLTAudit/QuasimodeReal.lean`.
  - Done 2026-12-06 14:50 UTC at 457152b: `quasiU_ge_half`, `quasiU_le_periodize`, `sampled_norm_quasiU_ge`, `quasiV_residual_entry`, `quasimode_real` (verified 929/929, first build). Proved as stated with `D = 1` (every `d ≥ 1`) and `C = C₀ / (e^{−π}/2)`, `C₀` of `oscillator_residual`: `quasiVR d = perVec d (quasiU (1/d))`, `quasiWR d = ‖quasiVR d‖⁻¹ • quasiVR d` (needs `[NeZero (d * d)]`). The lower bound `h ‖quasiVR d‖² ≥ (e^{−π}/2)²` comes from `quasiU ≥ oscPhi/2` (`quasiQ_ge`, `π ≤ 4`) on the `d` nodes in `[0, 1]` (`block_sum_sq_ge`), not from `sampled_norm_oscPhi_ge`. The file imports `BLTAudit.QuasimodePositive`, `BLTAudit.SampledNormLower`, `BLTAudit.OscillatorResidual`, `BLTAudit.OscillatorReal` and `BLTAudit.OscillatorUpper`. Not proved here: L5b2–L5b4; nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L5b2. The approximation under the lower limits (estimated difficulty: moderate): from `OscLowerLimitsHyp` (L4h1), for odd `d ≥ D`,
  with `b₀` the eigenvector of `oscQR d` at `⟨d² − 1, _⟩` (`eigenvectorBasis`, as in L4e2) multiplied by the sign of `⟪b₀, w_d⟫`:
  `‖w_d − ± b₀‖ ≤ C h⁴`, by `eigvec_approx` (L5a) with `Λ = Λ_d`, `δ = 2π`; the gap `Λ_d + 2π ≤ μ_i` for `i ≠ ⟨d² − 1, _⟩` holds since
  `Λ_d ≤ 2π`, `μ_i ≥ λ₁,d` (`second_le_eigenvalues`, L4c) and `λ₁,d ≥ 6π − π` (the hypothesis). The docstring must say that the lower
  limits are assumed. File `BLTAudit/QuasimodeApprox.lean`.
  - Done 2026-12-06 15:35 UTC at cbb8118: `norm_oscB0`, `norm_oscB0s`, `inner_oscB0s_nonneg`, `quasimode_approx` (verified 933/933, second build: the first failed on one `rw` in the negative-sign case, fixed by stating the type of the intermediate bound). Proved as stated from the named hypothesis `OscLowerLimitsHyp`, with `oscI0 d = ⟨d² − 1, _⟩`, `oscB0 d` the eigenvector of `oscQR d` there and `oscB0s d = ± oscB0 d` (the sign making `⟪± b₀, w_d⟫ ≥ 0`): there are `C ≥ 0` and `D` with `‖quasiWR d − oscB0s d‖ ≤ C h⁴` for odd `d ≥ D`; `C = C₁/π` with `C₁` of `quasimode_real`, `D = max D₁ 2` with `D₁` of the hypothesis at `ε = π`. When `⟪b₀, w_d⟫ < 0`, `eigvec_approx` is applied to `−w_d`. The lower limits are assumed, not proved (L4h2). The file imports `BLTAudit.MinMaxSecond` (L4c), `BLTAudit.EigvecApprox` (L5a), `BLTAudit.OscillatorGapCond` (L4h1) and `BLTAudit.QuasimodeReal` (L5b1). Not proved here: L5b3–L5b4; nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L5b3. The statement of L5b under the lower limits (estimated difficulty: high): the lowest eigenvector `± b₀` of L5b2, with the
  sign making `⟪± b₀, w_d⟫ ≥ 0`, is the positive minimizer `w` of `ground_state` (D4c) for `N = d²`: `⟪u, oscQR d u⟫ ≥ λ₀,d ‖u‖²`
  (`lowest_mul_norm_sq_le`, L4c, with equality at `b₀`) makes `b₀` a minimizer of `quadR` on the unit sphere, so `b₀ = ± w`
  (`isGround_unique`), and the sign is `+` because `w_d > 0` and `w > 0`; rescaled to `‖·‖_d`-unit vectors, `‖h_d − w_d‖_d ≤ C h⁴`
  for large odd `d`, still under `OscLowerLimitsHyp`. File `BLTAudit/OscillatorEigenvector.lean`.
  - Done 2026-12-06 16:45 UTC at ae1272a: `inner_oscQR_self`, `inner_oscB0_self`, `inner_oscB0s_self`, `isGround_oscB0s`, `quasiVR_pos`, `quasiWR_pos`, `oscB0s_eq_ground`, `sampledNorm_sqrt_mul`, `ground_approx` (verified 942/942, first build). Proved as stated from the named hypothesis `OscLowerLimitsHyp`: `⟪u, oscQR d u⟫ = d² quadR u`, so `± b₀` minimizes `quadR` on the unit sphere (`lowest_mul_norm_sq_le`), and for every positive minimizer `w` (`IsGround w`, `0 < w j`; it exists and is unique by `ground_state`) `oscB0s d = w` (`isGround_unique`; the sign `−` contradicts `⟪± b₀, w_d⟫ ≥ 0` because every entry of `w_d` is positive). The identification holds for every `d`, with no hypothesis. `ground_approx`: there are `C ≥ 0`, `D` with `‖w_d − w‖ ≤ C h⁴` and `‖√d · w − √d · w_d‖_d ≤ C h⁴` (`sampledNorm`, `‖√d · x‖_d = ‖x‖`) for odd `d ≥ D`, with `C`, `D` of `quasimode_approx`. The lower limits are assumed, not proved (L4h2). The file imports `BLTAudit.MinMaxSecond` (L4c), `BLTAudit.OscillatorReal` (L4e1), `BLTAudit.OscillatorGapCond` (L4h1), `BLTAudit.QuasimodeReal` (L5b1), `BLTAudit.GroundState` (D4c) and `BLTAudit.QuasimodeApprox` (L5b2). Not proved here: L5b4; nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L5b4. L5b with no named hypothesis (estimated difficulty: low once L4h2 and L5b3 are done): L5b3 with `OscLowerLimitsHyp`
  discharged by L4h2. File `BLTAudit/OscillatorEigenvectorUncond.lean`.
  - Done 2026-12-07 03:45 UTC at 59c8e22 ([run 611](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47742924707), verified 1149/1149, first build; interactive Claude session, at the author's request): `quasimode_approx_uncond`, `ground_approx_uncond`. Proved as stated: the statements of `quasimode_approx` (L5b2) and `ground_approx` (L5b3) with `OscLowerLimitsHyp` discharged by `osc_lower_limits` (L4h2), so for every odd `d ≥ D` and every positive minimizer `w` of D4c, `± b₀ = w`, `‖w_d − w‖ ≤ C h⁴` and `‖√d · w − √d · w_d‖_d ≤ C h⁴`, with no named hypothesis. The file imports `BLTAudit.OscillatorEigenvector` (L5b3) and `BLTAudit.OscillatorLowerLimits` (L4h2). Not proved here: [HA] (L6d); nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [-] L6. The uniform Zak approximation [HA] (A8)–(A9) (estimated difficulty: very high): the exact
  identity `Z_d S_d f (m, n) = Z f (m/d, n/d)` (A8), the bound `sup |Z_d e| ≤ d ‖e‖_d` (Cauchy–Schwarz),
  and with L5 and the boundedness of `Z ψ` on the unit square, `ZakApproxHyp C` for some `C` in the
  coordinates of H10 (`d · zak g_d q r` against `F (r/d, (−q)/d)`). File `BLTAudit/ZakApproxProof.lean`. (split into L6a, L6b, L6c, L6d)
  - Done 2026-12-07 04:35 UTC (interactive Claude session): every sub-item (L6a–L6d) is ticked, so this item is complete: `zak_approx` (L6d) proves `ZakApproxHyp C` for some `C`, i.e. [HA], with no named hypothesis. No new Lean file.
  - Split 2026-12-06 14:45 UTC (hourly task). L4g is claimed by an interactive session (Codex), with L4h2–L4h3 waiting for it, and
  L5b1 is claimed by the formalize task (since 13:12 UTC), with L5b2–L5b4 built on its `w_d`; L6 was the first item left, but it joins
  an exact identity, an elementary bound, the Zak transform of the correction `h² ψ` and the assembly with L5b, too much for one file.
  The first three need nothing from L5. (L5 still reads `- [ ]` although it was split into L5a, L5b on 2026-12-03; left as it is.)
  Nothing was attempted; `BLTAudit/ZakApproxProof.lean` is now the file of L6d.
- [x] L6a. The sampled Zak identity (A8) (estimated difficulty: moderate): for `f : ℝ → ℝ` with `k ↦ f (x + k)` summable over `ℤ`
  (Gaussian decay; reuse the summability lemmas of `PeriodizationTail`), `zak (fun j => (periodize d f j : ℂ)) q r =
  (√d)⁻¹ · ∑' m : ℤ, f (r.val / d + m) · e^{2πi m q.val / d}`: write `j = b d + r`, so `(j.val : ℝ) / d = r.val / d + b.val`, and
  reindex `m = b.val + k d` (`ZMod d × ℤ ≃ ℤ`; `stdAddChar (q * b) = e^{2πi q.val b.val / d}`). For `f = oscPhi` the series is
  `2^{−1/4} gaussZak (r.val / d) ((−q).val / d)` (substitute `m = −r'` in `gaussZak`; `gauss = 2^{1/4} oscPhi`). The docstring must
  record this coordinate and sign convention against the paper's `Z f (m/d, n/d)`. File `BLTAudit/SampledZak.lean`.
  - Done 2026-12-06 17:45 UTC at 1049122: `zakSplit_injective`, `zakSplit_surjective`, `tsum_zakSplit`, `summable_sampledZakTerm`, `zak_periodize_block`, `zak_periodize`, `gaussZak_eq_sampledZak`, `zak_periodize_oscPhi` (verified 950/950, second build: the first failed on the anonymous constructor of the pair in `zakSplit_surjective`). Proved as stated, with `sampledZakTerm d f x q m = f (x + m) e^{2πi m q / d}` and the summability hypothesis on `m ↦ f (r.val / d + m)` over `ℤ` (`zak_periodize`); `tsum_zakSplit` reindexes by the bijection `(b, k) ↦ b.val + k d`. For the Gaussian, `2^{1/4} √d · zak (S_d oscPhi) q r = gaussZak (r.val / d) ((−q).val / d)` (`zak_periodize_oscPhi`; summability from `summable_shift_of_gauss`). Convention: `zak` takes frequency `q` first and position `r` second, `gaussZak` position first with frequency `−q`, as in H10. The file imports `BLTAudit.PeriodizationTail` (L3d), `BLTAudit.FiniteZakModulation` (A3c), `BLTAudit.FiniteZakUnitary` (A3a), `BLTAudit.OscillatorGaussian` (D1) and `BLTAudit.OscillatorResidual` (L3e6). Not proved here: L6b–L6d; nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L6b. The sup bound for the finite Zak transform (estimated difficulty: low): `‖zak e q r‖ ≤ Real.sqrt (∑ j, ‖e j‖ ^ 2)` for
  every `e : ZMod (d * d) → ℂ` (triangle inequality, `‖stdAddChar _‖ = 1`, Cauchy–Schwarz over the `d` distinct points `b d + r`),
  hence `‖(d : ℂ) * zak e q r‖ ≤ d * √d * sampledNorm d e` (`sampledNorm`, L3e6), the paper's `sup |Z_d e| ≤ d ‖e‖_d` in these
  normalizations. File `BLTAudit/ZakSupBound.lean`.
  - Done 2026-12-06 18:38 UTC at 76ddfcb: `norm_zak_sq_le`, `norm_zak_le`, `sqrt_mul_sampledNorm`, `norm_zak_le_sampledNorm`, `norm_natCast_mul_zak_le` (verified 955/955, first build). Proved as stated: `‖zak e q r‖ ≤ √(∑_j ‖e j‖²)` and `‖(d : ℂ) * zak e q r‖ ≤ d · √d · sampledNorm d e`, also `‖zak e q r‖ ≤ √d · sampledNorm d e`; the route is `parseval_zak` (A3a) with one term of a nonnegative sum at most the sum, in place of Cauchy–Schwarz. The file imports `BLTAudit.FiniteZakUnitary` (A3a) and `BLTAudit.OscillatorResidual` (L3e6). Not proved here: L6c, L6d; nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L6c. The Zak transform of the corrected Gaussian (estimated difficulty: moderate): with L6a for `quasiU h = oscPhi + h² quasiPsi`
  (`PointwiseResidual`), `‖√d · zak (quasiV d) q r − 2^{−1/4} gaussZak (r.val / d) ((−q).val / d)‖ ≤ C h²` for all `q r` and `d ≥ 1`,
  from `∑' m |quasiPsi (x + m)| ≤ C` for `x ∈ [0, 1]` (`quasiPsi` is a polynomial times `oscPhi`; `PolyGaussBound`).
  File `BLTAudit/QuasimodeZak.lean`.
  - Done 2026-12-06 19:41 UTC at a59c77f: `norm_sampledZakTerm`, `sampledZakTerm_quasiU`, `sampleWeight_le_two`, `quasiPsi_shift_tsum_le`, `quasiV_zak_approx` (verified 962/962, first build). Proved as stated, for every `d ≥ 1` (`[NeZero d]`) and all `q r`: `‖√d · zak (quasiV d) q r − (2^{1/4})⁻¹ · gaussZak (r.val / d) ((−q).val / d)‖ ≤ C h²` with one `C` (`quasiV_zak_approx`). Route: `zak_periodize` (L6a) for `quasiU h`, `gaussZak_eq_sampledZak` (L6a), the summand splits as the `oscPhi` summand plus `h²` times the `quasiPsi` summand (`sampledZakTerm_quasiU`), and `∑' m |quasiPsi (x + m)| ≤ B` for `x ∈ [0, 1]` (`quasiPsi_shift_tsum_le`, from `polyPhi_abs_le qPoly` and `abs_shift_tsum_le` with period `1`). The file imports `BLTAudit.PeriodizationTail` (L3d), `BLTAudit.PolyGaussChain` (L3e1), `BLTAudit.PolyGaussBound` (L3e2), `BLTAudit.PointwiseResidual` (L3e3c), `BLTAudit.SampledGaussSum` (L3e5), `BLTAudit.OscillatorResidual` (L3e6) and `BLTAudit.SampledZak` (L6a). Not proved here: L6d; nothing toward [HA], [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L6d. [HA] from the ground vector (estimated difficulty: high; split when attempted): `ZakApproxHyp C` (H10) for some `C`, from
  L5b4 (`groundC d` is a nonzero multiple of the ground vector `± b₀` of L5b), L6b applied to the difference of the normalized
  `groundC d` and `w_d`, and L6c, with `c_d` a nonzero multiple of `√d · ‖quasiVR d‖`; check that the powers of `d` give `C / d²`
  (L6c contributes `C h²`, L6b turns `C h⁴` into `C d^{3/2} h⁴`). File `BLTAudit/ZakApproxProof.lean`.
  - Done 2026-12-07 04:35 UTC at 2fc8952 ([run 614](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47749458843), verified 1157/1157, first build; interactive Claude session, at the author's request): `zak_approx`, `isGround_groundR`, `quasiVR_norm_sq_le`, `zakApprox_algebra`, `zakApprox_zak_const_mul`, `zakApprox_zak_remainder`, `zakApprox_quasiWR_entry`, `zakApprox_norm_quasiVR_pos`. Proved as stated, with no split: `zak_approx : ∃ C, ZakApproxHyp C`, i.e. [HA] with no named hypothesis. With `c_d = √d / (2^{1/4} ‖v_d‖)` (`v_d = quasiVR d`, `w_d = v_d / ‖v_d‖`), `c_d⁻¹ · d · zak g_d − F = 2^{1/4} (√d · zak v_d − 2^{−1/4} F) + 2^{1/4} ‖v_d‖ √d · zak (g_d − w_d)` (`zakApprox_algebra`); the first term is at most `2^{1/4} C₁ h²` (L6c), and the second at most `2^{1/4} √K √d · √d · C₂ h⁴ = 2^{1/4} √K C₂ h³`, from `‖zak e‖ ≤ ‖e‖` (L6b, `zakApprox_zak_remainder`), `‖v_d‖² ≤ K d` (`quasiVR_norm_sq_le`, from `sampled_sq_le` of L4d3 and `quasiU_gauss_bound`) and `‖w_d − g_d‖ ≤ C₂ h⁴` (L5b4, `ground_approx_uncond`, with `IsGround g_d` from `isGround_groundR`); so `C = 2 (C₁ + √K C₂)`. The file imports `BLTAudit.OscillatorEigenvectorUncond` (L5b4), `BLTAudit.QuasimodeZak` (L6c), `BLTAudit.ZakSupBound` (L6b), `BLTAudit.NonvanishFromApprox` (H10), `BLTAudit.EnergyZakCoordinates` (`zak_sub`) and `BLTAudit.SampledGram` (L4d3). Not proved here: the consequences of [HA] (L7); nothing toward [HU], [HL], Theorem 4.1 or Theorem 1.1.
- [x] L7. Discharge the finite-Hermite hypotheses (estimated difficulty: low): [HA] unconditionally (L6),
  hence [HN] (H10), [HWpt] (L1, with K3 or under [HZ]) and [HW] (H17), and `HermiteHyp` (H3) from [HV₂]
  alone. File `BLTAudit/DischargeHA.lean`.
  - Done 2026-12-07 04:55 UTC at 40d8e09 ([run 617](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47751410885), verified 1163/1163, first build; interactive Claude session, at the author's request): `nonvanish_uncond` ([HN]), `pointwisePhaseHyp_uncond` ([HWpt]), `phase_l2_uncond` ([HW], `∑_{q,r} ‖ph (zak g_d q r) − u₀ · gaussPhase d q r‖² ≤ C log d / d²`), `transferHyp_uncond` (`TransferHyp C₁ C`), `hermiteHyp_uncond` (`HermiteHyp C`: [HN] and [HE], `|d² E(f_d) − 2π log d| ≤ C` for large odd `d`), all with no named hypothesis, and `main_odd_of_zakLower`: the conclusion of `main_odd_of_approx_uncond` (K4) from [HLζ] (`ZakLowerBoundHyp`) alone. Each is the earlier conditional theorem applied to `zak_approx` (L6d), with [HZ] and [HV₂] already removed by K4 (`gaussZeroUnique`, `vortex2_uncond`); [HV₂] is now a theorem, so `HermiteHyp` does not need it as a hypothesis either. The file imports `BLTAudit.ZakApproxProof` (L6d) and `BLTAudit.DischargeHZ` (K4). Not proved here: [HLζ] or [HL] (section M), so neither Theorem 1.1 nor Theorem 4.1; nothing toward [HU], [HL], Theorem 4.1 or Theorem 1.1 beyond the reduction to [HLζ].
  - Left out (2026-12-07, at the author's request): the new odd-`d` Theorem 1.1 via `main_odd_of_zakLower` is not claimed as a result of the formalization.

## M. Removing [HLζ]: the vortex lower bound (§4.1–§4.3)

Added 2026-12-01 at the author's request, with his difficulty estimates (25–50 more lemmas for this
branch). Central target, (L17)–(L18): `2π log T ≤ (1 + C / log d) A_d + K` with
`T = d / (S₀ √(log d))` and `S₀ = O((log d)³)`; the final arithmetic that turns this into the
`7π log log d` correction is already proved (`lower_bound_arithmetic`, E5). Notation of §4.1:
`η = 1 / log d`, `R_d = d / √(log d)`, a unit-modulus twisted array `ζ` with `A_d = zakEnergy d ζ ≤ C₀ log d`.

Re-routed 2026-12-07 17:20 UTC (interactive Claude session, at the author's request: "go ahead" on section M).
The ball growth of §4.3 is kept, but the energy of the swept annuli is bounded by duality instead of by the
interpolation and degree machinery of §4.2 (bilinear interpolation, `S¹`-valued maps, the cellular degree lemma,
polar integrals of an unknown phase), none of which is needed. The growth gives an explicit test function on the
flat torus, `ψ = ∑_{epochs k} ∑_{balls S} Q_S · radLog_{k,S}`, where `radLog_{k,S} (z) = log (b / clamp |z − c| a b)`
is the radial clamped logarithm on the annulus swept by `S` in epoch `k` (`a = ρ t_k`, `b = ρ t_{k+1}`). With the
plaquette averages `Ψ_p = ∫_p ψ` and the edge differences `X` of `Ψ`:
discrete Stokes with the exact identity (L3) gives `∑_e a_e X_e = ∑_p Ψ_p (2π n_p − 2π/d²)`;
`∑_p Ψ_p n_p = L := ∑_k log (t_{k+1}/t_k) ∑_S Q_S² ≥ log T` (charge one, `∑ Q_S² ≥ 1`) and `|∑_p Ψ_p| ≤ π R_d² L`;
`X` vanishes on large edges (ψ is constant on the balls around bad plaquettes), so
`A_d ≥ (1 − η²/12) (2 ∑ a X − ∑ X²)`; and `∑ X² ≤ ∫ |∇ψ|² = 2π L` exactly (Jensen on plaquettes, the fundamental
theorem of calculus on unit segments, disjoint swept annuli, `∫_{a < |w| < b} |w|⁻² = 2π log (b/a)`). Hence
`2π log T ≤ (1 + C / log d) A_d`, the hypothesis of E5, with the same `T` and `S₀`, so the same `7π log log d`.
The items below replace the earlier M3–M9 (local interpolation, degree lemma, ball growth, charge conservation,
swept annuli, growth integral, global errors), which are recorded in the git history of this file; M1, M2 and M10
keep their statements.

Done 2026-12-07 19:01 UTC (run 631, verified 1478/1478): all ten items are proved, so [HLζ] and [HL] are theorems
(`zakLowerBound`, `lowerBound_uncond`, M10) and Theorem 4.1 holds with no named hypothesis.

- [x] M1. The bad plaquettes (estimated difficulty: moderate): `IsBadPlaq d ζ η q r` (one of the four edges of the
  plaquette with lower-left corner `(q, r)` has `|a| ≥ η`), `badPlaquettes d ζ η` (those of the `d × d` square),
  both plaquettes of a large edge are bad, periodicity, `#bad ≤ 2 #{large edges}` (with `largeEdgesR`, `largeEdgesQ`
  of B4), neutrality of the other plaquettes (`plaquetteCharge_eq_zero_of_small`, B4), and a bad plaquette exists
  (`total_charge_one`, B3). File `BLTAudit/BadPlaquettes.lean`.
  - Done 2026-12-07 19:01 UTC at 8117307 ([run 631](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47896228912), verified 1478/1478; interactive Claude session, at the author's request): `IsBadPlaq`, `badPlaquettes`, `isBadPlaq_of_large_aQ`/`_aR` (both plaquettes of a large edge are bad), `isBadPlaq_add_period_q`/`_r`, `mem_badPlaquettes_iff`, `plaquetteCharge_eq_zero_of_not_bad` (charge zero off the bad set when `4η + 2π/d² < 2π`), `card_badPlaquettes_le` (`#bad ≤ 2 (#largeEdgesR + #largeEdgesQ)`), `badPlaquettes_nonempty`. First compiled in run 622.
- [x] M2. The sum of the initial radii (L14) (estimated difficulty: moderate): `S₀ = 10 #bad ≤ 5π² C₀ (log d)³`
  when `zakEnergy d ζ ≤ C₀ log d`, at `η = 1 / log d` (`defect_count`, `four_mul_card_large_edges_le` of G2, M1).
  File `BLTAudit/InitialRadii.lean`.
  - Done 2026-12-07 19:01 UTC at 8117307 ([run 631](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47896228912), verified 1478/1478; interactive Claude session, at the author's request): `ten_mul_card_bad_le`: `10 #bad ≤ 5π² C₀ (log d)³` at `η = 1/log d` for a twisted `ζ` with `zakEnergy d ζ ≤ C₀ log d` and `d ≥ 2`. First compiled in run 622.
- [x] M3. Balls on the flat torus (estimated difficulty: moderate): the Euclidean torus distance `torusDist d` on `ℂ`
  (`sper d x = x − d round (x/d)`), its metric properties and local Euclidean form below `d/2`, lattice translates,
  the torus merge centre (`mergeCenter` of E4 on the nearest translate) with both old balls inside the merged one, and
  plaquette centres and squares. File `BLTAudit/TorusBalls.lean`.
  - Done 2026-12-07 19:01 UTC at 8117307 ([run 631](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47896228912), verified 1478/1478; interactive Claude session, at the author's request): `sper`, `torusDist`, `latticePt`, `nearLift`, `torusMerge`, `plaqCenter`, `plaqSquare`, `periodBox`; `torusDist_triangle`, `torusDist_comm`, `torusDist_eq_norm_of_lt` (Euclidean below `d/2`), `torusDist_add_latticePt_left`, `torusDist_torusMerge_left`/`_right` (both old balls inside the merged one), `plaqCenter_emod`, `torusDist_plaqCenterZ_sub_q`/`_r`. First compiled in run 622, after renaming `Int.emod_add_ediv` to `Int.emod_add_mul_ediv`.
- [x] M4. The ball-growth epochs (§4.3) (estimated difficulty: very high): `GrowthEpochs d R T B`: times
  `1 = t_0 ≤ … ≤ t_K = T`, and in each epoch a partition of the bad set into blocks with centres and rates `ρ`, the
  balls of radius `ρ t` pairwise disjoint up to `t_{k+1}`, the margin `|x − c| + 10 ≤ ρ t_k` for every bad centre,
  nesting into the next epoch, radii `≤ R`; existence for `T = R / (10 #bad)` when `10 #bad ≤ R < d/4` (radius-10
  balls merged until disjoint, homothetic growth to the first contact, merges to radius `r₁ + r₂`, induction on the
  number of balls); and the disjointness of all swept annuli. File `BLTAudit/BallGrowth.lean`.
  - Done 2026-12-07 19:01 UTC at 8117307 ([run 631](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47896228912), verified 1478/1478; interactive Claude session, at the author's request): `GrowthEpochs d R T B` (the structure of the item), `exists_growthEpochs` (for `T = R / (10 #B)` when `B` is nonempty, `10 #B ≤ R` and `4R < d`), `GrowthEpochs.annuli_disjoint`, `GrowthEpochs.one_le_t`; merges by strong induction on the number of blocks (`growth_mergeAll`), the first contact time (`growthTStar`), and epochs prepended one at a time (`GrowthEpochsFrom.cons`). Compiled on its first build (run 623).
- [x] M5. The radial clamped logarithm (estimated difficulty: high): `radLog d a b c` on the torus and its partial
  derivatives `radLogGrad` (zero off the annulus `a < |z − c| < b`), periodicity, bounds, the fundamental theorem of
  calculus along unit coordinate segments (off a countable set), `∫_{period} |∇ radLog|² = 2π log (b/a)` and
  `∫_{period} radLog ≤ π b² log (b/a)` (polar coordinates). File `BLTAudit/RadialLog.lean`.
  - Done 2026-12-07 19:01 UTC at 8117307 ([run 631](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47896228912), verified 1478/1478; interactive Claude session, at the author's request): `clampLog`, `radLog`, `radLogGrad`, `unitDir`; `continuous_radLog`, `radLog_add_latticePt`, `measurable_radLogGrad`, `abs_radLogGrad_le`, `radLog_add_unitDir_sub` (the fundamental theorem of calculus on unit coordinate segments, off a countable set), `integral_radLogGrad_sq` (`∫_{periodBox d} |∇ radLog|² = 2π log (b/a)` for `0 < a ≤ b`, `4b ≤ d`) and `integral_radLog_le` (`≤ π b² log (b/a)`), through polar coordinates and a shift of the period box. First compiled in run 625.
- [x] M6. The test function of the growth (estimated difficulty: high): `growthPsi`, `growthL`, plaquette averages;
  ψ is constant on the squares of bad plaquettes and equal for bad plaquettes less than `20` apart, so its edge
  differences vanish on large edges; `∑_p Ψ_p n_p = L`, `|∑_p Ψ_p| ≤ π R² L`, `L ≥ log T` (M4, M5, M1).
  File `BLTAudit/GrowthTestFunction.lean`.
  - Done 2026-12-07 19:01 UTC at 8117307 ([run 631](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47896228912), verified 1478/1478; interactive Claude session, at the author's request): `blockCharge`, `growthPsi`, `growthL`, `plaqAvg`; `plaqAvg_growthPsi_eq_of_close` (equal averages on bad plaquettes less than `20` apart), `plaqAvg_growthPsi_add_period_q`/`_r`, `sum_plaqAvg_mul_charge` (`∑_p Ψ_p n_p = L`), `abs_sum_plaqAvg_le` (`|∑_p Ψ_p| ≤ π R² L`), `log_le_growthL` (`log T ≤ L` when the bad set carries total charge one). First compiled in run 626.
- [x] M7. The Dirichlet bound (estimated difficulty: high): `∑ X² ≤ 2π L` for the edge differences of the plaquette
  averages of `growthPsi` (Cauchy–Schwarz on plaquettes, M5 on unit segments, the swept annuli of M4 disjoint, the
  shifted plaquettes tile a period, M5 per term). File `BLTAudit/GrowthDirichlet.lean`.
  - Done 2026-12-07 19:01 UTC at 8117307 ([run 631](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47896228912), verified 1478/1478; interactive Claude session, at the author's request): `sum_sq_plaqAvg_diff_le`: `∑_{q,r<d} ((Ψ q r − Ψ q (r−1))² + (Ψ (q−1) r − Ψ q r)²) ≤ 2π growthL E ζ` for `Ψ = plaqAvg (growthPsi E ζ)`, from `0 < d`, `4R < d` and the epochs alone. First compiled in run 630.
- [x] M8. Discrete duality (estimated difficulty: moderate): summation by parts on the torus with (L3),
  `∑ (a^q X^q + a^r X^r) = ∑_p Ψ_p (2π n_p − 2π/d²)` for a periodic plaquette function `Ψ` (B3), and
  `A_d ≥ (1 − η²/12) ∑ (2 a X − X²)` for a dual field vanishing on the large edges (B4).
  File `BLTAudit/DiscreteDuality.lean`.
  - Done 2026-12-07 19:01 UTC at 8117307 ([run 631](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47896228912), verified 1478/1478; interactive Claude session, at the author's request): `sum_edge_mul_dual_eq` (summation by parts against (L3)), `zakEnergy_ge_dual` (`(1 − η²/12) ∑ (2 a X − X²) ≤ zakEnergy d ζ` for a dual field vanishing on the large edges, `0 ≤ η ≤ 1`). First compiled in run 622.
- [x] M9. (L17) by duality (estimated difficulty: moderate): `2π log T_d ≤ (1 + C / log d) A_d` with
  `T_d = R_d / S₀`, `R_d = d / √(log d)`, `S₀ = 10 #bad` (M1, M2, M4, M6, M7, M8). File `BLTAudit/DualLowerBound.lean`.
  - Done 2026-12-07 19:01 UTC at 8117307 ([run 631](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47896228912), verified 1478/1478; interactive Claude session, at the author's request): `two_pi_log_T_le_dual`: for twisted `ζ` with `log d > 16` and `10 #bad ≤ d/√(log d)` (at `η = 1/log d`), `2π log (d/√(log d) / (10 #bad)) ≤ (1 + (4π + 1)/log d) zakEnergy d ζ`; the constants through `dualLB_factor`. First compiled in run 631.
- [x] M10. Discharge [HLζ] (estimated difficulty: moderate): `ZakLowerBoundHyp` (H4) from M2, M9 and
  `lower_bound_arithmetic` (E5) with `T = d / (S₀ √(log d))`; hence `LowerBoundHyp` (`lowerBound_of_zak`,
  H4). File `BLTAudit/DischargeHL.lean`.
  - Done 2026-12-07 19:01 UTC at 8117307 ([run 631](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47896228912), verified 1478/1478; interactive Claude session, at the author's request): `zakLowerBound : ZakLowerBoundHyp` ([HLζ], Theorem 4.1 in Zak coordinates) with no hypothesis, from `ten_mul_card_bad_le` (M2), `two_pi_log_T_le_dual` (M9) and `lower_bound_arithmetic` (E5), with `C₀ = max K 1`, `S₀ = 10 #bad` and `d` so large that `log d > 16` and `5π² C₀ (log d)⁴ ≤ d` (`Real.isLittleO_pow_log_id_atTop`); and `lowerBound_uncond : LowerBoundHyp` ([HL], Theorem 4.1 as §4 states it, every large `d`) by `lowerBound_of_zak` (H4). First compiled in run 631.

## N. Assembly without named hypotheses

Added 2026-12-01 at the author's request (3–5 more lemmas). The statement must keep apart what holds
along odd `d` (the candidate `f_d` and the upper bound) and what holds for all large `d` (the lower bound
of Theorem 4.1).

- [x] N1. Theorem 1.1 along odd `d` with no named hypothesis (estimated difficulty: low once J4, K4, L7 and
  M10 are done): the conclusion of `main_odd_reduced` (H14) and of `milestone_odd` (H3), including
  `aSeq (2k + 1) / log (2k + 1) → 2π`, from K3, J4, L6, L1 and M10. File `BLTAudit/MainUnconditional.lean`.
  - Done 2026-12-07 22:34 UTC at d9413e0 ([run 633](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47933849849), verified 1484/1484, first build; interactive Claude session, at the author's request): `main_odd_uncond`: Theorem 1.1 along odd `d` with no named hypothesis. For the finite-Hermite window `f_d` and all large odd `d`: `f_d` is admissible and `|d² E(f_d) − 2π log d| ≤ C`; `2π log d − 7π log log d − C' ≤ a_d ≤ 2π log d + C`; `a_d ≤ d² E(f_d) ≤ a_d + 7π log log d + C' + C`; and `a_d / log d → 2π`, `d² E(f_d) / a_d → 1` along odd `d`. Obtained from `main_odd_of_zakLower` (L7) applied to `zakLowerBound` (M10), with the constants merged into one `C`. Also `milestone_odd_uncond` (H3 with no hypothesis) and `milestone_odd_bounds_uncond`.
  - Counted among the paper results (2026-12-08): Theorem 1.1 along odd `d` is now claimed as proved.
- [x] N2. Dimension coverage (estimated difficulty: low): the lower bound
  `2π log d − 7π log log d − C ≤ a_d` for every large `d` (from M10 through `lowerBound_of_zak`, H4),
  stated separately from the odd-`d` upper bound and limit of N1; record in the docstring that the limit of
  `a_d / log d` over all `d` is not claimed unless an upper bound for even `d` is proved.
  File `BLTAudit/DimensionCoverage.lean`.
  - Done 2026-12-07 22:34 UTC at d9413e0 ([run 633](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/47933849849), verified 1484/1484, first build; interactive Claude session, at the author's request): `aMin_lower_uncond`: `2π log d − 7π log log d − C ≤ a_d` for every large `d`, odd or even, from `lowerBound_uncond`; `exists_admissible` (an admissible window for every `d`, `zakInv` of the constant array `1`, so `a_d` is an infimum over a nonempty set); and `aMin_div_log_lower_uncond` (`2π − ε ≤ a_d / log d` for large `d`, i.e. `liminf a_d / log d ≥ 2π` over all `d`). The file docstring records that no limit of `a_d / log d` over all `d` is claimed, since no upper bound for even `d` is proved.

## Not attempted here

- Uniqueness and simplicity of the Gaussian Zak zero in the unit square (Jacobi triple product, Appendix A.3), unless Mathlib already has the triple product. Now planned as section K.
- Spectral convergence `λ₀,d → 2π`, `λ₁,d → 6π` (A4), the fourth-order approximate ground vector (A5)–(A7), and the uniform Zak approximation (A9). Now planned as section L.
- The trial-energy asymptotic (U4) and its transfer to the finite-Hermite phase (U12)–(U14): hypothesis `[HU]`.
- The cellular degree lemma on the twisted torus (L12). Theorem 4.1 itself is proved (section M, 2026-12-07) by ball growth and duality against an explicit test function, a route that does not use (L12).
- Theorem 1.1 without hypotheses for even `d`. Now done in section O (2026-12-08): the upper bound for every large `d` from the patched Gaussian window (O3), and Theorem 1.1 for every large `d` (O4), with the statements about `f_d` along odd `d` (N1).

## O. The upper bound for even `d`

Rewritten 2026-12-08 at the author's request (interactive session), replacing four sample items. The
Gaussian phase array has one zero on even grids (the grid point `z₀`), so the Gaussian trial window is not
admissible there. Replacing that entry by `1` gives a unit-modulus array for every `d`. A changed site
enters the edge terms of at most three sites, each at most `8`. The annulus, outer and seam sums of I3,
I4, J1 and J2 already hold for every `d` (only the core and the corner used the unit modulus, that is,
oddness). So J4's cover gives `a_d ≤ 2π log d + C` for every large `d`. The finite-Hermite window `f_d`
is not needed for this: the paper claims `f_d` only along odd `d` (N1), and the earlier sample item that
transferred the bound to `f_d` on even grids is dropped.

- [x] O1. Site perturbation (estimated difficulty: low): for arrays `u`, `v` on the `d × d` grid with `v`
  of unit modulus and any finite set `S` of sites,
  `∑_{p ∈ S} siteTerms d (zakExt d v) p ≤ ∑_{p ∈ S} siteTerms d (zakExt d u) p + 24 · #{p : v p ≠ u p}`
  (a site `p` whose edge terms read only sites where `u = v` has the same terms, by `zakExt`; any other
  site, at most three per changed site, costs at most `8`, by `site_terms_le_eight` of I1).
  File `BLTAudit/SitePerturbation.lean`.
  - Done 2026-12-08 15:15 UTC at ed8acaa ([run 668](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/48090709160), verified 1542/1542; first build, on a branch in run 667; interactive Claude session, at the author's request): `diffSites`, `mem_diffSites`, `touchedSites`, `card_touchedSites_le`, `intCast_val_zmod`, `zakExt_eq_of_eq`, `siteTerms_eq_of_not_mem`, `siteTerms_le_eight_of_unit`, `sum_siteTerms_le_of_diff`. Proved as stated, with `#{p : v p ≠ u p}` the card of `diffSites u v`. A site outside `touchedSites u v` (the changed sites and their two backward neighbours) reads `v` only where it equals `u`, so its terms agree (`zakExt_eq_of_eq`: the twist factor of H4 does not depend on the array); a touched site costs at most `8` for the new array and at least `0` for the old one. Nothing is assumed of `u`.
- [x] O2. Patched Gaussian phase (estimated difficulty: low): `patchZero u` (each zero entry replaced by
  `1`), `gaussPhaseP d = patchZero (gaussPhase d)` and `gaussCandP d = Z⁻¹ (d⁻¹ gaussPhaseP d)`. For every
  `d`: `gaussPhaseP d` has unit modulus, `gaussCandP d` is admissible (`zakInv_admissible`, H1) with
  `scaledEnergy (gaussCandP d) = zakEnergy d (zakExt d (gaussPhaseP d))` (`scaledEnergy_zakInv`, H5), and
  the patch changes at most one site (`gaussZak_eq_zero_iff_half`, K3); for odd `d` it changes none
  (`gaussPhaseP d = gaussPhase d`). File `BLTAudit/GaussPhasePatched.lean`.
  - Done 2026-12-08 15:15 UTC at ed8acaa ([run 668](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/48090709160), verified 1542/1542; first build, on a branch in run 667; interactive Claude session, at the author's request): `ph_eq_zero_iff`, `patchZero`, `patchZero_of_ne`, `patchZero_ne_iff`, `norm_patchZero`, `gaussPhaseP`, `gaussCandP`, `norm_gaussPhase_of_ne`, `norm_gaussPhaseP`, `gaussCandP_admissible`, `gaussCandP_scaledEnergy_eq`, `gaussPhase_eq_zero_iff`, `natCast_eq_of_div_eq`, `card_diffSites_gauss_le_one`, `gaussPhaseP_eq_of_odd`. Proved as stated, for every `d ≥ 1`. The location of the zero for even `d` (`q = r = d/2`) is not needed and not proved: `card_diffSites_gauss_le_one` shows that at most one site changes, since `gaussPhase_eq_zero_iff` pins `r.val` and `(−q).val` to `d/2`.
- [x] O3. Upper bound for every large `d` (estimated difficulty: moderate): there are `C` and `D` with
  `zakEnergy d (zakExt d (gaussPhaseP d)) ≤ 2π log d + C` for every `d ≥ D`, by `zakEnergy_le_cover` (J3),
  `core_sites_sum_le` (I1) and `sum_cornerSites_siteTerms_le` (J3) for the patched array, and the bounds of
  `gauss_annulus_sum` (I3), `gauss_outer_sum_le` (I4), `gauss_qseam_sum_le` (J1) and `gauss_rseam_sum_le`
  (J2) for `gaussPhase d`, moved to the patched array by O1; hence `aMin d ≤ 2π log d + C` for every large
  `d`, in particular for even `d`. File `BLTAudit/EvenUpperBound.lean`.
  - Done 2026-12-08 15:15 UTC at ed8acaa ([run 668](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/48090709160), verified 1542/1542; first build, on a branch in run 667; interactive Claude session, at the author's request): `zakEnergy_gaussPhaseP_le`, `aMin_le_uncond` (every large `d`), `aMin_le_even_uncond` (even `d`, the item as stated). Proved as stated, with `C = 2π |log (R₀ / 4)| + |C_A| + |C_O| + |C_Q| + |C_R| + 752` (`752 = 648 + 8 + 4 · 24`): the proof of `vortex2_of_zeroUnique` (J4), upper half, with each of the four partial sums of I3, I4, J1, J2 moved to the patched array by `sum_siteTerms_le_of_diff` at a cost of at most `24`. For odd `d` the patched window is the Gaussian trial window (`gaussPhaseP_eq_of_odd`), so `aMin_le_uncond` contains `aMin_le_odd_uncond` (K4).
- [x] O4. Theorem 1.1 for every large `d` (estimated difficulty: low): the two-sided bound
  `2π log d − 7π log log d − C ≤ a_d ≤ 2π log d + C` for every large `d` (O3 with `aMin_lower_uncond`,
  N2), the limit `aSeq d / log d → 2π` over all `d` (`tendsto_div_log_of_bounds`, F2), and, with N1, the
  statements about `f_d` along odd `d`. File `BLTAudit/MainAllD.lean`.
  - Done 2026-12-08 15:15 UTC at ed8acaa ([run 668](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/48090709160), verified 1542/1542; first build, on a branch in run 667; interactive Claude session, at the author's request): `aMin_two_sided_uncond`, `aSeq_div_log_tendsto`, `main_uncond`. Theorem 1.1 with no named hypothesis, as the paper states it: `2π log d − 7π log log d − C ≤ a_d ≤ 2π log d + C` for every large `d`; `aSeq d / log d → 2π` over all `d`; and, along odd `d` (from `main_odd_uncond`, N1), `f_d` admissible with `a_d ≤ d² E(f_d) ≤ a_d + 7π log log d + C` and `d² E(f_d) / a_d → 1`. The docstring of N2's file (`DimensionCoverage`), written before section O, still says the limit over all `d` is not claimed; `aSeq_div_log_tendsto` now claims it.
- [x] O5. Proposition 3.1 for every large `d` (estimated difficulty: low; not in the paper, which states (U4) for odd
  `d` only): `|zakEnergy d (zakExt d (gaussPhaseP d)) − 2π log d| ≤ C` for every large `d`, odd or even. The upper half is
  O3; the lower half is the annulus sum of I3 (which holds for every `d`), moved to the patched array by the step of O1
  for a new array of modulus at most `1`, and bounded by the whole energy (`sum_siteTerms_le_zakEnergy`, J3).
  File `BLTAudit/GaussVortexAllD.lean`.
  - Done 2026-12-08 16:58 UTC at d0ba27d ([run 670](https://github.com/JosiahPark/balian-low-asymptotics-hermitian-optimality/actions/runs/48111926795), verified 1549/1549; interactive Claude session, at the author's request): `siteTerms_le_eight_of_norm_le`, `sum_siteTerms_le_of_diff_le`, `diffSites_comm`, `norm_gaussPhase_le_one`, `zakEnergy_gaussPhaseP_ge`, `zakEnergy_gaussPhaseP_two_sided`, `gaussCandP_energy_two_sided`. Proved as stated: the lower half has the constant `2π |log (R₀ / 4)| + |C_A| + 24`, the two-sided bound takes the larger of the two constants, and the rescaled energy of the window `gaussCandP d` obeys the same bound. The first build (84e5153, run 669) failed on one sign step in the constants (`−|C_A| ≤ C_A` where `C_A ≤ |C_A|` was needed); main was red for about four minutes until d0ba27d.
