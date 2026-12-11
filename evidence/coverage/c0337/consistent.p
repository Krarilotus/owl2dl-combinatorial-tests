% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true <=> $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(Y4, X3) => ($true & (![Y5 : obj] : ~(p_r(X3, Y5) & (![Y6 : obj] : (p_r(Y5, Y6) => p_r(i_a, Y6))))))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) => ($true & (![Y9 : obj] : ~(p_s(Y8, Y9) & (?[Y10 : obj, Y11 : obj] : (p_s(Y9, Y10) & p_r(Y10, Y10) & p_s(Y9, Y11) & p_r(Y11, Y11) & (Y10 != Y11))))))))).
tff(ax_4, axiom, (![X12 : obj, Y13 : obj] : (p_r(Y13, X12) => ((?[Y14 : obj, Y15 : obj] : (p_s(Y14, Y13) & ((?[Y16 : obj] : (p_s(Y16, Y14) & p_r(Y16, Y16))) & (![Y17 : obj, Y18 : obj] : ((p_s(Y17, Y14) & p_r(Y17, Y17) & p_s(Y18, Y14) & p_r(Y18, Y18)) => ((Y17 = Y18))))) & p_s(Y15, Y13) & ((?[Y19 : obj] : (p_s(Y19, Y15) & p_r(Y19, Y19))) & (![Y20 : obj, Y21 : obj] : ((p_s(Y20, Y15) & p_r(Y20, Y20) & p_s(Y21, Y15) & p_r(Y21, Y21)) => ((Y20 = Y21))))) & (Y14 != Y15))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y22, Y13) & ((?[Y25 : obj] : (p_s(Y25, Y22) & p_r(Y25, Y25))) & (![Y26 : obj, Y27 : obj] : ((p_s(Y26, Y22) & p_r(Y26, Y26) & p_s(Y27, Y22) & p_r(Y27, Y27)) => ((Y26 = Y27))))) & p_s(Y23, Y13) & ((?[Y28 : obj] : (p_s(Y28, Y23) & p_r(Y28, Y28))) & (![Y29 : obj, Y30 : obj] : ((p_s(Y29, Y23) & p_r(Y29, Y29) & p_s(Y30, Y23) & p_r(Y30, Y30)) => ((Y29 = Y30))))) & p_s(Y24, Y13) & ((?[Y31 : obj] : (p_s(Y31, Y24) & p_r(Y31, Y31))) & (![Y32 : obj, Y33 : obj] : ((p_s(Y32, Y24) & p_r(Y32, Y32) & p_s(Y33, Y24) & p_r(Y33, Y33)) => ((Y32 = Y33)))))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))))))).
tff(ax_5, axiom, (![X34 : obj, Y35 : obj, Z36 : obj] : (($false & $false) => $false))).
tff(ax_6, axiom, (![X37 : obj, V38 : dat] : (dp_d(X37, V38) => $true))).
