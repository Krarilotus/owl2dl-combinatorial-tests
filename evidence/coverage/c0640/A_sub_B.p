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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (?[Y3 : obj, Y4 : obj] : (p_s(Y2, Y3) & (?[Y5 : obj] : (p_r(Y3, Y5) & $false)) & p_s(Y2, Y4) & (?[Y6 : obj] : (p_r(Y4, Y6) & $false)) & (Y3 != Y4)))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) => ~(p_s(Y8, X7))))).
tff(ax_3, axiom, (![X9 : obj, V10 : dat] : (dp_d(X9, V10) => $true))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj, Z43 : obj, W44 : dat] : ((named(X11) & named(Y12) & ((?[Y13 : obj, Y14 : obj] : (p_s(Y13, X11) & (![Y15 : obj, Y16 : obj] : ((p_r(Y15, Y13) & p_r(Y15, i_b) & p_r(Y16, Y13) & p_r(Y16, i_b)) => ((Y15 = Y16)))) & p_s(Y14, X11) & (![Y17 : obj, Y18 : obj] : ((p_r(Y17, Y14) & p_r(Y17, i_b) & p_r(Y18, Y14) & p_r(Y18, i_b)) => ((Y17 = Y18)))) & (Y13 != Y14))) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(Y19, X11) & (![Y22 : obj, Y23 : obj] : ((p_r(Y22, Y19) & p_r(Y22, i_b) & p_r(Y23, Y19) & p_r(Y23, i_b)) => ((Y22 = Y23)))) & p_s(Y20, X11) & (![Y24 : obj, Y25 : obj] : ((p_r(Y24, Y20) & p_r(Y24, i_b) & p_r(Y25, Y20) & p_r(Y25, i_b)) => ((Y24 = Y25)))) & p_s(Y21, X11) & (![Y26 : obj, Y27 : obj] : ((p_r(Y26, Y21) & p_r(Y26, i_b) & p_r(Y27, Y21) & p_r(Y27, i_b)) => ((Y26 = Y27))))) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21))))) & ((?[Y28 : obj, Y29 : obj] : (p_s(Y28, Y12) & (![Y30 : obj, Y31 : obj] : ((p_r(Y30, Y28) & p_r(Y30, i_b) & p_r(Y31, Y28) & p_r(Y31, i_b)) => ((Y30 = Y31)))) & p_s(Y29, Y12) & (![Y32 : obj, Y33 : obj] : ((p_r(Y32, Y29) & p_r(Y32, i_b) & p_r(Y33, Y29) & p_r(Y33, i_b)) => ((Y32 = Y33)))) & (Y28 != Y29))) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_s(Y34, Y12) & (![Y37 : obj, Y38 : obj] : ((p_r(Y37, Y34) & p_r(Y37, i_b) & p_r(Y38, Y34) & p_r(Y38, i_b)) => ((Y37 = Y38)))) & p_s(Y35, Y12) & (![Y39 : obj, Y40 : obj] : ((p_r(Y39, Y35) & p_r(Y39, i_b) & p_r(Y40, Y35) & p_r(Y40, i_b)) => ((Y39 = Y40)))) & p_s(Y36, Y12) & (![Y41 : obj, Y42 : obj] : ((p_r(Y41, Y36) & p_r(Y41, i_b) & p_r(Y42, Y36) & p_r(Y42, i_b)) => ((Y41 = Y42))))) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36))))) & named(Z43) & p_s(Z43, X11) & p_s(Z43, Y12) & dp_d(X11, W44) & dp_d(Y12, W44)) => (X11 = Y12)))).
tff(ax_5, axiom, dp_d(i_b, lit_int_0)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
