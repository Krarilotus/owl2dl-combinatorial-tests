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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (![Y3 : obj, Y4 : obj] : ((p_r(Y3, Y2) & (?[Y5 : obj, Y6 : obj] : (p_r(Y3, Y5) & p_s(i_a, Y5) & p_r(Y3, Y6) & p_s(i_a, Y6) & (Y5 != Y6))) & p_r(Y4, Y2) & (?[Y7 : obj, Y8 : obj] : (p_r(Y4, Y7) & p_s(i_a, Y7) & p_r(Y4, Y8) & p_s(i_a, Y8) & (Y7 != Y8)))) => ((Y3 = Y4))))))).
tff(ax_2, axiom, (![X9 : obj, X10 : obj, Y11 : obj] : ((p_r(Y11, X9) & p_r(Y11, X10)) => (X9 = X10)))).
tff(ax_3, axiom, (![X12 : obj, V13 : dat] : (dp_d(X12, V13) => $true))).
tff(ax_4, axiom, (![X14 : obj, V15 : dat] : (dp_d(X14, V15) => (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(Y16, X14) & ((?[Y19 : obj, Y20 : obj] : (p_r(Y16, Y19) & $true & p_r(Y16, Y20) & $true & (Y19 != Y20))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y16, Y21) & $true & p_r(Y16, Y22) & $true & p_r(Y16, Y23) & $true) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))) & p_s(Y17, X14) & ((?[Y24 : obj, Y25 : obj] : (p_r(Y17, Y24) & $true & p_r(Y17, Y25) & $true & (Y24 != Y25))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y17, Y26) & $true & p_r(Y17, Y27) & $true & p_r(Y17, Y28) & $true) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))) & p_s(Y18, X14) & ((?[Y29 : obj, Y30 : obj] : (p_r(Y18, Y29) & $true & p_r(Y18, Y30) & $true & (Y29 != Y30))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y18, Y31) & $true & p_r(Y18, Y32) & $true & p_r(Y18, Y33) & $true) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33)))))) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))))).
tff(ax_5, axiom, (![X34 : obj, Y35 : obj, Z38 : obj] : ((named(X34) & named(Y35) & (?[Y36 : obj] : ($false & (~($false)))) & (?[Y37 : obj] : ($false & (~($false)))) & named(Z38) & $true & $true) => (X34 = Y35)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
