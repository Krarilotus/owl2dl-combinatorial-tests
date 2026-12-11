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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) <=> p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) => (?[Y5 : obj] : (p_s(X3, Y5) & $true))))).
tff(ax_3, axiom, (![X6 : obj] : ~(p_r(X6, X6)))).
tff(ax_4, axiom, (![X7 : obj, V8 : dat, V9 : dat] : ((dp_d(X7, V8) & dp_d(X7, V9)) => (V8 = V9)))).
tff(ax_5, axiom, (![X10 : obj, Y11 : obj, Z28 : obj] : ((named(X10) & named(Y11) & (![Y12 : obj, Y13 : obj] : ((p_r(X10, Y12) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_r(Y14, Y12) & $false & p_r(Y15, Y12) & $false & p_r(Y16, Y12) & $false) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16)))) & p_r(X10, Y13) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y17, Y13) & $false & p_r(Y18, Y13) & $false & p_r(Y19, Y13) & $false) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) => ((Y12 = Y13)))) & (![Y20 : obj, Y21 : obj] : ((p_r(Y11, Y20) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(Y22, Y20) & $false & p_r(Y23, Y20) & $false & p_r(Y24, Y20) & $false) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))) & p_r(Y11, Y21) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y25, Y21) & $false & p_r(Y26, Y21) & $false & p_r(Y27, Y21) & $false) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) => ((Y20 = Y21)))) & named(Z28) & p_s(X10, Z28) & p_s(Y11, Z28)) => (X10 = Y11)))).
tff(ax_6, axiom, (![X29 : obj, Y30 : obj, W51 : dat] : ((named(X29) & named(Y30) & ((?[Y31 : obj, Y32 : obj] : (p_r(X29, Y31) & ($true & (![V33 : dat] : ~(dp_d(Y31, V33) & $true))) & p_r(X29, Y32) & ($true & (![V34 : dat] : ~(dp_d(Y32, V34) & $true))) & (Y31 != Y32))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_r(X29, Y35) & ($true & (![V38 : dat] : ~(dp_d(Y35, V38) & $true))) & p_r(X29, Y36) & ($true & (![V39 : dat] : ~(dp_d(Y36, V39) & $true))) & p_r(X29, Y37) & ($true & (![V40 : dat] : ~(dp_d(Y37, V40) & $true)))) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) & ((?[Y41 : obj, Y42 : obj] : (p_r(Y30, Y41) & ($true & (![V43 : dat] : ~(dp_d(Y41, V43) & $true))) & p_r(Y30, Y42) & ($true & (![V44 : dat] : ~(dp_d(Y42, V44) & $true))) & (Y41 != Y42))) & (![Y45 : obj, Y46 : obj, Y47 : obj] : ((p_r(Y30, Y45) & ($true & (![V48 : dat] : ~(dp_d(Y45, V48) & $true))) & p_r(Y30, Y46) & ($true & (![V49 : dat] : ~(dp_d(Y46, V49) & $true))) & p_r(Y30, Y47) & ($true & (![V50 : dat] : ~(dp_d(Y47, V50) & $true)))) => ((Y45 = Y46) | (Y45 = Y47) | (Y46 = Y47))))) & dp_d(X29, W51) & dp_d(Y30, W51)) => (X29 = Y30)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
