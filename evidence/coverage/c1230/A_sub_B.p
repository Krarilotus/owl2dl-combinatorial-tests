% Question: A_sub_B
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> ((?[V2 : dat, V3 : dat] : ($false & (dt_integer(V2) & dt_int_le0(V2)) & $false & (dt_integer(V3) & dt_int_le0(V3)) & (V2 != V3))) | p_r(i_a, X1))))).
tff(ax_2, axiom, (![X4 : obj] : ~((?[V5 : dat, V6 : dat] : ($false & (dt_integer(V5) & dt_int_le0(V5)) & $false & (dt_integer(V6) & dt_int_le0(V6)) & (V5 != V6))) & p_r(i_a, X4)))).
tff(ax_3, axiom, (![X7 : obj, X8 : obj, X9 : obj] : ((p_s(X8, X7) & p_r(X8, X9)) => $true))).
tff(ax_4, axiom, (![X10 : obj, Y11 : obj] : (p_s(X10, Y11) => $true))).
tff(ax_5, axiom, (![X12 : obj, Y13 : obj] : (p_s(X12, Y13) => (![Y14 : obj, Y15 : obj] : ((p_s(Y14, Y13) & ((?[V16 : dat, V17 : dat] : (dp_d(Y14, V16) & ((V16 = lit_int_1)) & dp_d(Y14, V17) & ((V17 = lit_int_1)) & (V16 != V17))) & (![V18 : dat, V19 : dat, V20 : dat] : ((dp_d(Y14, V18) & ((V18 = lit_int_1)) & dp_d(Y14, V19) & ((V19 = lit_int_1)) & dp_d(Y14, V20) & ((V20 = lit_int_1))) => ((V18 = V19) | (V18 = V20) | (V19 = V20))))) & p_s(Y15, Y13) & ((?[V21 : dat, V22 : dat] : (dp_d(Y15, V21) & ((V21 = lit_int_1)) & dp_d(Y15, V22) & ((V22 = lit_int_1)) & (V21 != V22))) & (![V23 : dat, V24 : dat, V25 : dat] : ((dp_d(Y15, V23) & ((V23 = lit_int_1)) & dp_d(Y15, V24) & ((V24 = lit_int_1)) & dp_d(Y15, V25) & ((V25 = lit_int_1))) => ((V23 = V24) | (V23 = V25) | (V24 = V25)))))) => ((Y14 = Y15))))))).
tff(ax_6, axiom, (![X26 : obj, Y27 : obj] : (p_s(Y27, X26) => (p_r(Y27, Y27) & $false)))).
tff(ax_7, axiom, (![X28 : obj, Y29 : obj, Z30 : obj] : (($false & $false) => $false))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
