# Lean verification status: FAIL

Checked 2026-12-08 16:54 UTC at commit `84e515386b8d`.

- Build: FAILED
- Theorems verified with standard axioms only: 0 of 1549
- Nothing here proves Theorem 1.1 or Theorem 4.1 of the paper.

## Problems

- `BLT.inv_continuousOn_of_pos`
- `BLT.integral_const_mul_inv`
- `BLT.annulus_log_lower`
- `BLT.annulus_energy`
- `BLT.measurableSet_annulus`
- `BLT.annulusBox_subset_target`
- `BLT.polar_annulus_integrand`
- `BLT.integral_inv_sq_annulus`
- `BLT.integrableOn_inv_sq_annulus`
- `BLT.isBadPlaq_of_large_aQ`
- `BLT.isBadPlaq_of_large_aR`
- `BLT.isBadPlaq_add_period_q`
- `BLT.isBadPlaq_add_period_r`
- `BLT.mem_badPlaquettes_iff`
- `BLT.plaquetteCharge_eq_zero_of_not_bad`
- `BLT.badPlaq_card_incR_le`
- `BLT.badPlaq_card_incQ_le`
- `BLT.badPlaq_mem_incR_self`
- `BLT.badPlaq_mem_incR_prev`
- `BLT.badPlaq_mem_incQ_self`
- `BLT.badPlaq_mem_incQ_prev`
- `BLT.badPlaq_prev_succ`
- `BLT.badPlaq_prev_zero`
- `BLT.badPlaq_mem_largeEdgesR`
- `BLT.badPlaq_mem_largeEdgesQ`
- `BLT.badPlaq_mem_unionQ_self`
- `BLT.badPlaq_mem_unionQ_up`
- `BLT.badPlaq_mem_unionR_self`
- `BLT.badPlaq_mem_unionR_up`
- `BLT.badPlaq_subset_union`
- `BLT.card_badPlaquettes_le`
- `BLT.badPlaquettes_nonempty`
- `BLT.GrowthEpochs.one_le_t`
- `BLT.GrowthEpochs.growth_nest_iter`
- `BLT.GrowthEpochs.growth_annuli_lt`
- `BLT.GrowthEpochs.annuli_disjoint`
- `BLT.growth_scaled_le`
- `BLT.growth_scaled_eq`
- `BLT.growth_margin_transfer`
- `BLT.growth_contained_refl`
- `BLT.growth_contained_trans`
- `BLT.growthMergeP_mem_iff`
- `BLT.growthMergeP_union_mem`
- `BLT.growthMergeP_mem_of_mem`
- `BLT.growthMergeC_union`
- `BLT.growthMergeC_of_ne`
- `BLT.growthMergeR_union`
- `BLT.growthMergeR_of_ne`
- `BLT.growth_mem_erase_erase`
- `BLT.growthMerge_ne_union`
- `BLT.growthMerge_card_lt`
- `BLT.growthMerge_nonempty`
- `BLT.growthMerge_disj`
- `BLT.growthMerge_cover`
- `BLT.growthMerge_pos`
- `BLT.growthMerge_contain_left`
- `BLT.growthMerge_contain_right`
- `BLT.growthMerge_margin`
- `BLT.growthMerge_sum`
- `BLT.growthMerge_sum_le`
- `BLT.growthMerge_inv`
- `BLT.growthMerge_contained`
- `BLT.growth_mergeAll`
- `BLT.growthTStar_mem`
- `BLT.growthTStar_le_T`
- `BLT.growthTStar_le_contact`
- `BLT.growthTStar_ge`
- `BLT.growthTStar_cases`
- `BLT.growthTStar_exists`
- `BLT.growth_epoch_wdisj`
- `BLT.growth_epoch_margin`
- `BLT.growth_epoch_rad`
- `BLT.growth_scale_inv`
- `BLT.growthShift_zero`
- `BLT.growthShift_succ`
- `BLT.growth_cons_t_mono`
- `BLT.growth_cons_part_nonempty`
- `BLT.growth_cons_part_disj`
- `BLT.growth_cons_part_cover`
- `BLT.growth_cons_ρ_pos`
- `BLT.growth_cons_disj`
- `BLT.growth_cons_margin`
- `BLT.growth_cons_nest`
- `BLT.growth_cons_rad`
- `BLT.growth_epochs_from`
- `BLT.growth_init_cover`
- `BLT.growth_init_inv`
- `BLT.exists_growthEpochs`
- `BLT.norm_mergeCenter_sub_left`
- `BLT.norm_mergeCenter_sub_right`
- `BLT.norm_sub_le_of_left`
- `BLT.merge_margin_left`
- `BLT.merge_margin_right`
- `BLT.ball_union_subset_merge`
- `BLT.ball_merge`
- `BLT.transl_apply`
- `BLT.diffOp_apply`
- `BLT.modul_apply`
- `BLT.energy_nonneg`
- `BLT.zakEnergy_nonneg`
- `BLT.bilinInterp_corners`
- `BLT.hasDerivAt_bilinInterp_x`
- `BLT.hasDerivAt_bilinInterp_y`
- `BLT.sq_convex_comb_le`
- `BLT.bilinInterp_grad_le`
- `BLT.integral_zero_one_affine`
- `BLT.integral_bilinW`
- `BLT.bilinInterp_energy`
- `BLT.hermiteFam_eq`
- `BLT.groundR_sq_sum`
- `BLT.groundR_pos`
- `BLT.groundR_min`
- `BLT.hermiteCand_admissible`
- `BLT.val_div_lt_one`
- `BLT.val_div_ne_half`
- `BLT.gaussZak_grid_ne_zero`
- `BLT.gaussCand_admissible`
- `BLT.cellInd_of_mem`
- `BLT.cellInd_of_notMem`
- `BLT.cellInd_sub_eq_zero_of_iff`
- `BLT.sum_mul_cellInd_comp`
- `BLT.stokes_cells`
- `BLT.stokes_cells_gauge`
- `BLT.stokes_cells_zak`
- `BLT.window_eq_of_intCast_eq`
- `BLT.intCast_injOn_Icc`
- `BLT.sum_Icc_intCast_le`
- `BLT.window_injOn`
- `BLT.window_card`
- `BLT.sum_eq_sum_centredWindow`
- `BLT.two_mul_abs_le_of_mem_centredWindow`
- `BLT.window_natCast_pos`
- `BLT.window_val_eq_of_dvd`
- `BLT.window_val_of_nonneg`
- `BLT.window_val_of_neg`
- `BLT.radius_intCast`
- `BLT.window_val_real_eq`
- `BLT.sin_sq_intCast`
- `BLT.abs_le_of_hasDerivAt_pow_bound`
- `BLT.centred_difference_of_hasDerivAt`
- `BLT.centred_difference`
- `BLT.integral_sq_sub_const`
- `BLT.interval_energy_lower`
- `BLT.circle_energy`
- `BLT.four_mul_sq_le_pi_sq_mul`
- `BLT.four_div_pi_sq_mul_sq_le`
- `BLT.card_biUnion_le_two_mul`
- `BLT.half_le_log_two`
- `BLT.half_le_log_of_two_le`
- `BLT.four_mul_le_pi_sq_mul_log_cube`
- `BLT.defect_count`
- `BLT.four_mul_card_large_edges_le`
- `BLT.exists_admissible`
- `BLT.aMin_lower_uncond`
- `BLT.aMin_div_log_lower_uncond`
- `BLT.nonvanish_uncond`
- `BLT.pointwisePhaseHyp_uncond`
- `BLT.phase_l2_uncond`
- `BLT.transferHyp_uncond`
- `BLT.hermiteHyp_uncond`
- `BLT.main_odd_of_zakLower`
- `BLT.dischargeHL_eventually`
- `BLT.dischargeHL_eta_small`
- `BLT.zakLowerBound`
- `BLT.lowerBound_uncond`
- `BLT.gaussCand_admissible_odd`
- `BLT.vortex2_uncond`
- `BLT.gaussianTrialHyp_uncond`
- `BLT.aMin_le_odd_uncond`
- `BLT.milestone_odd_of_lowerBound`
- `BLT.milestone_odd_of_zak`
- `BLT.nonvanish_of_approx_uncond`
- `BLT.pointwisePhaseHyp_of_approx_uncond`
- `BLT.transferHyp_of_pointwise_uncond`
- `BLT.main_odd_reduced_uncond`
- `BLT.main_odd_of_approx_uncond`
- `BLT.duality_sum_aR_telescope`
- `BLT.duality_sum_aQ_telescope`
- `BLT.sum_edge_mul_dual_eq`
- `BLT.duality_sub_quartic_le_four_sin_sq`
- `BLT.duality_edge_le`
- `BLT.zakEnergy_ge_dual`
- `BLT.sum_range_sub_succ_shift`
- `BLT.sum_range_succ_sub_shift`
- `BLT.stokes_rect`
- `BLT.stokes_rect_edges`
- `BLT.gaugeQ_succ_sub`
- `BLT.gauge_boundary_rect`
- `BLT.plaquette_gauge_sum`
- `BLT.sum_plaquette_gauge`
- `BLT.stokes_rect_gauge`
- `BLT.stokes_rect_gauge_eq_zero`
- `BLT.stokes_rect_zak`
- `BLT.stokes_rect_zak_eq_zero_of_small`
- `BLT.dualLB_periodic_mul_q`
- `BLT.dualLB_periodic_mul_r`
- `BLT.dualLB_periodic_emod`
- `BLT.dualLB_isBad_emod`
- `BLT.dualLB_red_cast`
- `BLT.dualLB_red_lt`
- `BLT.dualLB_red_mem`
- `BLT.dualLB_torusDist_add_latticePt_right`
- `BLT.dualLB_dist_red_r`
- `BLT.dualLB_dist_red_q`
- `BLT.dualLB_factor`
- `BLT.two_pi_log_T_le_dual`
- `BLT.cos_le_quartic`
- `BLT.sq_sub_quartic_le_four_sin_half_sq`
- `BLT.edge_angle_sq_le`
- `BLT.edge_angle_sq_le_self`
- `BLT.sum_edge_angle_sq_le`
- `BLT.weighted_edge_angle_sq_le`
- `BLT.norm_sub_one_sq_of_norm_eq_one`
- `BLT.norm_sub_sq_eq_four_sin_sq`
- `BLT.norm_mag`
- `BLT.norm_sq_edgeR`
- `BLT.norm_sq_edgeQ`
- `BLT.zakEnergy_eq_sum_sin_sq`
- `BLT.zakEnergy_eq_sum_sin_sq_of_isTwisted`
- `BLT.mul_conj_of_norm_eq_one`
- `BLT.unit_mul_mul_conj`
- `BLT.mag_twist_cancel`
- `BLT.norm_twist_factor`
- `BLT.mag_add_period_mul_twist`
- `BLT.aR_add_period_q`
- `BLT.aR_add_period_r`
- `BLT.aQ_add_period_q`
- `BLT.aQ_add_period_r`
- `BLT.inner_eigvec_eigvec`
- `BLT.norm_sq_sub_smul_eq_sum`
- `BLT.norm_sq_sub_eigvec_eq_sum`
- `BLT.off_sq_sum_le`
- `BLT.eigvec_approx`
- `BLT.hermiteCand_scaledEnergy_eq`
- `BLT.zakEnergy_compare`
- `BLT.div_le_of_le_two_pi_log`
- `BLT.energy_close_arith`
- `BLT.energy_asymp_of_transfer`
- `BLT.gaussianTrialHyp_of_transfer`
- `BLT.hermiteHyp_of_transfer`
- `BLT.main_odd_reduced`
- `BLT.zak_sub`
- `BLT.sum_norm_sq_diffOp_eq_zak`
- `BLT.sum_norm_sq_diffOp_dftU_eq_zak`
- `BLT.energy_eq_sum_zak`
- `BLT.zakEnergy_gaussPhaseP_le`
- `BLT.aMin_le_uncond`
- `BLT.aMin_le_even_uncond`
- `BLT.stdAddChar_natCast`
- `BLT.zak_modul`
- `BLT.zak_transl_of_lt`
- `BLT.zak_transl_seam`
- `BLT.zakIndex_lt`
- `BLT.zakIndex_injective`
- `BLT.zakIndex_bijective`
- `BLT.zak_eq_dftU`
- `BLT.parseval_zak`
- `BLT.sum_stdAddChar_inversion`
- `BLT.sum_sum_stdAddChar_inversion`
- `BLT.sum_sum_ite_zero`
- `BLT.fourier_uniqueness_two`
- `BLT.sum_zmod_add_one`
- `BLT.complex_norm_sub_sq`
- `BLT.stdAddChar_eq_exp_ofReal`
- `BLT.norm_sq_one_sub_stdAddChar`
- `BLT.sum_norm_sq_diffOp_dftU`
- `BLT.sum_norm_sq_diffOp`
- `BLT.sum_re_conj_mul_sub_one`
- `BLT.sum_im_conj_mul_sub_one`
- `BLT.re_ip_gStd`
- `BLT.im_ip_gStd`
- `BLT.energy_eq_re_ip_gStd`
- `BLT.gStd_eigvec_zero_succ`
- `BLT.gStd_eigvec_eq_zero_of_zero`
- `BLT.gStd_eigvec_pos`
- `BLT.gStd_eigvec_pos'`
- `BLT.ip_zero_right`
- `BLT.ip_sum_smul_right`
- `BLT.linearIndependent_of_ip_orthonormal`
- `BLT.linearIndependent_gabor`
- `BLT.span_gabor_eq_top`
- `BLT.transl_iterate_apply`
- `BLT.modul_iterate_apply`
- `BLT.gabor_apply`
- `BLT.zakIndex_add_natCast_mul`
- `BLT.stdAddChar_natCast_mul_self`
- `BLT.stdAddChar_mul_zakIndex`
- `BLT.gabor_zakIndex`
- `BLT.ip_gabor_eq_sum_zak`
- `BLT.ip_gabor_val_zero`
- `BLT.abs_sq_norm_mul_factor_sub_le`
- `BLT.vortexPhase_edge_r_le`
- `BLT.gauss_site_error`
- `BLT.gauss_annulus_sum`
- `BLT.odd_grid_abs_sub_half`
- `BLT.odd_grid_norm_sub_zakZeroPt`
- `BLT.gaussZak_grid_lower`
- `BLT.gaussZak_ne_zero_of_lt`
- `BLT.gaussZak_one_left`
- `BLT.gaussZak_one_right`
- `BLT.gaussZak_ne_zero_of_closed`
- `BLT.continuous_gauss`
- `BLT.continuous_thetaI`
- `BLT.continuous_gaussZak_pair`
- `BLT.norm_sub_zakZeroPt_le_two`
- `BLT.gaussZak_ge_linear`
- `BLT.gaussZak_eq_gauss_mul_thetaI`
- `BLT.thetaI_zakZeroPt`
- `BLT.thetaI'_zakZeroPt_ne_zero`
- `BLT.hasDerivAt_thetaI`
- `BLT.thetaI_ge_linear_near_zero`
- `BLT.gauss_ge_of_abs_le`
- `BLT.gaussZak_ge_linear_near_zero`
- `BLT.norm_sub_zakZeroPt_sq`
- `BLT.integrable_of_integral_ne_zero`
- `BLT.ioi_moment_step`
- `BLT.ioi_moment_two`
- `BLT.ioi_moment_four`
- `BLT.abs_rpow_four`
- `BLT.integral_sq_mul_exp_neg_mul_sq`
- `BLT.integral_four_mul_exp_neg_mul_sq`
- `BLT.gauss_sq`
- `BLT.sqrt_two_mul_sqrt_pi_div`
- `BLT.integral_gauss_sq`
- `BLT.integral_sq_mul_gauss_sq`
- `BLT.integral_four_mul_gauss_sq`
- `BLT.integral_quasi_mul_gauss_sq`
- `BLT.gauss_le_two`
- `BLT.thetaI_lipschitz_ball`
- `BLT.norm_ph_thetaI_sub_le`
- `BLT.gaussPhase_eq_ph_thetaI`
- `BLT.norm_gridPt_sub_zakZeroPt_le_two`
- `BLT.norm_thetaI_gridPt_ge`
- `BLT.zakExt_site_succ`
- `BLT.outer_site_le`
- `BLT.gauss_outer_sum_le_of_sites`
- `BLT.mem_outerSites`
- `BLT.gauss_outer_sum_le`
- `BLT.gaussPhase_eq_vortexPhase_mul`
- `BLT.ph_dslope_factor_near_zero`
- `BLT.ph_dslope_lipschitz`
- `BLT.norm_sub_le_of_hasDerivAt`
- `BLT.differentiable_thetaI`
- `BLT.thetaI_eq_sub_mul_dslope`
- `BLT.dslope_thetaI_zakZeroPt`
- `BLT.differentiableAt_dslope_thetaI`
- `BLT.thetaI_taylor_near_zero`
- `BLT.norm_ph_sub_ph_linear_le`
- `BLT.ph_ofReal_of_pos`
- `BLT.ph_gaussZak`
- `BLT.norm_gaussKappa`
- `BLT.ph_thetaI_near_zero`
- `BLT.gaussPhase_near_zero`
- `BLT.zakA0_im`
- `BLT.zakA0_eq_ofReal`
- `BLT.ph_ofReal_of_neg`
- `BLT.ph_neg_I`
- `BLT.ph_zakA0`
- `BLT.gaussKappa_eq_neg_I`
- `BLT.gaussPhase_near_zero_neg_I`
- `BLT.ph_eq_zero_iff`
- `BLT.patchZero_of_ne`
- `BLT.patchZero_ne_iff`
- `BLT.norm_patchZero`
- `BLT.norm_gaussPhase_of_ne`
- `BLT.norm_gaussPhaseP`
- `BLT.gaussCandP_admissible`
- `BLT.gaussCandP_scaledEnergy_eq`
- `BLT.gaussPhase_eq_zero_iff`
- `BLT.natCast_eq_of_div_eq`
- `BLT.card_diffSites_gauss_le_one`
- `BLT.gaussPhaseP_eq_of_odd`
- `BLT.weighted_mean_minimizes_sq`
- `BLT.sq_sub_le_interval_deriv_energy`
- `BLT.gauss_poincare`
- `BLT.polyPhi_X_pow_mul`
- `BLT.pow_mul_polyPhi_bound`
- `BLT.gauss_potential`
- `BLT.neg_one_val_div`
- `BLT.gridPt_zero_sub`
- `BLT.gaussPhase_one_eq`
- `BLT.norm_sub_zakZeroPt_le_two_of_abs`
- `BLT.qseam_site_le`
- `BLT.gauss_qseam_sum_le`
- `BLT.ph_of_norm_eq_one`
- `BLT.gaussPhase_zero_right`
- `BLT.twistFactor_one_eq_exp`
- `BLT.gridPt_rseam_sub`
- `BLT.zakExt_gaussPhase_rseam`
- `BLT.zakExt_site_base`
- `BLT.zakExt_succ_fst`
- `BLT.rseam_site_le`
- `BLT.gauss_rseam_sum_le`
- `BLT.abs_div_sq_sub_le`
- `BLT.second_difference_of_chain_bound`
- `BLT.gauss_second_difference`
- `BLT.gauss_second_difference_coarse`
- `BLT.siteTerms_le_eight_of_norm_le`
- `BLT.sum_siteTerms_le_of_diff_le`
- `BLT.diffSites_comm`
- `BLT.norm_gaussPhase_le_one`
- `BLT.zakEnergy_gaussPhaseP_ge`
- `BLT.zakEnergy_gaussPhaseP_two_sided`
- `BLT.gaussCandP_energy_two_sided`
- `BLT.norm_zakExt_gaussPhase`
- `BLT.zakEnergy_gauss_two_sided_of_parts`
- `BLT.vortex2_of_zeroUnique`
- `BLT.transferHyp_of_zeroUnique`
- `BLT.gaussianTrialHyp_of_zeroUnique`
- `BLT.scaledEnergy_zakInv`
- `BLT.gaussCand_scaledEnergy_eq`
- `BLT.vortex_iff_zakEnergy`
- `BLT.zakEnergy_eq_sum_range`
- `BLT.gaussZak_eq_zero_iff`
- `BLT.gaussZeroUnique_iff_theta`
- `BLT.jacobiTheta₂_zakZeroPt`
- `BLT.zakZeroPt_re_half`
- `BLT.zakZeroPt_im_half`
- `BLT.exists_int_of_gaussZak_eq_zero`
- `BLT.gaussZeroUnique`
- `BLT.gaussZak_eq_zero_iff_half`
- `BLT.jacobiTheta₂_ne_zero_of_mem_square`
- `BLT.abs_aR_le_pi`
- `BLT.abs_aQ_le_pi`
- `BLT.int_eq_zero_of_four_small`
- `BLT.plaquette_int_eq_zero_of_small`
- `BLT.plaquetteCharge_eq_zero_of_small`
- `BLT.four_sin_half_sq`
- `BLT.four_sin_half_sq_le_of_le_abs`
- `BLT.card_filter_mul_le_sum`
- `BLT.zakEnergy_eq_sum_product`
- `BLT.card_largeEdgesR_mul_le`
- `BLT.card_largeEdgesQ_mul_le`
- `BLT.card_large_edges_mul_le_zakEnergy`
- `BLT.card_large_edges_le_div`
- `BLT.zakZeroPt_re`
- `BLT.zakZeroPt_im`
- `BLT.exists_nat_div_near`
- `BLT.mem_annulusSites`
- `BLT.gridPt_sub_zakZeroPt_re`
- `BLT.gridPt_sub_zakZeroPt_im`
- `BLT.exists_gridSquare_mem`
- `BLT.annulus_subset_biUnion_gridSquare`
- `BLT.biUnion_gridSquare_subset_annulus`
- `BLT.mem_reImBox`
- `BLT.volume_reImBox`
- `BLT.volume_reImBox_re_eq_zero`
- `BLT.volume_reImBox_im_eq_zero`
- `BLT.volume_gridSquare_inter_eq_zero`
- `BLT.one_le_abs_natCast_sub`
- `BLT.setIntegral_biUnion_of_null_inter`
- `BLT.gridPt_re`
- `BLT.gridPt_im`
- `BLT.gridPt_sep`
- `BLT.volume_gridCell_inter_eq_zero`
- `BLT.setIntegral_biUnion_gridSquare`
- `BLT.setIntegral_biUnion_gridSquare_inv_sq`
- `BLT.quadR_lower`
- `BLT.eq_zero_of_forall_quad_nonneg`
- `BLT.cross_eq`
- `BLT.gStdR_eq_of_min`
- `BLT.ground_eigen`
- `BLT.continuous_quadR`
- `BLT.isCompact_unitSphereR`
- `BLT.unitSphereR_nonempty`
- `BLT.exists_minimizer_quadR`
- `BLT.exists_minimizer`
- `BLT.quadR_abs_le`
- `BLT.isGround_abs`
- `BLT.isGround_ne_zero`
- `BLT.quadR_eq_sum_mul_gStdR`
- `BLT.gStdR_comb`
- `BLT.ne_zero_of_eig`
- `BLT.isGround_unique`
- `BLT.ground_state`
- `BLT.ground_substitution_deriv`
- `BLT.ground_substitution_energy`
- `BLT.ground_substitution_mean`
- `BLT.ground_substitution_converse`
- `BLT.dirichlet_integrable_of_bound`
- `BLT.dirichlet_sq_le_of_abs_le`
- `BLT.dirichlet_abs_sq_le`
- `BLT.dirichlet_integral_sub_sq`
- `BLT.dirichlet_sq_integral_le`
- `BLT.dirichlet_setIntegral_comp_add`
- `BLT.dirichlet_sq_double_sum`
- `BLT.dirichlet_mem_plaqSquare`
- `BLT.dirichlet_mem_periodBox`
- `BLT.dirichlet_mem_IcoBox`
- `BLT.dirichlet_plaqSquare_eq`
- `BLT.dirichlet_periodBox_eq`
- `BLT.dirichlet_measurableSet_plaqSquare`
- `BLT.dirichlet_volume_plaqSquare`
- `BLT.dirichlet_volume_plaqSquare_ne_top`
- `BLT.dirichlet_volume_Ico_prod_ne_top`
- `BLT.dirichlet_volume_periodBox_ne_top`
- `BLT.dirichlet_int_eq_of_mem`
- `BLT.dirichlet_iUnion_plaqSquare`
- `BLT.dirichlet_sum_setIntegral_plaqSquare`
- `BLT.dirichlet_integral_periodBox_eq_iter`
- `BLT.dirichlet_setIntegral_Ico_eq_interval`
- `BLT.dirichlet_setIntegral_Ico_add`
- `BLT.dirichlet_integral_periodBox_add`
- `BLT.dirichlet_unitDir_zero`
- `BLT.dirichlet_unitDir_one`
- `BLT.dirichlet_preimage_sub_I`
- `BLT.dirichlet_preimage_sub_one`
- `BLT.dirichlet_inner_pos`
- `BLT.dirichlet_inner_le_outer`
- `BLT.dirichlet_four_outer_le`
- `BLT.dirichlet_continuous_sub_shift`
- `BLT.dirichlet_continuous_growthPsi`
- `BLT.dirichlet_abs_growthPsi_le`
- `BLT.dirichlet_measurable_grad`
- `BLT.dirichlet_abs_grad_le`
- `BLT.dirichlet_measurable_density`
- `BLT.dirichlet_abs_density_le`
- `BLT.dirichlet_density_add_latticePt`
- `BLT.dirichlet_mem_annulus_of_ne`
- `BLT.dirichlet_grad_sq_eq`
- `BLT.dirichlet_psi_diff_eq`
- `BLT.dirichlet_sq_psi_diff_le`
- `BLT.dirichlet_integral_sq_diff_le`
- `BLT.dirichlet_sum_sq_le_density`
- `BLT.dirichlet_plaqAvg_sub_r`
- `BLT.dirichlet_plaqAvg_sub_q`
- `BLT.dirichlet_sum_sq_r_le`
- `BLT.dirichlet_sum_sq_q_le`
- `BLT.dirichlet_density_total`
- `BLT.sum_sq_plaqAvg_diff_le`
- `BLT.testFn_mem_plaqSquare`
- `BLT.testFn_mem_periodBox`
- `BLT.testFn_mem_IcoBox`
- `BLT.testFn_plaqSquare_eq_preimage`
- `BLT.testFn_measurableSet_plaqSquare`
- `BLT.testFn_volume_plaqSquare`
- `BLT.testFn_volumeReal_plaqSquare`
- `BLT.testFn_int_eq_of_mem`
- `BLT.testFn_plaqSquare_disjoint`
- `BLT.testFn_iUnion_plaqSquare`
- `BLT.testFn_plaqSquare_subset_periodBox`
- `BLT.testFn_periodBox_subset`
- `BLT.testFn_sum_plaqAvg_eq_integral`
- `BLT.testFn_setIntegral_shift`
- `BLT.testFn_shift_mem_q`
- `BLT.testFn_shift_mem_r`
- `BLT.testFn_inner_pos`
- `BLT.testFn_inner_le_outer`
- `BLT.testFn_log_ratio_nonneg`
- `BLT.testFn_exists_block`
- `BLT.testFn_subset_of_mem`
- `BLT.testFn_mem_of_close`
- `BLT.testFn_mem_iff_of_close`
- `BLT.testFn_radLog_on_square`
- `BLT.testFn_growthPsi_eq_val`
- `BLT.testFn_plaqAvg_eq_val`
- `BLT.plaqAvg_growthPsi_eq_of_close`
- `BLT.testFn_growthPsi_add_latticePt`
- `BLT.plaqAvg_growthPsi_add_period_q`
- `BLT.plaqAvg_growthPsi_add_period_r`
- `BLT.testFn_block_sum`
- `BLT.testFn_epoch_sum`
- `BLT.testFn_sum_val_mul_charge`
- `BLT.sum_plaqAvg_mul_charge`
- `BLT.testFn_abs_le_sq_int`
- `BLT.testFn_blockCharge_eq_cast`
- `BLT.testFn_abs_blockCharge_le`
- `BLT.testFn_abs_mul_le`
- `BLT.testFn_integrableOn_radLog`
- `BLT.testFn_integrableOn_growthPsi`
- `BLT.testFn_integral_growthPsi`
- `BLT.testFn_abs_term_le`
- `BLT.abs_sum_plaqAvg_le`
- `BLT.testFn_sum_log_ratio`
- `BLT.testFn_one_le_sum_sq`
- `BLT.log_le_growthL`
- `BLT.initRad_cast_le_two_mul`
- `BLT.ten_mul_card_bad_le`
- `BLT.integral_quad`
- `BLT.integral_cellJ`
- `BLT.hasDerivAt_cellI`
- `BLT.integral_cellI_deriv`
- `BLT.integral_cellI`
- `BLT.integral_cellI'`
- `BLT.integral_cellI_sub`
- `BLT.sum_integral_cellJ`
- `BLT.sum_integral_cellI_deriv`
- `BLT.sum_integral_cellI`
- `BLT.sum_integral_cellI_sub`
- `BLT.limit_constant_of_bounds`
- `BLT.limit_constant`
- `BLT.log_T_eq`
- `BLT.pos_of_le_mul_pow`
- `BLT.log_S₀_le`
- `BLT.div_mul_le_of_le_mul`
- `BLT.lower_bound_arithmetic`
- `BLT.int_le_sq`
- `BLT.one_le_sum_sq_of_sum_eq_one`
- `BLT.gauge_link_le`
- `BLT.gauge_error_le`
- `BLT.norm_twistFactor`
- `BLT.twistFactor_shift_q`
- `BLT.twistFactor_shift_k`
- `BLT.zakExt_shift_q`
- `BLT.zakExt_shift_r`
- `BLT.norm_zakExt`
- `BLT.isTwisted_zakExt`
- `BLT.zakExt_of_lt`
- `BLT.scaledEnergy_eq_zakEnergy`
- `BLT.lowerBound_of_zak`
- `BLT.aMin_two_sided_uncond`
- `BLT.aSeq_div_log_tendsto`
- `BLT.main_uncond`
- `BLT.aSeq_eq`
- `BLT.ASeq_eq`
- `BLT.main_bounds`
- `BLT.main_conditional`
- `BLT.exists_le_log`
- `BLT.tendsto_odd_of_bounds`
- `BLT.milestone_odd_bounds`
- `BLT.milestone_odd`
- `BLT.main_odd_conditional`
- `BLT.main_odd_uncond`
- `BLT.milestone_odd_uncond`
- `BLT.milestone_odd_bounds_uncond`
- `BLT.inner_eigvec_apply`
- `BLT.inner_self_apply_eq_sum`
- `BLT.norm_sq_eq_sum`
- `BLT.mul_norm_sq_le_inner`
- `BLT.mul_norm_sq_le_inner_of_orth`
- `BLT.exists_comb_orth`
- `BLT.lowest_mul_norm_sq_le`
- `BLT.second_le_eigenvalues`
- `BLT.second_mul_norm_sq_le_of_orth`
- `BLT.second_le_of_two`
- `BLT.nonvanish_of_approx`
- `BLT.hermiteHyp_of_approx`
- `BLT.osc_sampled_tail_mass_le`
- `BLT.osc_interpolation_error_le`
- `BLT.cyclic_shift_sq_le`
- `BLT.osc_grid_translate_le`
- `BLT.cyclic_point_shift_sq_le`
- `BLT.osc_grid_point_shift_le`
- `BLT.osc_cell_increment_le`
- `BLT.osc_cross_cell_increment_le`
- `BLT.osc_exists_small_node`
- `BLT.osc_node_norm_sq_le`
- `BLT.osc_cell_norm_le`
- `BLT.osc_compact_subseq_of_increment_bound`
- `BLT.osc_physical_interp_norm_le`
- `BLT.osc_physical_same_cell_increment_le`
- `BLT.osc_physical_cross_cell_increment_le`
- `BLT.osc_physical_unit_increment_le`
- `BLT.osc_physical_equicontinuous`
- `BLT.osc_physical_interval_subseq`
- `BLT.osc_physical_exhaustion_subseq`
- `BLT.osc_physical_global_limit`
- `BLT.osc_physical_step_error_sq_le`
- `BLT.osc_centered_step_eventually_eq`
- `BLT.osc_centered_step_local_limit`
- `BLT.osc_centered_step_memLp`
- `BLT.osc_physical_step_cell_mass`
- `BLT.osc_physical_step_cells_mass`
- `BLT.osc_centered_partial_cell_mass_le`
- `BLT.osc_centered_partial_cells_mass_le`
- `BLT.osc_centered_tail_selection_le`
- `BLT.osc_centered_cell_radius_le`
- `BLT.osc_centered_tail_cell_cover`
- `BLT.osc_centered_physical_tail_le`
- `BLT.osc_continuum_test_bounds`
- `BLT.dualForm_sin_sq_floor`
- `BLT.oscForm_eq_integral`
- `BLT.dualForm_neg_re_mul_le`
- `BLT.dualForm_re_conj_mul_le`
- `BLT.dualForm_hasCompactSupport`
- `BLT.dualForm_integrable_norm_sq`
- `BLT.osc_dual_bound`
- `BLT.inner_oscQR_self`
- `BLT.inner_oscB0_self`
- `BLT.inner_oscB0s_self`
- `BLT.isGround_oscB0s`
- `BLT.quasiVR_pos`
- `BLT.quasiWR_pos`
- `BLT.oscB0s_eq_ground`
- `BLT.sampledNorm_sqrt_mul`
- `BLT.ground_approx`
- `BLT.quasimode_approx_uncond`
- `BLT.ground_approx_uncond`
- `BLT.osc_continuum_factorization`
- `BLT.osc_continuum_lower`
- `BLT.osc_lam0_conv`
- `BLT.osc_lam1_conv`
- `BLT.osc_lam0_tendsto`
- `BLT.osc_lam1_tendsto`
- `BLT.osc_gap`
- `BLT.oscLam0_upper`
- `BLT.oscLam1_upper`
- `BLT.mul_inv_sq_le_of_ceil`
- `BLT.oscLam0_conv`
- `BLT.oscLam1_conv`
- `BLT.oscLam0_tendsto`
- `BLT.oscLam1_tendsto`
- `BLT.osc_gap_of_lower`
- `BLT.hasDerivAt_oscPhi`
- `BLT.hasDerivAt_oscPhiD`
- `BLT.hasDerivAt_oscPsi`
- `BLT.hasDerivAt_oscPsiD`
- `BLT.oscPhi_eigen`
- `BLT.oscPsi_eigen`
- `BLT.oscPhi_eigenfunction`
- `BLT.oscPsi_eigenfunction`
- `BLT.gauss_eq_mul_oscPhi`
- `BLT.const_mul_oscPhi_eigenfunction`
- `BLT.const_mul_oscPsi_eigenfunction`
- `BLT.integrable_conj_mul_of_memLp`
- `BLT.integrable_norm_mul_of_memLp`
- `BLT.integral_norm_mul_le_sqrt`
- `BLT.tendsto_integral_conj_mul_of_L2`
- `BLT.osc_centered_step_inner_limit`
- `BLT.sq_le_two_mul_sq_add_two_mul_sq`
- `BLT.norm_sub_sq_le_two_mul`
- `BLT.norm_sub_sq_le_through`
- `BLT.integral_le_two_mul_add_two_mul`
- `BLT.integral_le_tail_add_middle`
- `BLT.aecover_Ioc_neg_nat`
- `BLT.setIntegral_Ioc_neg_nat_const`
- `BLT.setIntegral_Ioc_neg_nat_le`
- `BLT.l2_limit_of_local_uniform_of_tight`
- `BLT.osc_centered_step_norm_sq_le`
- `BLT.osc_centered_step_tight`
- `BLT.osc_centered_step_L2_limit`
- `BLT.oscLowerT_arith`
- `BLT.oscLowerT_scaled`
- `BLT.oscLowerT_integrable_mul_oscPhi`
- `BLT.oscLowerT_orth_coeffs`
- `BLT.oscLowerT_lam0`
- `BLT.oscLowerT_apply_comb`
- `BLT.oscLowerT_integral_comb`
- `BLT.oscLowerT_lam1`
- `BLT.osc_lower_limits_of_transfer`
- `BLT.osc_lower_limits`
- `BLT.osc_stepAmp_mul_memLp`
- `BLT.lowerSemicont_one_div_le_one`
- `BLT.osc_diffQuot_memLp`
- `BLT.osc_xmul_memLp`
- `BLT.osc_dualApprox_tendsto`
- `BLT.osc_dual_liminf`
- `BLT.osc_dual_le_liminf`
- `BLT.osc_dual_le_bound`
- `BLT.osc_L2_limit_dual_bound`
- `BLT.cos_two_pi_val_div_sq`
- `BLT.oscQ_apply`
- `BLT.ip_oscQ`
- `BLT.re_ip_oscQ`
- `BLT.im_ip_oscQ`
- `BLT.re_ip_oscQ_eq_sum`
- `BLT.hasDerivAt_mul_oscPhi`
- `BLT.hasDerivAt_poly6`
- `BLT.hasDerivAt_oscPhiDD`
- `BLT.hasDerivAt_oscPhiD3`
- `BLT.hasDerivAt_quasiPsi`
- `BLT.hasDerivAt_quasiPsiD`
- `BLT.quasimode_identity`
- `BLT.quasiA_oscPhi`
- `BLT.quasiH0_psi`
- `BLT.quasimode_identity_const_mul`
- `BLT.sum_mul_gStdR_comm`
- `BLT.gStdRL_apply`
- `BLT.gStdRL_isSymmetric`
- `BLT.oscQR_apply`
- `BLT.oscQR_isSymmetric`
- `BLT.re_ip_oscQ_eq_inner`
- `BLT.re_ip_ofReal_eq_inner`
- `BLT.norm_sq_eq_sum_sq`
- `BLT.summable_shift_of_gauss`
- `BLT.quasiU_gauss_bound`
- `BLT.perOp_quasiU`
- `BLT.residual_entry`
- `BLT.oscillator_residual`
- `BLT.stepInner_periodic`
- `BLT.stepInner_cell`
- `BLT.stepInner_cell_intervalIntegrable`
- `BLT.stepInner_sum_zmod`
- `BLT.stepInner_integral_period`
- `BLT.osc_centered_step_conj_mul_eq`
- `BLT.osc_integral_indicator_centered`
- `BLT.osc_centered_step_inner`
- `BLT.osc_sampled_inner_limit`
- `BLT.potential_ge_sq`
- `BLT.oscForm_eq_re_ip`
- `BLT.node_potential_ge`
- `BLT.kinetic_le_oscForm`
- `BLT.moment_le_oscForm`
- `BLT.measurable_oscStepAmp`
- `BLT.abs_oscStepAmp_le`
- `BLT.testLim_abs_sin_sub_self_le`
- `BLT.abs_oscStepAmp_sub_le`
- `BLT.testLim_exists_abs_gt`
- `BLT.osc_stepAmp_L2_limit`
- `BLT.testLim_diffQuot_uniform`
- `BLT.osc_diffQuot_L2_limit`
- `BLT.oscT_cutR_nonneg`
- `BLT.oscT_cutR_le_one`
- `BLT.oscT_cutR_eq_one`
- `BLT.oscT_cutR_eq_zero`
- `BLT.oscT_cutR_lipschitz`
- `BLT.oscT_cutR_ne`
- `BLT.oscT_norm_ofReal`
- `BLT.oscT_formR_eq_inner`
- `BLT.oscT_mass_eq_norm`
- `BLT.oscT_formR_eq`
- `BLT.oscT_kin_nonneg`
- `BLT.oscT_pot_nonneg`
- `BLT.oscT_mom_nonneg`
- `BLT.oscT_mass_nonneg`
- `BLT.oscT_formR_nonneg`
- `BLT.oscT_mom_le`
- `BLT.oscT_transferMap_apply`
- `BLT.oscT_cutSeq_support`
- `BLT.oscT_cutSeq_succ`
- `BLT.oscT_cutSeq_sq_le`
- `BLT.oscT_two_abs_le`
- `BLT.oscT_sq_add_le`
- `BLT.oscT_kin_core`
- `BLT.oscT_abs_succ_sub`
- `BLT.oscT_cut_step_le`
- `BLT.oscT_cut_step_ne`
- `BLT.oscT_cut_step_sq`
- `BLT.oscT_kin_step`
- `BLT.oscT_kinW_nonneg`
- `BLT.oscT_inv_mul_sq`
- `BLT.oscT_d_mul_four_div`
- `BLT.oscT_kinetic_sum`
- `BLT.oscT_sine_poly`
- `BLT.oscT_sine_lower`
- `BLT.oscT_weight_le`
- `BLT.oscT_potF_nonneg`
- `BLT.oscT_pot_step`
- `BLT.oscT_potential_sum`
- `BLT.oscT_mass_step`
- `BLT.oscT_sum_cw_le`
- `BLT.oscT_mass_sum`
- `BLT.oscT_div_eq_sq_mul`
- `BLT.oscT_kinetic_one`
- `BLT.oscT_hasCompactSupport_sq`
- `BLT.oscT_oscContinuumForm_split`
- `BLT.oscT_coef_le`
- `BLT.oscT_upper`
- `BLT.oscT_lower`
- `BLT.oscT_cutM_lt`
- `BLT.oscT_err_bounds`
- `BLT.oscTransferHyp`
- `BLT.perVec_apply`
- `BLT.finrank_oscR`
- `BLT.periodize_oscCombo`
- `BLT.perVec_combo`
- `BLT.inner_perVec`
- `BLT.form_bound_inner`
- `BLT.le_add_div_of_mul_le`
- `BLT.lowest_upper_abstract`
- `BLT.second_upper_abstract`
- `BLT.sampled_eq_inner`
- `BLT.lowest_upper`
- `BLT.second_upper`
- `BLT.exp_abs_natCast_div`
- `BLT.exp_abs_neg_natCast_div`
- `BLT.summable_exp_abs_int`
- `BLT.tailConst_pos`
- `BLT.one_add_pow_four_le_exp`
- `BLT.weight_le_exp`
- `BLT.abs_le_exp_neg_sq`
- `BLT.sub_one_mul_le_abs`
- `BLT.sq_ge_all`
- `BLT.sq_ge_of_far`
- `BLT.abs_term_le`
- `BLT.summable_shift_terms`
- `BLT.tailTerm_nonneg`
- `BLT.tailTerm_le`
- `BLT.tail_sum_le`
- `BLT.periodize_tail_le`
- `BLT.val_neg_div`
- `BLT.periodize_neg`
- `BLT.sum_periodize_even_odd`
- `BLT.oscPhi_neg`
- `BLT.oscPsi_neg`
- `BLT.sum_periodize_oscPhi_oscPsi`
- `BLT.tsum_shift_int`
- `BLT.mod_div_eq`
- `BLT.sin_sq_shift`
- `BLT.tsum_perOp`
- `BLT.val_add_one_div`
- `BLT.val_sub_one_div`
- `BLT.periodize_add_one`
- `BLT.periodize_sub_one`
- `BLT.periodize_perOp`
- `BLT.oscQ_periodize`
- `BLT.re_conj_mul_le_norm_mul`
- `BLT.re_ofReal_mul_conj_mul`
- `BLT.re_conj_mul_self`
- `BLT.perron_step`
- `BLT.quadFormRe_norm`
- `BLT.quadFormRe_norm_le`
- `BLT.energy_le_of_norm`
- `BLT.energy_norm_le`
- `BLT.norm_gridPt_sub_lt_one`
- `BLT.one_div_two_mul_le_norm_gridPt`
- `BLT.inv_sq_gridPt_le_four`
- `BLT.sum_gridPt_inv_sq_le`
- `BLT.natLog_mul_log_two_le`
- `BLT.sum_gridPt_inv_sq_le_log`
- `BLT.phase_l2_of_pointwise`
- `BLT.transferHyp_of_pointwise`
- `BLT.ph_zero`
- `BLT.norm_ph_le_one`
- `BLT.ph_mul`
- `BLT.ph_natCast_mul`
- `BLT.norm_ph_sub_ph_le`
- `BLT.norm_ph_sub_ph_le_of_approx`
- `BLT.exp_arg_mul_I_of_norm_eq_one`
- `BLT.exists_int_of_exp_mul_I_eq`
- `BLT.arg_add_arg_sub_of_mul_eq`
- `BLT.mag_succ`
- `BLT.plaquette_phase_algebra`
- `BLT.norm_mul_conj_eq_one`
- `BLT.plaquette_identity`
- `BLT.plaquette_identity_of_isTwisted`
- `BLT.norm_ph_sub_mul_ph_le`
- `BLT.pointwisePhaseHyp_of_approx`
- `BLT.transferHyp_of_approx`
- `BLT.main_odd_of_approx`
- `BLT.residualR_eq`
- `BLT.pointwise_residual`
- `BLT.abs_pow_le_factorial_exp`
- `BLT.abs_pow_mul_oscPhi_le`
- `BLT.sq_le_two_mul_add_sq_add_two`
- `BLT.polyPhi_gauss_bound`
- `BLT.polyPhi_abs_le`
- `BLT.polyChain_gauss_bound`
- `BLT.polyChain_zero`
- `BLT.polyChain_succ`
- `BLT.hasDerivAt_polyPhi`
- `BLT.hasDerivAt_polyChain`
- `BLT.polyChain_chain`
- `BLT.polyPhi_centred_difference`
- `BLT.polyPhi_chain_succ_eq`
- `BLT.polyPhi_one`
- `BLT.polyPhi_chain_one_one`
- `BLT.polyPhi_chain_one_two`
- `BLT.polyPhi_chain_one_three`
- `BLT.polyPhi_chain_one_four`
- `BLT.eval_qPoly`
- `BLT.polyPhi_qPoly`
- `BLT.polyPhi_chain_qPoly_one`
- `BLT.polyPhi_chain_qPoly_two`
- `BLT.continuous_hatFn`
- `BLT.hatFn_nonneg`
- `BLT.hatFn_le_one`
- `BLT.hatFn_eq_zero`
- `BLT.hatFn_ne_zero`
- `BLT.hatFn_of_nonpos`
- `BLT.hatFn_of_nonneg`
- `BLT.hasCompactSupport_hatFn`
- `BLT.hatFnCdf_nonneg`
- `BLT.hatFnCdf_le_one`
- `BLT.hatFnCdf_of_le`
- `BLT.hatFnCdf_of_mem`
- `BLT.hatFnCdf_of_nonneg`
- `BLT.hatFn_eq_cdf_sub`
- `BLT.hatFn_intervalIntegral_eq_prim`
- `BLT.hatFn_intervalIntegral_eq_zero`
- `BLT.quadSpline_integral_poly`
- `BLT.hatPrim_of_neg`
- `BLT.hatPrim_of_pos`
- `BLT.hatPrim_one`
- `BLT.hatPrim_neg_one`
- `BLT.hatPrim_of_ge`
- `BLT.hatPrim_of_le`
- `BLT.hatPrim_le_half`
- `BLT.neg_half_le_hatPrim`
- `BLT.hatPrim_hasDerivAt`
- `BLT.quadSpline_eq_prim_sub`
- `BLT.hasDerivAt_quadSpline`
- `BLT.deriv_quadSpline`
- `BLT.contDiff_quadSpline`
- `BLT.continuous_quadSpline`
- `BLT.quadSpline_nonneg`
- `BLT.quadSpline_le_one`
- `BLT.quadSpline_eq_zero`
- `BLT.quadSpline_ne_zero`
- `BLT.hasCompactSupport_quadSpline`
- `BLT.quadSpline_eq_left`
- `BLT.quadSpline_eq_mid`
- `BLT.quadSpline_eq_right`
- `BLT.hatFn_intervalIntegral_eq_integral`
- `BLT.hatFn_integral_neg_one_one`
- `BLT.integral_hatFn`
- `BLT.quadSpline_intervalIntegral_eq_integral`
- `BLT.quadSpline_integral_left`
- `BLT.quadSpline_integral_mid`
- `BLT.quadSpline_integral_right`
- `BLT.integral_quadSpline`
- `BLT.integral_hatFn_affine`
- `BLT.integral_quadSpline_affine`
- `BLT.quadSpline_telescope`
- `BLT.quadSpline_sum_Icc_telescope`
- `BLT.sum_hatFn_le_one`
- `BLT.sum_quadSpline_eq_prim`
- `BLT.sum_quadSpline_le_one`
- `BLT.sum_quadSpline_eq_one`
- `BLT.norm_oscB0`
- `BLT.norm_oscB0s`
- `BLT.inner_oscB0s_nonneg`
- `BLT.quasimode_approx`
- `BLT.quasiQ_eq_sq`
- `BLT.quasiQ_ge`
- `BLT.quasiQ_eq_min`
- `BLT.one_add_sq_mul_quasiQ_pos`
- `BLT.corrected_state_pos`
- `BLT.corrected_state_pos_inv`
- `BLT.quasiU_ge_half`
- `BLT.quasiU_le_periodize`
- `BLT.sampled_norm_quasiU_ge`
- `BLT.quasiV_residual_entry`
- `BLT.quasimode_real`
- `BLT.norm_sampledZakTerm`
- `BLT.sampledZakTerm_quasiU`
- `BLT.sampleWeight_le_two`
- `BLT.quasiPsi_shift_tsum_le`
- `BLT.quasiV_zak_approx`
- `BLT.radLog_fin_two`
- `BLT.radLog_vec_zero`
- `BLT.radLog_vec_one`
- `BLT.radLog_unitDir_zero`
- `BLT.radLog_unitDir_one`
- `BLT.radLog_latticePt_re`
- `BLT.radLog_latticePt_im`
- `BLT.radLog_latticePt_zero`
- `BLT.radLog_vec_eq`
- `BLT.radLog_unitDir_normSq`
- `BLT.radLog_mk_add_re`
- `BLT.radLog_mk_add_im`
- `BLT.radLog_clampLog_of_le`
- `BLT.radLog_clampLog_of_ge`
- `BLT.radLog_clampLog_of_mem`
- `BLT.radLog_clampLog_nonneg`
- `BLT.radLog_clampLog_le`
- `BLT.radLog_clampLog_eq_log_normSq`
- `BLT.radLog_continuous_clampLog`
- `BLT.radLog_continuous_line`
- `BLT.radLog_continuous_re_sub`
- `BLT.radLog_continuous_im_sub`
- `BLT.radLog_continuous_torusDist`
- `BLT.radLog_continuous_torusDist_line`
- `BLT.continuous_radLog`
- `BLT.radLog_continuous_segment`
- `BLT.radLog_measurable_sper`
- `BLT.radLog_add_latticePt`
- `BLT.radLogGrad_add_latticePt`
- `BLT.radLog_of_le`
- `BLT.radLog_of_ge`
- `BLT.radLog_nonneg`
- `BLT.radLog_le`
- `BLT.radLogGrad_of_mem`
- `BLT.radLogGrad_of_not_mem`
- `BLT.measurable_radLogGrad`
- `BLT.radLog_abs_vec_le`
- `BLT.radLog_abs_div_sq_le`
- `BLT.abs_radLogGrad_le`
- `BLT.radLog_countable_level`
- `BLT.radLog_countable_exceptional`
- `BLT.radLog_hasDerivAt_normSq`
- `BLT.radLog_hasDerivAt_logNormSq`
- `BLT.radLog_hasDerivAt_inner`
- `BLT.radLog_hasDerivAt_outer`
- `BLT.radLog_hasDerivAt_annulus_aux`
- `BLT.radLog_sper_re_eq`
- `BLT.radLog_sper_im_eq`
- `BLT.radLog_hasDerivAt_annulus`
- `BLT.radLog_hasDerivAt_segment`
- `BLT.radLog_intervalIntegrable_grad`
- `BLT.radLog_add_unitDir_sub`
- `BLT.radLog_measurableSet_reProdIm`
- `BLT.radLog_setIntegral_reProdIm`
- `BLT.radLog_setIntegral_reProdIm_iter`
- `BLT.radLog_integrableOn_box`
- `BLT.radLog_periodic_Ico`
- `BLT.radLog_box_shift`
- `BLT.radLog_periodBox_eq`
- `BLT.radLog_int_eq_zero`
- `BLT.radLog_torusDist_eq_norm_of_box`
- `BLT.radLog_mem_box_abs`
- `BLT.radLog_G_torusDist_eq_of_box`
- `BLT.radLog_G_norm_eq_zero_of_not_box`
- `BLT.radLog_integral_periodBox_radial`
- `BLT.radLog_integral_radial`
- `BLT.radLog_measurable_sqProfile`
- `BLT.radLog_abs_sqProfile_le`
- `BLT.radLog_sqProfile_of_ge`
- `BLT.radLog_grad_sq_eq`
- `BLT.radLog_radial_sqProfile`
- `BLT.integral_radLogGrad_sq`
- `BLT.radLog_radial_clampLog_le`
- `BLT.integral_radLog_le`
- `BLT.energy_ofReal`
- `BLT.gStd_ofReal`
- `BLT.sum_quad`
- `BLT.sum_sq_smul`
- `BLT.quadR_smul`
- `BLT.quadR_expand`
- `BLT.sum_sq_expand`
- `BLT.tendsto_log_nat`
- `BLT.tendsto_inv_log_nat`
- `BLT.tendsto_log_div_self`
- `BLT.tendsto_loglog_div_log`
- `BLT.tendsto_div_log_of_bounds`
- `BLT.relative_optimality`
- `BLT.exp_neg_sq_le_exp_neg`
- `BLT.exp_shift_le`
- `BLT.abs_shift_tsum_le`
- `BLT.tele_term_up`
- `BLT.tele_term_down`
- `BLT.tele_sum_up`
- `BLT.tele_sum_down`
- `BLT.sampleWeight_sum_le`
- `BLT.sampled_gauss_sum`
- `BLT.polyPhi_X`
- `BLT.polyPhi_chain_X_one`
- `BLT.polyPhi_chain_X_two`
- `BLT.perOp_polyPhi_coarse`
- `BLT.abs_comb_le`
- `BLT.combo_residual`
- `BLT.sq_tsum_le_of_gauss`
- `BLT.sampled_sq_le`
- `BLT.abs_mean_mul_le`
- `BLT.sampled_form_bound`
- `BLT.block_sum_sq_ge`
- `BLT.oscPhi_bound`
- `BLT.oscPsi_bound`
- `BLT.oscPhi_le_periodize`
- `BLT.periodize_sub_center_le`
- `BLT.sampled_norm_oscPhi_ge`
- `BLT.tail_small`
- `BLT.oscPsi_node_ge`
- `BLT.sampled_norm_oscPsi_ge`
- `BLT.zakSplit_injective`
- `BLT.zakSplit_surjective`
- `BLT.tsum_zakSplit`
- `BLT.summable_sampledZakTerm`
- `BLT.zak_periodize_block`
- `BLT.zak_periodize`
- `BLT.gaussZak_eq_sampledZak`
- `BLT.zak_periodize_oscPhi`
- `BLT.abs_sin_le_self_of_nonneg`
- `BLT.hasDerivAt_sinT0`
- `BLT.hasDerivAt_sinT1`
- `BLT.hasDerivAt_sinT2`
- `BLT.hasDerivAt_sinT3`
- `BLT.abs_sinT4_le`
- `BLT.sin_sq_taylor_nonneg`
- `BLT.sin_sq_taylor`
- `BLT.potential_taylor`
- `BLT.abs_inv_sq_sub_inv_sq_le`
- `BLT.norm_mem_Icc_of_cell`
- `BLT.inv_sq_cell`
- `BLT.integrableOn_inv_sq_cell`
- `BLT.setIntegral_inv_sq_cell`
- `BLT.setIntegral_inv_sq_cell_of_subset`
- `BLT.mem_gridSquare`
- `BLT.measurableSet_gridSquare`
- `BLT.gridSquare_subset_closedBall`
- `BLT.volume_gridSquare`
- `BLT.setIntegral_inv_sq_gridSquare`
- `BLT.natCast_le_two_pow`
- `BLT.setIntegral_inv_sq_mono`
- `BLT.abs_sum_sub_le_of_cells`
- `BLT.annulusSites_dyadic`
- `BLT.annulus_log_bounds`
- `BLT.sum_setIntegral_annulusSites_bounds`
- `BLT.sum_annulusSites_inv_sq`
- `BLT.mem_diffSites`
- `BLT.card_touchedSites_le`
- `BLT.intCast_val_zmod`
- `BLT.zakExt_eq_of_eq`
- `BLT.siteTerms_eq_of_not_mem`
- `BLT.siteTerms_le_eight_of_unit`
- `BLT.sum_siteTerms_le_of_diff`
- `BLT.splineSum_weighted_expand`
- `BLT.splineSum_weighted_sq_le`
- `BLT.splineSum_sum_shift`
- `BLT.splineSum_coef_support`
- `BLT.splineSum_diff_shift`
- `BLT.splineSum_diff_sq_reindex`
- `BLT.contDiff_splineSum`
- `BLT.continuous_splineSum`
- `BLT.hasCompactSupport_splineSum`
- `BLT.hasDerivAt_splineSum`
- `BLT.deriv_splineSum`
- `BLT.splineSum_integrable_quad`
- `BLT.splineSum_integrable_hat`
- `BLT.splineSum_integrable_comb_quad`
- `BLT.splineSum_integrable_comb_hat`
- `BLT.splineSum_integral_comb_quad`
- `BLT.splineSum_integral_comb_hat`
- `BLT.splineSum_sq_integrable`
- `BLT.splineSum_deriv_reindex`
- `BLT.splineSum_deriv_sq_le`
- `BLT.splineSum_kinetic`
- `BLT.splineSum_sq_le`
- `BLT.splineSum_x_sq_mul_quad_le`
- `BLT.splineSum_potential_pointwise`
- `BLT.splineSum_potential`
- `BLT.splineSumLocalVar_nonneg`
- `BLT.splineSum_diff_sq_le_localVar`
- `BLT.splineSum_localVar_le`
- `BLT.splineSum_localVar_sum_le`
- `BLT.splineSum_abstract_lower`
- `BLT.splineSum_region`
- `BLT.splineSum_lower_pointwise`
- `BLT.splineSum_sq_lower`
- `BLT.scaledEnergy_nonneg`
- `BLT.bddBelow_scaledEnergy`
- `BLT.aMin_nonneg`
- `BLT.aMin_le`
- `BLT.thetaRho_pos`
- `BLT.thetaRho_lt_one`
- `BLT.summable_rho_pow`
- `BLT.norm_thetaHalfTerm`
- `BLT.summable_norm_thetaHalfTerm`
- `BLT.multipliable_thetaHalfProd`
- `BLT.hasProd_thetaHalfProd`
- `BLT.differentiable_thetaHalfTerm`
- `BLT.hasProdLocallyUniformlyOn_thetaHalfProd`
- `BLT.differentiable_thetaHalfProd`
- `BLT.continuous_thetaHalfProd`
- `BLT.differentiable_thetaProd`
- `BLT.thetaHalfTerm_add_int`
- `BLT.thetaHalfProd_add_int`
- `BLT.thetaProd_add_int`
- `BLT.thetaProd_add_one`
- `BLT.thetaRho_cast`
- `BLT.thetaProd_factor`
- `BLT.thetaProd_add_I`
- `BLT.two_mul_zakZeroPt`
- `BLT.thetaProd_eq_zero_iff`
- `BLT.hasDerivAt_entire_add_const`
- `BLT.thetaHalfTerm_zero`
- `BLT.thetaRho_mul_exp_zakZeroPt`
- `BLT.deriv_thetaHalfProd_zakZeroPt`
- `BLT.one_add_nat_mul_I_ne_int`
- `BLT.thetaHalfProd_zakZeroPt`
- `BLT.thetaHalfProd_zakZeroPt_add_I_ne_zero`
- `BLT.thetaHalfProd_neg_zakZeroPt_ne_zero`
- `BLT.hasDerivAt_thetaProd`
- `BLT.deriv_thetaProd_zakZeroPt_ne_zero`
- `BLT.deriv_thetaProd_add_int`
- `BLT.deriv_thetaProd_add_I_of_zero`
- `BLT.deriv_thetaProd_add_I_ne_zero_iff`
- `BLT.deriv_thetaProd_zakZeroPt_add_int_mul_I_ne_zero`
- `BLT.deriv_thetaProd_ne_zero`
- `BLT.thetaHalfTerm_eq_exp`
- `BLT.thetaHalfTerm_succ`
- `BLT.thetaHalfProd_shift`
- `BLT.one_add_thetaHalfTerm_eq_zero_iff`
- `BLT.one_add_thetaHalfTerm_zero_zakZeroPt`
- `BLT.thetaHalfProd_eq_zero_iff`
- `BLT.thetaI_add_one`
- `BLT.thetaI_add_I`
- `BLT.hasDerivAt_thetaI_add_const`
- `BLT.deriv_thetaI_add_one`
- `BLT.deriv_thetaI_add_I`
- `BLT.logDeriv_thetaI_apply`
- `BLT.logDeriv_thetaI_add_one`
- `BLT.logDeriv_thetaI_add_I`
- `BLT.thetaI_add_I_eq_zero_iff`
- `BLT.thetaI_add_nat`
- `BLT.thetaI_add_int`
- `BLT.thetaI_add_nat_mul_I_eq_zero_iff`
- `BLT.thetaI_add_int_mul_I_eq_zero_iff`
- `BLT.thetaI_add_int_eq_zero_iff`
- `BLT.slopeQuot_of_ne`
- `BLT.slopeQuot_of_eq`
- `BLT.differentiableAt_slopeQuot_of_ne`
- `BLT.differentiableAt_dslope_of_entire`
- `BLT.eq_sub_mul_dslope_of_eq_zero`
- `BLT.differentiableAt_slopeQuot_of_simple_zero`
- `BLT.thetaQuot_of_ne`
- `BLT.thetaQuot_of_eq`
- `BLT.thetaI_eq_zero_of_thetaProd_eq_zero`
- `BLT.differentiable_thetaQuot`
- `BLT.continuous_thetaQuot`
- `BLT.thetaQuot_add_one`
- `BLT.thetaQuot_add_I`
- `BLT.add_int_mul_eq_of_add_eq`
- `BLT.thetaQuot_add_int`
- `BLT.thetaQuot_add_int_mul_I`
- `BLT.thetaQuot_add_int_add_int_mul_I`
- `BLT.thetaI_eq_thetaQuot_mul_thetaProd`
- `BLT.exists_reduce`
- `BLT.exists_bound_thetaQuot`
- `BLT.isBounded_range_thetaQuot`
- `BLT.thetaQuot_eq_thetaConst`
- `BLT.thetaI_eq_mul_thetaProd`
- `BLT.thetaConst_ne_zero`
- `BLT.thetaI_eq_zero_iff`
- `BLT.jacobiTheta₂_I_eq_zero_iff`
- `BLT.transl_modul`
- `BLT.transl_dftU`
- `BLT.dftU_sub`
- `BLT.diffOp_dftU`
- `BLT.torus_latticePt_re`
- `BLT.torus_latticePt_im`
- `BLT.torus_nearLift_re`
- `BLT.torus_nearLift_im`
- `BLT.torus_plaqCenter_re`
- `BLT.torus_plaqCenter_im`
- `BLT.torus_plaqCenter_re'`
- `BLT.torus_plaqCenter_im'`
- `BLT.torus_sub_latticePt_re`
- `BLT.torus_sub_latticePt_im`
- `BLT.torus_latticePt_add`
- `BLT.torus_mul_div_cancel`
- `BLT.torus_sper_eq_mul`
- `BLT.abs_sper_le`
- `BLT.sper_add_mul`
- `BLT.abs_sper_le_abs_sub`
- `BLT.sper_eq_of_abs_lt`
- `BLT.torus_abs_sper_neg`
- `BLT.torus_sq_sper_neg`
- `BLT.torus_sq_sper_le`
- `BLT.torus_sper_zero`
- `BLT.torusDist_nonneg`
- `BLT.torusDist_comm`
- `BLT.torusDist_self`
- `BLT.torusDist_le_norm`
- `BLT.torus_latticePt_zero`
- `BLT.torusDist_le_norm_sub`
- `BLT.torusDist_eq_norm_of_lt`
- `BLT.torusDist_add_latticePt_left`
- `BLT.norm_sub_nearLift`
- `BLT.nearLift_eq_add_latticePt`
- `BLT.torusDist_triangle`
- `BLT.torusDist_torusMerge_left`
- `BLT.torusDist_torusMerge_right`
- `BLT.torus_plaqCenterZ_re`
- `BLT.torus_plaqCenterZ_im`
- `BLT.torus_toNat_emod_cast`
- `BLT.plaqCenter_emod`
- `BLT.torusDist_plaqCenterZ_sub_r`
- `BLT.torusDist_plaqCenterZ_sub_q`
- `BLT.torusDist_le_one_of_mem_plaqSquare`
- `BLT.plaquetteCharge_eq_of_identity`
- `BLT.plaquetteCharge_spec`
- `BLT.sum_range_int_telescope`
- `BLT.sum_range_aQ_r_edge`
- `BLT.sum_range_aR_q_edge`
- `BLT.sum_plaquette_edges_eq_zero`
- `BLT.sum_range_const_add_mul`
- `BLT.sum_sum_range_const_add_mul`
- `BLT.sum_plaquette_int_eq_one`
- `BLT.total_charge_one`
- `BLT.abs_sq_sub_sq_le`
- `BLT.mul_add_mul_le_sqrt_mul_sqrt`
- `BLT.abs_norm_add_sq_sub_le`
- `BLT.transferEnergy_nonneg`
- `BLT.map_add_sub_add`
- `BLT.norm_map_sub_sq_le`
- `BLT.transferEnergy_le`
- `BLT.abs_transferEnergy_add_sub_le`
- `BLT.transfer_estimate`
- `BLT.transferEnergy_add_le`
- `BLT.sum_stdAddChar_mul`
- `BLT.conj_stdAddChar`
- `BLT.dft_norm_sq`
- `BLT.sum_conj_stdAddChar_mul`
- `BLT.ip_dftU`
- `BLT.parseval_dftU`
- `BLT.sq_norm_sub_le_four`
- `BLT.site_terms_le_eight`
- `BLT.mem_coreSites`
- `BLT.sum_site_terms_le_of_core`
- `BLT.core_sites_sum_le`
- `BLT.sum_le_sum_range_of_dyadic`
- `BLT.one_le_two_pow_real`
- `BLT.le_two_pow_mul_self`
- `BLT.sum_range_div_two_pow`
- `BLT.sum_range_div_two_pow_le`
- `BLT.shell_cell_const_eq`
- `BLT.sum_gridPt_annulus_cell_error_le`
- `BLT.sum_gridPt_annulus_inv_sq_le`
- `BLT.ph_mul_norm`
- `BLT.norm_ph_sub_one_mul`
- `BLT.sq_norm_sub_ofReal_norm`
- `BLT.norm_ph_mul_one_add_sub`
- `BLT.abs_sub_le_of_mul_eq`
- `BLT.abs_sub_sq_le_of_ph`
- `BLT.sq_norm_ph_one_add_sub_one`
- `BLT.vortex_edge_pair`
- `BLT.card_Icc_ceil_floor_le`
- `BLT.card_le_of_int_box`
- `BLT.abs_val_sub_le_of_gridPt`
- `BLT.card_gridPt_closedBall_le`
- `BLT.card_gridPt_core_le`
- `BLT.card_gridPt_shell_le`
- `BLT.sum_gridPt_shell_le`
- `BLT.sum_gridPt_shell_inv_sq_le`
- `BLT.sum_gridPt_shell_cell_error_le`
- `BLT.abs_sum_sub_le_of_magnetic`
- `BLT.abs_sq_norm_mul_sub_le`
- `BLT.card_annulusSites_le`
- `BLT.zakExt_site`
- `BLT.norm_mag_sub_one_le`
- `BLT.vortexPhase_edge_q_le`
- `BLT.vortex_magnetic_site`
- `BLT.vortex_grid_sum`
- `BLT.abs_sum_sub_le_of_sites`
- `BLT.val_add_val_neg`
- `BLT.val_neg_add_one`
- `BLT.gridPt_add_one_fst`
- `BLT.gridPt_add_one_snd`
- `BLT.annulus_site_interior`
- `BLT.vortex_site_error`
- `BLT.vortex_model_sum`
- `BLT.shell_radius_mul_eq`
- `BLT.shell_cube_const_eq`
- `BLT.shell_inv_const_eq`
- `BLT.sum_range_quarter_div_two_pow_le`
- `BLT.sum_range_mul_two_pow`
- `BLT.sum_gridPt_annulus_cube_le`
- `BLT.sum_gridPt_inv_le`
- `BLT.isGround_groundR`
- `BLT.quasiVR_norm_sq_le`
- `BLT.zakApprox_zak_const_mul`
- `BLT.zakApprox_algebra`
- `BLT.zakApprox_zak_remainder`
- `BLT.zakApprox_quasiWR_entry`
- `BLT.zakApprox_norm_quasiVR_pos`
- `BLT.zak_approx`
- `BLT.im_I_pos`
- `BLT.exp_mul_gaussZak`
- `BLT.exp_mul_gaussZak_holomorphic`
- `BLT.hasDerivAt_gauss`
- `BLT.hasDerivAt_gaussZak_snd`
- `BLT.hasDerivAt_gaussZak_fst`
- `BLT.hasDerivAt_gaussZak_fst_zero`
- `BLT.hasDerivAt_gaussZak_snd_zero`
- `BLT.deriv_gaussZak_snd_zero`
- `BLT.dftU_shift`
- `BLT.zak_correlation`
- `BLT.zak_correlation_of_norm`
- `BLT.natCast_zmod_eq_iff_of_lt`
- `BLT.ip_eq_sum_zakIndex`
- `BLT.ip_gabor_eq_sum`
- `BLT.ip_gabor_of_zak_norm`
- `BLT.zmod_val_eq_zero_iff`
- `BLT.zak_norm_of_ip_gabor`
- `BLT.ip_gabor_orthonormal_iff_zak_norm`
- `BLT.norm_natCast_mul_zak_eq_one_iff`
- `BLT.ip_gabor_orthonormal_iff_unit_modulus`
- `BLT.exp_nat_mul_pi_I`
- `BLT.exp_half_int`
- `BLT.exp_half_succ`
- `BLT.exp_half_neg`
- `BLT.hasSum_zakA0Term`
- `BLT.zakA0Term_fold`
- `BLT.hasSum_zakA0_nat`
- `BLT.zakA0_eq_tsum_nat`
- `BLT.hasSum_zakA0_re`
- `BLT.hasSum_pairs`
- `BLT.le_hasSum_alternating`
- `BLT.hasSum_alternating_zakA0Coeff`
- `BLT.zakA0_re_le`
- `BLT.zakA0_re_neg`
- `BLT.zakA0_ne_zero`
- `BLT.deriv_gaussZak_fst_zero_ne_zero`
- `BLT.deriv_gaussZak_snd_zero_ne_zero`
- `BLT.thetaDerivTerm_eq`
- `BLT.hasSum_thetaDerivTerm`
- `BLT.zakA0_term_eq`
- `BLT.hasSum_zakA0`
- `BLT.summable_zakA0_term`
- `BLT.zakA0_eq_tsum`
- `BLT.hasSum_deriv_gaussZak_fst_zero`
- `BLT.gauss_add_one`
- `BLT.exp_neg_two_pi_lt`
- `BLT.zakA0Coeff_pos`
- `BLT.zakA0Coeff_succ_lt`
- `BLT.zakA0Coeff_succ_le`
- `BLT.strictAnti_zakA0Coeff`
- `BLT.hasSum_zakA0_re_coeff`
- `BLT.zakExt_add`
- `BLT.zakExt_const_mul`
- `BLT.zakExt_neg`
- `BLT.zakEnergy_const_mul`
- `BLT.sq_norm_add_le_mul`
- `BLT.zakEnergy_add_le`
- `BLT.sq_norm_sub_le`
- `BLT.norm_zakExt_eq`
- `BLT.zakEnergy_zakExt_le`
- `BLT.sum_zmod_eq_sum_range`
- `BLT.sum_sum_zmod_eq_sum_range`
- `BLT.zak_energy_identity`
- `BLT.zak_energy_identity_of_isTwisted`
- `BLT.siteTerms_nonneg`
- `BLT.sum_le_add_of_cover`
- `BLT.sum_union_le_add`
- `BLT.zakEnergy_eq_sum_siteTerms`
- `BLT.sum_siteTerms_le_zakEnergy`
- `BLT.mem_qSeamSites`
- `BLT.mem_rSeamSites`
- `BLT.mem_cornerSites`
- `BLT.card_cornerSites_le_one`
- `BLT.site_cover`
- `BLT.zakEnergy_le_cover`
- `BLT.sum_cornerSites_siteTerms_le`
- `BLT.exp_two_pi_int_mul_add_one`
- `BLT.gaussZak_term_shift`
- `BLT.gaussZak_add_one_left`
- `BLT.gaussZak_add_one_right`
- `BLT.zakInv_zakIndex`
- `BLT.zak_zakInv`
- `BLT.norm_ph`
- `BLT.zakInv_admissible`
- `BLT.le_aMin_of_forall`
- `BLT.zmod_val_natCast_of_lt`
- `BLT.norm_sq_natCast_mul`
- `BLT.stdAddChar_neg_natCast`
- `BLT.zeta_r_succ`
- `BLT.mag_mul_zeta_q_succ`
- `BLT.norm_sq_zeta_r_edge`
- `BLT.norm_sq_zeta_q_edge`
- `BLT.norm_zak_sq_le`
- `BLT.norm_zak_le`
- `BLT.sqrt_mul_sampledNorm`
- `BLT.norm_zak_le_sampledNorm`
- `BLT.norm_natCast_mul_zak_le`
- `BLT.ofReal_mul_exp_mul_exp_eq`
- `BLT.gaussZak_term_aux`
- `BLT.gaussZak_term_eq`
- `BLT.hasSum_gaussZak_term_theta`
- `BLT.summable_gaussZak_term`
- `BLT.gaussZak_eq_gauss_mul_theta`
- `BLT.gaussZak_eq_theta`
- `BLT.hasSum_gaussZak_term`
- `BLT.gauss_neg`
- `BLT.gauss_pos`
- `BLT.exp_reflect_half`
- `BLT.gaussZak_half_term_reflect`
- `BLT.gaussZak_half_half`
- `BLT.jacobiTheta_zakZero`

## Build errors

```
error: BLTAudit/GaussVortexAllD.lean:137:2: linarith failed to find a contradiction
R₀ : ℝ
hR₀ : 0 < R₀
CA : ℝ
hA :
  ∀ (d : ℕ) [inst : NeZero d] (R : ℝ),
    6 / ↑d ≤ R →
      R ≤ R₀ →
        |∑ p ∈ annulusSites d R,
                (‖zakExt d (gaussPhase d) (↑p.1.val, ↑p.2.val + 1) - zakExt d (gaussPhase d) (↑p.1.val, ↑p.2.val)‖ ^ 2 +
                  ‖mag d ↑p.2.val * zakExt d (gaussPhase d) (↑p.1.val + 1, ↑p.2.val) -
                        zakExt d (gaussPhase d) (↑p.1.val, ↑p.2.val)‖ ^
                    2) -
              2 * π * Real.log (R * ↑d / 4)| ≤
          CA
N : ℕ
hN : 6 / R₀ < ↑N
d : ℕ
inst✝ : NeZero d
hd : N ≤ d
hdpos : 0 < ↑d
hNd : ↑N ≤ ↑d
hceil : 6 / R₀ ≤ ↑d
h6 : 6 / ↑d ≤ R₀
hA' : |∑ p ∈ annulusSites d R₀, siteTerms d (zakExt d (gaussPhase d)) p - 2 * π * Real.log (R₀ * ↑d / 4)| ≤ CA
hG : ∀ (q r : ZMod d), ‖gaussPhase d q r‖ ≤ 1
pA :
  ∑ p ∈ annulusSites d R₀, siteTerms d (zakExt d (gaussPhase d)) p ≤
    ∑ p ∈ annulusSites d R₀, siteTerms d (zakExt d (gaussPhaseP d)) p +
      24 * ↑(diffSites (gaussPhaseP d) (gaussPhase d)).card
hc1 : ↑(diffSites (gaussPhaseP d) (gaussPhase d)).card ≤ 1
hlow : ∑ p ∈ annulusSites d R₀, siteTerms d (zakExt d (gaussPhaseP d)) p ≤ zakEnergy d (zakExt d (gaussPhaseP d))
hlog : Real.log (R₀ * ↑d / 4) = Real.log ↑d + Real.log (R₀ / 4)
hA1 : -CA ≤ ∑ p ∈ annulusSites d R₀, siteTerms d (zakExt d (gaussPhase d)) p - 2 * π * (Real.log ↑d + Real.log (R₀ / 4))
hsplit : 2 * π * (Real.log ↑d + Real.log (R₀ / 4)) = 2 * π * Real.log ↑d + 2 * π * Real.log (R₀ / 4)
h2π : 0 ≤ 2 * π
hL2 : 2 * π * -|Real.log (R₀ / 4)| ≤ 2 * π * Real.log (R₀ / 4)
hneg : 2 * π * -|Real.log (R₀ / 4)| = -(2 * π * |Real.log (R₀ / 4)|)
hCA : -|CA| ≤ CA
a✝ : zakEnergy d (zakExt d (gaussPhaseP d)) < 2 * π * Real.log ↑d - (2 * π * |Real.log (R₀ / 4)| + |CA| + 24)
⊢ False
failed
error: build failed
/home/runner/work/balian-low-asymptotics-hermitian-optimality/balian-low-asymptotics-hermitian-optimality/AxiomAudit.lean:1:0: error: object file '/home/runner/work/balian-low-asymptotics-hermitian-optimality/balian-low-asymptotics-hermitian-optimality/.lake/build/lib/lean/BLTAudit/GaussVortexAllD.olean' of module BLTAudit.GaussVortexAllD does not exist
```

## Theorems

| file | theorem | status |
|---|---|---|
| BLTAudit/AnnulusEnergy.lean | `BLT.inv_continuousOn_of_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/AnnulusEnergy.lean | `BLT.integral_const_mul_inv` | NOT CHECKED (name not found by Lean) |
| BLTAudit/AnnulusEnergy.lean | `BLT.annulus_log_lower` | NOT CHECKED (name not found by Lean) |
| BLTAudit/AnnulusEnergy.lean | `BLT.annulus_energy` | NOT CHECKED (name not found by Lean) |
| BLTAudit/AnnulusIntegral.lean | `BLT.measurableSet_annulus` | NOT CHECKED (name not found by Lean) |
| BLTAudit/AnnulusIntegral.lean | `BLT.annulusBox_subset_target` | NOT CHECKED (name not found by Lean) |
| BLTAudit/AnnulusIntegral.lean | `BLT.polar_annulus_integrand` | NOT CHECKED (name not found by Lean) |
| BLTAudit/AnnulusIntegral.lean | `BLT.integral_inv_sq_annulus` | NOT CHECKED (name not found by Lean) |
| BLTAudit/AnnulusIntegral.lean | `BLT.integrableOn_inv_sq_annulus` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.isBadPlaq_of_large_aQ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.isBadPlaq_of_large_aR` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.isBadPlaq_add_period_q` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.isBadPlaq_add_period_r` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.mem_badPlaquettes_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.plaquetteCharge_eq_zero_of_not_bad` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaq_card_incR_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaq_card_incQ_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaq_mem_incR_self` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaq_mem_incR_prev` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaq_mem_incQ_self` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaq_mem_incQ_prev` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaq_prev_succ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaq_prev_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaq_mem_largeEdgesR` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaq_mem_largeEdgesQ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaq_mem_unionQ_self` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaq_mem_unionQ_up` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaq_mem_unionR_self` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaq_mem_unionR_up` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaq_subset_union` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.card_badPlaquettes_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BadPlaquettes.lean | `BLT.badPlaquettes_nonempty` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.GrowthEpochs.one_le_t` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.GrowthEpochs.growth_nest_iter` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.GrowthEpochs.growth_annuli_lt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.GrowthEpochs.annuli_disjoint` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_scaled_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_scaled_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_margin_transfer` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_contained_refl` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_contained_trans` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMergeP_mem_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMergeP_union_mem` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMergeP_mem_of_mem` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMergeC_union` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMergeC_of_ne` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMergeR_union` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMergeR_of_ne` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_mem_erase_erase` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMerge_ne_union` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMerge_card_lt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMerge_nonempty` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMerge_disj` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMerge_cover` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMerge_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMerge_contain_left` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMerge_contain_right` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMerge_margin` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMerge_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMerge_sum_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMerge_inv` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthMerge_contained` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_mergeAll` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthTStar_mem` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthTStar_le_T` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthTStar_le_contact` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthTStar_ge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthTStar_cases` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthTStar_exists` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_epoch_wdisj` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_epoch_margin` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_epoch_rad` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_scale_inv` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthShift_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growthShift_succ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_cons_t_mono` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_cons_part_nonempty` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_cons_part_disj` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_cons_part_cover` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_cons_ρ_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_cons_disj` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_cons_margin` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_cons_nest` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_cons_rad` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_epochs_from` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_init_cover` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.growth_init_inv` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallGrowth.lean | `BLT.exists_growthEpochs` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallMerge.lean | `BLT.norm_mergeCenter_sub_left` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallMerge.lean | `BLT.norm_mergeCenter_sub_right` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallMerge.lean | `BLT.norm_sub_le_of_left` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallMerge.lean | `BLT.merge_margin_left` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallMerge.lean | `BLT.merge_margin_right` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallMerge.lean | `BLT.ball_union_subset_merge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BallMerge.lean | `BLT.ball_merge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Basic.lean | `BLT.transl_apply` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Basic.lean | `BLT.diffOp_apply` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Basic.lean | `BLT.modul_apply` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Basic.lean | `BLT.energy_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Basic.lean | `BLT.zakEnergy_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BilinearInterp.lean | `BLT.bilinInterp_corners` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BilinearInterp.lean | `BLT.hasDerivAt_bilinInterp_x` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BilinearInterp.lean | `BLT.hasDerivAt_bilinInterp_y` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BilinearInterp.lean | `BLT.sq_convex_comb_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BilinearInterp.lean | `BLT.bilinInterp_grad_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BilinearInterp.lean | `BLT.integral_zero_one_affine` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BilinearInterp.lean | `BLT.integral_bilinW` | NOT CHECKED (name not found by Lean) |
| BLTAudit/BilinearInterp.lean | `BLT.bilinInterp_energy` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Candidates.lean | `BLT.hermiteFam_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Candidates.lean | `BLT.groundR_sq_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Candidates.lean | `BLT.groundR_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Candidates.lean | `BLT.groundR_min` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Candidates.lean | `BLT.hermiteCand_admissible` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Candidates.lean | `BLT.val_div_lt_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Candidates.lean | `BLT.val_div_ne_half` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Candidates.lean | `BLT.gaussZak_grid_ne_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Candidates.lean | `BLT.gaussCand_admissible` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CellularStokes.lean | `BLT.cellInd_of_mem` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CellularStokes.lean | `BLT.cellInd_of_notMem` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CellularStokes.lean | `BLT.cellInd_sub_eq_zero_of_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CellularStokes.lean | `BLT.sum_mul_cellInd_comp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CellularStokes.lean | `BLT.stokes_cells` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CellularStokes.lean | `BLT.stokes_cells_gauge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CellularStokes.lean | `BLT.stokes_cells_zak` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CenteredWindow.lean | `BLT.window_eq_of_intCast_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CenteredWindow.lean | `BLT.intCast_injOn_Icc` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CenteredWindow.lean | `BLT.sum_Icc_intCast_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CenteredWindow.lean | `BLT.window_injOn` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CenteredWindow.lean | `BLT.window_card` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CenteredWindow.lean | `BLT.sum_eq_sum_centredWindow` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CenteredWindow.lean | `BLT.two_mul_abs_le_of_mem_centredWindow` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CenteredWindow.lean | `BLT.window_natCast_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CenteredWindow.lean | `BLT.window_val_eq_of_dvd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CenteredWindow.lean | `BLT.window_val_of_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CenteredWindow.lean | `BLT.window_val_of_neg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CenteredWindow.lean | `BLT.radius_intCast` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CenteredWindow.lean | `BLT.window_val_real_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CenteredWindow.lean | `BLT.sin_sq_intCast` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CentredDifference.lean | `BLT.abs_le_of_hasDerivAt_pow_bound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CentredDifference.lean | `BLT.centred_difference_of_hasDerivAt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CentredDifference.lean | `BLT.centred_difference` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CircleEnergy.lean | `BLT.integral_sq_sub_const` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CircleEnergy.lean | `BLT.interval_energy_lower` | NOT CHECKED (name not found by Lean) |
| BLTAudit/CircleEnergy.lean | `BLT.circle_energy` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DefectCount.lean | `BLT.four_mul_sq_le_pi_sq_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DefectCount.lean | `BLT.four_div_pi_sq_mul_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DefectCount.lean | `BLT.card_biUnion_le_two_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DefectCount.lean | `BLT.half_le_log_two` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DefectCount.lean | `BLT.half_le_log_of_two_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DefectCount.lean | `BLT.four_mul_le_pi_sq_mul_log_cube` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DefectCount.lean | `BLT.defect_count` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DefectCount.lean | `BLT.four_mul_card_large_edges_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DimensionCoverage.lean | `BLT.exists_admissible` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DimensionCoverage.lean | `BLT.aMin_lower_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DimensionCoverage.lean | `BLT.aMin_div_log_lower_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHA.lean | `BLT.nonvanish_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHA.lean | `BLT.pointwisePhaseHyp_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHA.lean | `BLT.phase_l2_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHA.lean | `BLT.transferHyp_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHA.lean | `BLT.hermiteHyp_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHA.lean | `BLT.main_odd_of_zakLower` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHL.lean | `BLT.dischargeHL_eventually` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHL.lean | `BLT.dischargeHL_eta_small` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHL.lean | `BLT.zakLowerBound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHL.lean | `BLT.lowerBound_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHZ.lean | `BLT.gaussCand_admissible_odd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHZ.lean | `BLT.vortex2_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHZ.lean | `BLT.gaussianTrialHyp_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHZ.lean | `BLT.aMin_le_odd_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHZ.lean | `BLT.milestone_odd_of_lowerBound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHZ.lean | `BLT.milestone_odd_of_zak` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHZ.lean | `BLT.nonvanish_of_approx_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHZ.lean | `BLT.pointwisePhaseHyp_of_approx_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHZ.lean | `BLT.transferHyp_of_pointwise_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHZ.lean | `BLT.main_odd_reduced_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DischargeHZ.lean | `BLT.main_odd_of_approx_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteDuality.lean | `BLT.duality_sum_aR_telescope` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteDuality.lean | `BLT.duality_sum_aQ_telescope` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteDuality.lean | `BLT.sum_edge_mul_dual_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteDuality.lean | `BLT.duality_sub_quartic_le_four_sin_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteDuality.lean | `BLT.duality_edge_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteDuality.lean | `BLT.zakEnergy_ge_dual` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteStokes.lean | `BLT.sum_range_sub_succ_shift` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteStokes.lean | `BLT.sum_range_succ_sub_shift` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteStokes.lean | `BLT.stokes_rect` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteStokes.lean | `BLT.stokes_rect_edges` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteStokes.lean | `BLT.gaugeQ_succ_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteStokes.lean | `BLT.gauge_boundary_rect` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteStokes.lean | `BLT.plaquette_gauge_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteStokes.lean | `BLT.sum_plaquette_gauge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteStokes.lean | `BLT.stokes_rect_gauge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteStokes.lean | `BLT.stokes_rect_gauge_eq_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteStokes.lean | `BLT.stokes_rect_zak` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DiscreteStokes.lean | `BLT.stokes_rect_zak_eq_zero_of_small` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DualLowerBound.lean | `BLT.dualLB_periodic_mul_q` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DualLowerBound.lean | `BLT.dualLB_periodic_mul_r` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DualLowerBound.lean | `BLT.dualLB_periodic_emod` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DualLowerBound.lean | `BLT.dualLB_isBad_emod` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DualLowerBound.lean | `BLT.dualLB_red_cast` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DualLowerBound.lean | `BLT.dualLB_red_lt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DualLowerBound.lean | `BLT.dualLB_red_mem` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DualLowerBound.lean | `BLT.dualLB_torusDist_add_latticePt_right` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DualLowerBound.lean | `BLT.dualLB_dist_red_r` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DualLowerBound.lean | `BLT.dualLB_dist_red_q` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DualLowerBound.lean | `BLT.dualLB_factor` | NOT CHECKED (name not found by Lean) |
| BLTAudit/DualLowerBound.lean | `BLT.two_pi_log_T_le_dual` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgeAngleComparison.lean | `BLT.cos_le_quartic` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgeAngleComparison.lean | `BLT.sq_sub_quartic_le_four_sin_half_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgeAngleComparison.lean | `BLT.edge_angle_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgeAngleComparison.lean | `BLT.edge_angle_sq_le_self` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgeAngleComparison.lean | `BLT.sum_edge_angle_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgeAngleComparison.lean | `BLT.weighted_edge_angle_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgeEnergy.lean | `BLT.norm_sub_one_sq_of_norm_eq_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgeEnergy.lean | `BLT.norm_sub_sq_eq_four_sin_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgeEnergy.lean | `BLT.norm_mag` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgeEnergy.lean | `BLT.norm_sq_edgeR` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgeEnergy.lean | `BLT.norm_sq_edgeQ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgeEnergy.lean | `BLT.zakEnergy_eq_sum_sin_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgeEnergy.lean | `BLT.zakEnergy_eq_sum_sin_sq_of_isTwisted` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgePeriodicity.lean | `BLT.mul_conj_of_norm_eq_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgePeriodicity.lean | `BLT.unit_mul_mul_conj` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgePeriodicity.lean | `BLT.mag_twist_cancel` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgePeriodicity.lean | `BLT.norm_twist_factor` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgePeriodicity.lean | `BLT.mag_add_period_mul_twist` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgePeriodicity.lean | `BLT.aR_add_period_q` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgePeriodicity.lean | `BLT.aR_add_period_r` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgePeriodicity.lean | `BLT.aQ_add_period_q` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EdgePeriodicity.lean | `BLT.aQ_add_period_r` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EigvecApprox.lean | `BLT.inner_eigvec_eigvec` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EigvecApprox.lean | `BLT.norm_sq_sub_smul_eq_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EigvecApprox.lean | `BLT.norm_sq_sub_eigvec_eq_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EigvecApprox.lean | `BLT.off_sq_sum_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EigvecApprox.lean | `BLT.eigvec_approx` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EnergyFromTransfer.lean | `BLT.hermiteCand_scaledEnergy_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EnergyFromTransfer.lean | `BLT.zakEnergy_compare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EnergyFromTransfer.lean | `BLT.div_le_of_le_two_pi_log` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EnergyFromTransfer.lean | `BLT.energy_close_arith` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EnergyFromTransfer.lean | `BLT.energy_asymp_of_transfer` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EnergyFromTransfer.lean | `BLT.gaussianTrialHyp_of_transfer` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EnergyFromTransfer.lean | `BLT.hermiteHyp_of_transfer` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EnergyFromTransfer.lean | `BLT.main_odd_reduced` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EnergyZakCoordinates.lean | `BLT.zak_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EnergyZakCoordinates.lean | `BLT.sum_norm_sq_diffOp_eq_zak` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EnergyZakCoordinates.lean | `BLT.sum_norm_sq_diffOp_dftU_eq_zak` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EnergyZakCoordinates.lean | `BLT.energy_eq_sum_zak` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EvenUpperBound.lean | `BLT.zakEnergy_gaussPhaseP_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EvenUpperBound.lean | `BLT.aMin_le_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/EvenUpperBound.lean | `BLT.aMin_le_even_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/FiniteZakModulation.lean | `BLT.stdAddChar_natCast` | NOT CHECKED (name not found by Lean) |
| BLTAudit/FiniteZakModulation.lean | `BLT.zak_modul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/FiniteZakTranslation.lean | `BLT.zak_transl_of_lt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/FiniteZakTranslation.lean | `BLT.zak_transl_seam` | NOT CHECKED (name not found by Lean) |
| BLTAudit/FiniteZakUnitary.lean | `BLT.zakIndex_lt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/FiniteZakUnitary.lean | `BLT.zakIndex_injective` | NOT CHECKED (name not found by Lean) |
| BLTAudit/FiniteZakUnitary.lean | `BLT.zakIndex_bijective` | NOT CHECKED (name not found by Lean) |
| BLTAudit/FiniteZakUnitary.lean | `BLT.zak_eq_dftU` | NOT CHECKED (name not found by Lean) |
| BLTAudit/FiniteZakUnitary.lean | `BLT.parseval_zak` | NOT CHECKED (name not found by Lean) |
| BLTAudit/FourierUniqueness.lean | `BLT.sum_stdAddChar_inversion` | NOT CHECKED (name not found by Lean) |
| BLTAudit/FourierUniqueness.lean | `BLT.sum_sum_stdAddChar_inversion` | NOT CHECKED (name not found by Lean) |
| BLTAudit/FourierUniqueness.lean | `BLT.sum_sum_ite_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/FourierUniqueness.lean | `BLT.fourier_uniqueness_two` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GStandardForm.lean | `BLT.sum_zmod_add_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GStandardForm.lean | `BLT.complex_norm_sub_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GStandardForm.lean | `BLT.stdAddChar_eq_exp_ofReal` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GStandardForm.lean | `BLT.norm_sq_one_sub_stdAddChar` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GStandardForm.lean | `BLT.sum_norm_sq_diffOp_dftU` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GStandardForm.lean | `BLT.sum_norm_sq_diffOp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GStandardForm.lean | `BLT.sum_re_conj_mul_sub_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GStandardForm.lean | `BLT.sum_im_conj_mul_sub_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GStandardForm.lean | `BLT.re_ip_gStd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GStandardForm.lean | `BLT.im_ip_gStd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GStandardForm.lean | `BLT.energy_eq_re_ip_gStd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GStdPositive.lean | `BLT.gStd_eigvec_zero_succ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GStdPositive.lean | `BLT.gStd_eigvec_eq_zero_of_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GStdPositive.lean | `BLT.gStd_eigvec_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GStdPositive.lean | `BLT.gStd_eigvec_pos'` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaborBasis.lean | `BLT.ip_zero_right` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaborBasis.lean | `BLT.ip_sum_smul_right` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaborBasis.lean | `BLT.linearIndependent_of_ip_orthonormal` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaborBasis.lean | `BLT.linearIndependent_gabor` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaborBasis.lean | `BLT.span_gabor_eq_top` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaborFormula.lean | `BLT.transl_iterate_apply` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaborFormula.lean | `BLT.modul_iterate_apply` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaborFormula.lean | `BLT.gabor_apply` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaborZakCoordinates.lean | `BLT.zakIndex_add_natCast_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaborZakCoordinates.lean | `BLT.stdAddChar_natCast_mul_self` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaborZakCoordinates.lean | `BLT.stdAddChar_mul_zakIndex` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaborZakCoordinates.lean | `BLT.gabor_zakIndex` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaborZakModulus.lean | `BLT.ip_gabor_eq_sum_zak` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaborZakModulus.lean | `BLT.ip_gabor_val_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussAnnulusSum.lean | `BLT.abs_sq_norm_mul_factor_sub_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussAnnulusSum.lean | `BLT.vortexPhase_edge_r_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussAnnulusSum.lean | `BLT.gauss_site_error` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussAnnulusSum.lean | `BLT.gauss_annulus_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussGridLower.lean | `BLT.odd_grid_abs_sub_half` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussGridLower.lean | `BLT.odd_grid_norm_sub_zakZeroPt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussGridLower.lean | `BLT.gaussZak_grid_lower` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearGlobal.lean | `BLT.gaussZak_ne_zero_of_lt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearGlobal.lean | `BLT.gaussZak_one_left` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearGlobal.lean | `BLT.gaussZak_one_right` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearGlobal.lean | `BLT.gaussZak_ne_zero_of_closed` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearGlobal.lean | `BLT.continuous_gauss` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearGlobal.lean | `BLT.continuous_thetaI` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearGlobal.lean | `BLT.continuous_gaussZak_pair` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearGlobal.lean | `BLT.norm_sub_zakZeroPt_le_two` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearGlobal.lean | `BLT.gaussZak_ge_linear` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearNearZero.lean | `BLT.gaussZak_eq_gauss_mul_thetaI` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearNearZero.lean | `BLT.thetaI_zakZeroPt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearNearZero.lean | `BLT.thetaI'_zakZeroPt_ne_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearNearZero.lean | `BLT.hasDerivAt_thetaI` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearNearZero.lean | `BLT.thetaI_ge_linear_near_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearNearZero.lean | `BLT.gauss_ge_of_abs_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearNearZero.lean | `BLT.gaussZak_ge_linear_near_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussLinearNearZero.lean | `BLT.norm_sub_zakZeroPt_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussMoments.lean | `BLT.integrable_of_integral_ne_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussMoments.lean | `BLT.ioi_moment_step` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussMoments.lean | `BLT.ioi_moment_two` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussMoments.lean | `BLT.ioi_moment_four` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussMoments.lean | `BLT.abs_rpow_four` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussMoments.lean | `BLT.integral_sq_mul_exp_neg_mul_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussMoments.lean | `BLT.integral_four_mul_exp_neg_mul_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussMoments.lean | `BLT.gauss_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussMoments.lean | `BLT.sqrt_two_mul_sqrt_pi_div` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussMoments.lean | `BLT.integral_gauss_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussMoments.lean | `BLT.integral_sq_mul_gauss_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussMoments.lean | `BLT.integral_four_mul_gauss_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussMoments.lean | `BLT.integral_quasi_mul_gauss_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussOuterSum.lean | `BLT.gauss_le_two` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussOuterSum.lean | `BLT.thetaI_lipschitz_ball` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussOuterSum.lean | `BLT.norm_ph_thetaI_sub_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussOuterSum.lean | `BLT.gaussPhase_eq_ph_thetaI` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussOuterSum.lean | `BLT.norm_gridPt_sub_zakZeroPt_le_two` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussOuterSum.lean | `BLT.norm_thetaI_gridPt_ge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussOuterSum.lean | `BLT.zakExt_site_succ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussOuterSum.lean | `BLT.outer_site_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussOuterSum.lean | `BLT.gauss_outer_sum_le_of_sites` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussOuterSum.lean | `BLT.mem_outerSites` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussOuterSum.lean | `BLT.gauss_outer_sum_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseFactor.lean | `BLT.gaussPhase_eq_vortexPhase_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseFactor.lean | `BLT.ph_dslope_factor_near_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseFactor.lean | `BLT.ph_dslope_lipschitz` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.norm_sub_le_of_hasDerivAt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.differentiable_thetaI` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.thetaI_eq_sub_mul_dslope` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.dslope_thetaI_zakZeroPt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.differentiableAt_dslope_thetaI` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.thetaI_taylor_near_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.norm_ph_sub_ph_linear_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.ph_ofReal_of_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.ph_gaussZak` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.norm_gaussKappa` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.ph_thetaI_near_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.gaussPhase_near_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.zakA0_im` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.zakA0_eq_ofReal` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.ph_ofReal_of_neg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.ph_neg_I` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.ph_zakA0` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.gaussKappa_eq_neg_I` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhaseNearZero.lean | `BLT.gaussPhase_near_zero_neg_I` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhasePatched.lean | `BLT.ph_eq_zero_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhasePatched.lean | `BLT.patchZero_of_ne` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhasePatched.lean | `BLT.patchZero_ne_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhasePatched.lean | `BLT.norm_patchZero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhasePatched.lean | `BLT.norm_gaussPhase_of_ne` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhasePatched.lean | `BLT.norm_gaussPhaseP` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhasePatched.lean | `BLT.gaussCandP_admissible` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhasePatched.lean | `BLT.gaussCandP_scaledEnergy_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhasePatched.lean | `BLT.gaussPhase_eq_zero_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhasePatched.lean | `BLT.natCast_eq_of_div_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhasePatched.lean | `BLT.card_diffSites_gauss_le_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPhasePatched.lean | `BLT.gaussPhaseP_eq_of_odd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPoincare.lean | `BLT.weighted_mean_minimizes_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPoincare.lean | `BLT.sq_sub_le_interval_deriv_energy` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPoincare.lean | `BLT.gauss_poincare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPotential.lean | `BLT.polyPhi_X_pow_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPotential.lean | `BLT.pow_mul_polyPhi_bound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussPotential.lean | `BLT.gauss_potential` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSeamQ.lean | `BLT.neg_one_val_div` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSeamQ.lean | `BLT.gridPt_zero_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSeamQ.lean | `BLT.gaussPhase_one_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSeamQ.lean | `BLT.norm_sub_zakZeroPt_le_two_of_abs` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSeamQ.lean | `BLT.qseam_site_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSeamQ.lean | `BLT.gauss_qseam_sum_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSeamR.lean | `BLT.ph_of_norm_eq_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSeamR.lean | `BLT.gaussPhase_zero_right` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSeamR.lean | `BLT.twistFactor_one_eq_exp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSeamR.lean | `BLT.gridPt_rseam_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSeamR.lean | `BLT.zakExt_gaussPhase_rseam` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSeamR.lean | `BLT.zakExt_site_base` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSeamR.lean | `BLT.zakExt_succ_fst` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSeamR.lean | `BLT.rseam_site_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSeamR.lean | `BLT.gauss_rseam_sum_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSecondDifference.lean | `BLT.abs_div_sq_sub_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSecondDifference.lean | `BLT.second_difference_of_chain_bound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSecondDifference.lean | `BLT.gauss_second_difference` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussSecondDifference.lean | `BLT.gauss_second_difference_coarse` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexAllD.lean | `BLT.siteTerms_le_eight_of_norm_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexAllD.lean | `BLT.sum_siteTerms_le_of_diff_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexAllD.lean | `BLT.diffSites_comm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexAllD.lean | `BLT.norm_gaussPhase_le_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexAllD.lean | `BLT.zakEnergy_gaussPhaseP_ge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexAllD.lean | `BLT.zakEnergy_gaussPhaseP_two_sided` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexAllD.lean | `BLT.gaussCandP_energy_two_sided` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexTwoSided.lean | `BLT.norm_zakExt_gaussPhase` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexTwoSided.lean | `BLT.zakEnergy_gauss_two_sided_of_parts` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexTwoSided.lean | `BLT.vortex2_of_zeroUnique` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexTwoSided.lean | `BLT.transferHyp_of_zeroUnique` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexTwoSided.lean | `BLT.gaussianTrialHyp_of_zeroUnique` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexZak.lean | `BLT.scaledEnergy_zakInv` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexZak.lean | `BLT.gaussCand_scaledEnergy_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexZak.lean | `BLT.vortex_iff_zakEnergy` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussVortexZak.lean | `BLT.zakEnergy_eq_sum_range` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussZeroTheta.lean | `BLT.gaussZak_eq_zero_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussZeroTheta.lean | `BLT.gaussZeroUnique_iff_theta` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussZeroTheta.lean | `BLT.jacobiTheta₂_zakZeroPt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussZeroUniqueProof.lean | `BLT.zakZeroPt_re_half` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussZeroUniqueProof.lean | `BLT.zakZeroPt_im_half` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussZeroUniqueProof.lean | `BLT.exists_int_of_gaussZak_eq_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussZeroUniqueProof.lean | `BLT.gaussZeroUnique` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussZeroUniqueProof.lean | `BLT.gaussZak_eq_zero_iff_half` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GaussZeroUniqueProof.lean | `BLT.jacobiTheta₂_ne_zero_of_mem_square` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GoodPlaquette.lean | `BLT.abs_aR_le_pi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GoodPlaquette.lean | `BLT.abs_aQ_le_pi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GoodPlaquette.lean | `BLT.int_eq_zero_of_four_small` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GoodPlaquette.lean | `BLT.plaquette_int_eq_zero_of_small` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GoodPlaquette.lean | `BLT.plaquetteCharge_eq_zero_of_small` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GoodPlaquette.lean | `BLT.four_sin_half_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GoodPlaquette.lean | `BLT.four_sin_half_sq_le_of_le_abs` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GoodPlaquette.lean | `BLT.card_filter_mul_le_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GoodPlaquette.lean | `BLT.zakEnergy_eq_sum_product` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GoodPlaquette.lean | `BLT.card_largeEdgesR_mul_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GoodPlaquette.lean | `BLT.card_largeEdgesQ_mul_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GoodPlaquette.lean | `BLT.card_large_edges_mul_le_zakEnergy` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GoodPlaquette.lean | `BLT.card_large_edges_le_div` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareCover.lean | `BLT.zakZeroPt_re` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareCover.lean | `BLT.zakZeroPt_im` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareCover.lean | `BLT.exists_nat_div_near` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareCover.lean | `BLT.mem_annulusSites` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareCover.lean | `BLT.gridPt_sub_zakZeroPt_re` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareCover.lean | `BLT.gridPt_sub_zakZeroPt_im` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareCover.lean | `BLT.exists_gridSquare_mem` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareCover.lean | `BLT.annulus_subset_biUnion_gridSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareCover.lean | `BLT.biUnion_gridSquare_subset_annulus` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareUnion.lean | `BLT.mem_reImBox` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareUnion.lean | `BLT.volume_reImBox` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareUnion.lean | `BLT.volume_reImBox_re_eq_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareUnion.lean | `BLT.volume_reImBox_im_eq_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareUnion.lean | `BLT.volume_gridSquare_inter_eq_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareUnion.lean | `BLT.one_le_abs_natCast_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareUnion.lean | `BLT.setIntegral_biUnion_of_null_inter` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareUnion.lean | `BLT.gridPt_re` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareUnion.lean | `BLT.gridPt_im` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareUnion.lean | `BLT.gridPt_sep` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareUnion.lean | `BLT.volume_gridCell_inter_eq_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareUnion.lean | `BLT.setIntegral_biUnion_gridSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GridSquareUnion.lean | `BLT.setIntegral_biUnion_gridSquare_inv_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundEigen.lean | `BLT.quadR_lower` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundEigen.lean | `BLT.eq_zero_of_forall_quad_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundEigen.lean | `BLT.cross_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundEigen.lean | `BLT.gStdR_eq_of_min` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundEigen.lean | `BLT.ground_eigen` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundExists.lean | `BLT.continuous_quadR` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundExists.lean | `BLT.isCompact_unitSphereR` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundExists.lean | `BLT.unitSphereR_nonempty` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundExists.lean | `BLT.exists_minimizer_quadR` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundExists.lean | `BLT.exists_minimizer` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundState.lean | `BLT.quadR_abs_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundState.lean | `BLT.isGround_abs` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundState.lean | `BLT.isGround_ne_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundState.lean | `BLT.quadR_eq_sum_mul_gStdR` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundState.lean | `BLT.gStdR_comb` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundState.lean | `BLT.ne_zero_of_eig` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundState.lean | `BLT.isGround_unique` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundState.lean | `BLT.ground_state` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundSubstitution.lean | `BLT.ground_substitution_deriv` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundSubstitution.lean | `BLT.ground_substitution_energy` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundSubstitution.lean | `BLT.ground_substitution_mean` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GroundSubstitution.lean | `BLT.ground_substitution_converse` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_integrable_of_bound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_sq_le_of_abs_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_abs_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_integral_sub_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_sq_integral_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_setIntegral_comp_add` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_sq_double_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_mem_plaqSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_mem_periodBox` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_mem_IcoBox` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_plaqSquare_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_periodBox_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_measurableSet_plaqSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_volume_plaqSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_volume_plaqSquare_ne_top` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_volume_Ico_prod_ne_top` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_volume_periodBox_ne_top` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_int_eq_of_mem` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_iUnion_plaqSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_sum_setIntegral_plaqSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_integral_periodBox_eq_iter` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_setIntegral_Ico_eq_interval` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_setIntegral_Ico_add` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_integral_periodBox_add` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_unitDir_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_unitDir_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_preimage_sub_I` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_preimage_sub_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_inner_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_inner_le_outer` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_four_outer_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_continuous_sub_shift` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_continuous_growthPsi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_abs_growthPsi_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_measurable_grad` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_abs_grad_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_measurable_density` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_abs_density_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_density_add_latticePt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_mem_annulus_of_ne` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_grad_sq_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_psi_diff_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_sq_psi_diff_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_integral_sq_diff_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_sum_sq_le_density` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_plaqAvg_sub_r` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_plaqAvg_sub_q` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_sum_sq_r_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_sum_sq_q_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.dirichlet_density_total` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthDirichlet.lean | `BLT.sum_sq_plaqAvg_diff_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_mem_plaqSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_mem_periodBox` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_mem_IcoBox` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_plaqSquare_eq_preimage` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_measurableSet_plaqSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_volume_plaqSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_volumeReal_plaqSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_int_eq_of_mem` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_plaqSquare_disjoint` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_iUnion_plaqSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_plaqSquare_subset_periodBox` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_periodBox_subset` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_sum_plaqAvg_eq_integral` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_setIntegral_shift` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_shift_mem_q` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_shift_mem_r` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_inner_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_inner_le_outer` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_log_ratio_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_exists_block` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_subset_of_mem` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_mem_of_close` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_mem_iff_of_close` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_radLog_on_square` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_growthPsi_eq_val` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_plaqAvg_eq_val` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.plaqAvg_growthPsi_eq_of_close` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_growthPsi_add_latticePt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.plaqAvg_growthPsi_add_period_q` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.plaqAvg_growthPsi_add_period_r` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_block_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_epoch_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_sum_val_mul_charge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.sum_plaqAvg_mul_charge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_abs_le_sq_int` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_blockCharge_eq_cast` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_abs_blockCharge_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_abs_mul_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_integrableOn_radLog` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_integrableOn_growthPsi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_integral_growthPsi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_abs_term_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.abs_sum_plaqAvg_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_sum_log_ratio` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.testFn_one_le_sum_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/GrowthTestFunction.lean | `BLT.log_le_growthL` | NOT CHECKED (name not found by Lean) |
| BLTAudit/InitialRadii.lean | `BLT.initRad_cast_le_two_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/InitialRadii.lean | `BLT.ten_mul_card_bad_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/InterpolationIdentities.lean | `BLT.integral_quad` | NOT CHECKED (name not found by Lean) |
| BLTAudit/InterpolationIdentities.lean | `BLT.integral_cellJ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/InterpolationIdentities.lean | `BLT.hasDerivAt_cellI` | NOT CHECKED (name not found by Lean) |
| BLTAudit/InterpolationIdentities.lean | `BLT.integral_cellI_deriv` | NOT CHECKED (name not found by Lean) |
| BLTAudit/InterpolationIdentities.lean | `BLT.integral_cellI` | NOT CHECKED (name not found by Lean) |
| BLTAudit/InterpolationIdentities.lean | `BLT.integral_cellI'` | NOT CHECKED (name not found by Lean) |
| BLTAudit/InterpolationIdentities.lean | `BLT.integral_cellI_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/InterpolationIdentities.lean | `BLT.sum_integral_cellJ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/InterpolationIdentities.lean | `BLT.sum_integral_cellI_deriv` | NOT CHECKED (name not found by Lean) |
| BLTAudit/InterpolationIdentities.lean | `BLT.sum_integral_cellI` | NOT CHECKED (name not found by Lean) |
| BLTAudit/InterpolationIdentities.lean | `BLT.sum_integral_cellI_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LimitConstant.lean | `BLT.limit_constant_of_bounds` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LimitConstant.lean | `BLT.limit_constant` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundArithmetic.lean | `BLT.log_T_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundArithmetic.lean | `BLT.pos_of_le_mul_pow` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundArithmetic.lean | `BLT.log_S₀_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundArithmetic.lean | `BLT.div_mul_le_of_le_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundArithmetic.lean | `BLT.lower_bound_arithmetic` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundBookkeeping.lean | `BLT.int_le_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundBookkeeping.lean | `BLT.one_le_sum_sq_of_sum_eq_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundBookkeeping.lean | `BLT.gauge_link_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundBookkeeping.lean | `BLT.gauge_error_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundZak.lean | `BLT.norm_twistFactor` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundZak.lean | `BLT.twistFactor_shift_q` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundZak.lean | `BLT.twistFactor_shift_k` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundZak.lean | `BLT.zakExt_shift_q` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundZak.lean | `BLT.zakExt_shift_r` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundZak.lean | `BLT.norm_zakExt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundZak.lean | `BLT.isTwisted_zakExt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundZak.lean | `BLT.zakExt_of_lt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundZak.lean | `BLT.scaledEnergy_eq_zakEnergy` | NOT CHECKED (name not found by Lean) |
| BLTAudit/LowerBoundZak.lean | `BLT.lowerBound_of_zak` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MainAllD.lean | `BLT.aMin_two_sided_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MainAllD.lean | `BLT.aSeq_div_log_tendsto` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MainAllD.lean | `BLT.main_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MainConditional.lean | `BLT.aSeq_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MainConditional.lean | `BLT.ASeq_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MainConditional.lean | `BLT.main_bounds` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MainConditional.lean | `BLT.main_conditional` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MainOdd.lean | `BLT.exists_le_log` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MainOdd.lean | `BLT.tendsto_odd_of_bounds` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MainOdd.lean | `BLT.milestone_odd_bounds` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MainOdd.lean | `BLT.milestone_odd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MainOdd.lean | `BLT.main_odd_conditional` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MainUnconditional.lean | `BLT.main_odd_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MainUnconditional.lean | `BLT.milestone_odd_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MainUnconditional.lean | `BLT.milestone_odd_bounds_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MinMaxSecond.lean | `BLT.inner_eigvec_apply` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MinMaxSecond.lean | `BLT.inner_self_apply_eq_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MinMaxSecond.lean | `BLT.norm_sq_eq_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MinMaxSecond.lean | `BLT.mul_norm_sq_le_inner` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MinMaxSecond.lean | `BLT.mul_norm_sq_le_inner_of_orth` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MinMaxSecond.lean | `BLT.exists_comb_orth` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MinMaxSecond.lean | `BLT.lowest_mul_norm_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MinMaxSecond.lean | `BLT.second_le_eigenvalues` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MinMaxSecond.lean | `BLT.second_mul_norm_sq_le_of_orth` | NOT CHECKED (name not found by Lean) |
| BLTAudit/MinMaxSecond.lean | `BLT.second_le_of_two` | NOT CHECKED (name not found by Lean) |
| BLTAudit/NonvanishFromApprox.lean | `BLT.nonvanish_of_approx` | NOT CHECKED (name not found by Lean) |
| BLTAudit/NonvanishFromApprox.lean | `BLT.hermiteHyp_of_approx` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_sampled_tail_mass_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_interpolation_error_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.cyclic_shift_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_grid_translate_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.cyclic_point_shift_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_grid_point_shift_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_cell_increment_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_cross_cell_increment_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_exists_small_node` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_node_norm_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_cell_norm_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_compact_subseq_of_increment_bound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_physical_interp_norm_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_physical_same_cell_increment_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_physical_cross_cell_increment_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_physical_unit_increment_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_physical_equicontinuous` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_physical_interval_subseq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_physical_exhaustion_subseq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_physical_global_limit` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_physical_step_error_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_centered_step_eventually_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_centered_step_local_limit` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_centered_step_memLp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_physical_step_cell_mass` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_physical_step_cells_mass` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_centered_partial_cell_mass_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_centered_partial_cells_mass_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_centered_tail_selection_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactness.lean | `BLT.osc_centered_cell_radius_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactnessL2.lean | `BLT.osc_centered_tail_cell_cover` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorCompactnessL2.lean | `BLT.osc_centered_physical_tail_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorContinuumGap.lean | `BLT.osc_continuum_test_bounds` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorDualForm.lean | `BLT.dualForm_sin_sq_floor` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorDualForm.lean | `BLT.oscForm_eq_integral` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorDualForm.lean | `BLT.dualForm_neg_re_mul_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorDualForm.lean | `BLT.dualForm_re_conj_mul_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorDualForm.lean | `BLT.dualForm_hasCompactSupport` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorDualForm.lean | `BLT.dualForm_integrable_norm_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorDualForm.lean | `BLT.osc_dual_bound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorEigenvector.lean | `BLT.inner_oscQR_self` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorEigenvector.lean | `BLT.inner_oscB0_self` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorEigenvector.lean | `BLT.inner_oscB0s_self` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorEigenvector.lean | `BLT.isGround_oscB0s` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorEigenvector.lean | `BLT.quasiVR_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorEigenvector.lean | `BLT.quasiWR_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorEigenvector.lean | `BLT.oscB0s_eq_ground` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorEigenvector.lean | `BLT.sampledNorm_sqrt_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorEigenvector.lean | `BLT.ground_approx` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorEigenvectorUncond.lean | `BLT.quasimode_approx_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorEigenvectorUncond.lean | `BLT.ground_approx_uncond` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorFactorization.lean | `BLT.osc_continuum_factorization` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorFactorization.lean | `BLT.osc_continuum_lower` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGap.lean | `BLT.osc_lam0_conv` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGap.lean | `BLT.osc_lam1_conv` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGap.lean | `BLT.osc_lam0_tendsto` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGap.lean | `BLT.osc_lam1_tendsto` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGap.lean | `BLT.osc_gap` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGapCond.lean | `BLT.oscLam0_upper` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGapCond.lean | `BLT.oscLam1_upper` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGapCond.lean | `BLT.mul_inv_sq_le_of_ceil` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGapCond.lean | `BLT.oscLam0_conv` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGapCond.lean | `BLT.oscLam1_conv` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGapCond.lean | `BLT.oscLam0_tendsto` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGapCond.lean | `BLT.oscLam1_tendsto` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGapCond.lean | `BLT.osc_gap_of_lower` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGaussian.lean | `BLT.hasDerivAt_oscPhi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGaussian.lean | `BLT.hasDerivAt_oscPhiD` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGaussian.lean | `BLT.hasDerivAt_oscPsi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGaussian.lean | `BLT.hasDerivAt_oscPsiD` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGaussian.lean | `BLT.oscPhi_eigen` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGaussian.lean | `BLT.oscPsi_eigen` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGaussian.lean | `BLT.oscPhi_eigenfunction` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGaussian.lean | `BLT.oscPsi_eigenfunction` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGaussian.lean | `BLT.gauss_eq_mul_oscPhi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGaussian.lean | `BLT.const_mul_oscPhi_eigenfunction` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorGaussian.lean | `BLT.const_mul_oscPsi_eigenfunction` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorInnerLimit.lean | `BLT.integrable_conj_mul_of_memLp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorInnerLimit.lean | `BLT.integrable_norm_mul_of_memLp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorInnerLimit.lean | `BLT.integral_norm_mul_le_sqrt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorInnerLimit.lean | `BLT.tendsto_integral_conj_mul_of_L2` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorInnerLimit.lean | `BLT.osc_centered_step_inner_limit` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorL2Convergence.lean | `BLT.sq_le_two_mul_sq_add_two_mul_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorL2Convergence.lean | `BLT.norm_sub_sq_le_two_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorL2Convergence.lean | `BLT.norm_sub_sq_le_through` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorL2Convergence.lean | `BLT.integral_le_two_mul_add_two_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorL2Convergence.lean | `BLT.integral_le_tail_add_middle` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorL2Convergence.lean | `BLT.aecover_Ioc_neg_nat` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorL2Convergence.lean | `BLT.setIntegral_Ioc_neg_nat_const` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorL2Convergence.lean | `BLT.setIntegral_Ioc_neg_nat_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorL2Convergence.lean | `BLT.l2_limit_of_local_uniform_of_tight` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorL2Convergence.lean | `BLT.osc_centered_step_norm_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorL2Convergence.lean | `BLT.osc_centered_step_tight` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorL2Convergence.lean | `BLT.osc_centered_step_L2_limit` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerFromTransfer.lean | `BLT.oscLowerT_arith` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerFromTransfer.lean | `BLT.oscLowerT_scaled` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerFromTransfer.lean | `BLT.oscLowerT_integrable_mul_oscPhi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerFromTransfer.lean | `BLT.oscLowerT_orth_coeffs` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerFromTransfer.lean | `BLT.oscLowerT_lam0` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerFromTransfer.lean | `BLT.oscLowerT_apply_comb` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerFromTransfer.lean | `BLT.oscLowerT_integral_comb` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerFromTransfer.lean | `BLT.oscLowerT_lam1` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerFromTransfer.lean | `BLT.osc_lower_limits_of_transfer` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerLimits.lean | `BLT.osc_lower_limits` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerSemicont.lean | `BLT.osc_stepAmp_mul_memLp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerSemicont.lean | `BLT.lowerSemicont_one_div_le_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerSemicont.lean | `BLT.osc_diffQuot_memLp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerSemicont.lean | `BLT.osc_xmul_memLp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerSemicont.lean | `BLT.osc_dualApprox_tendsto` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerSemicont.lean | `BLT.osc_dual_liminf` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerSemicont.lean | `BLT.osc_dual_le_liminf` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerSemicont.lean | `BLT.osc_dual_le_bound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorLowerSemicont.lean | `BLT.osc_L2_limit_dual_bound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorOperator.lean | `BLT.cos_two_pi_val_div_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorOperator.lean | `BLT.oscQ_apply` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorOperator.lean | `BLT.ip_oscQ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorOperator.lean | `BLT.re_ip_oscQ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorOperator.lean | `BLT.im_ip_oscQ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorOperator.lean | `BLT.re_ip_oscQ_eq_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorQuasimode.lean | `BLT.hasDerivAt_mul_oscPhi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorQuasimode.lean | `BLT.hasDerivAt_poly6` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorQuasimode.lean | `BLT.hasDerivAt_oscPhiDD` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorQuasimode.lean | `BLT.hasDerivAt_oscPhiD3` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorQuasimode.lean | `BLT.hasDerivAt_quasiPsi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorQuasimode.lean | `BLT.hasDerivAt_quasiPsiD` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorQuasimode.lean | `BLT.quasimode_identity` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorQuasimode.lean | `BLT.quasiA_oscPhi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorQuasimode.lean | `BLT.quasiH0_psi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorQuasimode.lean | `BLT.quasimode_identity_const_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorReal.lean | `BLT.sum_mul_gStdR_comm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorReal.lean | `BLT.gStdRL_apply` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorReal.lean | `BLT.gStdRL_isSymmetric` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorReal.lean | `BLT.oscQR_apply` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorReal.lean | `BLT.oscQR_isSymmetric` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorReal.lean | `BLT.re_ip_oscQ_eq_inner` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorReal.lean | `BLT.re_ip_ofReal_eq_inner` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorReal.lean | `BLT.norm_sq_eq_sum_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorResidual.lean | `BLT.summable_shift_of_gauss` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorResidual.lean | `BLT.quasiU_gauss_bound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorResidual.lean | `BLT.perOp_quasiU` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorResidual.lean | `BLT.residual_entry` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorResidual.lean | `BLT.oscillator_residual` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorStepInner.lean | `BLT.stepInner_periodic` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorStepInner.lean | `BLT.stepInner_cell` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorStepInner.lean | `BLT.stepInner_cell_intervalIntegrable` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorStepInner.lean | `BLT.stepInner_sum_zmod` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorStepInner.lean | `BLT.stepInner_integral_period` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorStepInner.lean | `BLT.osc_centered_step_conj_mul_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorStepInner.lean | `BLT.osc_integral_indicator_centered` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorStepInner.lean | `BLT.osc_centered_step_inner` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorStepInner.lean | `BLT.osc_sampled_inner_limit` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTail.lean | `BLT.potential_ge_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTail.lean | `BLT.oscForm_eq_re_ip` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTail.lean | `BLT.node_potential_ge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTail.lean | `BLT.kinetic_le_oscForm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTail.lean | `BLT.moment_le_oscForm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTestLimits.lean | `BLT.measurable_oscStepAmp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTestLimits.lean | `BLT.abs_oscStepAmp_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTestLimits.lean | `BLT.testLim_abs_sin_sub_self_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTestLimits.lean | `BLT.abs_oscStepAmp_sub_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTestLimits.lean | `BLT.testLim_exists_abs_gt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTestLimits.lean | `BLT.osc_stepAmp_L2_limit` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTestLimits.lean | `BLT.testLim_diffQuot_uniform` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTestLimits.lean | `BLT.osc_diffQuot_L2_limit` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_cutR_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_cutR_le_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_cutR_eq_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_cutR_eq_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_cutR_lipschitz` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_cutR_ne` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_norm_ofReal` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_formR_eq_inner` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_mass_eq_norm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_formR_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_kin_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_pot_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_mom_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_mass_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_formR_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_mom_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_transferMap_apply` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_cutSeq_support` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_cutSeq_succ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_cutSeq_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_two_abs_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_sq_add_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_kin_core` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_abs_succ_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_cut_step_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_cut_step_ne` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_cut_step_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_kin_step` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_kinW_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_inv_mul_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_d_mul_four_div` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_kinetic_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_sine_poly` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_sine_lower` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_weight_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_potF_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_pot_step` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_potential_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_mass_step` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_sum_cw_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_mass_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_div_eq_sq_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_kinetic_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_hasCompactSupport_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_oscContinuumForm_split` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_coef_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_upper` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_lower` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_cutM_lt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscT_err_bounds` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorTransfer.lean | `BLT.oscTransferHyp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorUpper.lean | `BLT.perVec_apply` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorUpper.lean | `BLT.finrank_oscR` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorUpper.lean | `BLT.periodize_oscCombo` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorUpper.lean | `BLT.perVec_combo` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorUpper.lean | `BLT.inner_perVec` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorUpper.lean | `BLT.form_bound_inner` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorUpper.lean | `BLT.le_add_div_of_mul_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorUpper.lean | `BLT.lowest_upper_abstract` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorUpper.lean | `BLT.second_upper_abstract` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorUpper.lean | `BLT.sampled_eq_inner` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorUpper.lean | `BLT.lowest_upper` | NOT CHECKED (name not found by Lean) |
| BLTAudit/OscillatorUpper.lean | `BLT.second_upper` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.exp_abs_natCast_div` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.exp_abs_neg_natCast_div` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.summable_exp_abs_int` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.tailConst_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.one_add_pow_four_le_exp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.weight_le_exp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.abs_le_exp_neg_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.sub_one_mul_le_abs` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.sq_ge_all` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.sq_ge_of_far` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.abs_term_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.summable_shift_terms` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.tailTerm_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.tailTerm_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.tail_sum_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizationTail.lean | `BLT.periodize_tail_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizeParity.lean | `BLT.val_neg_div` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizeParity.lean | `BLT.periodize_neg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizeParity.lean | `BLT.sum_periodize_even_odd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizeParity.lean | `BLT.oscPhi_neg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizeParity.lean | `BLT.oscPsi_neg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizeParity.lean | `BLT.sum_periodize_oscPhi_oscPsi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizedOperator.lean | `BLT.tsum_shift_int` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizedOperator.lean | `BLT.mod_div_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizedOperator.lean | `BLT.sin_sq_shift` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizedOperator.lean | `BLT.tsum_perOp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizedOperator.lean | `BLT.val_add_one_div` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizedOperator.lean | `BLT.val_sub_one_div` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizedOperator.lean | `BLT.periodize_add_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizedOperator.lean | `BLT.periodize_sub_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizedOperator.lean | `BLT.periodize_perOp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PeriodizedOperator.lean | `BLT.oscQ_periodize` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PerronStep.lean | `BLT.re_conj_mul_le_norm_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PerronStep.lean | `BLT.re_ofReal_mul_conj_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PerronStep.lean | `BLT.re_conj_mul_self` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PerronStep.lean | `BLT.perron_step` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PerronStep.lean | `BLT.quadFormRe_norm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PerronStep.lean | `BLT.quadFormRe_norm_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PerronStep.lean | `BLT.energy_le_of_norm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PerronStep.lean | `BLT.energy_norm_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PhaseL2FromPointwise.lean | `BLT.norm_gridPt_sub_lt_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PhaseL2FromPointwise.lean | `BLT.one_div_two_mul_le_norm_gridPt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PhaseL2FromPointwise.lean | `BLT.inv_sq_gridPt_le_four` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PhaseL2FromPointwise.lean | `BLT.sum_gridPt_inv_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PhaseL2FromPointwise.lean | `BLT.natLog_mul_log_two_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PhaseL2FromPointwise.lean | `BLT.sum_gridPt_inv_sq_le_log` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PhaseL2FromPointwise.lean | `BLT.phase_l2_of_pointwise` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PhaseL2FromPointwise.lean | `BLT.transferHyp_of_pointwise` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PhasePerturbation.lean | `BLT.ph_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PhasePerturbation.lean | `BLT.norm_ph_le_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PhasePerturbation.lean | `BLT.ph_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PhasePerturbation.lean | `BLT.ph_natCast_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PhasePerturbation.lean | `BLT.norm_ph_sub_ph_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PhasePerturbation.lean | `BLT.norm_ph_sub_ph_le_of_approx` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PlaquetteCharge.lean | `BLT.exp_arg_mul_I_of_norm_eq_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PlaquetteCharge.lean | `BLT.exists_int_of_exp_mul_I_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PlaquetteCharge.lean | `BLT.arg_add_arg_sub_of_mul_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PlaquetteCharge.lean | `BLT.mag_succ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PlaquetteCharge.lean | `BLT.plaquette_phase_algebra` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PlaquetteCharge.lean | `BLT.norm_mul_conj_eq_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PlaquetteCharge.lean | `BLT.plaquette_identity` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PlaquetteCharge.lean | `BLT.plaquette_identity_of_isTwisted` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PointwiseFromApprox.lean | `BLT.norm_ph_sub_mul_ph_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PointwiseFromApprox.lean | `BLT.pointwisePhaseHyp_of_approx` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PointwiseFromApprox.lean | `BLT.transferHyp_of_approx` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PointwiseFromApprox.lean | `BLT.main_odd_of_approx` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PointwiseResidual.lean | `BLT.residualR_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PointwiseResidual.lean | `BLT.pointwise_residual` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussBound.lean | `BLT.abs_pow_le_factorial_exp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussBound.lean | `BLT.abs_pow_mul_oscPhi_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussBound.lean | `BLT.sq_le_two_mul_add_sq_add_two` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussBound.lean | `BLT.polyPhi_gauss_bound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussBound.lean | `BLT.polyPhi_abs_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussBound.lean | `BLT.polyChain_gauss_bound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.polyChain_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.polyChain_succ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.hasDerivAt_polyPhi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.hasDerivAt_polyChain` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.polyChain_chain` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.polyPhi_centred_difference` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.polyPhi_chain_succ_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.polyPhi_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.polyPhi_chain_one_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.polyPhi_chain_one_two` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.polyPhi_chain_one_three` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.polyPhi_chain_one_four` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.eval_qPoly` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.polyPhi_qPoly` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.polyPhi_chain_qPoly_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/PolyGaussChain.lean | `BLT.polyPhi_chain_qPoly_two` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.continuous_hatFn` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFn_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFn_le_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFn_eq_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFn_ne_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFn_of_nonpos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFn_of_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hasCompactSupport_hatFn` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFnCdf_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFnCdf_le_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFnCdf_of_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFnCdf_of_mem` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFnCdf_of_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFn_eq_cdf_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFn_intervalIntegral_eq_prim` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFn_intervalIntegral_eq_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.quadSpline_integral_poly` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatPrim_of_neg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatPrim_of_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatPrim_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatPrim_neg_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatPrim_of_ge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatPrim_of_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatPrim_le_half` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.neg_half_le_hatPrim` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatPrim_hasDerivAt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.quadSpline_eq_prim_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hasDerivAt_quadSpline` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.deriv_quadSpline` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.contDiff_quadSpline` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.continuous_quadSpline` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.quadSpline_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.quadSpline_le_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.quadSpline_eq_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.quadSpline_ne_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hasCompactSupport_quadSpline` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.quadSpline_eq_left` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.quadSpline_eq_mid` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.quadSpline_eq_right` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFn_intervalIntegral_eq_integral` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.hatFn_integral_neg_one_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.integral_hatFn` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.quadSpline_intervalIntegral_eq_integral` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.quadSpline_integral_left` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.quadSpline_integral_mid` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.quadSpline_integral_right` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.integral_quadSpline` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.integral_hatFn_affine` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.integral_quadSpline_affine` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.quadSpline_telescope` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.quadSpline_sum_Icc_telescope` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.sum_hatFn_le_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.sum_quadSpline_eq_prim` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.sum_quadSpline_le_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuadSpline.lean | `BLT.sum_quadSpline_eq_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodeApprox.lean | `BLT.norm_oscB0` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodeApprox.lean | `BLT.norm_oscB0s` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodeApprox.lean | `BLT.inner_oscB0s_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodeApprox.lean | `BLT.quasimode_approx` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodePositive.lean | `BLT.quasiQ_eq_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodePositive.lean | `BLT.quasiQ_ge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodePositive.lean | `BLT.quasiQ_eq_min` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodePositive.lean | `BLT.one_add_sq_mul_quasiQ_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodePositive.lean | `BLT.corrected_state_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodePositive.lean | `BLT.corrected_state_pos_inv` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodeReal.lean | `BLT.quasiU_ge_half` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodeReal.lean | `BLT.quasiU_le_periodize` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodeReal.lean | `BLT.sampled_norm_quasiU_ge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodeReal.lean | `BLT.quasiV_residual_entry` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodeReal.lean | `BLT.quasimode_real` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodeZak.lean | `BLT.norm_sampledZakTerm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodeZak.lean | `BLT.sampledZakTerm_quasiU` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodeZak.lean | `BLT.sampleWeight_le_two` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodeZak.lean | `BLT.quasiPsi_shift_tsum_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/QuasimodeZak.lean | `BLT.quasiV_zak_approx` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_fin_two` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_vec_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_vec_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_unitDir_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_unitDir_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_latticePt_re` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_latticePt_im` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_latticePt_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_vec_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_unitDir_normSq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_mk_add_re` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_mk_add_im` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_clampLog_of_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_clampLog_of_ge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_clampLog_of_mem` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_clampLog_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_clampLog_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_clampLog_eq_log_normSq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_continuous_clampLog` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_continuous_line` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_continuous_re_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_continuous_im_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_continuous_torusDist` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_continuous_torusDist_line` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.continuous_radLog` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_continuous_segment` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_measurable_sper` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_add_latticePt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLogGrad_add_latticePt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_of_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_of_ge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLogGrad_of_mem` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLogGrad_of_not_mem` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.measurable_radLogGrad` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_abs_vec_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_abs_div_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.abs_radLogGrad_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_countable_level` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_countable_exceptional` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_hasDerivAt_normSq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_hasDerivAt_logNormSq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_hasDerivAt_inner` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_hasDerivAt_outer` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_hasDerivAt_annulus_aux` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_sper_re_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_sper_im_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_hasDerivAt_annulus` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_hasDerivAt_segment` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_intervalIntegrable_grad` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_add_unitDir_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_measurableSet_reProdIm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_setIntegral_reProdIm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_setIntegral_reProdIm_iter` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_integrableOn_box` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_periodic_Ico` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_box_shift` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_periodBox_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_int_eq_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_torusDist_eq_norm_of_box` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_mem_box_abs` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_G_torusDist_eq_of_box` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_G_norm_eq_zero_of_not_box` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_integral_periodBox_radial` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_integral_radial` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_measurable_sqProfile` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_abs_sqProfile_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_sqProfile_of_ge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_grad_sq_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_radial_sqProfile` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.integral_radLogGrad_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.radLog_radial_clampLog_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RadialLog.lean | `BLT.integral_radLog_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RealQuadForm.lean | `BLT.energy_ofReal` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RealQuadForm.lean | `BLT.gStd_ofReal` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RealQuadForm.lean | `BLT.sum_quad` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RealQuadForm.lean | `BLT.sum_sq_smul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RealQuadForm.lean | `BLT.quadR_smul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RealQuadForm.lean | `BLT.quadR_expand` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RealQuadForm.lean | `BLT.sum_sq_expand` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RelativeOptimality.lean | `BLT.tendsto_log_nat` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RelativeOptimality.lean | `BLT.tendsto_inv_log_nat` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RelativeOptimality.lean | `BLT.tendsto_log_div_self` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RelativeOptimality.lean | `BLT.tendsto_loglog_div_log` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RelativeOptimality.lean | `BLT.tendsto_div_log_of_bounds` | NOT CHECKED (name not found by Lean) |
| BLTAudit/RelativeOptimality.lean | `BLT.relative_optimality` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGaussSum.lean | `BLT.exp_neg_sq_le_exp_neg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGaussSum.lean | `BLT.exp_shift_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGaussSum.lean | `BLT.abs_shift_tsum_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGaussSum.lean | `BLT.tele_term_up` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGaussSum.lean | `BLT.tele_term_down` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGaussSum.lean | `BLT.tele_sum_up` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGaussSum.lean | `BLT.tele_sum_down` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGaussSum.lean | `BLT.sampleWeight_sum_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGaussSum.lean | `BLT.sampled_gauss_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGram.lean | `BLT.polyPhi_X` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGram.lean | `BLT.polyPhi_chain_X_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGram.lean | `BLT.polyPhi_chain_X_two` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGram.lean | `BLT.perOp_polyPhi_coarse` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGram.lean | `BLT.abs_comb_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGram.lean | `BLT.combo_residual` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGram.lean | `BLT.sq_tsum_le_of_gauss` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGram.lean | `BLT.sampled_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGram.lean | `BLT.abs_mean_mul_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledGram.lean | `BLT.sampled_form_bound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledNormLower.lean | `BLT.block_sum_sq_ge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledNormLower.lean | `BLT.oscPhi_bound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledNormLower.lean | `BLT.oscPsi_bound` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledNormLower.lean | `BLT.oscPhi_le_periodize` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledNormLower.lean | `BLT.periodize_sub_center_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledNormLower.lean | `BLT.sampled_norm_oscPhi_ge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledNormLower.lean | `BLT.tail_small` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledNormLower.lean | `BLT.oscPsi_node_ge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledNormLower.lean | `BLT.sampled_norm_oscPsi_ge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledZak.lean | `BLT.zakSplit_injective` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledZak.lean | `BLT.zakSplit_surjective` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledZak.lean | `BLT.tsum_zakSplit` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledZak.lean | `BLT.summable_sampledZakTerm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledZak.lean | `BLT.zak_periodize_block` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledZak.lean | `BLT.zak_periodize` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledZak.lean | `BLT.gaussZak_eq_sampledZak` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SampledZak.lean | `BLT.zak_periodize_oscPhi` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SinSquareTaylor.lean | `BLT.abs_sin_le_self_of_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SinSquareTaylor.lean | `BLT.hasDerivAt_sinT0` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SinSquareTaylor.lean | `BLT.hasDerivAt_sinT1` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SinSquareTaylor.lean | `BLT.hasDerivAt_sinT2` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SinSquareTaylor.lean | `BLT.hasDerivAt_sinT3` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SinSquareTaylor.lean | `BLT.abs_sinT4_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SinSquareTaylor.lean | `BLT.sin_sq_taylor_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SinSquareTaylor.lean | `BLT.sin_sq_taylor` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SinSquareTaylor.lean | `BLT.potential_taylor` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularCell.lean | `BLT.abs_inv_sq_sub_inv_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularCell.lean | `BLT.norm_mem_Icc_of_cell` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularCell.lean | `BLT.inv_sq_cell` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularCell.lean | `BLT.integrableOn_inv_sq_cell` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularCell.lean | `BLT.setIntegral_inv_sq_cell` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularCell.lean | `BLT.setIntegral_inv_sq_cell_of_subset` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularCell.lean | `BLT.mem_gridSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularCell.lean | `BLT.measurableSet_gridSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularCell.lean | `BLT.gridSquare_subset_closedBall` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularCell.lean | `BLT.volume_gridSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularCell.lean | `BLT.setIntegral_inv_sq_gridSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularRiemannSum.lean | `BLT.natCast_le_two_pow` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularRiemannSum.lean | `BLT.setIntegral_inv_sq_mono` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularRiemannSum.lean | `BLT.abs_sum_sub_le_of_cells` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularRiemannSum.lean | `BLT.annulusSites_dyadic` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularRiemannSum.lean | `BLT.annulus_log_bounds` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularRiemannSum.lean | `BLT.sum_setIntegral_annulusSites_bounds` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SingularRiemannSum.lean | `BLT.sum_annulusSites_inv_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SitePerturbation.lean | `BLT.mem_diffSites` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SitePerturbation.lean | `BLT.card_touchedSites_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SitePerturbation.lean | `BLT.intCast_val_zmod` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SitePerturbation.lean | `BLT.zakExt_eq_of_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SitePerturbation.lean | `BLT.siteTerms_eq_of_not_mem` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SitePerturbation.lean | `BLT.siteTerms_le_eight_of_unit` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SitePerturbation.lean | `BLT.sum_siteTerms_le_of_diff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_weighted_expand` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_weighted_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_sum_shift` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_coef_support` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_diff_shift` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_diff_sq_reindex` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.contDiff_splineSum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.continuous_splineSum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.hasCompactSupport_splineSum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.hasDerivAt_splineSum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.deriv_splineSum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_integrable_quad` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_integrable_hat` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_integrable_comb_quad` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_integrable_comb_hat` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_integral_comb_quad` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_integral_comb_hat` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_sq_integrable` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_deriv_reindex` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_deriv_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_kinetic` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_x_sq_mul_quad_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_potential_pointwise` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_potential` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSumLocalVar_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_diff_sq_le_localVar` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_localVar_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_localVar_sum_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_abstract_lower` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_region` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_lower_pointwise` | NOT CHECKED (name not found by Lean) |
| BLTAudit/SplineTransfer.lean | `BLT.splineSum_sq_lower` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Statements.lean | `BLT.scaledEnergy_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Statements.lean | `BLT.bddBelow_scaledEnergy` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Statements.lean | `BLT.aMin_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/Statements.lean | `BLT.aMin_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProduct.lean | `BLT.thetaRho_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProduct.lean | `BLT.thetaRho_lt_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProduct.lean | `BLT.summable_rho_pow` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProduct.lean | `BLT.norm_thetaHalfTerm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProduct.lean | `BLT.summable_norm_thetaHalfTerm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProduct.lean | `BLT.multipliable_thetaHalfProd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProduct.lean | `BLT.hasProd_thetaHalfProd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProduct.lean | `BLT.differentiable_thetaHalfTerm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProduct.lean | `BLT.hasProdLocallyUniformlyOn_thetaHalfProd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProduct.lean | `BLT.differentiable_thetaHalfProd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProduct.lean | `BLT.continuous_thetaHalfProd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductPeriodic.lean | `BLT.differentiable_thetaProd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductPeriodic.lean | `BLT.thetaHalfTerm_add_int` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductPeriodic.lean | `BLT.thetaHalfProd_add_int` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductPeriodic.lean | `BLT.thetaProd_add_int` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductPeriodic.lean | `BLT.thetaProd_add_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductPeriodic.lean | `BLT.thetaRho_cast` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductPeriodic.lean | `BLT.thetaProd_factor` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductPeriodic.lean | `BLT.thetaProd_add_I` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductPeriodic.lean | `BLT.two_mul_zakZeroPt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductPeriodic.lean | `BLT.thetaProd_eq_zero_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductSimpleZero.lean | `BLT.hasDerivAt_entire_add_const` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductSimpleZero.lean | `BLT.thetaHalfTerm_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductSimpleZero.lean | `BLT.thetaRho_mul_exp_zakZeroPt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductSimpleZero.lean | `BLT.deriv_thetaHalfProd_zakZeroPt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductSimpleZero.lean | `BLT.one_add_nat_mul_I_ne_int` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductSimpleZero.lean | `BLT.thetaHalfProd_zakZeroPt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductSimpleZero.lean | `BLT.thetaHalfProd_zakZeroPt_add_I_ne_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductSimpleZero.lean | `BLT.thetaHalfProd_neg_zakZeroPt_ne_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductSimpleZero.lean | `BLT.hasDerivAt_thetaProd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductSimpleZero.lean | `BLT.deriv_thetaProd_zakZeroPt_ne_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductSimpleZero.lean | `BLT.deriv_thetaProd_add_int` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductSimpleZero.lean | `BLT.deriv_thetaProd_add_I_of_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductSimpleZero.lean | `BLT.deriv_thetaProd_add_I_ne_zero_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductSimpleZero.lean | `BLT.deriv_thetaProd_zakZeroPt_add_int_mul_I_ne_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductSimpleZero.lean | `BLT.deriv_thetaProd_ne_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductZeros.lean | `BLT.thetaHalfTerm_eq_exp` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductZeros.lean | `BLT.thetaHalfTerm_succ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductZeros.lean | `BLT.thetaHalfProd_shift` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductZeros.lean | `BLT.one_add_thetaHalfTerm_eq_zero_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductZeros.lean | `BLT.one_add_thetaHalfTerm_zero_zakZeroPt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaProductZeros.lean | `BLT.thetaHalfProd_eq_zero_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuasiPeriod.lean | `BLT.thetaI_add_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuasiPeriod.lean | `BLT.thetaI_add_I` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuasiPeriod.lean | `BLT.hasDerivAt_thetaI_add_const` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuasiPeriod.lean | `BLT.deriv_thetaI_add_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuasiPeriod.lean | `BLT.deriv_thetaI_add_I` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuasiPeriod.lean | `BLT.logDeriv_thetaI_apply` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuasiPeriod.lean | `BLT.logDeriv_thetaI_add_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuasiPeriod.lean | `BLT.logDeriv_thetaI_add_I` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuasiPeriod.lean | `BLT.thetaI_add_I_eq_zero_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuasiPeriod.lean | `BLT.thetaI_add_nat` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuasiPeriod.lean | `BLT.thetaI_add_int` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuasiPeriod.lean | `BLT.thetaI_add_nat_mul_I_eq_zero_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuasiPeriod.lean | `BLT.thetaI_add_int_mul_I_eq_zero_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuasiPeriod.lean | `BLT.thetaI_add_int_eq_zero_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.slopeQuot_of_ne` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.slopeQuot_of_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.differentiableAt_slopeQuot_of_ne` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.differentiableAt_dslope_of_entire` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.eq_sub_mul_dslope_of_eq_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.differentiableAt_slopeQuot_of_simple_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.thetaQuot_of_ne` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.thetaQuot_of_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.thetaI_eq_zero_of_thetaProd_eq_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.differentiable_thetaQuot` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.continuous_thetaQuot` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.thetaQuot_add_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.thetaQuot_add_I` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.add_int_mul_eq_of_add_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.thetaQuot_add_int` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.thetaQuot_add_int_mul_I` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.thetaQuot_add_int_add_int_mul_I` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaQuotient.lean | `BLT.thetaI_eq_thetaQuot_mul_thetaProd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaZeros.lean | `BLT.exists_reduce` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaZeros.lean | `BLT.exists_bound_thetaQuot` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaZeros.lean | `BLT.isBounded_range_thetaQuot` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaZeros.lean | `BLT.thetaQuot_eq_thetaConst` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaZeros.lean | `BLT.thetaI_eq_mul_thetaProd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaZeros.lean | `BLT.thetaConst_ne_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaZeros.lean | `BLT.thetaI_eq_zero_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ThetaZeros.lean | `BLT.jacobiTheta₂_I_eq_zero_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TimeFrequency.lean | `BLT.transl_modul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TimeFrequency.lean | `BLT.transl_dftU` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TimeFrequency.lean | `BLT.dftU_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TimeFrequency.lean | `BLT.diffOp_dftU` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_latticePt_re` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_latticePt_im` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_nearLift_re` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_nearLift_im` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_plaqCenter_re` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_plaqCenter_im` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_plaqCenter_re'` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_plaqCenter_im'` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_sub_latticePt_re` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_sub_latticePt_im` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_latticePt_add` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_mul_div_cancel` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_sper_eq_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.abs_sper_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.sper_add_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.abs_sper_le_abs_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.sper_eq_of_abs_lt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_abs_sper_neg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_sq_sper_neg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_sq_sper_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_sper_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torusDist_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torusDist_comm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torusDist_self` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torusDist_le_norm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_latticePt_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torusDist_le_norm_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torusDist_eq_norm_of_lt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torusDist_add_latticePt_left` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.norm_sub_nearLift` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.nearLift_eq_add_latticePt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torusDist_triangle` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torusDist_torusMerge_left` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torusDist_torusMerge_right` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_plaqCenterZ_re` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_plaqCenterZ_im` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torus_toNat_emod_cast` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.plaqCenter_emod` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torusDist_plaqCenterZ_sub_r` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torusDist_plaqCenterZ_sub_q` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TorusBalls.lean | `BLT.torusDist_le_one_of_mem_plaqSquare` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TotalCharge.lean | `BLT.plaquetteCharge_eq_of_identity` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TotalCharge.lean | `BLT.plaquetteCharge_spec` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TotalCharge.lean | `BLT.sum_range_int_telescope` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TotalCharge.lean | `BLT.sum_range_aQ_r_edge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TotalCharge.lean | `BLT.sum_range_aR_q_edge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TotalCharge.lean | `BLT.sum_plaquette_edges_eq_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TotalCharge.lean | `BLT.sum_range_const_add_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TotalCharge.lean | `BLT.sum_sum_range_const_add_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TotalCharge.lean | `BLT.sum_plaquette_int_eq_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TotalCharge.lean | `BLT.total_charge_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TransferEstimate.lean | `BLT.abs_sq_sub_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TransferEstimate.lean | `BLT.mul_add_mul_le_sqrt_mul_sqrt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TransferEstimate.lean | `BLT.abs_norm_add_sq_sub_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TransferEstimate.lean | `BLT.transferEnergy_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TransferEstimate.lean | `BLT.map_add_sub_add` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TransferEstimate.lean | `BLT.norm_map_sub_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TransferEstimate.lean | `BLT.transferEnergy_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TransferEstimate.lean | `BLT.abs_transferEnergy_add_sub_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TransferEstimate.lean | `BLT.transfer_estimate` | NOT CHECKED (name not found by Lean) |
| BLTAudit/TransferEstimate.lean | `BLT.transferEnergy_add_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/UnitaryDFT.lean | `BLT.sum_stdAddChar_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/UnitaryDFT.lean | `BLT.conj_stdAddChar` | NOT CHECKED (name not found by Lean) |
| BLTAudit/UnitaryDFT.lean | `BLT.dft_norm_sq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/UnitaryDFT.lean | `BLT.sum_conj_stdAddChar_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/UnitaryDFT.lean | `BLT.ip_dftU` | NOT CHECKED (name not found by Lean) |
| BLTAudit/UnitaryDFT.lean | `BLT.parseval_dftU` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexCoreSites.lean | `BLT.sq_norm_sub_le_four` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexCoreSites.lean | `BLT.site_terms_le_eight` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexCoreSites.lean | `BLT.mem_coreSites` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexCoreSites.lean | `BLT.sum_site_terms_le_of_core` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexCoreSites.lean | `BLT.core_sites_sum_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexDyadicSum.lean | `BLT.sum_le_sum_range_of_dyadic` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexDyadicSum.lean | `BLT.one_le_two_pow_real` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexDyadicSum.lean | `BLT.le_two_pow_mul_self` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexDyadicSum.lean | `BLT.sum_range_div_two_pow` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexDyadicSum.lean | `BLT.sum_range_div_two_pow_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexDyadicSum.lean | `BLT.shell_cell_const_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexDyadicSum.lean | `BLT.sum_gridPt_annulus_cell_error_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexDyadicSum.lean | `BLT.sum_gridPt_annulus_inv_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexEdgeTaylor.lean | `BLT.ph_mul_norm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexEdgeTaylor.lean | `BLT.norm_ph_sub_one_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexEdgeTaylor.lean | `BLT.sq_norm_sub_ofReal_norm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexEdgeTaylor.lean | `BLT.norm_ph_mul_one_add_sub` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexEdgeTaylor.lean | `BLT.abs_sub_le_of_mul_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexEdgeTaylor.lean | `BLT.abs_sub_sq_le_of_ph` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexEdgeTaylor.lean | `BLT.sq_norm_ph_one_add_sub_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexEdgeTaylor.lean | `BLT.vortex_edge_pair` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexGridSum.lean | `BLT.card_Icc_ceil_floor_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexGridSum.lean | `BLT.card_le_of_int_box` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexGridSum.lean | `BLT.abs_val_sub_le_of_gridPt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexGridSum.lean | `BLT.card_gridPt_closedBall_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexGridSum.lean | `BLT.card_gridPt_core_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexGridSum.lean | `BLT.card_gridPt_shell_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexGridSum.lean | `BLT.sum_gridPt_shell_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexGridSum.lean | `BLT.sum_gridPt_shell_inv_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexGridSum.lean | `BLT.sum_gridPt_shell_cell_error_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexLatticeSum.lean | `BLT.abs_sum_sub_le_of_magnetic` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexLatticeSum.lean | `BLT.abs_sq_norm_mul_sub_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexLatticeSum.lean | `BLT.card_annulusSites_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexLatticeSum.lean | `BLT.zakExt_site` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexLatticeSum.lean | `BLT.norm_mag_sub_one_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexLatticeSum.lean | `BLT.vortexPhase_edge_q_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexLatticeSum.lean | `BLT.vortex_magnetic_site` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexLatticeSum.lean | `BLT.vortex_grid_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexModelSum.lean | `BLT.abs_sum_sub_le_of_sites` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexModelSum.lean | `BLT.val_add_val_neg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexModelSum.lean | `BLT.val_neg_add_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexModelSum.lean | `BLT.gridPt_add_one_fst` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexModelSum.lean | `BLT.gridPt_add_one_snd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexModelSum.lean | `BLT.annulus_site_interior` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexModelSum.lean | `BLT.vortex_site_error` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexModelSum.lean | `BLT.vortex_model_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexShellSums.lean | `BLT.shell_radius_mul_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexShellSums.lean | `BLT.shell_cube_const_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexShellSums.lean | `BLT.shell_inv_const_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexShellSums.lean | `BLT.sum_range_quarter_div_two_pow_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexShellSums.lean | `BLT.sum_range_mul_two_pow` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexShellSums.lean | `BLT.sum_gridPt_annulus_cube_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/VortexShellSums.lean | `BLT.sum_gridPt_inv_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakApproxProof.lean | `BLT.isGround_groundR` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakApproxProof.lean | `BLT.quasiVR_norm_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakApproxProof.lean | `BLT.zakApprox_zak_const_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakApproxProof.lean | `BLT.zakApprox_algebra` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakApproxProof.lean | `BLT.zakApprox_zak_remainder` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakApproxProof.lean | `BLT.zakApprox_quasiWR_entry` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakApproxProof.lean | `BLT.zakApprox_norm_quasiVR_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakApproxProof.lean | `BLT.zak_approx` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakConformal.lean | `BLT.im_I_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakConformal.lean | `BLT.exp_mul_gaussZak` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakConformal.lean | `BLT.exp_mul_gaussZak_holomorphic` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakConformal.lean | `BLT.hasDerivAt_gauss` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakConformal.lean | `BLT.hasDerivAt_gaussZak_snd` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakConformal.lean | `BLT.hasDerivAt_gaussZak_fst` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakConformal.lean | `BLT.hasDerivAt_gaussZak_fst_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakConformal.lean | `BLT.hasDerivAt_gaussZak_snd_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakConformal.lean | `BLT.deriv_gaussZak_snd_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakCorrelation.lean | `BLT.dftU_shift` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakCorrelation.lean | `BLT.zak_correlation` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakCorrelation.lean | `BLT.zak_correlation_of_norm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakCriterion.lean | `BLT.natCast_zmod_eq_iff_of_lt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakCriterion.lean | `BLT.ip_eq_sum_zakIndex` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakCriterion.lean | `BLT.ip_gabor_eq_sum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakCriterion.lean | `BLT.ip_gabor_of_zak_norm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakCriterionConverse.lean | `BLT.zmod_val_eq_zero_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakCriterionConverse.lean | `BLT.zak_norm_of_ip_gabor` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakCriterionConverse.lean | `BLT.ip_gabor_orthonormal_iff_zak_norm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakCriterionConverse.lean | `BLT.norm_natCast_mul_zak_eq_one_iff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakCriterionConverse.lean | `BLT.ip_gabor_orthonormal_iff_unit_modulus` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivFold.lean | `BLT.exp_nat_mul_pi_I` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivFold.lean | `BLT.exp_half_int` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivFold.lean | `BLT.exp_half_succ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivFold.lean | `BLT.exp_half_neg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivFold.lean | `BLT.hasSum_zakA0Term` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivFold.lean | `BLT.zakA0Term_fold` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivFold.lean | `BLT.hasSum_zakA0_nat` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivFold.lean | `BLT.zakA0_eq_tsum_nat` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivFold.lean | `BLT.hasSum_zakA0_re` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivNonzero.lean | `BLT.hasSum_pairs` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivNonzero.lean | `BLT.le_hasSum_alternating` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivNonzero.lean | `BLT.hasSum_alternating_zakA0Coeff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivNonzero.lean | `BLT.zakA0_re_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivNonzero.lean | `BLT.zakA0_re_neg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivNonzero.lean | `BLT.zakA0_ne_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivNonzero.lean | `BLT.deriv_gaussZak_fst_zero_ne_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivNonzero.lean | `BLT.deriv_gaussZak_snd_zero_ne_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivSeries.lean | `BLT.thetaDerivTerm_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivSeries.lean | `BLT.hasSum_thetaDerivTerm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivSeries.lean | `BLT.zakA0_term_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivSeries.lean | `BLT.hasSum_zakA0` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivSeries.lean | `BLT.summable_zakA0_term` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivSeries.lean | `BLT.zakA0_eq_tsum` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivSeries.lean | `BLT.hasSum_deriv_gaussZak_fst_zero` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivTerms.lean | `BLT.gauss_add_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivTerms.lean | `BLT.exp_neg_two_pi_lt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivTerms.lean | `BLT.zakA0Coeff_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivTerms.lean | `BLT.zakA0Coeff_succ_lt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivTerms.lean | `BLT.zakA0Coeff_succ_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivTerms.lean | `BLT.strictAnti_zakA0Coeff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakDerivTerms.lean | `BLT.hasSum_zakA0_re_coeff` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergyCompare.lean | `BLT.zakExt_add` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergyCompare.lean | `BLT.zakExt_const_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergyCompare.lean | `BLT.zakExt_neg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergyCompare.lean | `BLT.zakEnergy_const_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergyCompare.lean | `BLT.sq_norm_add_le_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergyCompare.lean | `BLT.zakEnergy_add_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergyCompare.lean | `BLT.sq_norm_sub_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergyCompare.lean | `BLT.norm_zakExt_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergyCompare.lean | `BLT.zakEnergy_zakExt_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergyIdentity.lean | `BLT.sum_zmod_eq_sum_range` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergyIdentity.lean | `BLT.sum_sum_zmod_eq_sum_range` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergyIdentity.lean | `BLT.zak_energy_identity` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergyIdentity.lean | `BLT.zak_energy_identity_of_isTwisted` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergySites.lean | `BLT.siteTerms_nonneg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergySites.lean | `BLT.sum_le_add_of_cover` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergySites.lean | `BLT.sum_union_le_add` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergySites.lean | `BLT.zakEnergy_eq_sum_siteTerms` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergySites.lean | `BLT.sum_siteTerms_le_zakEnergy` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergySites.lean | `BLT.mem_qSeamSites` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergySites.lean | `BLT.mem_rSeamSites` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergySites.lean | `BLT.mem_cornerSites` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergySites.lean | `BLT.card_cornerSites_le_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergySites.lean | `BLT.site_cover` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergySites.lean | `BLT.zakEnergy_le_cover` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakEnergySites.lean | `BLT.sum_cornerSites_siteTerms_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakGluing.lean | `BLT.exp_two_pi_int_mul_add_one` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakGluing.lean | `BLT.gaussZak_term_shift` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakGluing.lean | `BLT.gaussZak_add_one_left` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakGluing.lean | `BLT.gaussZak_add_one_right` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakInverse.lean | `BLT.zakInv_zakIndex` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakInverse.lean | `BLT.zak_zakInv` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakInverse.lean | `BLT.norm_ph` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakInverse.lean | `BLT.zakInv_admissible` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakInverse.lean | `BLT.le_aMin_of_forall` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakSeams.lean | `BLT.zmod_val_natCast_of_lt` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakSeams.lean | `BLT.norm_sq_natCast_mul` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakSeams.lean | `BLT.stdAddChar_neg_natCast` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakSeams.lean | `BLT.zeta_r_succ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakSeams.lean | `BLT.mag_mul_zeta_q_succ` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakSeams.lean | `BLT.norm_sq_zeta_r_edge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakSeams.lean | `BLT.norm_sq_zeta_q_edge` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakSupBound.lean | `BLT.norm_zak_sq_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakSupBound.lean | `BLT.norm_zak_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakSupBound.lean | `BLT.sqrt_mul_sampledNorm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakSupBound.lean | `BLT.norm_zak_le_sampledNorm` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakSupBound.lean | `BLT.norm_natCast_mul_zak_le` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakTheta.lean | `BLT.ofReal_mul_exp_mul_exp_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakTheta.lean | `BLT.gaussZak_term_aux` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakTheta.lean | `BLT.gaussZak_term_eq` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakTheta.lean | `BLT.hasSum_gaussZak_term_theta` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakTheta.lean | `BLT.summable_gaussZak_term` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakTheta.lean | `BLT.gaussZak_eq_gauss_mul_theta` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakTheta.lean | `BLT.gaussZak_eq_theta` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakTheta.lean | `BLT.hasSum_gaussZak_term` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakZero.lean | `BLT.gauss_neg` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakZero.lean | `BLT.gauss_pos` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakZero.lean | `BLT.exp_reflect_half` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakZero.lean | `BLT.gaussZak_half_term_reflect` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakZero.lean | `BLT.gaussZak_half_half` | NOT CHECKED (name not found by Lean) |
| BLTAudit/ZakZero.lean | `BLT.jacobiTheta_zakZero` | NOT CHECKED (name not found by Lean) |
