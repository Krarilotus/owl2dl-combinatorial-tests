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
tff(ax_1, axiom, (![X1 : obj] : ((![Y2 : obj, Y3 : obj, Y4 : obj] : ((p_s(Y2, X1) & p_r(i_a, Y2) & p_s(Y3, X1) & p_r(i_a, Y3) & p_s(Y4, X1) & p_r(i_a, Y4)) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4)))) => p_s(i_a, X1)))).
tff(ax_2, axiom, (![X5 : obj] : ~($false & (![Y6 : obj] : (p_r(X5, Y6) => p_s(Y6, Y6)))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : (p_s(Y8, X7) <=> p_s(X7, Y8)))).
tff(ax_4, axiom, (![V9 : dat] : (dt_def_dt(V9) <=> (((V9 = lit_int_0)) & $true)))).
tff(ax_5, axiom, (![X10 : obj, Y11 : obj, Z18 : obj, W19 : dat] : ((named(X10) & named(Y11) & ((?[Y12 : obj] : (p_s(X10, Y12) & $true)) & (![Y13 : obj, Y14 : obj] : ((p_s(X10, Y13) & $true & p_s(X10, Y14) & $true) => ((Y13 = Y14))))) & ((?[Y15 : obj] : (p_s(Y11, Y15) & $true)) & (![Y16 : obj, Y17 : obj] : ((p_s(Y11, Y16) & $true & p_s(Y11, Y17) & $true) => ((Y16 = Y17))))) & named(Z18) & p_s(X10, Z18) & p_s(Y11, Z18) & dp_d(X10, W19) & dp_d(Y11, W19)) => (X10 = Y11)))).
tff(ax_6, axiom, (![X20 : obj, Y21 : obj, Z30 : obj] : ((named(X20) & named(Y21) & (?[Y22 : obj] : (p_r(X20, Y22) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, Y22) & p_s(Y23, Y23) & p_s(Y24, Y22) & p_s(Y24, Y24) & p_s(Y25, Y22) & p_s(Y25, Y25)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))))) & (?[Y26 : obj] : (p_r(Y21, Y26) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y27, Y26) & p_s(Y27, Y27) & p_s(Y28, Y26) & p_s(Y28, Y28) & p_s(Y29, Y26) & p_s(Y29, Y29)) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))))) & named(Z30) & p_r(X20, Z30) & p_r(Y21, Z30)) => (X20 = Y21)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
