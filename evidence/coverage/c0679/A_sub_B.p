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
tff(ax_1, axiom, (![X1 : obj] : (((X1 = i_b)) => ((?[Y2 : obj, Y3 : obj] : (p_s(X1, Y2) & p_s(Y2, Y2) & p_s(X1, Y3) & p_s(Y3, Y3) & (Y2 != Y3))) & (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_s(X1, Y4) & p_s(Y4, Y4) & p_s(X1, Y5) & p_s(Y5, Y5) & p_s(X1, Y6) & p_s(Y6, Y6)) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6)))))))).
tff(ax_2, axiom, (![X7 : obj] : ~((?[Y8 : obj] : (p_s(Y8, X7) & p_s(Y8, i_b))) & ((X7 = i_a) | (X7 = i_b))))).
tff(ax_3, axiom, (![X9 : obj, V10 : dat] : ($false => ((?[Y11 : obj] : (p_r(X9, Y11) & ((?[Y12 : obj] : (p_r(Y11, Y12) & c_B(Y12))) & (![Y13 : obj, Y14 : obj] : ((p_r(Y11, Y13) & c_B(Y13) & p_r(Y11, Y14) & c_B(Y14)) => ((Y13 = Y14))))))) & (![Y15 : obj, Y16 : obj] : ((p_r(X9, Y15) & ((?[Y17 : obj] : (p_r(Y15, Y17) & c_B(Y17))) & (![Y18 : obj, Y19 : obj] : ((p_r(Y15, Y18) & c_B(Y18) & p_r(Y15, Y19) & c_B(Y19)) => ((Y18 = Y19))))) & p_r(X9, Y16) & ((?[Y20 : obj] : (p_r(Y16, Y20) & c_B(Y20))) & (![Y21 : obj, Y22 : obj] : ((p_r(Y16, Y21) & c_B(Y21) & p_r(Y16, Y22) & c_B(Y22)) => ((Y21 = Y22)))))) => ((Y15 = Y16)))))))).
tff(ax_4, axiom, (![X23 : obj, Y24 : obj, Z37 : obj, W38 : dat] : ((named(X23) & named(Y24) & (?[Y25 : obj] : (p_r(Y25, X23) & ((?[V26 : dat, V27 : dat] : ($false & $true & $false & $true & (V26 != V27))) & (![V28 : dat, V29 : dat, V30 : dat] : (($false & $true & $false & $true & $false & $true) => ((V28 = V29) | (V28 = V30) | (V29 = V30))))))) & (?[Y31 : obj] : (p_r(Y31, Y24) & ((?[V32 : dat, V33 : dat] : ($false & $true & $false & $true & (V32 != V33))) & (![V34 : dat, V35 : dat, V36 : dat] : (($false & $true & $false & $true & $false & $true) => ((V34 = V35) | (V34 = V36) | (V35 = V36))))))) & named(Z37) & p_r(Z37, X23) & p_r(Z37, Y24) & dp_d(X23, W38) & dp_d(Y24, W38)) => (X23 = Y24)))).
tff(ax_5, axiom, (![X39 : obj, Y40 : obj, Z41 : obj] : ((named(X39) & named(Y40) & (p_r(X39, X39) | p_s(X39, X39)) & (p_r(Y40, Y40) | p_s(Y40, Y40)) & named(Z41) & $true & $true) => (X39 = Y40)))).
tff(ax_6, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
