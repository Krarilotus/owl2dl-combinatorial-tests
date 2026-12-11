% Question: A_sub_B
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_s(X1, X2) & p_r(X3, X2)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_r(Y5, X4) => (~((![Y6 : obj] : (p_s(Y6, X4) => p_s(i_a, Y6)))))))).
tff(ax_3, axiom, (![X7 : obj, V8 : dat, V9 : dat] : (($false & $false) => (V8 = V9)))).
tff(ax_4, axiom, (![X10 : obj, Y11 : obj, Z42 : obj] : ((named(X10) & named(Y11) & ((?[Y12 : obj, Y13 : obj] : (p_s(Y12, X10) & (?[Y14 : obj, Y15 : obj] : (p_r(Y14, Y12) & p_s(i_a, Y14) & p_r(Y15, Y12) & p_s(i_a, Y15) & (Y14 != Y15))) & p_s(Y13, X10) & (?[Y16 : obj, Y17 : obj] : (p_r(Y16, Y13) & p_s(i_a, Y16) & p_r(Y17, Y13) & p_s(i_a, Y17) & (Y16 != Y17))) & (Y12 != Y13))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(Y18, X10) & (?[Y21 : obj, Y22 : obj] : (p_r(Y21, Y18) & p_s(i_a, Y21) & p_r(Y22, Y18) & p_s(i_a, Y22) & (Y21 != Y22))) & p_s(Y19, X10) & (?[Y23 : obj, Y24 : obj] : (p_r(Y23, Y19) & p_s(i_a, Y23) & p_r(Y24, Y19) & p_s(i_a, Y24) & (Y23 != Y24))) & p_s(Y20, X10) & (?[Y25 : obj, Y26 : obj] : (p_r(Y25, Y20) & p_s(i_a, Y25) & p_r(Y26, Y20) & p_s(i_a, Y26) & (Y25 != Y26)))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) & ((?[Y27 : obj, Y28 : obj] : (p_s(Y27, Y11) & (?[Y29 : obj, Y30 : obj] : (p_r(Y29, Y27) & p_s(i_a, Y29) & p_r(Y30, Y27) & p_s(i_a, Y30) & (Y29 != Y30))) & p_s(Y28, Y11) & (?[Y31 : obj, Y32 : obj] : (p_r(Y31, Y28) & p_s(i_a, Y31) & p_r(Y32, Y28) & p_s(i_a, Y32) & (Y31 != Y32))) & (Y27 != Y28))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_s(Y33, Y11) & (?[Y36 : obj, Y37 : obj] : (p_r(Y36, Y33) & p_s(i_a, Y36) & p_r(Y37, Y33) & p_s(i_a, Y37) & (Y36 != Y37))) & p_s(Y34, Y11) & (?[Y38 : obj, Y39 : obj] : (p_r(Y38, Y34) & p_s(i_a, Y38) & p_r(Y39, Y34) & p_s(i_a, Y39) & (Y38 != Y39))) & p_s(Y35, Y11) & (?[Y40 : obj, Y41 : obj] : (p_r(Y40, Y35) & p_s(i_a, Y40) & p_r(Y41, Y35) & p_s(i_a, Y41) & (Y40 != Y41)))) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35))))) & named(Z42) & p_s(Z42, X10) & p_s(Z42, Y11)) => (X10 = Y11)))).
tff(ax_5, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
