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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => p_r(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, X4 : obj, X5 : obj] : (($true & $true) => p_r(X3, X5)))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : (p_r(Y7, X6) => (![Y8 : obj, Y9 : obj] : ((p_s(Y8, Y7) & ((?[V10 : dat, V11 : dat] : ($false & ((V10 = lit_int_0)) & $false & ((V11 = lit_int_0)) & (V10 != V11))) & (![V12 : dat, V13 : dat, V14 : dat] : (($false & ((V12 = lit_int_0)) & $false & ((V13 = lit_int_0)) & $false & ((V14 = lit_int_0))) => ((V12 = V13) | (V12 = V14) | (V13 = V14))))) & p_s(Y9, Y7) & ((?[V15 : dat, V16 : dat] : ($false & ((V15 = lit_int_0)) & $false & ((V16 = lit_int_0)) & (V15 != V16))) & (![V17 : dat, V18 : dat, V19 : dat] : (($false & ((V17 = lit_int_0)) & $false & ((V18 = lit_int_0)) & $false & ((V19 = lit_int_0))) => ((V17 = V18) | (V17 = V19) | (V18 = V19)))))) => ((Y8 = Y9))))))).
tff(ax_4, axiom, (![X20 : obj, Y21 : obj, Z30 : obj, W31 : dat] : ((named(X20) & named(Y21) & (?[Y22 : obj] : (p_r(Y22, X20) & ((?[Y23 : obj] : (p_s(Y22, Y23) & p_r(Y23, i_b))) & (![Y24 : obj, Y25 : obj] : ((p_s(Y22, Y24) & p_r(Y24, i_b) & p_s(Y22, Y25) & p_r(Y25, i_b)) => ((Y24 = Y25))))))) & (?[Y26 : obj] : (p_r(Y26, Y21) & ((?[Y27 : obj] : (p_s(Y26, Y27) & p_r(Y27, i_b))) & (![Y28 : obj, Y29 : obj] : ((p_s(Y26, Y28) & p_r(Y28, i_b) & p_s(Y26, Y29) & p_r(Y29, i_b)) => ((Y28 = Y29))))))) & named(Z30) & $true & $true & dp_d(X20, W31) & dp_d(Y21, W31)) => (X20 = Y21)))).
tff(ax_5, axiom, ~(dp_d(i_a, lit_int_0))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
