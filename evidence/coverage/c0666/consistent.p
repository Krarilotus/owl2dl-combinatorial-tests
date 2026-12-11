% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ((~($false)) | $true)))).
tff(ax_2, axiom, (![X2 : obj] : ~((~($false)) & $true))).
tff(ax_3, axiom, (![X3 : obj, Y4 : obj] : ($false => ((?[Y5 : obj] : (p_s(Y4, Y5) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_r(Y6, Y5) & p_s(i_a, Y6) & p_r(Y7, Y5) & p_s(i_a, Y7) & p_r(Y8, Y5) & p_s(i_a, Y8)) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))))) & (![Y9 : obj, Y10 : obj] : ((p_s(Y4, Y9) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_r(Y11, Y9) & p_s(i_a, Y11) & p_r(Y12, Y9) & p_s(i_a, Y12) & p_r(Y13, Y9) & p_s(i_a, Y13)) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))) & p_s(Y4, Y10) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_r(Y14, Y10) & p_s(i_a, Y14) & p_r(Y15, Y10) & p_s(i_a, Y15) & p_r(Y16, Y10) & p_s(i_a, Y16)) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))) => ((Y9 = Y10)))))))).
tff(ax_4, axiom, (![X17 : obj] : ~(p_s(X17, X17)))).
tff(ax_5, axiom, (![X18 : obj, V19 : dat] : ($false => ($true & dt_string(V19))))).
tff(ax_6, axiom, (![X20 : obj, V21 : dat, V22 : dat] : ((dp_d(X20, V21) & dp_d(X20, V22)) => (V21 = V22)))).
tff(ax_7, axiom, (![X23 : obj, Y24 : obj, W29 : dat] : ((named(X23) & named(Y24) & ($true & (![Y25 : obj] : ~(p_r(Y25, X23) & (![Y26 : obj] : ~(p_r(Y26, Y25) & $false))))) & ($true & (![Y27 : obj] : ~(p_r(Y27, Y24) & (![Y28 : obj] : ~(p_r(Y28, Y27) & $false))))) & dp_d(X23, W29) & dp_d(Y24, W29)) => (X23 = Y24)))).
