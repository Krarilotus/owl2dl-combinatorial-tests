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
tff(ax_1, axiom, (![X1 : obj] : (dp_d(X1, lit_int_0) => (![V2 : dat, V3 : dat, V4 : dat] : (($false & dt_integer(V2) & $false & dt_integer(V3) & $false & dt_integer(V4)) => ((V2 = V3) | (V2 = V4) | (V3 = V4))))))).
tff(ax_2, axiom, (![X5 : obj] : (p_s(X5, X5) <=> (?[Y6 : obj] : (p_r(X5, Y6) & dp_d(Y6, lit_int_1)))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : ($false => (~((![Y9 : obj] : ~(p_r(X7, Y9) & $true))))))).
tff(ax_4, axiom, (![X10 : obj, X11 : obj, Y12 : obj] : ((p_s(Y12, X10) & p_s(Y12, X11)) => (X10 = X11)))).
tff(ax_5, axiom, (![X13 : obj, Y14 : obj, Z27 : obj] : ((named(X13) & named(Y14) & (?[Y15 : obj, Y16 : obj] : (p_r(Y15, X13) & (?[Y17 : obj, Y18 : obj] : (p_r(Y15, Y17) & p_s(Y17, Y17) & p_r(Y15, Y18) & p_s(Y18, Y18) & (Y17 != Y18))) & p_r(Y16, X13) & (?[Y19 : obj, Y20 : obj] : (p_r(Y16, Y19) & p_s(Y19, Y19) & p_r(Y16, Y20) & p_s(Y20, Y20) & (Y19 != Y20))) & (Y15 != Y16))) & (?[Y21 : obj, Y22 : obj] : (p_r(Y21, Y14) & (?[Y23 : obj, Y24 : obj] : (p_r(Y21, Y23) & p_s(Y23, Y23) & p_r(Y21, Y24) & p_s(Y24, Y24) & (Y23 != Y24))) & p_r(Y22, Y14) & (?[Y25 : obj, Y26 : obj] : (p_r(Y22, Y25) & p_s(Y25, Y25) & p_r(Y22, Y26) & p_s(Y26, Y26) & (Y25 != Y26))) & (Y21 != Y22))) & named(Z27) & p_r(Z27, X13) & p_r(Z27, Y14)) => (X13 = Y14)))).
tff(ax_6, axiom, (![X28 : obj, Y29 : obj, W40 : dat] : ((named(X28) & named(Y29) & ((?[V30 : dat, V31 : dat] : ($false & (~($true)) & $false & (~($true)) & (V30 != V31))) & (![V32 : dat, V33 : dat, V34 : dat] : (($false & (~($true)) & $false & (~($true)) & $false & (~($true))) => ((V32 = V33) | (V32 = V34) | (V33 = V34))))) & ((?[V35 : dat, V36 : dat] : ($false & (~($true)) & $false & (~($true)) & (V35 != V36))) & (![V37 : dat, V38 : dat, V39 : dat] : (($false & (~($true)) & $false & (~($true)) & $false & (~($true))) => ((V37 = V38) | (V37 = V39) | (V38 = V39))))) & dp_d(X28, W40) & dp_d(Y29, W40)) => (X28 = Y29)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
