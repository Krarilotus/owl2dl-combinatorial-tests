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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_s(X1, Y3) & (?[Y6 : obj] : (p_r(Y3, Y6) & $true)) & p_s(X1, Y4) & (?[Y7 : obj] : (p_r(Y4, Y7) & $true)) & p_s(X1, Y5) & (?[Y8 : obj] : (p_r(Y5, Y8) & $true))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X9 : obj, Y10 : obj] : (p_s(X9, Y10) => ~(p_s(Y10, X9))))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj, Z15 : obj] : ((named(X11) & named(Y12) & (?[Y13 : obj] : (p_s(X11, Y13) & $true)) & (?[Y14 : obj] : (p_s(Y12, Y14) & $true)) & named(Z15) & p_s(Z15, X11) & p_s(Z15, Y12)) => (X11 = Y12)))).
tff(ax_4, axiom, ((?[Y16 : obj, Y17 : obj] : (p_s(Y16, i_a) & (![V18 : dat, V19 : dat, V20 : dat] : ((dp_d(Y16, V18) & $true & dp_d(Y16, V19) & $true & dp_d(Y16, V20) & $true) => ((V18 = V19) | (V18 = V20) | (V19 = V20)))) & p_s(Y17, i_a) & (![V21 : dat, V22 : dat, V23 : dat] : ((dp_d(Y17, V21) & $true & dp_d(Y17, V22) & $true & dp_d(Y17, V23) & $true) => ((V21 = V22) | (V21 = V23) | (V22 = V23)))) & (Y16 != Y17))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y24, i_a) & (![V27 : dat, V28 : dat, V29 : dat] : ((dp_d(Y24, V27) & $true & dp_d(Y24, V28) & $true & dp_d(Y24, V29) & $true) => ((V27 = V28) | (V27 = V29) | (V28 = V29)))) & p_s(Y25, i_a) & (![V30 : dat, V31 : dat, V32 : dat] : ((dp_d(Y25, V30) & $true & dp_d(Y25, V31) & $true & dp_d(Y25, V32) & $true) => ((V30 = V31) | (V30 = V32) | (V31 = V32)))) & p_s(Y26, i_a) & (![V33 : dat, V34 : dat, V35 : dat] : ((dp_d(Y26, V33) & $true & dp_d(Y26, V34) & $true & dp_d(Y26, V35) & $true) => ((V33 = V34) | (V33 = V35) | (V34 = V35))))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))))).
tff(ax_5, axiom, p_r(i_a, i_b)).
tff(ax_6, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
