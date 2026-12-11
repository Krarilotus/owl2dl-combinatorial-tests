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
tff(ax_1, axiom, (![X1 : obj, V2 : dat] : ($false => ((?[Y3 : obj] : (p_s(Y3, X1) & (?[Y4 : obj, Y5 : obj] : (p_s(Y4, Y3) & p_r(Y4, i_b) & p_s(Y5, Y3) & p_r(Y5, i_b) & (Y4 != Y5))))) & (![Y6 : obj, Y7 : obj] : ((p_s(Y6, X1) & (?[Y8 : obj, Y9 : obj] : (p_s(Y8, Y6) & p_r(Y8, i_b) & p_s(Y9, Y6) & p_r(Y9, i_b) & (Y8 != Y9))) & p_s(Y7, X1) & (?[Y10 : obj, Y11 : obj] : (p_s(Y10, Y7) & p_r(Y10, i_b) & p_s(Y11, Y7) & p_r(Y11, i_b) & (Y10 != Y11)))) => ((Y6 = Y7)))))))).
tff(ax_2, axiom, (![X12 : obj, Y13 : obj, Z26 : obj] : ((named(X12) & named(Y13) & ($true & (![Y14 : obj] : ~(p_s(X12, Y14) & ((?[Y15 : obj, Y16 : obj] : (p_r(Y14, Y15) & $false & p_r(Y14, Y16) & $false & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y14, Y17) & $false & p_r(Y14, Y18) & $false & p_r(Y14, Y19) & $false) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))))) & ($true & (![Y20 : obj] : ~(p_s(Y13, Y20) & ((?[Y21 : obj, Y22 : obj] : (p_r(Y20, Y21) & $false & p_r(Y20, Y22) & $false & (Y21 != Y22))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y20, Y23) & $false & p_r(Y20, Y24) & $false & p_r(Y20, Y25) & $false) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))))))) & named(Z26) & $true & $true) => (X12 = Y13)))).
tff(ax_3, axiom, (![X27 : obj, Y28 : obj, W31 : dat] : ((named(X27) & named(Y28) & (~((?[V29 : dat] : (dp_d(X27, V29) & $true)))) & (~((?[V30 : dat] : (dp_d(Y28, V30) & $true)))) & dp_d(X27, W31) & dp_d(Y28, W31)) => (X27 = Y28)))).
tff(ax_4, axiom, dp_d(i_b, lit_int_0)).
tff(ax_5, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
