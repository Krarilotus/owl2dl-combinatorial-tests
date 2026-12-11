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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => ((?[Y3 : obj] : (p_s(X1, Y3) & ($true & (![Y4 : obj] : ~(p_s(Y3, Y4) & ((Y4 = i_a))))))) & (![Y5 : obj, Y6 : obj] : ((p_s(X1, Y5) & ($true & (![Y7 : obj] : ~(p_s(Y5, Y7) & ((Y7 = i_a))))) & p_s(X1, Y6) & ($true & (![Y8 : obj] : ~(p_s(Y6, Y8) & ((Y8 = i_a)))))) => ((Y5 = Y6)))))))).
tff(ax_2, axiom, (![X9 : obj, Y10 : obj] : (p_r(Y10, X9) => ($true & (![Y11 : obj] : ~(p_r(Y11, Y10) & ((?[Y12 : obj, Y13 : obj] : (p_r(Y12, Y11) & ((Y12 = i_b)) & p_r(Y13, Y11) & ((Y13 = i_b)) & (Y12 != Y13))) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_r(Y14, Y11) & ((Y14 = i_b)) & p_r(Y15, Y11) & ((Y15 = i_b)) & p_r(Y16, Y11) & ((Y16 = i_b))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))))))))).
tff(ax_3, axiom, (![X17 : obj, X18 : obj, Y19 : obj] : ((p_s(X17, Y19) & p_s(X18, Y19)) => (X17 = X18)))).
tff(ax_4, axiom, (![X20 : obj, V21 : dat] : (dp_d(X20, V21) <=> $false))).
tff(ax_5, axiom, (![X22 : obj, V23 : dat] : ($false => ((dt_integer(V23) & dt_int_ge1(V23)) | dt_string(V23))))).
tff(ax_6, axiom, (![X24 : obj, Y25 : obj, Z34 : obj, W35 : dat] : ((named(X24) & named(Y25) & (![Y26 : obj] : ~(p_r(Y26, X24) & ((?[Y27 : obj] : (p_s(Y26, Y27) & c_B(Y27))) & (![Y28 : obj, Y29 : obj] : ((p_s(Y26, Y28) & c_B(Y28) & p_s(Y26, Y29) & c_B(Y29)) => ((Y28 = Y29))))))) & (![Y30 : obj] : ~(p_r(Y30, Y25) & ((?[Y31 : obj] : (p_s(Y30, Y31) & c_B(Y31))) & (![Y32 : obj, Y33 : obj] : ((p_s(Y30, Y32) & c_B(Y32) & p_s(Y30, Y33) & c_B(Y33)) => ((Y32 = Y33))))))) & named(Z34) & p_s(Z34, X24) & p_s(Z34, Y25) & dp_d(X24, W35) & dp_d(Y25, W35)) => (X24 = Y25)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
