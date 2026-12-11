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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => ((?[Y3 : obj, Y4 : obj] : (p_s(Y2, Y3) & ((Y3 = i_a) | (Y3 = i_b)) & p_s(Y2, Y4) & ((Y4 = i_a) | (Y4 = i_b)) & (Y3 != Y4))) & (![Y5 : obj, Y6 : obj, Y7 : obj] : ((p_s(Y2, Y5) & ((Y5 = i_a) | (Y5 = i_b)) & p_s(Y2, Y6) & ((Y6 = i_a) | (Y6 = i_b)) & p_s(Y2, Y7) & ((Y7 = i_a) | (Y7 = i_b))) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7)))))))).
tff(ax_2, axiom, (![X8 : obj, X9 : obj, Y10 : obj] : ((p_r(Y10, X8) & p_r(Y10, X9)) => (X8 = X9)))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj] : (p_r(X11, Y12) => ~(p_r(Y12, X11))))).
tff(ax_4, axiom, (![X13 : obj, V14 : dat] : (dp_d(X13, V14) => $true))).
tff(ax_5, axiom, (![X15 : obj, Y16 : obj, Z25 : obj] : ((named(X15) & named(Y16) & (![Y17 : obj, Y18 : obj] : ((p_r(Y17, X15) & (![V19 : dat] : (dp_d(Y17, V19) => ((V19 = lit_int_0)))) & p_r(Y18, X15) & (![V20 : dat] : (dp_d(Y18, V20) => ((V20 = lit_int_0))))) => ((Y17 = Y18)))) & (![Y21 : obj, Y22 : obj] : ((p_r(Y21, Y16) & (![V23 : dat] : (dp_d(Y21, V23) => ((V23 = lit_int_0)))) & p_r(Y22, Y16) & (![V24 : dat] : (dp_d(Y22, V24) => ((V24 = lit_int_0))))) => ((Y21 = Y22)))) & named(Z25) & $true & $true) => (X15 = Y16)))).
tff(ax_6, axiom, (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(i_b, Y26) & (![Y29 : obj, Y30 : obj] : ((p_r(Y29, Y26) & $true & p_r(Y30, Y26) & $true) => ((Y29 = Y30)))) & p_r(i_b, Y27) & (![Y31 : obj, Y32 : obj] : ((p_r(Y31, Y27) & $true & p_r(Y32, Y27) & $true) => ((Y31 = Y32)))) & p_r(i_b, Y28) & (![Y33 : obj, Y34 : obj] : ((p_r(Y33, Y28) & $true & p_r(Y34, Y28) & $true) => ((Y33 = Y34))))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
