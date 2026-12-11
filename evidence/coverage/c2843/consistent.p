% Question: consistency
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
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
tff(named_def, axiom, ![X : obj] : (named(X) <=> ((X = i_a) | (X = i_b)))).
tff(ax_1, axiom, (![X1 : obj, X2 : obj, Y3 : obj] : ((p_s(Y3, X1) & p_s(Y3, X2)) => (X1 = X2)))).
tff(ax_2, axiom, (![X4 : obj] : $false)).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj, Z43 : obj] : ((named(X5) & named(Y6) & (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_s(Y7, X5) & ((?[Y10 : obj, Y11 : obj] : (p_s(Y10, Y7) & p_r(Y10, i_b) & p_s(Y11, Y7) & p_r(Y11, i_b) & (Y10 != Y11))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, Y7) & p_r(Y12, i_b) & p_s(Y13, Y7) & p_r(Y13, i_b) & p_s(Y14, Y7) & p_r(Y14, i_b)) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) & p_s(Y8, X5) & ((?[Y15 : obj, Y16 : obj] : (p_s(Y15, Y8) & p_r(Y15, i_b) & p_s(Y16, Y8) & p_r(Y16, i_b) & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y17, Y8) & p_r(Y17, i_b) & p_s(Y18, Y8) & p_r(Y18, i_b) & p_s(Y19, Y8) & p_r(Y19, i_b)) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & p_s(Y9, X5) & ((?[Y20 : obj, Y21 : obj] : (p_s(Y20, Y9) & p_r(Y20, i_b) & p_s(Y21, Y9) & p_r(Y21, i_b) & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y22, Y9) & p_r(Y22, i_b) & p_s(Y23, Y9) & p_r(Y23, i_b) & p_s(Y24, Y9) & p_r(Y24, i_b)) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y25, Y6) & ((?[Y28 : obj, Y29 : obj] : (p_s(Y28, Y25) & p_r(Y28, i_b) & p_s(Y29, Y25) & p_r(Y29, i_b) & (Y28 != Y29))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y30, Y25) & p_r(Y30, i_b) & p_s(Y31, Y25) & p_r(Y31, i_b) & p_s(Y32, Y25) & p_r(Y32, i_b)) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & p_s(Y26, Y6) & ((?[Y33 : obj, Y34 : obj] : (p_s(Y33, Y26) & p_r(Y33, i_b) & p_s(Y34, Y26) & p_r(Y34, i_b) & (Y33 != Y34))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_s(Y35, Y26) & p_r(Y35, i_b) & p_s(Y36, Y26) & p_r(Y36, i_b) & p_s(Y37, Y26) & p_r(Y37, i_b)) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) & p_s(Y27, Y6) & ((?[Y38 : obj, Y39 : obj] : (p_s(Y38, Y27) & p_r(Y38, i_b) & p_s(Y39, Y27) & p_r(Y39, i_b) & (Y38 != Y39))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_s(Y40, Y27) & p_r(Y40, i_b) & p_s(Y41, Y27) & p_r(Y41, i_b) & p_s(Y42, Y27) & p_r(Y42, i_b)) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42)))))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))) & named(Z43) & $true & $true) => (X5 = Y6)))).
tff(ax_4, axiom, (![X44 : obj, Y45 : obj, Z50 : obj, W51 : dat] : ((named(X44) & named(Y45) & ($true & (![Y46 : obj] : ~(p_r(X44, Y46) & (![Y47 : obj] : (p_s(Y47, Y46) => $false))))) & ($true & (![Y48 : obj] : ~(p_r(Y45, Y48) & (![Y49 : obj] : (p_s(Y49, Y48) => $false))))) & named(Z50) & $true & $true & dp_d(X44, W51) & dp_d(Y45, W51)) => (X44 = Y45)))).
tff(ax_5, axiom, $false).
