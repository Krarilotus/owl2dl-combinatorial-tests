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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj, Z3 : obj] : (($true & $true) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj, Z10 : obj, W11 : dat] : ((named(X4) & named(Y5) & (![Y6 : obj] : (p_s(X4, Y6) => (?[Y7 : obj] : ($false & $false)))) & (![Y8 : obj] : (p_s(Y5, Y8) => (?[Y9 : obj] : ($false & $false)))) & named(Z10) & p_s(Z10, X4) & p_s(Z10, Y5) & dp_d(X4, W11) & dp_d(Y5, W11)) => (X4 = Y5)))).
tff(ax_3, axiom, (![X12 : obj, Y13 : obj, Z22 : obj] : ((named(X12) & named(Y13) & (?[Y14 : obj, Y15 : obj] : (p_s(Y14, X12) & (?[Y16 : obj] : ($false & ((Y16 = i_a) | (Y16 = i_b)))) & p_s(Y15, X12) & (?[Y17 : obj] : ($false & ((Y17 = i_a) | (Y17 = i_b)))) & (Y14 != Y15))) & (?[Y18 : obj, Y19 : obj] : (p_s(Y18, Y13) & (?[Y20 : obj] : ($false & ((Y20 = i_a) | (Y20 = i_b)))) & p_s(Y19, Y13) & (?[Y21 : obj] : ($false & ((Y21 = i_a) | (Y21 = i_b)))) & (Y18 != Y19))) & named(Z22) & p_r(Z22, X12) & p_r(Z22, Y13)) => (X12 = Y13)))).
tff(ax_4, axiom, (![X23 : obj, Y24 : obj, Z29 : obj, W30 : dat] : ((named(X23) & named(Y24) & (![Y25 : obj] : ($true => (![V26 : dat] : (dp_d(Y25, V26) => ((V26 = lit_int_1)))))) & (![Y27 : obj] : ($true => (![V28 : dat] : (dp_d(Y27, V28) => ((V28 = lit_int_1)))))) & named(Z29) & p_s(Z29, X23) & p_s(Z29, Y24) & dp_d(X23, W30) & dp_d(Y24, W30)) => (X23 = Y24)))).
tff(ax_5, axiom, (![X31 : obj, Y32 : obj, Z35 : obj] : ((named(X31) & named(Y32) & ($true & (![Y33 : obj] : ~(p_s(X31, Y33) & $true))) & ($true & (![Y34 : obj] : ~(p_s(Y32, Y34) & $true))) & named(Z35) & p_r(X31, Z35) & p_r(Y32, Z35)) => (X31 = Y32)))).
tff(ax_6, axiom, ~(p_r(i_b, i_b))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
