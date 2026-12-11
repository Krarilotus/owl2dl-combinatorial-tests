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
tff(ax_1, axiom, (![X1 : obj, V2 : dat] : (dp_d(X1, V2) => (((V2 = lit_int_0) | (V2 = lit_int_1)) & (dt_integer(V2) & dt_int_le0(V2)))))).
tff(ax_2, axiom, (![V3 : dat] : (dt_def_dt(V3) <=> (((V3 = lit_int_0)) | dt_integer(V3))))).
tff(ax_3, axiom, (![X4 : obj, Y5 : obj, Z8 : obj, W9 : dat] : ((named(X4) & named(Y5) & (![Y6 : obj] : (p_s(Y6, X4) => (~(((Y6 = i_b)))))) & (![Y7 : obj] : (p_s(Y7, Y5) => (~(((Y7 = i_b)))))) & named(Z8) & p_r(X4, Z8) & p_r(Y5, Z8) & dp_d(X4, W9) & dp_d(Y5, W9)) => (X4 = Y5)))).
tff(ax_4, axiom, (![X10 : obj, Y11 : obj, Z20 : obj, W21 : dat] : ((named(X10) & named(Y11) & (![Y12 : obj, Y13 : obj] : ((p_r(Y12, X10) & (?[Y14 : obj] : (p_r(Y14, Y12) & $false)) & p_r(Y13, X10) & (?[Y15 : obj] : (p_r(Y15, Y13) & $false))) => ((Y12 = Y13)))) & (![Y16 : obj, Y17 : obj] : ((p_r(Y16, Y11) & (?[Y18 : obj] : (p_r(Y18, Y16) & $false)) & p_r(Y17, Y11) & (?[Y19 : obj] : (p_r(Y19, Y17) & $false))) => ((Y16 = Y17)))) & named(Z20) & $true & $true & dp_d(X10, W21) & dp_d(Y11, W21)) => (X10 = Y11)))).
tff(ax_5, axiom, (![X22 : obj, Y23 : obj, Z30 : obj, W31 : dat] : ((named(X22) & named(Y23) & (?[Y24 : obj] : (p_s(X22, Y24) & (?[V25 : dat, V26 : dat] : ($false & dt_string(V25) & $false & dt_string(V26) & (V25 != V26))))) & (?[Y27 : obj] : (p_s(Y23, Y27) & (?[V28 : dat, V29 : dat] : ($false & dt_string(V28) & $false & dt_string(V29) & (V28 != V29))))) & named(Z30) & $true & $true & dp_d(X22, W31) & dp_d(Y23, W31)) => (X22 = Y23)))).
tff(ax_6, axiom, ~(p_r(i_a, i_a))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
