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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (p_r(X1, X1) | (![Y2 : obj, Y3 : obj, Y4 : obj] : ((p_s(X1, Y2) & ((Y2 = i_a)) & p_s(X1, Y3) & ((Y3 = i_a)) & p_s(X1, Y4) & ((Y4 = i_a))) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4)))))))).
tff(ax_2, axiom, (![X5 : obj] : ~(p_r(X5, X5) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_s(X5, Y6) & ((Y6 = i_a)) & p_s(X5, Y7) & ((Y7 = i_a)) & p_s(X5, Y8) & ((Y8 = i_a))) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8))))))).
tff(ax_3, axiom, (![X9 : obj, X10 : obj, X11 : obj] : ((p_r(X9, X10) & p_r(X11, X10)) => $true))).
tff(ax_4, axiom, (![X12 : obj, Y13 : obj] : (p_r(X12, Y13) => (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y14, Y13) & (?[Y17 : obj] : (p_r(Y14, Y17) & p_r(i_a, Y17))) & p_s(Y15, Y13) & (?[Y18 : obj] : (p_r(Y15, Y18) & p_r(i_a, Y18))) & p_s(Y16, Y13) & (?[Y19 : obj] : (p_r(Y16, Y19) & p_r(i_a, Y19)))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))))).
tff(ax_5, axiom, (![X20 : obj, Y21 : obj, Z30 : obj, W31 : dat] : ((named(X20) & named(Y21) & ($true & (![Y22 : obj] : ~(p_s(X20, Y22) & (![V23 : dat, V24 : dat, V25 : dat] : ((dp_d(Y22, V23) & (dt_integer(V23) & dt_int_ge1(V23)) & dp_d(Y22, V24) & (dt_integer(V24) & dt_int_ge1(V24)) & dp_d(Y22, V25) & (dt_integer(V25) & dt_int_ge1(V25))) => ((V23 = V24) | (V23 = V25) | (V24 = V25))))))) & ($true & (![Y26 : obj] : ~(p_s(Y21, Y26) & (![V27 : dat, V28 : dat, V29 : dat] : ((dp_d(Y26, V27) & (dt_integer(V27) & dt_int_ge1(V27)) & dp_d(Y26, V28) & (dt_integer(V28) & dt_int_ge1(V28)) & dp_d(Y26, V29) & (dt_integer(V29) & dt_int_ge1(V29))) => ((V27 = V28) | (V27 = V29) | (V28 = V29))))))) & named(Z30) & $true & $true & dp_d(X20, W31) & dp_d(Y21, W31)) => (X20 = Y21)))).
tff(ax_6, axiom, p_r(i_a, i_a)).
tff(ax_7, axiom, $false).
