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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ((?[Y2 : obj] : (p_r(Y2, X1) & c_A(Y2))) | $false)))).
tff(ax_2, axiom, (![X3 : obj] : ~((?[Y4 : obj] : (p_r(Y4, X3) & c_A(Y4))) & $false))).
tff(ax_3, axiom, (![X5 : obj, X6 : obj, X7 : obj] : ((p_r(X6, X5) & p_r(X6, X7)) => $true))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj] : ($true => (![Y10 : obj, Y11 : obj] : ((p_s(Y9, Y10) & ((?[Y12 : obj] : (p_s(Y10, Y12) & dp_d(Y12, lit_int_1))) & (![Y13 : obj, Y14 : obj] : ((p_s(Y10, Y13) & dp_d(Y13, lit_int_1) & p_s(Y10, Y14) & dp_d(Y14, lit_int_1)) => ((Y13 = Y14))))) & p_s(Y9, Y11) & ((?[Y15 : obj] : (p_s(Y11, Y15) & dp_d(Y15, lit_int_1))) & (![Y16 : obj, Y17 : obj] : ((p_s(Y11, Y16) & dp_d(Y16, lit_int_1) & p_s(Y11, Y17) & dp_d(Y17, lit_int_1)) => ((Y16 = Y17)))))) => ((Y10 = Y11))))))).
tff(ax_5, axiom, (![X18 : obj, V19 : dat] : (dp_d(X18, V19) => ((dt_integer(V19) & dt_int_ge1(V19)) & dt_string(V19))))).
tff(ax_6, axiom, (![X20 : obj, Y21 : obj, Z22 : obj, W23 : dat] : ((named(X20) & named(Y21) & $true & $true & named(Z22) & p_s(X20, Z22) & p_s(Y21, Z22) & dp_d(X20, W23) & dp_d(Y21, W23)) => (X20 = Y21)))).
tff(ax_7, axiom, (![X24 : obj, Y25 : obj, Z34 : obj, W35 : dat] : ((named(X24) & named(Y25) & (?[Y26 : obj, Y27 : obj] : (p_s(X24, Y26) & (?[V28 : dat] : (dp_d(Y26, V28) & dt_string(V28))) & p_s(X24, Y27) & (?[V29 : dat] : (dp_d(Y27, V29) & dt_string(V29))) & (Y26 != Y27))) & (?[Y30 : obj, Y31 : obj] : (p_s(Y25, Y30) & (?[V32 : dat] : (dp_d(Y30, V32) & dt_string(V32))) & p_s(Y25, Y31) & (?[V33 : dat] : (dp_d(Y31, V33) & dt_string(V33))) & (Y30 != Y31))) & named(Z34) & p_r(Z34, X24) & p_r(Z34, Y25) & dp_d(X24, W35) & dp_d(Y25, W35)) => (X24 = Y25)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
