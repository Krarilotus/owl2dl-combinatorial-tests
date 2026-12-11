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
tff(ax_1, axiom, (![X1 : obj] : p_s(X1, X1))).
tff(ax_2, axiom, (![X2 : obj, V3 : dat] : (dp_d(X2, V3) => $true))).
tff(ax_3, axiom, (![X4 : obj, V5 : dat] : ($false => ((?[V6 : dat, V7 : dat] : (dp_d(X4, V6) & (~(dt_string(V6))) & dp_d(X4, V7) & (~(dt_string(V7))) & (V6 != V7))) & (![V8 : dat, V9 : dat, V10 : dat] : ((dp_d(X4, V8) & (~(dt_string(V8))) & dp_d(X4, V9) & (~(dt_string(V9))) & dp_d(X4, V10) & (~(dt_string(V10)))) => ((V8 = V9) | (V8 = V10) | (V9 = V10)))))))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj, Z13 : obj, W14 : dat] : ((named(X11) & named(Y12) & (~($true)) & (~($true)) & named(Z13) & p_r(Z13, X11) & p_r(Z13, Y12) & dp_d(X11, W14) & dp_d(Y12, W14)) => (X11 = Y12)))).
tff(ax_5, axiom, (![X15 : obj, Y16 : obj, Z29 : obj, W30 : dat] : ((named(X15) & named(Y16) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y17, X15) & (?[V20 : dat] : ($false & (dt_integer(V20) & dt_int_ge1(V20)))) & p_s(Y18, X15) & (?[V21 : dat] : ($false & (dt_integer(V21) & dt_int_ge1(V21)))) & p_s(Y19, X15) & (?[V22 : dat] : ($false & (dt_integer(V22) & dt_int_ge1(V22))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, Y16) & (?[V26 : dat] : ($false & (dt_integer(V26) & dt_int_ge1(V26)))) & p_s(Y24, Y16) & (?[V27 : dat] : ($false & (dt_integer(V27) & dt_int_ge1(V27)))) & p_s(Y25, Y16) & (?[V28 : dat] : ($false & (dt_integer(V28) & dt_int_ge1(V28))))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & named(Z29) & p_r(Z29, X15) & p_r(Z29, Y16) & dp_d(X15, W30) & dp_d(Y16, W30)) => (X15 = Y16)))).
tff(ax_6, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
