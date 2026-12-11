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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (?[Y3 : obj, Y4 : obj] : (p_s(Y3, X1) & (![Y5 : obj] : (p_s(Y3, Y5) => $false)) & p_s(Y4, X1) & (![Y6 : obj] : (p_s(Y4, Y6) => $false)) & (Y3 != Y4)))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) => (?[Y9 : obj] : (p_r(Y8, Y9) & ($true & (![Y10 : obj] : ~(p_r(Y10, Y9) & p_s(i_b, Y10))))))))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj] : ($true => ($false & $false)))).
tff(ax_4, axiom, (![X13 : obj, Y14 : obj] : (p_s(Y14, X13) => ((?[Y15 : obj, Y16 : obj] : (p_s(Y15, Y14) & ((?[Y17 : obj] : (p_r(Y17, Y15) & dp_d(Y17, lit_int_0))) & (![Y18 : obj, Y19 : obj] : ((p_r(Y18, Y15) & dp_d(Y18, lit_int_0) & p_r(Y19, Y15) & dp_d(Y19, lit_int_0)) => ((Y18 = Y19))))) & p_s(Y16, Y14) & ((?[Y20 : obj] : (p_r(Y20, Y16) & dp_d(Y20, lit_int_0))) & (![Y21 : obj, Y22 : obj] : ((p_r(Y21, Y16) & dp_d(Y21, lit_int_0) & p_r(Y22, Y16) & dp_d(Y22, lit_int_0)) => ((Y21 = Y22))))) & (Y15 != Y16))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, Y14) & ((?[Y26 : obj] : (p_r(Y26, Y23) & dp_d(Y26, lit_int_0))) & (![Y27 : obj, Y28 : obj] : ((p_r(Y27, Y23) & dp_d(Y27, lit_int_0) & p_r(Y28, Y23) & dp_d(Y28, lit_int_0)) => ((Y27 = Y28))))) & p_s(Y24, Y14) & ((?[Y29 : obj] : (p_r(Y29, Y24) & dp_d(Y29, lit_int_0))) & (![Y30 : obj, Y31 : obj] : ((p_r(Y30, Y24) & dp_d(Y30, lit_int_0) & p_r(Y31, Y24) & dp_d(Y31, lit_int_0)) => ((Y30 = Y31))))) & p_s(Y25, Y14) & ((?[Y32 : obj] : (p_r(Y32, Y25) & dp_d(Y32, lit_int_0))) & (![Y33 : obj, Y34 : obj] : ((p_r(Y33, Y25) & dp_d(Y33, lit_int_0) & p_r(Y34, Y25) & dp_d(Y34, lit_int_0)) => ((Y33 = Y34)))))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))))))).
tff(ax_5, axiom, (![X35 : obj, V36 : dat] : (dp_d(X35, V36) => $true))).
tff(ax_6, axiom, p_s(i_a, i_a)).
