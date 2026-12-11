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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (((?[Y2 : obj] : (p_r(X1, Y2) & dp_d(Y2, lit_int_1))) & (![Y3 : obj, Y4 : obj] : ((p_r(X1, Y3) & dp_d(Y3, lit_int_1) & p_r(X1, Y4) & dp_d(Y4, lit_int_1)) => ((Y3 = Y4))))) | p_r(i_a, X1))))).
tff(ax_2, axiom, (![X5 : obj] : ~(((?[Y6 : obj] : (p_r(X5, Y6) & dp_d(Y6, lit_int_1))) & (![Y7 : obj, Y8 : obj] : ((p_r(X5, Y7) & dp_d(Y7, lit_int_1) & p_r(X5, Y8) & dp_d(Y8, lit_int_1)) => ((Y7 = Y8))))) & p_r(i_a, X5)))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : (p_r(Y10, X9) => ($true & (![Y11 : obj] : ~(p_s(Y11, Y10) & (![Y12 : obj] : ($true => c_A(Y12))))))))).
tff(ax_4, axiom, (![X13 : obj, V14 : dat] : (dp_d(X13, V14) <=> $false))).
tff(ax_5, axiom, (![X15 : obj, Y16 : obj, Z29 : obj] : ((named(X15) & named(Y16) & (![Y17 : obj] : (p_s(X15, Y17) => ((?[V18 : dat, V19 : dat] : ($false & ((V18 = lit_int_1)) & $false & ((V19 = lit_int_1)) & (V18 != V19))) & (![V20 : dat, V21 : dat, V22 : dat] : (($false & ((V20 = lit_int_1)) & $false & ((V21 = lit_int_1)) & $false & ((V22 = lit_int_1))) => ((V20 = V21) | (V20 = V22) | (V21 = V22))))))) & (![Y23 : obj] : (p_s(Y16, Y23) => ((?[V24 : dat, V25 : dat] : ($false & ((V24 = lit_int_1)) & $false & ((V25 = lit_int_1)) & (V24 != V25))) & (![V26 : dat, V27 : dat, V28 : dat] : (($false & ((V26 = lit_int_1)) & $false & ((V27 = lit_int_1)) & $false & ((V28 = lit_int_1))) => ((V26 = V27) | (V26 = V28) | (V27 = V28))))))) & named(Z29) & p_s(Z29, X15) & p_s(Z29, Y16)) => (X15 = Y16)))).
tff(ax_6, axiom, p_r(i_a, i_b)).
tff(ax_7, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
