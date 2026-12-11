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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ~(p_r(Y4, X3) & p_s(Y4, X3)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_s(X5, Y6) => ((?[Y7 : obj] : (p_s(Y6, Y7) & (?[Y8 : obj] : (p_s(Y8, Y7) & ((Y8 = i_a) | (Y8 = i_b)))))) & (![Y9 : obj, Y10 : obj] : ((p_s(Y6, Y9) & (?[Y11 : obj] : (p_s(Y11, Y9) & ((Y11 = i_a) | (Y11 = i_b)))) & p_s(Y6, Y10) & (?[Y12 : obj] : (p_s(Y12, Y10) & ((Y12 = i_a) | (Y12 = i_b))))) => ((Y9 = Y10)))))))).
tff(ax_4, axiom, (![X13 : obj, Y14 : obj, Z21 : obj, W22 : dat] : ((named(X13) & named(Y14) & (![Y15 : obj] : ~(p_r(X13, Y15) & (![Y16 : obj, Y17 : obj] : ((p_r(Y15, Y16) & ((Y16 = i_b)) & p_r(Y15, Y17) & ((Y17 = i_b))) => ((Y16 = Y17)))))) & (![Y18 : obj] : ~(p_r(Y14, Y18) & (![Y19 : obj, Y20 : obj] : ((p_r(Y18, Y19) & ((Y19 = i_b)) & p_r(Y18, Y20) & ((Y20 = i_b))) => ((Y19 = Y20)))))) & named(Z21) & p_s(X13, Z21) & p_s(Y14, Z21) & dp_d(X13, W22) & dp_d(Y14, W22)) => (X13 = Y14)))).
tff(ax_5, axiom, (![X23 : obj, Y24 : obj, Z25 : obj] : ((named(X23) & named(Y24) & $true & $true & named(Z25) & p_s(Z25, X23) & p_s(Z25, Y24)) => (X23 = Y24)))).
tff(ax_6, axiom, (![X26 : obj, Y27 : obj, Z30 : obj, W31 : dat] : ((named(X26) & named(Y27) & ($true & (![V28 : dat] : ~(dp_d(X26, V28) & (~(((V28 = lit_int_0) | (V28 = lit_int_1))))))) & ($true & (![V29 : dat] : ~(dp_d(Y27, V29) & (~(((V29 = lit_int_0) | (V29 = lit_int_1))))))) & named(Z30) & p_s(X26, Z30) & p_s(Y27, Z30) & dp_d(X26, W31) & dp_d(Y27, W31)) => (X26 = Y27)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
