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
tff(ax_1, axiom, (![X1 : obj] : (p_r(i_a, X1) => (![Y2 : obj, Y3 : obj] : ((p_s(X1, Y2) & $true & p_s(X1, Y3) & $true) => ((Y2 = Y3))))))).
tff(ax_2, axiom, (![X4 : obj] : ~((![Y5 : obj] : (p_s(X4, Y5) => p_r(i_b, Y5))) & ((X4 = i_a) | (X4 = i_b))))).
tff(ax_3, axiom, (![X6 : obj] : p_s(X6, X6))).
tff(ax_4, axiom, (![X7 : obj, V8 : dat] : ($false => (((V8 = lit_int_1)) & dt_string(V8))))).
tff(ax_5, axiom, (![X9 : obj, Y10 : obj, W15 : dat] : ((named(X9) & named(Y10) & (?[Y11 : obj] : ($false & (?[Y12 : obj] : (p_r(Y12, Y11) & ((Y12 = i_a) | (Y12 = i_b)))))) & (?[Y13 : obj] : ($false & (?[Y14 : obj] : (p_r(Y14, Y13) & ((Y14 = i_a) | (Y14 = i_b)))))) & dp_d(X9, W15) & dp_d(Y10, W15)) => (X9 = Y10)))).
tff(ax_6, axiom, (![X16 : obj, Y17 : obj, Z38 : obj] : ((named(X16) & named(Y17) & ((?[Y18 : obj, Y19 : obj] : (p_s(Y18, X16) & (![V20 : dat] : (dp_d(Y18, V20) => ((V20 = lit_int_0) | (V20 = lit_int_1)))) & p_s(Y19, X16) & (![V21 : dat] : (dp_d(Y19, V21) => ((V21 = lit_int_0) | (V21 = lit_int_1)))) & (Y18 != Y19))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y22, X16) & (![V25 : dat] : (dp_d(Y22, V25) => ((V25 = lit_int_0) | (V25 = lit_int_1)))) & p_s(Y23, X16) & (![V26 : dat] : (dp_d(Y23, V26) => ((V26 = lit_int_0) | (V26 = lit_int_1)))) & p_s(Y24, X16) & (![V27 : dat] : (dp_d(Y24, V27) => ((V27 = lit_int_0) | (V27 = lit_int_1))))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & ((?[Y28 : obj, Y29 : obj] : (p_s(Y28, Y17) & (![V30 : dat] : (dp_d(Y28, V30) => ((V30 = lit_int_0) | (V30 = lit_int_1)))) & p_s(Y29, Y17) & (![V31 : dat] : (dp_d(Y29, V31) => ((V31 = lit_int_0) | (V31 = lit_int_1)))) & (Y28 != Y29))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y32, Y17) & (![V35 : dat] : (dp_d(Y32, V35) => ((V35 = lit_int_0) | (V35 = lit_int_1)))) & p_s(Y33, Y17) & (![V36 : dat] : (dp_d(Y33, V36) => ((V36 = lit_int_0) | (V36 = lit_int_1)))) & p_s(Y34, Y17) & (![V37 : dat] : (dp_d(Y34, V37) => ((V37 = lit_int_0) | (V37 = lit_int_1))))) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))) & named(Z38) & p_s(Z38, X16) & p_s(Z38, Y17)) => (X16 = Y17)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
