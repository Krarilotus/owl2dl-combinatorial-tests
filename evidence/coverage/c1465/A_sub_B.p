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
tff(ax_1, axiom, (![X1 : obj] : ((?[Y2 : obj] : (p_r(X1, Y2) & ((Y2 = i_a) | (Y2 = i_b)))) => $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) <=> p_r(Y4, X3)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) <=> p_s(X5, Y6)))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z25 : obj, W26 : dat] : ((named(X7) & named(Y8) & (?[Y9 : obj, Y10 : obj] : (p_r(Y9, X7) & ((?[Y11 : obj] : (p_r(Y9, Y11) & $false)) & (![Y12 : obj, Y13 : obj] : ((p_r(Y9, Y12) & $false & p_r(Y9, Y13) & $false) => ((Y12 = Y13))))) & p_r(Y10, X7) & ((?[Y14 : obj] : (p_r(Y10, Y14) & $false)) & (![Y15 : obj, Y16 : obj] : ((p_r(Y10, Y15) & $false & p_r(Y10, Y16) & $false) => ((Y15 = Y16))))) & (Y9 != Y10))) & (?[Y17 : obj, Y18 : obj] : (p_r(Y17, Y8) & ((?[Y19 : obj] : (p_r(Y17, Y19) & $false)) & (![Y20 : obj, Y21 : obj] : ((p_r(Y17, Y20) & $false & p_r(Y17, Y21) & $false) => ((Y20 = Y21))))) & p_r(Y18, Y8) & ((?[Y22 : obj] : (p_r(Y18, Y22) & $false)) & (![Y23 : obj, Y24 : obj] : ((p_r(Y18, Y23) & $false & p_r(Y18, Y24) & $false) => ((Y23 = Y24))))) & (Y17 != Y18))) & named(Z25) & p_s(X7, Z25) & p_s(Y8, Z25) & dp_d(X7, W26) & dp_d(Y8, W26)) => (X7 = Y8)))).
tff(ax_5, axiom, (![X27 : obj, Y28 : obj, Z29 : obj] : ((named(X27) & named(Y28) & $true & $true & named(Z29) & p_s(X27, Z29) & p_s(Y28, Z29)) => (X27 = Y28)))).
tff(ax_6, axiom, (![X30 : obj, Y31 : obj, Z36 : obj, W37 : dat] : ((named(X30) & named(Y31) & (?[Y32 : obj] : ($true & (![V33 : dat] : (dp_d(Y32, V33) => $true)))) & (?[Y34 : obj] : ($true & (![V35 : dat] : (dp_d(Y34, V35) => $true)))) & named(Z36) & p_s(X30, Z36) & p_s(Y31, Z36) & dp_d(X30, W37) & dp_d(Y31, W37)) => (X30 = Y31)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
