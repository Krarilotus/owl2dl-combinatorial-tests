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
tff(ax_1, axiom, (![X1 : obj] : ($false => (?[Y2 : obj, Y3 : obj] : (p_r(Y2, X1) & $false & p_r(Y3, X1) & $false & (Y2 != Y3)))))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : ~(p_r(Y5, X4) & p_s(Y5, X4)))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : (p_s(Y7, X6) => (dp_d(X6, lit_int_1) & $false)))).
tff(ax_4, axiom, (![X8 : obj, V9 : dat] : (dp_d(X8, V9) => (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_r(X8, Y10) & ($true & (![Y13 : obj] : ~(p_r(Y13, Y10) & c_B(Y13)))) & p_r(X8, Y11) & ($true & (![Y14 : obj] : ~(p_r(Y14, Y11) & c_B(Y14)))) & p_r(X8, Y12) & ($true & (![Y15 : obj] : ~(p_r(Y15, Y12) & c_B(Y15))))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))))).
tff(ax_5, axiom, (![X16 : obj, Y17 : obj, Z20 : obj] : ((named(X16) & named(Y17) & (?[Y18 : obj] : (p_s(X16, Y18) & $true)) & (?[Y19 : obj] : (p_s(Y17, Y19) & $true)) & named(Z20) & $true & $true) => (X16 = Y17)))).
tff(ax_6, axiom, (![X21 : obj, Y22 : obj, Z43 : obj, W44 : dat] : ((named(X21) & named(Y22) & ((?[Y23 : obj, Y24 : obj] : (p_r(X21, Y23) & (![V25 : dat] : ($false => dt_string(V25))) & p_r(X21, Y24) & (![V26 : dat] : ($false => dt_string(V26))) & (Y23 != Y24))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_r(X21, Y27) & (![V30 : dat] : ($false => dt_string(V30))) & p_r(X21, Y28) & (![V31 : dat] : ($false => dt_string(V31))) & p_r(X21, Y29) & (![V32 : dat] : ($false => dt_string(V32)))) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) & ((?[Y33 : obj, Y34 : obj] : (p_r(Y22, Y33) & (![V35 : dat] : ($false => dt_string(V35))) & p_r(Y22, Y34) & (![V36 : dat] : ($false => dt_string(V36))) & (Y33 != Y34))) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_r(Y22, Y37) & (![V40 : dat] : ($false => dt_string(V40))) & p_r(Y22, Y38) & (![V41 : dat] : ($false => dt_string(V41))) & p_r(Y22, Y39) & (![V42 : dat] : ($false => dt_string(V42)))) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39))))) & named(Z43) & p_s(Z43, X21) & p_s(Z43, Y22) & dp_d(X21, W44) & dp_d(Y22, W44)) => (X21 = Y22)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
