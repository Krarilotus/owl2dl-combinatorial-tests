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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => p_r(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => (![Y5 : obj, Y6 : obj] : ((p_r(X3, Y5) & (?[V7 : dat, V8 : dat] : (dp_d(Y5, V7) & dt_integer(V7) & dp_d(Y5, V8) & dt_integer(V8) & (V7 != V8))) & p_r(X3, Y6) & (?[V9 : dat, V10 : dat] : (dp_d(Y6, V9) & dt_integer(V9) & dp_d(Y6, V10) & dt_integer(V10) & (V9 != V10)))) => ((Y5 = Y6))))))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj] : (p_s(Y12, X11) => (?[Y13 : obj, Y14 : obj] : (p_s(Y12, Y13) & (![Y15 : obj, Y16 : obj] : ((p_s(Y13, Y15) & p_r(Y15, Y15) & p_s(Y13, Y16) & p_r(Y16, Y16)) => ((Y15 = Y16)))) & p_s(Y12, Y14) & (![Y17 : obj, Y18 : obj] : ((p_s(Y14, Y17) & p_r(Y17, Y17) & p_s(Y14, Y18) & p_r(Y18, Y18)) => ((Y17 = Y18)))) & (Y13 != Y14)))))).
tff(ax_4, axiom, (![X19 : obj, V20 : dat] : (dp_d(X19, V20) <=> $false))).
tff(ax_5, axiom, (![X21 : obj, V22 : dat, V23 : dat] : ((dp_d(X21, V22) & dp_d(X21, V23)) => (V22 = V23)))).
tff(ax_6, axiom, (![X24 : obj, Y25 : obj, Z34 : obj] : ((named(X24) & named(Y25) & ($true & (![Y26 : obj] : ~(p_r(X24, Y26) & ((?[Y27 : obj] : (p_r(Y26, Y27) & ((Y27 = i_a) | (Y27 = i_b)))) & (![Y28 : obj, Y29 : obj] : ((p_r(Y26, Y28) & ((Y28 = i_a) | (Y28 = i_b)) & p_r(Y26, Y29) & ((Y29 = i_a) | (Y29 = i_b))) => ((Y28 = Y29)))))))) & ($true & (![Y30 : obj] : ~(p_r(Y25, Y30) & ((?[Y31 : obj] : (p_r(Y30, Y31) & ((Y31 = i_a) | (Y31 = i_b)))) & (![Y32 : obj, Y33 : obj] : ((p_r(Y30, Y32) & ((Y32 = i_a) | (Y32 = i_b)) & p_r(Y30, Y33) & ((Y33 = i_a) | (Y33 = i_b))) => ((Y32 = Y33)))))))) & named(Z34) & p_r(Z34, X24) & p_r(Z34, Y25)) => (X24 = Y25)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
