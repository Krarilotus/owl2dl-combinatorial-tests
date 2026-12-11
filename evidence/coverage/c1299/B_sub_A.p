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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Y5 : obj] : ((p_r(Y4, X3) & p_r(Y5, X3)) => (Y4 = Y5)))).
tff(ax_3, axiom, (![V6 : dat] : (dt_def_dt(V6) <=> ((dt_integer(V6) & dt_int_le0(V6)) | (dt_integer(V6) & dt_int_ge1(V6)))))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z17 : obj] : ((named(X7) & named(Y8) & ($true & (![Y9 : obj] : ~(p_s(Y9, X7) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_s(Y9, Y10) & p_s(Y10, i_b) & p_s(Y9, Y11) & p_s(Y11, i_b) & p_s(Y9, Y12) & p_s(Y12, i_b)) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))))) & ($true & (![Y13 : obj] : ~(p_s(Y13, Y8) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y13, Y14) & p_s(Y14, i_b) & p_s(Y13, Y15) & p_s(Y15, i_b) & p_s(Y13, Y16) & p_s(Y16, i_b)) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))))) & named(Z17) & p_s(X7, Z17) & p_s(Y8, Z17)) => (X7 = Y8)))).
tff(ax_5, axiom, (![X18 : obj, Y19 : obj, Z30 : obj, W31 : dat] : ((named(X18) & named(Y19) & ((?[V20 : dat, V21 : dat] : ($false & (~(((V20 = lit_int_0)))) & $false & (~(((V21 = lit_int_0)))) & (V20 != V21))) & (![V22 : dat, V23 : dat, V24 : dat] : (($false & (~(((V22 = lit_int_0)))) & $false & (~(((V23 = lit_int_0)))) & $false & (~(((V24 = lit_int_0))))) => ((V22 = V23) | (V22 = V24) | (V23 = V24))))) & ((?[V25 : dat, V26 : dat] : ($false & (~(((V25 = lit_int_0)))) & $false & (~(((V26 = lit_int_0)))) & (V25 != V26))) & (![V27 : dat, V28 : dat, V29 : dat] : (($false & (~(((V27 = lit_int_0)))) & $false & (~(((V28 = lit_int_0)))) & $false & (~(((V29 = lit_int_0))))) => ((V27 = V28) | (V27 = V29) | (V28 = V29))))) & named(Z30) & p_s(X18, Z30) & p_s(Y19, Z30) & dp_d(X18, W31) & dp_d(Y19, W31)) => (X18 = Y19)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
