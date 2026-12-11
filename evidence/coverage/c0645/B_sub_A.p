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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_r(X1, Y2) & p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($false => (![Y5 : obj] : ~(p_r(Y4, Y5) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_s(Y5, Y6) & $false & p_s(Y5, Y7) & $false & p_s(Y5, Y8) & $false) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8))))))))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj, Z11 : obj] : (($false & $false) => $false))).
tff(ax_4, axiom, (![X12 : obj, Y13 : obj, Z32 : obj, W33 : dat] : ((named(X12) & named(Y13) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y14, X12) & (![V17 : dat, V18 : dat] : (($false & dt_string(V17) & $false & dt_string(V18)) => ((V17 = V18)))) & p_s(Y15, X12) & (![V19 : dat, V20 : dat] : (($false & dt_string(V19) & $false & dt_string(V20)) => ((V19 = V20)))) & p_s(Y16, X12) & (![V21 : dat, V22 : dat] : (($false & dt_string(V21) & $false & dt_string(V22)) => ((V21 = V22))))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16)))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, Y13) & (![V26 : dat, V27 : dat] : (($false & dt_string(V26) & $false & dt_string(V27)) => ((V26 = V27)))) & p_s(Y24, Y13) & (![V28 : dat, V29 : dat] : (($false & dt_string(V28) & $false & dt_string(V29)) => ((V28 = V29)))) & p_s(Y25, Y13) & (![V30 : dat, V31 : dat] : (($false & dt_string(V30) & $false & dt_string(V31)) => ((V30 = V31))))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & named(Z32) & p_r(Z32, X12) & p_r(Z32, Y13) & dp_d(X12, W33) & dp_d(Y13, W33)) => (X12 = Y13)))).
tff(ax_5, axiom, (?[Y34 : obj] : (p_r(i_b, Y34) & (?[Y35 : obj] : (p_r(Y34, Y35) & ((Y35 = i_a) | (Y35 = i_b))))))).
tff(ax_6, axiom, $true).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
