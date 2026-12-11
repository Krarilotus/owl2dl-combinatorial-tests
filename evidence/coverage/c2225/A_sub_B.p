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
tff(ax_1, axiom, (![X1 : obj, V2 : dat] : ~(dp_d(X1, V2) & $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Z21 : obj, W22 : dat] : ((named(X3) & named(Y4) & (?[Y5 : obj, Y6 : obj] : (p_r(Y5, X3) & (![V7 : dat, V8 : dat, V9 : dat] : ((dp_d(Y5, V7) & (dt_integer(V7) & dt_int_le0(V7)) & dp_d(Y5, V8) & (dt_integer(V8) & dt_int_le0(V8)) & dp_d(Y5, V9) & (dt_integer(V9) & dt_int_le0(V9))) => ((V7 = V8) | (V7 = V9) | (V8 = V9)))) & p_r(Y6, X3) & (![V10 : dat, V11 : dat, V12 : dat] : ((dp_d(Y6, V10) & (dt_integer(V10) & dt_int_le0(V10)) & dp_d(Y6, V11) & (dt_integer(V11) & dt_int_le0(V11)) & dp_d(Y6, V12) & (dt_integer(V12) & dt_int_le0(V12))) => ((V10 = V11) | (V10 = V12) | (V11 = V12)))) & (Y5 != Y6))) & (?[Y13 : obj, Y14 : obj] : (p_r(Y13, Y4) & (![V15 : dat, V16 : dat, V17 : dat] : ((dp_d(Y13, V15) & (dt_integer(V15) & dt_int_le0(V15)) & dp_d(Y13, V16) & (dt_integer(V16) & dt_int_le0(V16)) & dp_d(Y13, V17) & (dt_integer(V17) & dt_int_le0(V17))) => ((V15 = V16) | (V15 = V17) | (V16 = V17)))) & p_r(Y14, Y4) & (![V18 : dat, V19 : dat, V20 : dat] : ((dp_d(Y14, V18) & (dt_integer(V18) & dt_int_le0(V18)) & dp_d(Y14, V19) & (dt_integer(V19) & dt_int_le0(V19)) & dp_d(Y14, V20) & (dt_integer(V20) & dt_int_le0(V20))) => ((V18 = V19) | (V18 = V20) | (V19 = V20)))) & (Y13 != Y14))) & named(Z21) & p_r(X3, Z21) & p_r(Y4, Z21) & dp_d(X3, W22) & dp_d(Y4, W22)) => (X3 = Y4)))).
tff(ax_3, axiom, (![X23 : obj, Y24 : obj, Z27 : obj] : ((named(X23) & named(Y24) & (![V25 : dat] : (dp_d(X23, V25) => (~(dt_string(V25))))) & (![V26 : dat] : (dp_d(Y24, V26) => (~(dt_string(V26))))) & named(Z27) & $true & $true) => (X23 = Y24)))).
tff(ax_4, axiom, dp_d(i_b, lit_int_1)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
