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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (?[Y3 : obj] : (p_s(X1, Y3) & (?[V4 : dat] : (dp_d(Y3, V4) & ((V4 = lit_int_0) | (V4 = lit_int_1))))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_s(Y6, X5) => (?[Y7 : obj, Y8 : obj] : (p_r(Y6, Y7) & ((?[V9 : dat, V10 : dat] : (dp_d(Y7, V9) & (dt_integer(V9) & dt_int_le0(V9)) & dp_d(Y7, V10) & (dt_integer(V10) & dt_int_le0(V10)) & (V9 != V10))) & (![V11 : dat, V12 : dat, V13 : dat] : ((dp_d(Y7, V11) & (dt_integer(V11) & dt_int_le0(V11)) & dp_d(Y7, V12) & (dt_integer(V12) & dt_int_le0(V12)) & dp_d(Y7, V13) & (dt_integer(V13) & dt_int_le0(V13))) => ((V11 = V12) | (V11 = V13) | (V12 = V13))))) & p_r(Y6, Y8) & ((?[V14 : dat, V15 : dat] : (dp_d(Y8, V14) & (dt_integer(V14) & dt_int_le0(V14)) & dp_d(Y8, V15) & (dt_integer(V15) & dt_int_le0(V15)) & (V14 != V15))) & (![V16 : dat, V17 : dat, V18 : dat] : ((dp_d(Y8, V16) & (dt_integer(V16) & dt_int_le0(V16)) & dp_d(Y8, V17) & (dt_integer(V17) & dt_int_le0(V17)) & dp_d(Y8, V18) & (dt_integer(V18) & dt_int_le0(V18))) => ((V16 = V17) | (V16 = V18) | (V17 = V18))))) & (Y7 != Y8)))))).
tff(ax_3, axiom, (![X19 : obj, V20 : dat] : (dp_d(X19, V20) => $true))).
tff(ax_4, axiom, (![X21 : obj, V22 : dat] : ($false => (((V22 = lit_int_0) | (V22 = lit_int_1)) | (dt_integer(V22) & dt_int_le0(V22)))))).
tff(ax_5, axiom, (![X23 : obj, Y24 : obj, Z25 : obj, W26 : dat] : ((named(X23) & named(Y24) & ($true | $true) & ($true | $true) & named(Z25) & $true & $true & dp_d(X23, W26) & dp_d(Y24, W26)) => (X23 = Y24)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
