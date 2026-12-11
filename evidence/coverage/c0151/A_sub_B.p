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
tff(ax_1, axiom, (![X1 : obj, V2 : dat] : ~(dp_d(X1, V2) & $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Z13 : obj] : ((named(X3) & named(Y4) & (?[Y5 : obj] : (p_s(X3, Y5) & ((?[Y6 : obj] : (p_r(Y5, Y6) & ((Y6 = i_a)))) & (![Y7 : obj, Y8 : obj] : ((p_r(Y5, Y7) & ((Y7 = i_a)) & p_r(Y5, Y8) & ((Y8 = i_a))) => ((Y7 = Y8))))))) & (?[Y9 : obj] : (p_s(Y4, Y9) & ((?[Y10 : obj] : (p_r(Y9, Y10) & ((Y10 = i_a)))) & (![Y11 : obj, Y12 : obj] : ((p_r(Y9, Y11) & ((Y11 = i_a)) & p_r(Y9, Y12) & ((Y12 = i_a))) => ((Y11 = Y12))))))) & named(Z13) & p_s(X3, Z13) & p_s(Y4, Z13)) => (X3 = Y4)))).
tff(ax_3, axiom, (![X14 : obj, Y15 : obj, W16 : dat] : ((named(X14) & named(Y15) & $true & $true & dp_d(X14, W16) & dp_d(Y15, W16)) => (X14 = Y15)))).
tff(ax_4, axiom, (?[Y17 : obj, Y18 : obj] : (p_r(i_b, Y17) & ($true & (![Y19 : obj] : ~(p_s(Y19, Y17) & $false))) & p_r(i_b, Y18) & ($true & (![Y20 : obj] : ~(p_s(Y20, Y18) & $false))) & (Y17 != Y18)))).
tff(ax_5, axiom, (![Y21 : obj, Y22 : obj] : ((p_s(i_b, Y21) & (![V23 : dat, V24 : dat, V25 : dat] : ((dp_d(Y21, V23) & (dt_integer(V23) & dt_int_le0(V23)) & dp_d(Y21, V24) & (dt_integer(V24) & dt_int_le0(V24)) & dp_d(Y21, V25) & (dt_integer(V25) & dt_int_le0(V25))) => ((V23 = V24) | (V23 = V25) | (V24 = V25)))) & p_s(i_b, Y22) & (![V26 : dat, V27 : dat, V28 : dat] : ((dp_d(Y22, V26) & (dt_integer(V26) & dt_int_le0(V26)) & dp_d(Y22, V27) & (dt_integer(V27) & dt_int_le0(V27)) & dp_d(Y22, V28) & (dt_integer(V28) & dt_int_le0(V28))) => ((V26 = V27) | (V26 = V28) | (V27 = V28))))) => ((Y21 = Y22))))).
tff(ax_6, axiom, p_r(i_b, i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
