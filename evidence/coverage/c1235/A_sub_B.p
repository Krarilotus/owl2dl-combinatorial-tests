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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (c_A(X1) | (![Y2 : obj, Y3 : obj] : ((p_r(X1, Y2) & p_r(i_b, Y2) & p_r(X1, Y3) & p_r(i_b, Y3)) => ((Y2 = Y3)))))))).
tff(ax_2, axiom, (![X4 : obj] : ~(c_A(X4) & (![Y5 : obj, Y6 : obj] : ((p_r(X4, Y5) & p_r(i_b, Y5) & p_r(X4, Y6) & p_r(i_b, Y6)) => ((Y5 = Y6))))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : ($true => (?[Y9 : obj] : ($true & (?[Y10 : obj] : (p_s(Y9, Y10) & $true))))))).
tff(ax_4, axiom, (![X11 : obj, V12 : dat, V13 : dat] : (($false & $false) => (V12 = V13)))).
tff(ax_5, axiom, (![X14 : obj, Y15 : obj, Z28 : obj, W29 : dat] : ((named(X14) & named(Y15) & (![Y16 : obj] : (p_s(X14, Y16) => ((?[V17 : dat, V18 : dat] : ($false & (dt_integer(V17) & dt_int_ge1(V17)) & $false & (dt_integer(V18) & dt_int_ge1(V18)) & (V17 != V18))) & (![V19 : dat, V20 : dat, V21 : dat] : (($false & (dt_integer(V19) & dt_int_ge1(V19)) & $false & (dt_integer(V20) & dt_int_ge1(V20)) & $false & (dt_integer(V21) & dt_int_ge1(V21))) => ((V19 = V20) | (V19 = V21) | (V20 = V21))))))) & (![Y22 : obj] : (p_s(Y15, Y22) => ((?[V23 : dat, V24 : dat] : ($false & (dt_integer(V23) & dt_int_ge1(V23)) & $false & (dt_integer(V24) & dt_int_ge1(V24)) & (V23 != V24))) & (![V25 : dat, V26 : dat, V27 : dat] : (($false & (dt_integer(V25) & dt_int_ge1(V25)) & $false & (dt_integer(V26) & dt_int_ge1(V26)) & $false & (dt_integer(V27) & dt_int_ge1(V27))) => ((V25 = V26) | (V25 = V27) | (V26 = V27))))))) & named(Z28) & p_s(X14, Z28) & p_s(Y15, Z28) & dp_d(X14, W29) & dp_d(Y15, W29)) => (X14 = Y15)))).
tff(ax_6, axiom, dp_d(i_a, lit_int_1)).
tff(ax_7, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
