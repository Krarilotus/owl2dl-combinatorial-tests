% Question: B_sub_A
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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> ((?[Y2 : obj] : (p_r(X1, Y2) & $false)) | $true)))).
tff(ax_2, axiom, (![X3 : obj] : ~((?[Y4 : obj] : (p_r(X3, Y4) & $false)) & $true))).
tff(ax_3, axiom, (![X5 : obj, X6 : obj, Y7 : obj] : ((p_s(X5, Y7) & p_s(X6, Y7)) => (X5 = X6)))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj] : ($true => $true))).
tff(ax_5, axiom, (![X10 : obj, Y11 : obj, Z52 : obj, W53 : dat] : ((named(X10) & named(Y11) & ((?[Y12 : obj, Y13 : obj] : (p_s(Y12, X10) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_r(Y14, Y12) & $false & p_r(Y15, Y12) & $false & p_r(Y16, Y12) & $false) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16)))) & p_s(Y13, X10) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y17, Y13) & $false & p_r(Y18, Y13) & $false & p_r(Y19, Y13) & $false) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))) & (Y12 != Y13))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y20, X10) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y23, Y20) & $false & p_r(Y24, Y20) & $false & p_r(Y25, Y20) & $false) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & p_s(Y21, X10) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y26, Y21) & $false & p_r(Y27, Y21) & $false & p_r(Y28, Y21) & $false) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28)))) & p_s(Y22, X10) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y29, Y22) & $false & p_r(Y30, Y22) & $false & p_r(Y31, Y22) & $false) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31))))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) & ((?[Y32 : obj, Y33 : obj] : (p_s(Y32, Y11) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_r(Y34, Y32) & $false & p_r(Y35, Y32) & $false & p_r(Y36, Y32) & $false) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36)))) & p_s(Y33, Y11) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_r(Y37, Y33) & $false & p_r(Y38, Y33) & $false & p_r(Y39, Y33) & $false) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39)))) & (Y32 != Y33))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_s(Y40, Y11) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_r(Y43, Y40) & $false & p_r(Y44, Y40) & $false & p_r(Y45, Y40) & $false) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45)))) & p_s(Y41, Y11) & (![Y46 : obj, Y47 : obj, Y48 : obj] : ((p_r(Y46, Y41) & $false & p_r(Y47, Y41) & $false & p_r(Y48, Y41) & $false) => ((Y46 = Y47) | (Y46 = Y48) | (Y47 = Y48)))) & p_s(Y42, Y11) & (![Y49 : obj, Y50 : obj, Y51 : obj] : ((p_r(Y49, Y42) & $false & p_r(Y50, Y42) & $false & p_r(Y51, Y42) & $false) => ((Y49 = Y50) | (Y49 = Y51) | (Y50 = Y51))))) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42))))) & named(Z52) & p_r(X10, Z52) & p_r(Y11, Z52) & dp_d(X10, W53) & dp_d(Y11, W53)) => (X10 = Y11)))).
tff(ax_6, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
