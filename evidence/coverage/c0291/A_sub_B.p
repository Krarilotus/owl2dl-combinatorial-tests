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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => $true))).
tff(ax_3, axiom, (![X5 : obj] : ~(p_s(X5, X5)))).
tff(ax_4, axiom, (![X6 : obj, V7 : dat] : ($false => $true))).
tff(ax_5, axiom, (![X8 : obj, Y9 : obj, Z40 : obj, W41 : dat] : ((named(X8) & named(Y9) & ((?[Y10 : obj, Y11 : obj] : (p_s(Y10, X8) & (?[Y12 : obj, Y13 : obj] : (p_s(Y12, Y10) & c_A(Y12) & p_s(Y13, Y10) & c_A(Y13) & (Y12 != Y13))) & p_s(Y11, X8) & (?[Y14 : obj, Y15 : obj] : (p_s(Y14, Y11) & c_A(Y14) & p_s(Y15, Y11) & c_A(Y15) & (Y14 != Y15))) & (Y10 != Y11))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(Y16, X8) & (?[Y19 : obj, Y20 : obj] : (p_s(Y19, Y16) & c_A(Y19) & p_s(Y20, Y16) & c_A(Y20) & (Y19 != Y20))) & p_s(Y17, X8) & (?[Y21 : obj, Y22 : obj] : (p_s(Y21, Y17) & c_A(Y21) & p_s(Y22, Y17) & c_A(Y22) & (Y21 != Y22))) & p_s(Y18, X8) & (?[Y23 : obj, Y24 : obj] : (p_s(Y23, Y18) & c_A(Y23) & p_s(Y24, Y18) & c_A(Y24) & (Y23 != Y24)))) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))) & ((?[Y25 : obj, Y26 : obj] : (p_s(Y25, Y9) & (?[Y27 : obj, Y28 : obj] : (p_s(Y27, Y25) & c_A(Y27) & p_s(Y28, Y25) & c_A(Y28) & (Y27 != Y28))) & p_s(Y26, Y9) & (?[Y29 : obj, Y30 : obj] : (p_s(Y29, Y26) & c_A(Y29) & p_s(Y30, Y26) & c_A(Y30) & (Y29 != Y30))) & (Y25 != Y26))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y31, Y9) & (?[Y34 : obj, Y35 : obj] : (p_s(Y34, Y31) & c_A(Y34) & p_s(Y35, Y31) & c_A(Y35) & (Y34 != Y35))) & p_s(Y32, Y9) & (?[Y36 : obj, Y37 : obj] : (p_s(Y36, Y32) & c_A(Y36) & p_s(Y37, Y32) & c_A(Y37) & (Y36 != Y37))) & p_s(Y33, Y9) & (?[Y38 : obj, Y39 : obj] : (p_s(Y38, Y33) & c_A(Y38) & p_s(Y39, Y33) & c_A(Y39) & (Y38 != Y39)))) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & named(Z40) & $true & $true & dp_d(X8, W41) & dp_d(Y9, W41)) => (X8 = Y9)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
