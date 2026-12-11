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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => p_s(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj] : ~(p_s(X3, X3)))).
tff(ax_3, axiom, (![X4 : obj, Y5 : obj, Z14 : obj] : ((named(X4) & named(Y5) & (?[Y6 : obj, Y7 : obj] : (p_r(Y6, X4) & (?[Y8 : obj] : (p_s(Y8, Y6) & ((Y8 = i_b)))) & p_r(Y7, X4) & (?[Y9 : obj] : (p_s(Y9, Y7) & ((Y9 = i_b)))) & (Y6 != Y7))) & (?[Y10 : obj, Y11 : obj] : (p_r(Y10, Y5) & (?[Y12 : obj] : (p_s(Y12, Y10) & ((Y12 = i_b)))) & p_r(Y11, Y5) & (?[Y13 : obj] : (p_s(Y13, Y11) & ((Y13 = i_b)))) & (Y10 != Y11))) & named(Z14) & $true & $true) => (X4 = Y5)))).
tff(ax_4, axiom, (![X15 : obj, Y16 : obj, Z41 : obj] : ((named(X15) & named(Y16) & (![Y17 : obj, Y18 : obj] : ((p_s(X15, Y17) & ((?[Y19 : obj, Y20 : obj] : (p_r(Y19, Y17) & p_s(Y19, Y19) & p_r(Y20, Y17) & p_s(Y20, Y20) & (Y19 != Y20))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y21, Y17) & p_s(Y21, Y21) & p_r(Y22, Y17) & p_s(Y22, Y22) & p_r(Y23, Y17) & p_s(Y23, Y23)) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))) & p_s(X15, Y18) & ((?[Y24 : obj, Y25 : obj] : (p_r(Y24, Y18) & p_s(Y24, Y24) & p_r(Y25, Y18) & p_s(Y25, Y25) & (Y24 != Y25))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y26, Y18) & p_s(Y26, Y26) & p_r(Y27, Y18) & p_s(Y27, Y27) & p_r(Y28, Y18) & p_s(Y28, Y28)) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28)))))) => ((Y17 = Y18)))) & (![Y29 : obj, Y30 : obj] : ((p_s(Y16, Y29) & ((?[Y31 : obj, Y32 : obj] : (p_r(Y31, Y29) & p_s(Y31, Y31) & p_r(Y32, Y29) & p_s(Y32, Y32) & (Y31 != Y32))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_r(Y33, Y29) & p_s(Y33, Y33) & p_r(Y34, Y29) & p_s(Y34, Y34) & p_r(Y35, Y29) & p_s(Y35, Y35)) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35))))) & p_s(Y16, Y30) & ((?[Y36 : obj, Y37 : obj] : (p_r(Y36, Y30) & p_s(Y36, Y36) & p_r(Y37, Y30) & p_s(Y37, Y37) & (Y36 != Y37))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_r(Y38, Y30) & p_s(Y38, Y38) & p_r(Y39, Y30) & p_s(Y39, Y39) & p_r(Y40, Y30) & p_s(Y40, Y40)) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40)))))) => ((Y29 = Y30)))) & named(Z41) & $true & $true) => (X15 = Y16)))).
tff(ax_5, axiom, dp_d(i_b, lit_int_0)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
