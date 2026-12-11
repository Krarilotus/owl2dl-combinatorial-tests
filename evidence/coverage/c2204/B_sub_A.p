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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (![Y3 : obj, Y4 : obj] : ((p_s(Y3, Y2) & (![V5 : dat] : ~(dp_d(Y3, V5) & ((V5 = lit_int_0) | (V5 = lit_int_1)))) & p_s(Y4, Y2) & (![V6 : dat] : ~(dp_d(Y4, V6) & ((V6 = lit_int_0) | (V6 = lit_int_1))))) => ((Y3 = Y4))))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj, Y9 : obj] : ((p_r(X7, Y8) & p_r(X7, Y9)) => (Y8 = Y9)))).
tff(ax_3, axiom, (![X10 : obj] : ~(p_r(X10, X10)))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj] : (p_r(X11, Y12) => ~(p_r(Y12, X11))))).
tff(ax_5, axiom, (![X13 : obj, Y14 : obj, Z19 : obj] : ((named(X13) & named(Y14) & ($true & (![Y15 : obj] : ~(p_s(X13, Y15) & (?[Y16 : obj] : ($true & dp_d(Y16, lit_int_0)))))) & ($true & (![Y17 : obj] : ~(p_s(Y14, Y17) & (?[Y18 : obj] : ($true & dp_d(Y18, lit_int_0)))))) & named(Z19) & p_s(Z19, X13) & p_s(Z19, Y14)) => (X13 = Y14)))).
tff(ax_6, axiom, (![X20 : obj, Y21 : obj, Z34 : obj, W35 : dat] : ((named(X20) & named(Y21) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(Y22, X20) & (![V25 : dat] : (dp_d(Y22, V25) => dt_integer(V25))) & p_r(Y23, X20) & (![V26 : dat] : (dp_d(Y23, V26) => dt_integer(V26))) & p_r(Y24, X20) & (![V27 : dat] : (dp_d(Y24, V27) => dt_integer(V27)))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_r(Y28, Y21) & (![V31 : dat] : (dp_d(Y28, V31) => dt_integer(V31))) & p_r(Y29, Y21) & (![V32 : dat] : (dp_d(Y29, V32) => dt_integer(V32))) & p_r(Y30, Y21) & (![V33 : dat] : (dp_d(Y30, V33) => dt_integer(V33)))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))) & named(Z34) & $true & $true & dp_d(X20, W35) & dp_d(Y21, W35)) => (X20 = Y21)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
