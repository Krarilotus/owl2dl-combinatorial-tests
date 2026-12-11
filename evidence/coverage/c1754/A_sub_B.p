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
tff(ax_1, axiom, (![X1 : obj] : ((?[V2 : dat] : ($false & ((V2 = lit_int_0)))) <=> p_s(X1, i_b)))).
tff(ax_2, axiom, (![X3 : obj] : (c_B(X3) <=> (((?[V4 : dat] : (dp_d(X3, V4) & ((V4 = lit_int_0) | (V4 = lit_int_1)))) & (![V5 : dat, V6 : dat] : ((dp_d(X3, V5) & ((V5 = lit_int_0) | (V5 = lit_int_1)) & dp_d(X3, V6) & ((V6 = lit_int_0) | (V6 = lit_int_1))) => ((V5 = V6))))) | $false)))).
tff(ax_3, axiom, (![X7 : obj] : ~(((?[V8 : dat] : (dp_d(X7, V8) & ((V8 = lit_int_0) | (V8 = lit_int_1)))) & (![V9 : dat, V10 : dat] : ((dp_d(X7, V9) & ((V9 = lit_int_0) | (V9 = lit_int_1)) & dp_d(X7, V10) & ((V10 = lit_int_0) | (V10 = lit_int_1))) => ((V9 = V10))))) & $false))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj, Z13 : obj] : ((p_r(X11, Y12) & p_r(Y12, Z13)) => p_r(X11, Z13)))).
tff(ax_5, axiom, (![X14 : obj, Y15 : obj, Z24 : obj, W25 : dat] : ((named(X14) & named(Y15) & (![Y16 : obj] : ($false => ((?[Y17 : obj] : (p_s(Y17, Y16) & p_r(Y17, i_b))) & (![Y18 : obj, Y19 : obj] : ((p_s(Y18, Y16) & p_r(Y18, i_b) & p_s(Y19, Y16) & p_r(Y19, i_b)) => ((Y18 = Y19))))))) & (![Y20 : obj] : ($false => ((?[Y21 : obj] : (p_s(Y21, Y20) & p_r(Y21, i_b))) & (![Y22 : obj, Y23 : obj] : ((p_s(Y22, Y20) & p_r(Y22, i_b) & p_s(Y23, Y20) & p_r(Y23, i_b)) => ((Y22 = Y23))))))) & named(Z24) & p_s(Z24, X14) & p_s(Z24, Y15) & dp_d(X14, W25) & dp_d(Y15, W25)) => (X14 = Y15)))).
tff(ax_6, axiom, (![X26 : obj, Y27 : obj, W34 : dat] : ((named(X26) & named(Y27) & ((?[V28 : dat] : (dp_d(X26, V28) & (~($true)))) & (![V29 : dat, V30 : dat] : ((dp_d(X26, V29) & (~($true)) & dp_d(X26, V30) & (~($true))) => ((V29 = V30))))) & ((?[V31 : dat] : (dp_d(Y27, V31) & (~($true)))) & (![V32 : dat, V33 : dat] : ((dp_d(Y27, V32) & (~($true)) & dp_d(Y27, V33) & (~($true))) => ((V32 = V33))))) & dp_d(X26, W34) & dp_d(Y27, W34)) => (X26 = Y27)))).
tff(ax_7, axiom, p_r(i_a, i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
