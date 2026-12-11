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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ((![V2 : dat] : ($false => (dt_integer(V2) & dt_int_ge1(V2)))) | $true)))).
tff(ax_2, axiom, (![X3 : obj] : ~((![V4 : dat] : ($false => (dt_integer(V4) & dt_int_ge1(V4)))) & $true))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : (dp_d(X5, V6) <=> $false))).
tff(ax_4, axiom, (![X7 : obj, V8 : dat] : (dp_d(X7, V8) => (((V8 = lit_int_0) | (V8 = lit_int_1)) & dt_string(V8))))).
tff(ax_5, axiom, (![X9 : obj, Y10 : obj, Z27 : obj] : ((named(X9) & named(Y10) & (?[Y11 : obj, Y12 : obj] : (p_s(Y11, X9) & ((?[V13 : dat] : (dp_d(Y11, V13) & dt_integer(V13))) & (![V14 : dat, V15 : dat] : ((dp_d(Y11, V14) & dt_integer(V14) & dp_d(Y11, V15) & dt_integer(V15)) => ((V14 = V15))))) & p_s(Y12, X9) & ((?[V16 : dat] : (dp_d(Y12, V16) & dt_integer(V16))) & (![V17 : dat, V18 : dat] : ((dp_d(Y12, V17) & dt_integer(V17) & dp_d(Y12, V18) & dt_integer(V18)) => ((V17 = V18))))) & (Y11 != Y12))) & (?[Y19 : obj, Y20 : obj] : (p_s(Y19, Y10) & ((?[V21 : dat] : (dp_d(Y19, V21) & dt_integer(V21))) & (![V22 : dat, V23 : dat] : ((dp_d(Y19, V22) & dt_integer(V22) & dp_d(Y19, V23) & dt_integer(V23)) => ((V22 = V23))))) & p_s(Y20, Y10) & ((?[V24 : dat] : (dp_d(Y20, V24) & dt_integer(V24))) & (![V25 : dat, V26 : dat] : ((dp_d(Y20, V25) & dt_integer(V25) & dp_d(Y20, V26) & dt_integer(V26)) => ((V25 = V26))))) & (Y19 != Y20))) & named(Z27) & $true & $true) => (X9 = Y10)))).
tff(ax_6, axiom, (?[Y28 : obj] : (p_s(i_a, Y28) & ($true & (![Y29 : obj] : ~(p_r(Y29, Y28) & p_s(Y29, Y29))))))).
