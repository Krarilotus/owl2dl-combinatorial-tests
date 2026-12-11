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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) <=> p_r(Y2, X1)))).
tff(ax_2, axiom, (![V3 : dat] : (dt_def_dt(V3) <=> ((dt_integer(V3) & dt_int_ge1(V3)) | dt_string(V3))))).
tff(ax_3, axiom, (![X4 : obj, Y5 : obj, Z12 : obj] : ((named(X4) & named(Y5) & (![Y6 : obj] : (p_r(X4, Y6) => (![Y7 : obj, Y8 : obj] : ((p_r(Y6, Y7) & p_s(Y7, i_b) & p_r(Y6, Y8) & p_s(Y8, i_b)) => ((Y7 = Y8)))))) & (![Y9 : obj] : (p_r(Y5, Y9) => (![Y10 : obj, Y11 : obj] : ((p_r(Y9, Y10) & p_s(Y10, i_b) & p_r(Y9, Y11) & p_s(Y11, i_b)) => ((Y10 = Y11)))))) & named(Z12) & p_r(Z12, X4) & p_r(Z12, Y5)) => (X4 = Y5)))).
tff(ax_4, axiom, (![X13 : obj, Y14 : obj, Z21 : obj, W22 : dat] : ((named(X13) & named(Y14) & (![Y15 : obj] : ~(p_s(X13, Y15) & (![Y16 : obj, Y17 : obj] : ((p_s(Y16, Y15) & $false & p_s(Y17, Y15) & $false) => ((Y16 = Y17)))))) & (![Y18 : obj] : ~(p_s(Y14, Y18) & (![Y19 : obj, Y20 : obj] : ((p_s(Y19, Y18) & $false & p_s(Y20, Y18) & $false) => ((Y19 = Y20)))))) & named(Z21) & p_r(X13, Z21) & p_r(Y14, Z21) & dp_d(X13, W22) & dp_d(Y14, W22)) => (X13 = Y14)))).
tff(ax_5, axiom, (![X23 : obj, Y24 : obj, Z31 : obj] : ((named(X23) & named(Y24) & ($true & (![Y25 : obj] : ~(p_s(Y25, X23) & (?[V26 : dat, V27 : dat] : (dp_d(Y25, V26) & (dt_integer(V26) & dt_int_ge1(V26)) & dp_d(Y25, V27) & (dt_integer(V27) & dt_int_ge1(V27)) & (V26 != V27)))))) & ($true & (![Y28 : obj] : ~(p_s(Y28, Y24) & (?[V29 : dat, V30 : dat] : (dp_d(Y28, V29) & (dt_integer(V29) & dt_int_ge1(V29)) & dp_d(Y28, V30) & (dt_integer(V30) & dt_int_ge1(V30)) & (V29 != V30)))))) & named(Z31) & $true & $true) => (X23 = Y24)))).
tff(ax_6, axiom, $false).
