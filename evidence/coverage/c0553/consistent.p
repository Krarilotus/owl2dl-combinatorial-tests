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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => ((?[Y5 : obj] : (p_s(X3, Y5) & ((?[Y6 : obj, Y7 : obj] : (p_s(Y6, Y5) & $true & p_s(Y7, Y5) & $true & (Y6 != Y7))) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_s(Y8, Y5) & $true & p_s(Y9, Y5) & $true & p_s(Y10, Y5) & $true) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10))))))) & (![Y11 : obj, Y12 : obj] : ((p_s(X3, Y11) & ((?[Y13 : obj, Y14 : obj] : (p_s(Y13, Y11) & $true & p_s(Y14, Y11) & $true & (Y13 != Y14))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y15, Y11) & $true & p_s(Y16, Y11) & $true & p_s(Y17, Y11) & $true) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & p_s(X3, Y12) & ((?[Y18 : obj, Y19 : obj] : (p_s(Y18, Y12) & $true & p_s(Y19, Y12) & $true & (Y18 != Y19))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y20, Y12) & $true & p_s(Y21, Y12) & $true & p_s(Y22, Y12) & $true) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))))) => ((Y11 = Y12)))))))).
tff(ax_3, axiom, (![X23 : obj, Y24 : obj] : (p_s(X23, Y24) => (![Y25 : obj] : (p_s(Y25, Y24) => (?[V26 : dat] : ($false & ((V26 = lit_int_0))))))))).
tff(ax_4, axiom, (![X27 : obj, Y28 : obj, Z39 : obj, W40 : dat] : ((named(X27) & named(Y28) & ((?[V29 : dat, V30 : dat] : ($false & (~(dt_integer(V29))) & $false & (~(dt_integer(V30))) & (V29 != V30))) & (![V31 : dat, V32 : dat, V33 : dat] : (($false & (~(dt_integer(V31))) & $false & (~(dt_integer(V32))) & $false & (~(dt_integer(V33)))) => ((V31 = V32) | (V31 = V33) | (V32 = V33))))) & ((?[V34 : dat, V35 : dat] : ($false & (~(dt_integer(V34))) & $false & (~(dt_integer(V35))) & (V34 != V35))) & (![V36 : dat, V37 : dat, V38 : dat] : (($false & (~(dt_integer(V36))) & $false & (~(dt_integer(V37))) & $false & (~(dt_integer(V38)))) => ((V36 = V37) | (V36 = V38) | (V37 = V38))))) & named(Z39) & p_s(Z39, X27) & p_s(Z39, Y28) & dp_d(X27, W40) & dp_d(Y28, W40)) => (X27 = Y28)))).
tff(ax_5, axiom, ($true & (![Y41 : obj] : ~(p_s(Y41, i_b) & (?[V42 : dat] : (dp_d(Y41, V42) & (dt_integer(V42) & dt_int_ge1(V42)))))))).
tff(ax_6, axiom, (i_a = i_b)).
