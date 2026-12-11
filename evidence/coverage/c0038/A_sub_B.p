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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (($true & (![V2 : dat] : ~(dp_d(X1, V2) & (dt_integer(V2) & dt_int_le0(V2))))) | $false)))).
tff(ax_2, axiom, (![X3 : obj] : ~(($true & (![V4 : dat] : ~(dp_d(X3, V4) & (dt_integer(V4) & dt_int_le0(V4))))) & $false))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(Y6, X5) => p_r(X5, Y6)))).
tff(ax_4, axiom, (![V7 : dat] : (dt_def_dt(V7) <=> (((V7 = lit_int_0) | (V7 = lit_int_1)) & ((V7 = lit_int_0)))))).
tff(ax_5, axiom, (![X8 : obj, Y9 : obj, Z14 : obj, W15 : dat] : ((named(X8) & named(Y9) & ($true & (![Y10 : obj] : ~(p_s(X8, Y10) & (?[Y11 : obj] : (p_s(Y10, Y11) & c_B(Y11)))))) & ($true & (![Y12 : obj] : ~(p_s(Y9, Y12) & (?[Y13 : obj] : (p_s(Y12, Y13) & c_B(Y13)))))) & named(Z14) & p_r(Z14, X8) & p_r(Z14, Y9) & dp_d(X8, W15) & dp_d(Y9, W15)) => (X8 = Y9)))).
tff(ax_6, axiom, (![X16 : obj, Y17 : obj, Z26 : obj] : ((named(X16) & named(Y17) & (?[Y18 : obj, Y19 : obj] : (p_r(X16, Y18) & (![Y20 : obj] : ~(p_s(Y20, Y18) & p_s(i_b, Y20))) & p_r(X16, Y19) & (![Y21 : obj] : ~(p_s(Y21, Y19) & p_s(i_b, Y21))) & (Y18 != Y19))) & (?[Y22 : obj, Y23 : obj] : (p_r(Y17, Y22) & (![Y24 : obj] : ~(p_s(Y24, Y22) & p_s(i_b, Y24))) & p_r(Y17, Y23) & (![Y25 : obj] : ~(p_s(Y25, Y23) & p_s(i_b, Y25))) & (Y22 != Y23))) & named(Z26) & p_r(Z26, X16) & p_r(Z26, Y17)) => (X16 = Y17)))).
tff(ax_7, axiom, (![X27 : obj, Y28 : obj, Z33 : obj, W34 : dat] : ((named(X27) & named(Y28) & (![V29 : dat, V30 : dat] : (($false & (~($true)) & $false & (~($true))) => ((V29 = V30)))) & (![V31 : dat, V32 : dat] : (($false & (~($true)) & $false & (~($true))) => ((V31 = V32)))) & named(Z33) & $true & $true & dp_d(X27, W34) & dp_d(Y28, W34)) => (X27 = Y28)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
