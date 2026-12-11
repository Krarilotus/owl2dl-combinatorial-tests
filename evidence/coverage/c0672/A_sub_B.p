% Question: A_sub_B
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj] : ~($true & $false))).
tff(ax_2, axiom, (![X2 : obj, Y3 : obj] : (p_r(X2, Y3) => (?[Y4 : obj, Y5 : obj] : (p_s(Y4, X2) & ($true & (![Y6 : obj] : ~(p_s(Y4, Y6) & p_s(i_a, Y6)))) & p_s(Y5, X2) & ($true & (![Y7 : obj] : ~(p_s(Y5, Y7) & p_s(i_a, Y7)))) & (Y4 != Y5)))))).
tff(ax_3, axiom, (![X8 : obj, Y9 : obj] : (p_r(X8, Y9) => (![Y10 : obj, Y11 : obj] : ((p_s(Y10, X8) & (![V12 : dat] : (dp_d(Y10, V12) => (dt_integer(V12) & dt_int_le0(V12)))) & p_s(Y11, X8) & (![V13 : dat] : (dp_d(Y11, V13) => (dt_integer(V13) & dt_int_le0(V13))))) => ((Y10 = Y11))))))).
tff(ax_4, axiom, (![X14 : obj, Y15 : obj] : (p_r(Y15, X14) => (?[Y16 : obj, Y17 : obj] : (p_r(Y16, X14) & ((?[Y18 : obj, Y19 : obj] : (p_r(Y18, Y16) & p_r(i_b, Y18) & p_r(Y19, Y16) & p_r(i_b, Y19) & (Y18 != Y19))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y20, Y16) & p_r(i_b, Y20) & p_r(Y21, Y16) & p_r(i_b, Y21) & p_r(Y22, Y16) & p_r(i_b, Y22)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) & p_r(Y17, X14) & ((?[Y23 : obj, Y24 : obj] : (p_r(Y23, Y17) & p_r(i_b, Y23) & p_r(Y24, Y17) & p_r(i_b, Y24) & (Y23 != Y24))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y25, Y17) & p_r(i_b, Y25) & p_r(Y26, Y17) & p_r(i_b, Y26) & p_r(Y27, Y17) & p_r(i_b, Y27)) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) & (Y16 != Y17)))))).
tff(ax_5, axiom, (![X28 : obj] : p_r(X28, X28))).
tff(ax_6, axiom, (![X29 : obj, V30 : dat, V31 : dat] : ((dp_d(X29, V30) & dp_d(X29, V31)) => (V30 = V31)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
