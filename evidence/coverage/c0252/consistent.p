% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj] : (((?[Y2 : obj] : (p_r(Y2, X1) & c_A(Y2))) & (![Y3 : obj, Y4 : obj] : ((p_r(Y3, X1) & c_A(Y3) & p_r(Y4, X1) & c_A(Y4)) => ((Y3 = Y4))))) => p_s(X1, X1)))).
tff(ax_2, axiom, (![X5 : obj, V6 : dat] : ($false => $true))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj, Z9 : obj, W10 : dat] : ((named(X7) & named(Y8) & $true & $true & named(Z9) & $true & $true & dp_d(X7, W10) & dp_d(Y8, W10)) => (X7 = Y8)))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj, Z23 : obj, W24 : dat] : ((named(X11) & named(Y12) & ((?[V13 : dat, V14 : dat] : (dp_d(X11, V13) & (~($true)) & dp_d(X11, V14) & (~($true)) & (V13 != V14))) & (![V15 : dat, V16 : dat, V17 : dat] : ((dp_d(X11, V15) & (~($true)) & dp_d(X11, V16) & (~($true)) & dp_d(X11, V17) & (~($true))) => ((V15 = V16) | (V15 = V17) | (V16 = V17))))) & ((?[V18 : dat, V19 : dat] : (dp_d(Y12, V18) & (~($true)) & dp_d(Y12, V19) & (~($true)) & (V18 != V19))) & (![V20 : dat, V21 : dat, V22 : dat] : ((dp_d(Y12, V20) & (~($true)) & dp_d(Y12, V21) & (~($true)) & dp_d(Y12, V22) & (~($true))) => ((V20 = V21) | (V20 = V22) | (V21 = V22))))) & named(Z23) & p_r(Z23, X11) & p_r(Z23, Y12) & dp_d(X11, W24) & dp_d(Y12, W24)) => (X11 = Y12)))).
tff(ax_5, axiom, (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(i_b, Y25) & (?[Y28 : obj] : ($true & p_r(i_b, Y28))) & p_s(i_b, Y26) & (?[Y29 : obj] : ($true & p_r(i_b, Y29))) & p_s(i_b, Y27) & (?[Y30 : obj] : ($true & p_r(i_b, Y30)))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))).
tff(ax_6, axiom, ~($true)).
