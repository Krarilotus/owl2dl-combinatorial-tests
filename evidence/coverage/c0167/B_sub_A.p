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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) <=> p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, X4 : obj, Y5 : obj] : ((p_s(Y5, X3) & p_s(Y5, X4)) => (X3 = X4)))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, W16 : dat] : ((named(X6) & named(Y7) & (?[Y8 : obj, Y9 : obj] : (p_s(X6, Y8) & (?[Y10 : obj] : (p_r(Y8, Y10) & ((Y10 = i_a)))) & p_s(X6, Y9) & (?[Y11 : obj] : (p_r(Y9, Y11) & ((Y11 = i_a)))) & (Y8 != Y9))) & (?[Y12 : obj, Y13 : obj] : (p_s(Y7, Y12) & (?[Y14 : obj] : (p_r(Y12, Y14) & ((Y14 = i_a)))) & p_s(Y7, Y13) & (?[Y15 : obj] : (p_r(Y13, Y15) & ((Y15 = i_a)))) & (Y12 != Y13))) & dp_d(X6, W16) & dp_d(Y7, W16)) => (X6 = Y7)))).
tff(ax_4, axiom, (![X17 : obj, Y18 : obj, Z19 : obj] : ((named(X17) & named(Y18) & $true & $true & named(Z19) & p_s(Z19, X17) & p_s(Z19, Y18)) => (X17 = Y18)))).
tff(ax_5, axiom, (![X20 : obj, Y21 : obj, Z34 : obj, W35 : dat] : ((named(X20) & named(Y21) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(X20, Y22) & (![V25 : dat] : (dp_d(Y22, V25) => (dt_integer(V25) & dt_int_le0(V25)))) & p_r(X20, Y23) & (![V26 : dat] : (dp_d(Y23, V26) => (dt_integer(V26) & dt_int_le0(V26)))) & p_r(X20, Y24) & (![V27 : dat] : (dp_d(Y24, V27) => (dt_integer(V27) & dt_int_le0(V27))))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_r(Y21, Y28) & (![V31 : dat] : (dp_d(Y28, V31) => (dt_integer(V31) & dt_int_le0(V31)))) & p_r(Y21, Y29) & (![V32 : dat] : (dp_d(Y29, V32) => (dt_integer(V32) & dt_int_le0(V32)))) & p_r(Y21, Y30) & (![V33 : dat] : (dp_d(Y30, V33) => (dt_integer(V33) & dt_int_le0(V33))))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))) & named(Z34) & p_s(X20, Z34) & p_s(Y21, Z34) & dp_d(X20, W35) & dp_d(Y21, W35)) => (X20 = Y21)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
