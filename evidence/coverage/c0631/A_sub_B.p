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
tff(ax_1, axiom, (![X1 : obj] : ((?[V2 : dat, V3 : dat] : ($false & (dt_integer(V2) & dt_int_ge1(V2)) & $false & (dt_integer(V3) & dt_int_ge1(V3)) & (V2 != V3))) <=> p_r(X1, X1)))).
tff(ax_2, axiom, (![X4 : obj] : (c_A(X4) <=> (($true & (![Y5 : obj] : ~(p_s(X4, Y5) & p_r(Y5, Y5)))) | p_r(X4, i_b))))).
tff(ax_3, axiom, (![X6 : obj] : ~(($true & (![Y7 : obj] : ~(p_s(X6, Y7) & p_r(Y7, Y7)))) & p_r(X6, i_b)))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj] : (p_s(Y9, X8) => ((?[Y10 : obj, Y11 : obj] : (p_s(X8, Y10) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y12, Y10) & $false & p_r(Y13, Y10) & $false & p_r(Y14, Y10) & $false) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & p_s(X8, Y11) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y15, Y11) & $false & p_r(Y16, Y11) & $false & p_r(Y17, Y11) & $false) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))) & (Y10 != Y11))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(X8, Y18) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y21, Y18) & $false & p_r(Y22, Y18) & $false & p_r(Y23, Y18) & $false) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & p_s(X8, Y19) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y24, Y19) & $false & p_r(Y25, Y19) & $false & p_r(Y26, Y19) & $false) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))) & p_s(X8, Y20) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_r(Y27, Y20) & $false & p_r(Y28, Y20) & $false & p_r(Y29, Y20) & $false) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20)))))))).
tff(ax_5, axiom, (![X30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y31, X30) & p_s(Y32, X30)) => (Y31 = Y32)))).
tff(ax_6, axiom, (![X33 : obj, V34 : dat] : (dp_d(X33, V34) => $true))).
tff(ax_7, axiom, (![V35 : dat] : (dt_def_dt(V35) <=> (((V35 = lit_int_0)) & dt_string(V35))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
