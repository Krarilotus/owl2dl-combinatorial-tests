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
tff(ax_1, axiom, (![X1 : obj] : p_r(X1, X1))).
tff(ax_2, axiom, (![X2 : obj, V3 : dat] : (dp_d(X2, V3) => (((V3 = lit_int_0)) | (dt_integer(V3) & dt_int_ge1(V3)))))).
tff(ax_3, axiom, (![X4 : obj, Y5 : obj, Z18 : obj, W19 : dat] : ((named(X4) & named(Y5) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_r(Y6, X4) & (?[Y9 : obj] : ($true & dp_d(Y9, lit_int_1))) & p_r(Y7, X4) & (?[Y10 : obj] : ($true & dp_d(Y10, lit_int_1))) & p_r(Y8, X4) & (?[Y11 : obj] : ($true & dp_d(Y11, lit_int_1)))) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y12, Y5) & (?[Y15 : obj] : ($true & dp_d(Y15, lit_int_1))) & p_r(Y13, Y5) & (?[Y16 : obj] : ($true & dp_d(Y16, lit_int_1))) & p_r(Y14, Y5) & (?[Y17 : obj] : ($true & dp_d(Y17, lit_int_1)))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & named(Z18) & p_r(X4, Z18) & p_r(Y5, Z18) & dp_d(X4, W19) & dp_d(Y5, W19)) => (X4 = Y5)))).
tff(ax_4, axiom, (![X20 : obj, Y21 : obj, Z28 : obj, W29 : dat] : ((named(X20) & named(Y21) & (![Y22 : obj] : ($true => (?[V23 : dat, V24 : dat] : ($false & ((V23 = lit_int_0) | (V23 = lit_int_1)) & $false & ((V24 = lit_int_0) | (V24 = lit_int_1)) & (V23 != V24))))) & (![Y25 : obj] : ($true => (?[V26 : dat, V27 : dat] : ($false & ((V26 = lit_int_0) | (V26 = lit_int_1)) & $false & ((V27 = lit_int_0) | (V27 = lit_int_1)) & (V26 != V27))))) & named(Z28) & $true & $true & dp_d(X20, W29) & dp_d(Y21, W29)) => (X20 = Y21)))).
tff(ax_5, axiom, (![X30 : obj, Y31 : obj, W32 : dat] : ((named(X30) & named(Y31) & (c_B(X30) & ((X30 = i_b))) & (c_B(Y31) & ((Y31 = i_b))) & dp_d(X30, W32) & dp_d(Y31, W32)) => (X30 = Y31)))).
tff(ax_6, axiom, ~(p_s(i_b, i_b))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
