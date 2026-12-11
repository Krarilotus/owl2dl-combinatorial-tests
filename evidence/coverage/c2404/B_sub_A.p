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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false <=> $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) => ((?[Y5 : obj, Y6 : obj] : (p_s(Y5, X3) & c_A(Y5) & p_s(Y6, X3) & c_A(Y6) & (Y5 != Y6))) & (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_s(Y7, X3) & c_A(Y7) & p_s(Y8, X3) & c_A(Y8) & p_s(Y9, X3) & c_A(Y9)) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))))))).
tff(ax_3, axiom, (![X10 : obj, Y11 : obj] : (p_s(X10, Y11) => (![Y12 : obj] : (p_r(Y12, X10) => (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y13, Y12) & ((Y13 = i_a) | (Y13 = i_b)) & p_r(Y14, Y12) & ((Y14 = i_a) | (Y14 = i_b)) & p_r(Y15, Y12) & ((Y15 = i_a) | (Y15 = i_b))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))))))).
tff(ax_4, axiom, (![V16 : dat] : (dt_def_dt(V16) <=> ((dt_integer(V16) & dt_int_ge1(V16)) | dt_integer(V16))))).
tff(ax_5, axiom, (![X17 : obj, Y18 : obj, Z27 : obj, W28 : dat] : ((named(X17) & named(Y18) & (?[Y19 : obj] : (p_s(X17, Y19) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y20, Y19) & p_s(Y20, Y20) & p_r(Y21, Y19) & p_s(Y21, Y21) & p_r(Y22, Y19) & p_s(Y22, Y22)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))))) & (?[Y23 : obj] : (p_s(Y18, Y23) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y24, Y23) & p_s(Y24, Y24) & p_r(Y25, Y23) & p_s(Y25, Y25) & p_r(Y26, Y23) & p_s(Y26, Y26)) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))))) & named(Z27) & p_s(Z27, X17) & p_s(Z27, Y18) & dp_d(X17, W28) & dp_d(Y18, W28)) => (X17 = Y18)))).
tff(ax_6, axiom, ~(p_s(i_b, i_a))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
