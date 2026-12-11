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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (![Y3 : obj] : ~(p_r(Y3, Y2) & (?[Y4 : obj] : (p_s(Y4, Y3) & $false))))))).
tff(ax_2, axiom, (![X5 : obj, V6 : dat] : (dp_d(X5, V6) => $true))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj, W13 : dat] : ((named(X7) & named(Y8) & (![Y9 : obj] : ($true => (![Y10 : obj] : ($true => p_r(Y10, i_b))))) & (![Y11 : obj] : ($true => (![Y12 : obj] : ($true => p_r(Y12, i_b))))) & dp_d(X7, W13) & dp_d(Y8, W13)) => (X7 = Y8)))).
tff(ax_4, axiom, (![X14 : obj, Y15 : obj, Z46 : obj] : ((named(X14) & named(Y15) & ((?[Y16 : obj, Y17 : obj] : (p_r(X14, Y16) & (![Y18 : obj, Y19 : obj] : ((p_r(Y16, Y18) & p_r(Y18, Y18) & p_r(Y16, Y19) & p_r(Y19, Y19)) => ((Y18 = Y19)))) & p_r(X14, Y17) & (![Y20 : obj, Y21 : obj] : ((p_r(Y17, Y20) & p_r(Y20, Y20) & p_r(Y17, Y21) & p_r(Y21, Y21)) => ((Y20 = Y21)))) & (Y16 != Y17))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(X14, Y22) & (![Y25 : obj, Y26 : obj] : ((p_r(Y22, Y25) & p_r(Y25, Y25) & p_r(Y22, Y26) & p_r(Y26, Y26)) => ((Y25 = Y26)))) & p_r(X14, Y23) & (![Y27 : obj, Y28 : obj] : ((p_r(Y23, Y27) & p_r(Y27, Y27) & p_r(Y23, Y28) & p_r(Y28, Y28)) => ((Y27 = Y28)))) & p_r(X14, Y24) & (![Y29 : obj, Y30 : obj] : ((p_r(Y24, Y29) & p_r(Y29, Y29) & p_r(Y24, Y30) & p_r(Y30, Y30)) => ((Y29 = Y30))))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & ((?[Y31 : obj, Y32 : obj] : (p_r(Y15, Y31) & (![Y33 : obj, Y34 : obj] : ((p_r(Y31, Y33) & p_r(Y33, Y33) & p_r(Y31, Y34) & p_r(Y34, Y34)) => ((Y33 = Y34)))) & p_r(Y15, Y32) & (![Y35 : obj, Y36 : obj] : ((p_r(Y32, Y35) & p_r(Y35, Y35) & p_r(Y32, Y36) & p_r(Y36, Y36)) => ((Y35 = Y36)))) & (Y31 != Y32))) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_r(Y15, Y37) & (![Y40 : obj, Y41 : obj] : ((p_r(Y37, Y40) & p_r(Y40, Y40) & p_r(Y37, Y41) & p_r(Y41, Y41)) => ((Y40 = Y41)))) & p_r(Y15, Y38) & (![Y42 : obj, Y43 : obj] : ((p_r(Y38, Y42) & p_r(Y42, Y42) & p_r(Y38, Y43) & p_r(Y43, Y43)) => ((Y42 = Y43)))) & p_r(Y15, Y39) & (![Y44 : obj, Y45 : obj] : ((p_r(Y39, Y44) & p_r(Y44, Y44) & p_r(Y39, Y45) & p_r(Y45, Y45)) => ((Y44 = Y45))))) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39))))) & named(Z46) & p_s(Z46, X14) & p_s(Z46, Y15)) => (X14 = Y15)))).
tff(ax_5, axiom, $false).
tff(ax_6, axiom, (i_a != i_b)).
