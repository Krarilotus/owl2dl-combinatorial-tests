% Question: A_sub_B
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_s(X1, Y2) & p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => ((?[Y5 : obj] : (p_s(Y5, X3) & (?[Y6 : obj] : (p_s(Y6, Y5) & p_s(i_a, Y6))))) & (![Y7 : obj, Y8 : obj] : ((p_s(Y7, X3) & (?[Y9 : obj] : (p_s(Y9, Y7) & p_s(i_a, Y9))) & p_s(Y8, X3) & (?[Y10 : obj] : (p_s(Y10, Y8) & p_s(i_a, Y10)))) => ((Y7 = Y8)))))))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj] : (p_s(X11, Y12) => ((?[Y13 : obj, Y14 : obj] : (p_r(Y12, Y13) & ((?[Y15 : obj] : (p_r(Y13, Y15) & p_r(Y15, Y15))) & (![Y16 : obj, Y17 : obj] : ((p_r(Y13, Y16) & p_r(Y16, Y16) & p_r(Y13, Y17) & p_r(Y17, Y17)) => ((Y16 = Y17))))) & p_r(Y12, Y14) & ((?[Y18 : obj] : (p_r(Y14, Y18) & p_r(Y18, Y18))) & (![Y19 : obj, Y20 : obj] : ((p_r(Y14, Y19) & p_r(Y19, Y19) & p_r(Y14, Y20) & p_r(Y20, Y20)) => ((Y19 = Y20))))) & (Y13 != Y14))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y12, Y21) & ((?[Y24 : obj] : (p_r(Y21, Y24) & p_r(Y24, Y24))) & (![Y25 : obj, Y26 : obj] : ((p_r(Y21, Y25) & p_r(Y25, Y25) & p_r(Y21, Y26) & p_r(Y26, Y26)) => ((Y25 = Y26))))) & p_r(Y12, Y22) & ((?[Y27 : obj] : (p_r(Y22, Y27) & p_r(Y27, Y27))) & (![Y28 : obj, Y29 : obj] : ((p_r(Y22, Y28) & p_r(Y28, Y28) & p_r(Y22, Y29) & p_r(Y29, Y29)) => ((Y28 = Y29))))) & p_r(Y12, Y23) & ((?[Y30 : obj] : (p_r(Y23, Y30) & p_r(Y30, Y30))) & (![Y31 : obj, Y32 : obj] : ((p_r(Y23, Y31) & p_r(Y31, Y31) & p_r(Y23, Y32) & p_r(Y32, Y32)) => ((Y31 = Y32)))))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))))))).
tff(ax_4, axiom, (![X33 : obj, Y34 : obj, Z35 : obj] : (($true & $true) => $true))).
tff(ax_5, axiom, (![X36 : obj, V37 : dat] : ($false => (~((dt_integer(V37) & dt_int_le0(V37))))))).
tff(ax_6, axiom, (![Y38 : obj] : (p_r(i_a, Y38) => $true))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
