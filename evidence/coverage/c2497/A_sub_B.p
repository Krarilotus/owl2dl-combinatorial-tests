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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true <=> p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => (?[Y5 : obj] : (p_s(Y4, Y5) & (![V6 : dat, V7 : dat, V8 : dat] : (($false & $true & $false & $true & $false & $true) => ((V6 = V7) | (V6 = V8) | (V7 = V8))))))))).
tff(ax_3, axiom, (![X9 : obj] : p_s(X9, X9))).
tff(ax_4, axiom, (![X10 : obj, V11 : dat] : ~(dp_d(X10, V11) & $false))).
tff(ax_5, axiom, (![X12 : obj, Y13 : obj, Z32 : obj] : ((named(X12) & named(Y13) & ((?[Y14 : obj] : (p_s(X12, Y14) & (![V15 : dat, V16 : dat] : ((dp_d(Y14, V15) & (dt_integer(V15) & dt_int_ge1(V15)) & dp_d(Y14, V16) & (dt_integer(V16) & dt_int_ge1(V16))) => ((V15 = V16)))))) & (![Y17 : obj, Y18 : obj] : ((p_s(X12, Y17) & (![V19 : dat, V20 : dat] : ((dp_d(Y17, V19) & (dt_integer(V19) & dt_int_ge1(V19)) & dp_d(Y17, V20) & (dt_integer(V20) & dt_int_ge1(V20))) => ((V19 = V20)))) & p_s(X12, Y18) & (![V21 : dat, V22 : dat] : ((dp_d(Y18, V21) & (dt_integer(V21) & dt_int_ge1(V21)) & dp_d(Y18, V22) & (dt_integer(V22) & dt_int_ge1(V22))) => ((V21 = V22))))) => ((Y17 = Y18))))) & ((?[Y23 : obj] : (p_s(Y13, Y23) & (![V24 : dat, V25 : dat] : ((dp_d(Y23, V24) & (dt_integer(V24) & dt_int_ge1(V24)) & dp_d(Y23, V25) & (dt_integer(V25) & dt_int_ge1(V25))) => ((V24 = V25)))))) & (![Y26 : obj, Y27 : obj] : ((p_s(Y13, Y26) & (![V28 : dat, V29 : dat] : ((dp_d(Y26, V28) & (dt_integer(V28) & dt_int_ge1(V28)) & dp_d(Y26, V29) & (dt_integer(V29) & dt_int_ge1(V29))) => ((V28 = V29)))) & p_s(Y13, Y27) & (![V30 : dat, V31 : dat] : ((dp_d(Y27, V30) & (dt_integer(V30) & dt_int_ge1(V30)) & dp_d(Y27, V31) & (dt_integer(V31) & dt_int_ge1(V31))) => ((V30 = V31))))) => ((Y26 = Y27))))) & named(Z32) & p_r(X12, Z32) & p_r(Y13, Z32)) => (X12 = Y13)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
