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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (p_s(i_a, X1) | (?[Y2 : obj] : ($true & p_r(Y2, Y2))))))).
tff(ax_2, axiom, (![X3 : obj] : ~(p_s(i_a, X3) & (?[Y4 : obj] : ($true & p_r(Y4, Y4)))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ($false => (p_s(X5, X5) | ((X5 = i_a) | (X5 = i_b)))))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z17 : obj, W18 : dat] : ((named(X7) & named(Y8) & (![Y9 : obj, Y10 : obj] : ((p_r(X7, Y9) & (?[Y11 : obj] : (p_r(Y11, Y9) & $false)) & p_r(X7, Y10) & (?[Y12 : obj] : (p_r(Y12, Y10) & $false))) => ((Y9 = Y10)))) & (![Y13 : obj, Y14 : obj] : ((p_r(Y8, Y13) & (?[Y15 : obj] : (p_r(Y15, Y13) & $false)) & p_r(Y8, Y14) & (?[Y16 : obj] : (p_r(Y16, Y14) & $false))) => ((Y13 = Y14)))) & named(Z17) & p_s(Z17, X7) & p_s(Z17, Y8) & dp_d(X7, W18) & dp_d(Y8, W18)) => (X7 = Y8)))).
tff(ax_5, axiom, (![X19 : obj, Y20 : obj, Z27 : obj, W28 : dat] : ((named(X19) & named(Y20) & (~(((?[V21 : dat] : (dp_d(X19, V21) & ((V21 = lit_int_0) | (V21 = lit_int_1)))) & (![V22 : dat, V23 : dat] : ((dp_d(X19, V22) & ((V22 = lit_int_0) | (V22 = lit_int_1)) & dp_d(X19, V23) & ((V23 = lit_int_0) | (V23 = lit_int_1))) => ((V22 = V23))))))) & (~(((?[V24 : dat] : (dp_d(Y20, V24) & ((V24 = lit_int_0) | (V24 = lit_int_1)))) & (![V25 : dat, V26 : dat] : ((dp_d(Y20, V25) & ((V25 = lit_int_0) | (V25 = lit_int_1)) & dp_d(Y20, V26) & ((V26 = lit_int_0) | (V26 = lit_int_1))) => ((V25 = V26))))))) & named(Z27) & p_r(Z27, X19) & p_r(Z27, Y20) & dp_d(X19, W28) & dp_d(Y20, W28)) => (X19 = Y20)))).
tff(ax_6, axiom, p_s(i_b, i_a)).
tff(ax_7, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
