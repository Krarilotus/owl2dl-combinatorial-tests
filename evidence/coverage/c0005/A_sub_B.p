% Question: A_sub_B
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (![Y3 : obj] : ~(p_r(Y3, X1) & (![V4 : dat, V5 : dat] : (($false & $true & $false & $true) => ((V4 = V5))))))))).
tff(ax_2, axiom, (![X6 : obj, Y7 : obj] : (p_s(X6, Y7) => (?[Y8 : obj] : (p_r(Y7, Y8) & $true))))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : ($true => (?[Y11 : obj] : (p_r(Y10, Y11) & (?[Y12 : obj] : (p_s(Y11, Y12) & c_A(Y12)))))))).
tff(ax_4, axiom, (![X13 : obj, Y14 : obj, Z27 : obj] : ((named(X13) & named(Y14) & (![Y15 : obj, Y16 : obj] : ((p_r(X13, Y15) & (?[Y17 : obj, Y18 : obj] : (p_s(Y15, Y17) & $false & p_s(Y15, Y18) & $false & (Y17 != Y18))) & p_r(X13, Y16) & (?[Y19 : obj, Y20 : obj] : (p_s(Y16, Y19) & $false & p_s(Y16, Y20) & $false & (Y19 != Y20)))) => ((Y15 = Y16)))) & (![Y21 : obj, Y22 : obj] : ((p_r(Y14, Y21) & (?[Y23 : obj, Y24 : obj] : (p_s(Y21, Y23) & $false & p_s(Y21, Y24) & $false & (Y23 != Y24))) & p_r(Y14, Y22) & (?[Y25 : obj, Y26 : obj] : (p_s(Y22, Y25) & $false & p_s(Y22, Y26) & $false & (Y25 != Y26)))) => ((Y21 = Y22)))) & named(Z27) & p_s(Z27, X13) & p_s(Z27, Y14)) => (X13 = Y14)))).
tff(ax_5, axiom, (![X28 : obj, Y29 : obj, Z34 : obj, W35 : dat] : ((named(X28) & named(Y29) & (![Y30 : obj] : (p_s(X28, Y30) => (![V31 : dat] : ~(dp_d(Y30, V31) & dt_integer(V31))))) & (![Y32 : obj] : (p_s(Y29, Y32) => (![V33 : dat] : ~(dp_d(Y32, V33) & dt_integer(V33))))) & named(Z34) & p_r(X28, Z34) & p_r(Y29, Z34) & dp_d(X28, W35) & dp_d(Y29, W35)) => (X28 = Y29)))).
tff(ax_6, axiom, ((?[Y36 : obj, Y37 : obj] : (p_s(i_b, Y36) & (![Y38 : obj] : (p_s(Y38, Y36) => $true)) & p_s(i_b, Y37) & (![Y39 : obj] : (p_s(Y39, Y37) => $true)) & (Y36 != Y37))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_s(i_b, Y40) & (![Y43 : obj] : (p_s(Y43, Y40) => $true)) & p_s(i_b, Y41) & (![Y44 : obj] : (p_s(Y44, Y41) => $true)) & p_s(i_b, Y42) & (![Y45 : obj] : (p_s(Y45, Y42) => $true))) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42)))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
