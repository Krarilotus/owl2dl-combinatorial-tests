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
tff(ax_1, axiom, (![X1 : obj] : (p_s(X1, X1) => ($true & (![V2 : dat] : ~($false & dt_string(V2))))))).
tff(ax_2, axiom, (![X3 : obj] : ~($true & p_s(i_b, X3)))).
tff(ax_3, axiom, (![X4 : obj, V5 : dat] : (dp_d(X4, V5) => (![Y6 : obj] : ~(p_r(Y6, X4) & (~(((Y6 = i_a) | (Y6 = i_b))))))))).
tff(ax_4, axiom, (![X7 : obj, V8 : dat] : (dp_d(X7, V8) => ((?[Y9 : obj, Y10 : obj] : (p_s(Y9, X7) & (?[V11 : dat] : ($false & (dt_integer(V11) & dt_int_le0(V11)))) & p_s(Y10, X7) & (?[V12 : dat] : ($false & (dt_integer(V12) & dt_int_le0(V12)))) & (Y9 != Y10))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y13, X7) & (?[V16 : dat] : ($false & (dt_integer(V16) & dt_int_le0(V16)))) & p_s(Y14, X7) & (?[V17 : dat] : ($false & (dt_integer(V17) & dt_int_le0(V17)))) & p_s(Y15, X7) & (?[V18 : dat] : ($false & (dt_integer(V18) & dt_int_le0(V18))))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))))))).
tff(ax_5, axiom, (![X19 : obj, V20 : dat, V21 : dat] : (($false & $false) => (V20 = V21)))).
tff(ax_6, axiom, (![X22 : obj, Y23 : obj, Z30 : obj, W31 : dat] : ((named(X22) & named(Y23) & (?[Y24 : obj] : (p_s(X22, Y24) & (![Y25 : obj, Y26 : obj] : ((p_s(Y24, Y25) & $false & p_s(Y24, Y26) & $false) => ((Y25 = Y26)))))) & (?[Y27 : obj] : (p_s(Y23, Y27) & (![Y28 : obj, Y29 : obj] : ((p_s(Y27, Y28) & $false & p_s(Y27, Y29) & $false) => ((Y28 = Y29)))))) & named(Z30) & p_s(Z30, X22) & p_s(Z30, Y23) & dp_d(X22, W31) & dp_d(Y23, W31)) => (X22 = Y23)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
