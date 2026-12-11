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
tff(ax_1, axiom, (![X1 : obj] : ~(((?[Y2 : obj, Y3 : obj] : (p_s(X1, Y2) & ((Y2 = i_a)) & p_s(X1, Y3) & ((Y3 = i_a)) & (Y2 != Y3))) & (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_s(X1, Y4) & ((Y4 = i_a)) & p_s(X1, Y5) & ((Y5 = i_a)) & p_s(X1, Y6) & ((Y6 = i_a))) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))) & ((X1 = i_b))))).
tff(ax_2, axiom, (![X7 : obj] : p_s(X7, X7))).
tff(ax_3, axiom, (![X8 : obj, V9 : dat] : (dp_d(X8, V9) => $true))).
tff(ax_4, axiom, (![X10 : obj, Y11 : obj, Z18 : obj, W19 : dat] : ((named(X10) & named(Y11) & (?[Y12 : obj] : ($true & (![Y13 : obj, Y14 : obj] : ((p_r(Y13, Y12) & p_s(Y13, Y13) & p_r(Y14, Y12) & p_s(Y14, Y14)) => ((Y13 = Y14)))))) & (?[Y15 : obj] : ($true & (![Y16 : obj, Y17 : obj] : ((p_r(Y16, Y15) & p_s(Y16, Y16) & p_r(Y17, Y15) & p_s(Y17, Y17)) => ((Y16 = Y17)))))) & named(Z18) & $true & $true & dp_d(X10, W19) & dp_d(Y11, W19)) => (X10 = Y11)))).
tff(ax_5, axiom, (![X20 : obj, Y21 : obj, Z24 : obj] : ((named(X20) & named(Y21) & (~((?[V22 : dat] : (dp_d(X20, V22) & $true)))) & (~((?[V23 : dat] : (dp_d(Y21, V23) & $true)))) & named(Z24) & p_s(X20, Z24) & p_s(Y21, Z24)) => (X20 = Y21)))).
tff(ax_6, axiom, (![X25 : obj, Y26 : obj, Z33 : obj] : ((named(X25) & named(Y26) & (![V27 : dat, V28 : dat, V29 : dat] : ((dp_d(X25, V27) & (~(((V27 = lit_int_0) | (V27 = lit_int_1)))) & dp_d(X25, V28) & (~(((V28 = lit_int_0) | (V28 = lit_int_1)))) & dp_d(X25, V29) & (~(((V29 = lit_int_0) | (V29 = lit_int_1))))) => ((V27 = V28) | (V27 = V29) | (V28 = V29)))) & (![V30 : dat, V31 : dat, V32 : dat] : ((dp_d(Y26, V30) & (~(((V30 = lit_int_0) | (V30 = lit_int_1)))) & dp_d(Y26, V31) & (~(((V31 = lit_int_0) | (V31 = lit_int_1)))) & dp_d(Y26, V32) & (~(((V32 = lit_int_0) | (V32 = lit_int_1))))) => ((V30 = V31) | (V30 = V32) | (V31 = V32)))) & named(Z33) & p_s(Z33, X25) & p_s(Z33, Y26)) => (X25 = Y26)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
