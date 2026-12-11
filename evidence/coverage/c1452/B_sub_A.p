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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> ((![Y2 : obj] : (p_s(X1, Y2) => p_r(Y2, i_b))) | $false)))).
tff(ax_2, axiom, (![X3 : obj] : ~((![Y4 : obj] : (p_s(X3, Y4) => p_r(Y4, i_b))) & $false))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) <=> p_s(Y6, X5)))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) => (![Y9 : obj] : ~(p_s(Y8, Y9) & (?[Y10 : obj] : (p_r(Y9, Y10) & $false))))))).
tff(ax_5, axiom, (![X11 : obj, Y12 : obj] : (p_s(Y12, X11) => p_s(X11, Y12)))).
tff(ax_6, axiom, (![X13 : obj, V14 : dat] : (dp_d(X13, V14) => dp_d(X13, V14)))).
tff(ax_7, axiom, (![X15 : obj, Y16 : obj, Z41 : obj, W42 : dat] : ((named(X15) & named(Y16) & ((?[Y17 : obj] : (p_s(Y17, X15) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y18, Y17) & ((Y18 = i_b)) & p_r(Y19, Y17) & ((Y19 = i_b)) & p_r(Y20, Y17) & ((Y20 = i_b))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20)))))) & (![Y21 : obj, Y22 : obj] : ((p_s(Y21, X15) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y23, Y21) & ((Y23 = i_b)) & p_r(Y24, Y21) & ((Y24 = i_b)) & p_r(Y25, Y21) & ((Y25 = i_b))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & p_s(Y22, X15) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y26, Y22) & ((Y26 = i_b)) & p_r(Y27, Y22) & ((Y27 = i_b)) & p_r(Y28, Y22) & ((Y28 = i_b))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))) => ((Y21 = Y22))))) & ((?[Y29 : obj] : (p_s(Y29, Y16) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y30, Y29) & ((Y30 = i_b)) & p_r(Y31, Y29) & ((Y31 = i_b)) & p_r(Y32, Y29) & ((Y32 = i_b))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))))) & (![Y33 : obj, Y34 : obj] : ((p_s(Y33, Y16) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_r(Y35, Y33) & ((Y35 = i_b)) & p_r(Y36, Y33) & ((Y36 = i_b)) & p_r(Y37, Y33) & ((Y37 = i_b))) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37)))) & p_s(Y34, Y16) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_r(Y38, Y34) & ((Y38 = i_b)) & p_r(Y39, Y34) & ((Y39 = i_b)) & p_r(Y40, Y34) & ((Y40 = i_b))) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))) => ((Y33 = Y34))))) & named(Z41) & p_r(Z41, X15) & p_r(Z41, Y16) & dp_d(X15, W42) & dp_d(Y16, W42)) => (X15 = Y16)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
