% Question: consistency
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
tff(t_dp_d, type, dp_d : (obj * dat) > $o).
tff(t_i_a, type, i_a : obj).
tff(t_i_b, type, i_b : obj).
tff(t_dt_integer, type, dt_integer : dat > $o).
tff(t_dt_string, type, dt_string : dat > $o).
tff(t_dt_int_le0, type, dt_int_le0 : dat > $o).
tff(t_dt_int_ge1, type, dt_int_ge1 : dat > $o).
tff(t_lit_int_0, type, lit_int_0 : dat).
tff(t_d_neg_1, type, d_neg_1 : dat).
tff(t_d_neg_2, type, d_neg_2 : dat).
tff(t_d_neg_3, type, d_neg_3 : dat).
tff(t_lit_int_1, type, lit_int_1 : dat).
tff(t_d_pos_2, type, d_pos_2 : dat).
tff(t_d_pos_3, type, d_pos_3 : dat).
tff(t_d_pos_4, type, d_pos_4 : dat).
tff(t_d_str_1, type, d_str_1 : dat).
tff(t_d_str_2, type, d_str_2 : dat).
tff(t_d_str_3, type, d_str_3 : dat).
tff(t_d_oth_1, type, d_oth_1 : dat).
tff(t_d_oth_2, type, d_oth_2 : dat).
tff(t_d_oth_3, type, d_oth_3 : dat).
tff(dt_int_part, axiom, ![V : dat] : (dt_integer(V) <=> (dt_int_le0(V) | dt_int_ge1(V)))).
tff(dt_int_disj, axiom, ![V : dat] : ~(dt_int_le0(V) & dt_int_ge1(V))).
tff(dt_int_str_disj, axiom, ![V : dat] : ~(dt_integer(V) & dt_string(V))).
tff(dt_mem_lit_int_0, axiom, dt_int_le0(lit_int_0)).
tff(dt_mem_d_neg_1, axiom, dt_int_le0(d_neg_1)).
tff(dt_mem_d_neg_2, axiom, dt_int_le0(d_neg_2)).
tff(dt_mem_d_neg_3, axiom, dt_int_le0(d_neg_3)).
tff(dt_mem_lit_int_1, axiom, dt_int_ge1(lit_int_1)).
tff(dt_mem_d_pos_2, axiom, dt_int_ge1(d_pos_2)).
tff(dt_mem_d_pos_3, axiom, dt_int_ge1(d_pos_3)).
tff(dt_mem_d_pos_4, axiom, dt_int_ge1(d_pos_4)).
tff(dt_mem_d_str_1, axiom, dt_string(d_str_1)).
tff(dt_mem_d_str_2, axiom, dt_string(d_str_2)).
tff(dt_mem_d_str_3, axiom, dt_string(d_str_3)).
tff(dt_mem_d_oth_1, axiom, (~dt_integer(d_oth_1) & ~dt_string(d_oth_1))).
tff(dt_mem_d_oth_2, axiom, (~dt_integer(d_oth_2) & ~dt_string(d_oth_2))).
tff(dt_mem_d_oth_3, axiom, (~dt_integer(d_oth_3) & ~dt_string(d_oth_3))).
tff(dt_neq_neg_0_1, axiom, (lit_int_0 != d_neg_1)).
tff(dt_neq_neg_0_2, axiom, (lit_int_0 != d_neg_2)).
tff(dt_neq_neg_0_3, axiom, (lit_int_0 != d_neg_3)).
tff(dt_neq_neg_1_2, axiom, (d_neg_1 != d_neg_2)).
tff(dt_neq_neg_1_3, axiom, (d_neg_1 != d_neg_3)).
tff(dt_neq_neg_2_3, axiom, (d_neg_2 != d_neg_3)).
tff(dt_neq_pos_0_1, axiom, (lit_int_1 != d_pos_2)).
tff(dt_neq_pos_0_2, axiom, (lit_int_1 != d_pos_3)).
tff(dt_neq_pos_0_3, axiom, (lit_int_1 != d_pos_4)).
tff(dt_neq_pos_1_2, axiom, (d_pos_2 != d_pos_3)).
tff(dt_neq_pos_1_3, axiom, (d_pos_2 != d_pos_4)).
tff(dt_neq_pos_2_3, axiom, (d_pos_3 != d_pos_4)).
tff(dt_neq_str_0_1, axiom, (d_str_1 != d_str_2)).
tff(dt_neq_str_0_2, axiom, (d_str_1 != d_str_3)).
tff(dt_neq_str_1_2, axiom, (d_str_2 != d_str_3)).
tff(dt_neq_oth_0_1, axiom, (d_oth_1 != d_oth_2)).
tff(dt_neq_oth_0_2, axiom, (d_oth_1 != d_oth_3)).
tff(dt_neq_oth_1_2, axiom, (d_oth_2 != d_oth_3)).
tff(ax_1, axiom, (![X1 : obj] : ((?[V2 : dat] : ($false & ((V2 = lit_int_0)))) <=> ((X1 = i_a))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => (?[Y5 : obj] : (p_r(Y5, X3) & ($true & (![Y6 : obj] : ~(p_r(Y6, Y5) & c_B(Y6))))))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) => ((?[Y9 : obj, Y10 : obj] : (p_r(Y8, Y9) & (?[Y11 : obj, Y12 : obj] : (p_r(Y9, Y11) & p_r(Y11, Y11) & p_r(Y9, Y12) & p_r(Y12, Y12) & (Y11 != Y12))) & p_r(Y8, Y10) & (?[Y13 : obj, Y14 : obj] : (p_r(Y10, Y13) & p_r(Y13, Y13) & p_r(Y10, Y14) & p_r(Y14, Y14) & (Y13 != Y14))) & (Y9 != Y10))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y8, Y15) & (?[Y18 : obj, Y19 : obj] : (p_r(Y15, Y18) & p_r(Y18, Y18) & p_r(Y15, Y19) & p_r(Y19, Y19) & (Y18 != Y19))) & p_r(Y8, Y16) & (?[Y20 : obj, Y21 : obj] : (p_r(Y16, Y20) & p_r(Y20, Y20) & p_r(Y16, Y21) & p_r(Y21, Y21) & (Y20 != Y21))) & p_r(Y8, Y17) & (?[Y22 : obj, Y23 : obj] : (p_r(Y17, Y22) & p_r(Y22, Y22) & p_r(Y17, Y23) & p_r(Y23, Y23) & (Y22 != Y23)))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))))))).
tff(ax_4, axiom, (![X24 : obj] : ~(p_s(X24, X24)))).
tff(ax_5, axiom, (![X25 : obj, V26 : dat] : (dp_d(X25, V26) => $true))).
tff(ax_6, axiom, ((?[Y27 : obj, Y28 : obj] : (p_s(Y27, i_a) & ((?[Y29 : obj, Y30 : obj] : (p_r(Y27, Y29) & p_r(Y29, i_a) & p_r(Y27, Y30) & p_r(Y30, i_a) & (Y29 != Y30))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y27, Y31) & p_r(Y31, i_a) & p_r(Y27, Y32) & p_r(Y32, i_a) & p_r(Y27, Y33) & p_r(Y33, i_a)) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & p_s(Y28, i_a) & ((?[Y34 : obj, Y35 : obj] : (p_r(Y28, Y34) & p_r(Y34, i_a) & p_r(Y28, Y35) & p_r(Y35, i_a) & (Y34 != Y35))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(Y28, Y36) & p_r(Y36, i_a) & p_r(Y28, Y37) & p_r(Y37, i_a) & p_r(Y28, Y38) & p_r(Y38, i_a)) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38))))) & (Y27 != Y28))) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_s(Y39, i_a) & ((?[Y42 : obj, Y43 : obj] : (p_r(Y39, Y42) & p_r(Y42, i_a) & p_r(Y39, Y43) & p_r(Y43, i_a) & (Y42 != Y43))) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_r(Y39, Y44) & p_r(Y44, i_a) & p_r(Y39, Y45) & p_r(Y45, i_a) & p_r(Y39, Y46) & p_r(Y46, i_a)) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46))))) & p_s(Y40, i_a) & ((?[Y47 : obj, Y48 : obj] : (p_r(Y40, Y47) & p_r(Y47, i_a) & p_r(Y40, Y48) & p_r(Y48, i_a) & (Y47 != Y48))) & (![Y49 : obj, Y50 : obj, Y51 : obj] : ((p_r(Y40, Y49) & p_r(Y49, i_a) & p_r(Y40, Y50) & p_r(Y50, i_a) & p_r(Y40, Y51) & p_r(Y51, i_a)) => ((Y49 = Y50) | (Y49 = Y51) | (Y50 = Y51))))) & p_s(Y41, i_a) & ((?[Y52 : obj, Y53 : obj] : (p_r(Y41, Y52) & p_r(Y52, i_a) & p_r(Y41, Y53) & p_r(Y53, i_a) & (Y52 != Y53))) & (![Y54 : obj, Y55 : obj, Y56 : obj] : ((p_r(Y41, Y54) & p_r(Y54, i_a) & p_r(Y41, Y55) & p_r(Y55, i_a) & p_r(Y41, Y56) & p_r(Y56, i_a)) => ((Y54 = Y55) | (Y54 = Y56) | (Y55 = Y56)))))) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41)))))).
