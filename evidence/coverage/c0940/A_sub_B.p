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
tff(ax_1, axiom, (![X1 : obj] : (p_s(X1, i_b) <=> (?[Y2 : obj] : (p_r(Y2, X1) & $true))))).
tff(ax_2, axiom, (![X3 : obj] : ~(p_r(X3, X3) & (?[Y4 : obj, Y5 : obj] : (p_s(X3, Y4) & $false & p_s(X3, Y5) & $false & (Y4 != Y5)))))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : ($false => (?[Y8 : obj] : (p_s(Y8, Y7) & (![Y9 : obj, Y10 : obj] : ((p_r(Y9, Y8) & p_r(Y9, Y9) & p_r(Y10, Y8) & p_r(Y10, Y10)) => ((Y9 = Y10))))))))).
tff(ax_4, axiom, (![X11 : obj, V12 : dat] : (dp_d(X11, V12) => (dt_integer(V12) & dt_string(V12))))).
tff(ax_5, axiom, (![X13 : obj, Y14 : obj, Z27 : obj, W28 : dat] : ((named(X13) & named(Y14) & ((?[Y15 : obj] : (p_s(X13, Y15) & (![V16 : dat] : ~(dp_d(Y15, V16) & (dt_integer(V16) & dt_int_le0(V16)))))) & (![Y17 : obj, Y18 : obj] : ((p_s(X13, Y17) & (![V19 : dat] : ~(dp_d(Y17, V19) & (dt_integer(V19) & dt_int_le0(V19)))) & p_s(X13, Y18) & (![V20 : dat] : ~(dp_d(Y18, V20) & (dt_integer(V20) & dt_int_le0(V20))))) => ((Y17 = Y18))))) & ((?[Y21 : obj] : (p_s(Y14, Y21) & (![V22 : dat] : ~(dp_d(Y21, V22) & (dt_integer(V22) & dt_int_le0(V22)))))) & (![Y23 : obj, Y24 : obj] : ((p_s(Y14, Y23) & (![V25 : dat] : ~(dp_d(Y23, V25) & (dt_integer(V25) & dt_int_le0(V25)))) & p_s(Y14, Y24) & (![V26 : dat] : ~(dp_d(Y24, V26) & (dt_integer(V26) & dt_int_le0(V26))))) => ((Y23 = Y24))))) & named(Z27) & p_s(Z27, X13) & p_s(Z27, Y14) & dp_d(X13, W28) & dp_d(Y14, W28)) => (X13 = Y14)))).
tff(ax_6, axiom, ((?[Y29 : obj] : (p_s(Y29, i_a) & (![Y30 : obj] : ($false => p_s(Y30, Y30))))) & (![Y31 : obj, Y32 : obj] : ((p_s(Y31, i_a) & (![Y33 : obj] : ($false => p_s(Y33, Y33))) & p_s(Y32, i_a) & (![Y34 : obj] : ($false => p_s(Y34, Y34)))) => ((Y31 = Y32)))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
