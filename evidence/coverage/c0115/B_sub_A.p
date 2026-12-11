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
tff(ax_1, axiom, (![X1 : obj] : ((![V2 : dat, V3 : dat, V4 : dat] : ((dp_d(X1, V2) & ((V2 = lit_int_0) | (V2 = lit_int_1)) & dp_d(X1, V3) & ((V3 = lit_int_0) | (V3 = lit_int_1)) & dp_d(X1, V4) & ((V4 = lit_int_0) | (V4 = lit_int_1))) => ((V2 = V3) | (V2 = V4) | (V3 = V4)))) => p_r(i_b, X1)))).
tff(ax_2, axiom, (![X5 : obj] : ~(p_s(X5, i_a) & (?[Y6 : obj] : (p_s(Y6, X5) & p_s(i_b, Y6)))))).
tff(ax_3, axiom, (![X7 : obj, X8 : obj, X9 : obj] : (($true & $true) => p_r(X7, X9)))).
tff(ax_4, axiom, (![X10 : obj, Y11 : obj] : ($true => (![Y12 : obj, Y13 : obj] : ((p_s(Y12, Y11) & ((?[V14 : dat, V15 : dat] : (dp_d(Y12, V14) & dt_string(V14) & dp_d(Y12, V15) & dt_string(V15) & (V14 != V15))) & (![V16 : dat, V17 : dat, V18 : dat] : ((dp_d(Y12, V16) & dt_string(V16) & dp_d(Y12, V17) & dt_string(V17) & dp_d(Y12, V18) & dt_string(V18)) => ((V16 = V17) | (V16 = V18) | (V17 = V18))))) & p_s(Y13, Y11) & ((?[V19 : dat, V20 : dat] : (dp_d(Y13, V19) & dt_string(V19) & dp_d(Y13, V20) & dt_string(V20) & (V19 != V20))) & (![V21 : dat, V22 : dat, V23 : dat] : ((dp_d(Y13, V21) & dt_string(V21) & dp_d(Y13, V22) & dt_string(V22) & dp_d(Y13, V23) & dt_string(V23)) => ((V21 = V22) | (V21 = V23) | (V22 = V23)))))) => ((Y12 = Y13))))))).
tff(ax_5, axiom, (![X24 : obj, Y25 : obj] : (p_s(Y25, X24) => (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_s(Y25, Y26) & (?[V29 : dat] : (dp_d(Y26, V29) & (dt_integer(V29) & dt_int_ge1(V29)))) & p_s(Y25, Y27) & (?[V30 : dat] : (dp_d(Y27, V30) & (dt_integer(V30) & dt_int_ge1(V30)))) & p_s(Y25, Y28) & (?[V31 : dat] : (dp_d(Y28, V31) & (dt_integer(V31) & dt_int_ge1(V31))))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))))).
tff(ax_6, axiom, (![X32 : obj, Y33 : obj, Z38 : obj, W39 : dat] : ((named(X32) & named(Y33) & (~((?[Y34 : obj, Y35 : obj] : (p_s(Y34, X32) & $true & p_s(Y35, X32) & $true & (Y34 != Y35))))) & (~((?[Y36 : obj, Y37 : obj] : (p_s(Y36, Y33) & $true & p_s(Y37, Y33) & $true & (Y36 != Y37))))) & named(Z38) & p_r(Z38, X32) & p_r(Z38, Y33) & dp_d(X32, W39) & dp_d(Y33, W39)) => (X32 = Y33)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
