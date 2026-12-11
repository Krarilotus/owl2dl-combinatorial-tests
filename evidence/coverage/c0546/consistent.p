% Question: consistency
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (c_B(X1) | $true)))).
tff(ax_2, axiom, (![X2 : obj] : ~(c_B(X2) & $true))).
tff(ax_3, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => ((?[Y5 : obj, Y6 : obj] : (p_r(Y5, X3) & ((?[V7 : dat] : (dp_d(Y5, V7) & dt_string(V7))) & (![V8 : dat, V9 : dat] : ((dp_d(Y5, V8) & dt_string(V8) & dp_d(Y5, V9) & dt_string(V9)) => ((V8 = V9))))) & p_r(Y6, X3) & ((?[V10 : dat] : (dp_d(Y6, V10) & dt_string(V10))) & (![V11 : dat, V12 : dat] : ((dp_d(Y6, V11) & dt_string(V11) & dp_d(Y6, V12) & dt_string(V12)) => ((V11 = V12))))) & (Y5 != Y6))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y13, X3) & ((?[V16 : dat] : (dp_d(Y13, V16) & dt_string(V16))) & (![V17 : dat, V18 : dat] : ((dp_d(Y13, V17) & dt_string(V17) & dp_d(Y13, V18) & dt_string(V18)) => ((V17 = V18))))) & p_r(Y14, X3) & ((?[V19 : dat] : (dp_d(Y14, V19) & dt_string(V19))) & (![V20 : dat, V21 : dat] : ((dp_d(Y14, V20) & dt_string(V20) & dp_d(Y14, V21) & dt_string(V21)) => ((V20 = V21))))) & p_r(Y15, X3) & ((?[V22 : dat] : (dp_d(Y15, V22) & dt_string(V22))) & (![V23 : dat, V24 : dat] : ((dp_d(Y15, V23) & dt_string(V23) & dp_d(Y15, V24) & dt_string(V24)) => ((V23 = V24)))))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))))))).
tff(ax_4, axiom, (![X25 : obj, Y26 : obj] : ($false => ((?[Y27 : obj] : (p_r(X25, Y27) & (?[V28 : dat] : (dp_d(Y27, V28) & ((V28 = lit_int_1)))))) & (![Y29 : obj, Y30 : obj] : ((p_r(X25, Y29) & (?[V31 : dat] : (dp_d(Y29, V31) & ((V31 = lit_int_1)))) & p_r(X25, Y30) & (?[V32 : dat] : (dp_d(Y30, V32) & ((V32 = lit_int_1))))) => ((Y29 = Y30)))))))).
tff(ax_5, axiom, (![X33 : obj, Y34 : obj] : (p_r(Y34, X33) => (![V35 : dat] : ($false => (~(dt_integer(V35)))))))).
tff(ax_6, axiom, (![X36 : obj, Y37 : obj] : (p_s(Y37, X36) => (p_r(X36, X36) & $true)))).
tff(ax_7, axiom, (i_a != i_b)).
