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
tff(ax_1, axiom, (![X1 : obj] : (((?[Y2 : obj] : (p_s(Y2, X1) & c_A(Y2))) & (![Y3 : obj, Y4 : obj] : ((p_s(Y3, X1) & c_A(Y3) & p_s(Y4, X1) & c_A(Y4)) => ((Y3 = Y4))))) => ((X1 = i_a) | (X1 = i_b))))).
tff(ax_2, axiom, (![X5 : obj] : ~(((?[V6 : dat] : ($false & $true)) & (![V7 : dat, V8 : dat] : (($false & $true & $false & $true) => ((V7 = V8))))) & dp_d(X5, lit_int_1)))).
tff(ax_3, axiom, (![X9 : obj] : (c_B(X9) <=> ($false | (?[Y10 : obj, Y11 : obj] : (p_s(X9, Y10) & ((Y10 = i_a)) & p_s(X9, Y11) & ((Y11 = i_a)) & (Y10 != Y11))))))).
tff(ax_4, axiom, (![X12 : obj] : ~($false & (?[Y13 : obj, Y14 : obj] : (p_s(X12, Y13) & ((Y13 = i_a)) & p_s(X12, Y14) & ((Y14 = i_a)) & (Y13 != Y14)))))).
tff(ax_5, axiom, (![X15 : obj, V16 : dat] : ($false => (?[Y17 : obj] : ($false & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(Y17, Y18) & $false & p_s(Y17, Y19) & $false & p_s(Y17, Y20) & $false) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))))))).
tff(ax_6, axiom, (![V21 : dat] : (dt_def_dt(V21) <=> (((V21 = lit_int_0)) | (dt_integer(V21) & dt_int_le0(V21)))))).
tff(ax_7, axiom, (![X22 : obj, Y23 : obj, Z32 : obj, W33 : dat] : ((named(X22) & named(Y23) & (?[Y24 : obj, Y25 : obj] : (p_s(X22, Y24) & (?[V26 : dat] : ($false & dt_string(V26))) & p_s(X22, Y25) & (?[V27 : dat] : ($false & dt_string(V27))) & (Y24 != Y25))) & (?[Y28 : obj, Y29 : obj] : (p_s(Y23, Y28) & (?[V30 : dat] : ($false & dt_string(V30))) & p_s(Y23, Y29) & (?[V31 : dat] : ($false & dt_string(V31))) & (Y28 != Y29))) & named(Z32) & p_s(X22, Z32) & p_s(Y23, Z32) & dp_d(X22, W33) & dp_d(Y23, W33)) => (X22 = Y23)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
