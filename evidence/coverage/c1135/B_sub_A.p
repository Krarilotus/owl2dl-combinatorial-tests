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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => ((?[Y3 : obj] : (p_s(X1, Y3) & (?[Y4 : obj, Y5 : obj] : (p_s(Y3, Y4) & c_A(Y4) & p_s(Y3, Y5) & c_A(Y5) & (Y4 != Y5))))) & (![Y6 : obj, Y7 : obj] : ((p_s(X1, Y6) & (?[Y8 : obj, Y9 : obj] : (p_s(Y6, Y8) & c_A(Y8) & p_s(Y6, Y9) & c_A(Y9) & (Y8 != Y9))) & p_s(X1, Y7) & (?[Y10 : obj, Y11 : obj] : (p_s(Y7, Y10) & c_A(Y10) & p_s(Y7, Y11) & c_A(Y11) & (Y10 != Y11)))) => ((Y6 = Y7)))))))).
tff(ax_2, axiom, (![X12 : obj, Y13 : obj, Y14 : obj] : ((p_r(X12, Y13) & p_r(X12, Y14)) => (Y13 = Y14)))).
tff(ax_3, axiom, (![X15 : obj, X16 : obj, Y17 : obj] : ((p_s(X15, Y17) & p_s(X16, Y17)) => (X15 = X16)))).
tff(ax_4, axiom, (![X18 : obj, V19 : dat] : (dp_d(X18, V19) => $true))).
tff(ax_5, axiom, (![X20 : obj, Y21 : obj, Z32 : obj] : ((named(X20) & named(Y21) & (~(((?[Y22 : obj, Y23 : obj] : (p_s(X20, Y22) & $false & p_s(X20, Y23) & $false & (Y22 != Y23))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(X20, Y24) & $false & p_s(X20, Y25) & $false & p_s(X20, Y26) & $false) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))))) & (~(((?[Y27 : obj, Y28 : obj] : (p_s(Y21, Y27) & $false & p_s(Y21, Y28) & $false & (Y27 != Y28))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y21, Y29) & $false & p_s(Y21, Y30) & $false & p_s(Y21, Y31) & $false) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31))))))) & named(Z32) & p_s(Z32, X20) & p_s(Z32, Y21)) => (X20 = Y21)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
