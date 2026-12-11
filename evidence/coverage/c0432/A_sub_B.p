% Question: A_sub_B
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) <=> p_s(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($false => (![Y5 : obj] : (p_s(Y5, X3) => (![Y6 : obj] : ~(p_s(Y5, Y6) & p_s(i_a, Y6)))))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : ($false => (![Y9 : obj] : (p_s(Y9, Y8) => ((?[Y10 : obj, Y11 : obj] : (p_r(Y10, Y9) & p_r(Y10, Y10) & p_r(Y11, Y9) & p_r(Y11, Y11) & (Y10 != Y11))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y12, Y9) & p_r(Y12, Y12) & p_r(Y13, Y9) & p_r(Y13, Y13) & p_r(Y14, Y9) & p_r(Y14, Y14)) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))))))))).
tff(ax_4, axiom, (![X15 : obj] : $true)).
tff(ax_5, axiom, (![V16 : dat] : (dt_def_dt(V16) <=> (((V16 = lit_int_0) | (V16 = lit_int_1)) | dt_string(V16))))).
tff(ax_6, axiom, (![X17 : obj, Y18 : obj, Z29 : obj] : ((named(X17) & named(Y18) & (~(((?[Y19 : obj, Y20 : obj] : (p_s(X17, Y19) & p_r(Y19, i_b) & p_s(X17, Y20) & p_r(Y20, i_b) & (Y19 != Y20))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(X17, Y21) & p_r(Y21, i_b) & p_s(X17, Y22) & p_r(Y22, i_b) & p_s(X17, Y23) & p_r(Y23, i_b)) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))))) & (~(((?[Y24 : obj, Y25 : obj] : (p_s(Y18, Y24) & p_r(Y24, i_b) & p_s(Y18, Y25) & p_r(Y25, i_b) & (Y24 != Y25))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_s(Y18, Y26) & p_r(Y26, i_b) & p_s(Y18, Y27) & p_r(Y27, i_b) & p_s(Y18, Y28) & p_r(Y28, i_b)) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))))) & named(Z29) & p_s(X17, Z29) & p_s(Y18, Z29)) => (X17 = Y18)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
