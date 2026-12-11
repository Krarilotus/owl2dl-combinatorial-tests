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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ((![V2 : dat, V3 : dat] : (($false & ((V2 = lit_int_1)) & $false & ((V3 = lit_int_1))) => ((V2 = V3)))) | p_s(X1, i_a))))).
tff(ax_2, axiom, (![X4 : obj] : ~((![V5 : dat, V6 : dat] : (($false & ((V5 = lit_int_1)) & $false & ((V6 = lit_int_1))) => ((V5 = V6)))) & p_s(X4, i_a)))).
tff(ax_3, axiom, (![X7 : obj] : p_s(X7, X7))).
tff(ax_4, axiom, (![X8 : obj, V9 : dat] : (dp_d(X8, V9) => (?[Y10 : obj] : (p_s(X8, Y10) & (?[Y11 : obj] : (p_r(Y10, Y11) & p_s(Y11, Y11)))))))).
tff(ax_5, axiom, (![X12 : obj, Y13 : obj, Z32 : obj] : ((named(X12) & named(Y13) & ((?[Y14 : obj] : (p_s(X12, Y14) & (?[Y15 : obj, Y16 : obj] : (p_s(Y14, Y15) & c_B(Y15) & p_s(Y14, Y16) & c_B(Y16) & (Y15 != Y16))))) & (![Y17 : obj, Y18 : obj] : ((p_s(X12, Y17) & (?[Y19 : obj, Y20 : obj] : (p_s(Y17, Y19) & c_B(Y19) & p_s(Y17, Y20) & c_B(Y20) & (Y19 != Y20))) & p_s(X12, Y18) & (?[Y21 : obj, Y22 : obj] : (p_s(Y18, Y21) & c_B(Y21) & p_s(Y18, Y22) & c_B(Y22) & (Y21 != Y22)))) => ((Y17 = Y18))))) & ((?[Y23 : obj] : (p_s(Y13, Y23) & (?[Y24 : obj, Y25 : obj] : (p_s(Y23, Y24) & c_B(Y24) & p_s(Y23, Y25) & c_B(Y25) & (Y24 != Y25))))) & (![Y26 : obj, Y27 : obj] : ((p_s(Y13, Y26) & (?[Y28 : obj, Y29 : obj] : (p_s(Y26, Y28) & c_B(Y28) & p_s(Y26, Y29) & c_B(Y29) & (Y28 != Y29))) & p_s(Y13, Y27) & (?[Y30 : obj, Y31 : obj] : (p_s(Y27, Y30) & c_B(Y30) & p_s(Y27, Y31) & c_B(Y31) & (Y30 != Y31)))) => ((Y26 = Y27))))) & named(Z32) & $true & $true) => (X12 = Y13)))).
tff(ax_6, axiom, ~($false)).
tff(ax_7, axiom, (i_a != i_b)).
