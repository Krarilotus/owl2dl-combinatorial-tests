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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => (p_r(i_b, X1) | $true)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => ($true & ((Y4 = i_b)))))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : ($false => (?[Y7 : obj, Y8 : obj] : (p_s(X5, Y7) & (~(c_B(Y7))) & p_s(X5, Y8) & (~(c_B(Y8))) & (Y7 != Y8)))))).
tff(ax_4, axiom, (![V9 : dat] : (dt_def_dt(V9) <=> (~((dt_integer(V9) & dt_int_ge1(V9))))))).
tff(ax_5, axiom, (![X10 : obj, Y11 : obj, Z28 : obj] : ((named(X10) & named(Y11) & (![Y12 : obj, Y13 : obj] : ((p_r(X10, Y12) & ((?[V14 : dat] : (dp_d(Y12, V14) & (dt_integer(V14) & dt_int_le0(V14)))) & (![V15 : dat, V16 : dat] : ((dp_d(Y12, V15) & (dt_integer(V15) & dt_int_le0(V15)) & dp_d(Y12, V16) & (dt_integer(V16) & dt_int_le0(V16))) => ((V15 = V16))))) & p_r(X10, Y13) & ((?[V17 : dat] : (dp_d(Y13, V17) & (dt_integer(V17) & dt_int_le0(V17)))) & (![V18 : dat, V19 : dat] : ((dp_d(Y13, V18) & (dt_integer(V18) & dt_int_le0(V18)) & dp_d(Y13, V19) & (dt_integer(V19) & dt_int_le0(V19))) => ((V18 = V19)))))) => ((Y12 = Y13)))) & (![Y20 : obj, Y21 : obj] : ((p_r(Y11, Y20) & ((?[V22 : dat] : (dp_d(Y20, V22) & (dt_integer(V22) & dt_int_le0(V22)))) & (![V23 : dat, V24 : dat] : ((dp_d(Y20, V23) & (dt_integer(V23) & dt_int_le0(V23)) & dp_d(Y20, V24) & (dt_integer(V24) & dt_int_le0(V24))) => ((V23 = V24))))) & p_r(Y11, Y21) & ((?[V25 : dat] : (dp_d(Y21, V25) & (dt_integer(V25) & dt_int_le0(V25)))) & (![V26 : dat, V27 : dat] : ((dp_d(Y21, V26) & (dt_integer(V26) & dt_int_le0(V26)) & dp_d(Y21, V27) & (dt_integer(V27) & dt_int_le0(V27))) => ((V26 = V27)))))) => ((Y20 = Y21)))) & named(Z28) & p_r(Z28, X10) & p_r(Z28, Y11)) => (X10 = Y11)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
