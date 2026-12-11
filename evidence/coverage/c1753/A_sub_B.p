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
tff(ax_1, axiom, (![V1 : dat] : (dt_def_dt(V1) <=> (((V1 = lit_int_1)) | $true)))).
tff(ax_2, axiom, (![X2 : obj, Y3 : obj, Z22 : obj, W23 : dat] : ((named(X2) & named(Y3) & (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_r(X2, Y4) & (![Y7 : obj, Y8 : obj] : ((p_r(Y4, Y7) & $false & p_r(Y4, Y8) & $false) => ((Y7 = Y8)))) & p_r(X2, Y5) & (![Y9 : obj, Y10 : obj] : ((p_r(Y5, Y9) & $false & p_r(Y5, Y10) & $false) => ((Y9 = Y10)))) & p_r(X2, Y6) & (![Y11 : obj, Y12 : obj] : ((p_r(Y6, Y11) & $false & p_r(Y6, Y12) & $false) => ((Y11 = Y12))))) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6)))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y3, Y13) & (![Y16 : obj, Y17 : obj] : ((p_r(Y13, Y16) & $false & p_r(Y13, Y17) & $false) => ((Y16 = Y17)))) & p_r(Y3, Y14) & (![Y18 : obj, Y19 : obj] : ((p_r(Y14, Y18) & $false & p_r(Y14, Y19) & $false) => ((Y18 = Y19)))) & p_r(Y3, Y15) & (![Y20 : obj, Y21 : obj] : ((p_r(Y15, Y20) & $false & p_r(Y15, Y21) & $false) => ((Y20 = Y21))))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))) & named(Z22) & p_r(X2, Z22) & p_r(Y3, Z22) & dp_d(X2, W23) & dp_d(Y3, W23)) => (X2 = Y3)))).
tff(ax_3, axiom, (![X24 : obj, Y25 : obj, Z26 : obj] : ((named(X24) & named(Y25) & ($true & ((X24 = i_a))) & ($true & ((Y25 = i_a))) & named(Z26) & p_s(Z26, X24) & p_s(Z26, Y25)) => (X24 = Y25)))).
tff(ax_4, axiom, (![Y27 : obj, Y28 : obj] : ((p_s(Y27, i_a) & (![V29 : dat] : (dp_d(Y27, V29) => (dt_integer(V29) & dt_int_ge1(V29)))) & p_s(Y28, i_a) & (![V30 : dat] : (dp_d(Y28, V30) => (dt_integer(V30) & dt_int_ge1(V30))))) => ((Y27 = Y28))))).
tff(ax_5, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
