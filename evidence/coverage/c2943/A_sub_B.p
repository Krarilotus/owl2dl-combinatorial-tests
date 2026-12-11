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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) <=> p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => ~(p_r(X3, Y4))))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : (dp_d(X5, V6) => ((?[Y7 : obj] : (p_s(Y7, X5) & ($true & (![Y8 : obj] : ~(p_s(Y8, Y7) & $false))))) & (![Y9 : obj, Y10 : obj] : ((p_s(Y9, X5) & ($true & (![Y11 : obj] : ~(p_s(Y11, Y9) & $false))) & p_s(Y10, X5) & ($true & (![Y12 : obj] : ~(p_s(Y12, Y10) & $false)))) => ((Y9 = Y10)))))))).
tff(ax_4, axiom, (![X13 : obj, Y14 : obj, Z31 : obj] : ((named(X13) & named(Y14) & (![Y15 : obj, Y16 : obj] : ((p_s(X13, Y15) & ((?[Y17 : obj] : (p_r(Y17, Y15) & p_r(Y17, Y17))) & (![Y18 : obj, Y19 : obj] : ((p_r(Y18, Y15) & p_r(Y18, Y18) & p_r(Y19, Y15) & p_r(Y19, Y19)) => ((Y18 = Y19))))) & p_s(X13, Y16) & ((?[Y20 : obj] : (p_r(Y20, Y16) & p_r(Y20, Y20))) & (![Y21 : obj, Y22 : obj] : ((p_r(Y21, Y16) & p_r(Y21, Y21) & p_r(Y22, Y16) & p_r(Y22, Y22)) => ((Y21 = Y22)))))) => ((Y15 = Y16)))) & (![Y23 : obj, Y24 : obj] : ((p_s(Y14, Y23) & ((?[Y25 : obj] : (p_r(Y25, Y23) & p_r(Y25, Y25))) & (![Y26 : obj, Y27 : obj] : ((p_r(Y26, Y23) & p_r(Y26, Y26) & p_r(Y27, Y23) & p_r(Y27, Y27)) => ((Y26 = Y27))))) & p_s(Y14, Y24) & ((?[Y28 : obj] : (p_r(Y28, Y24) & p_r(Y28, Y28))) & (![Y29 : obj, Y30 : obj] : ((p_r(Y29, Y24) & p_r(Y29, Y29) & p_r(Y30, Y24) & p_r(Y30, Y30)) => ((Y29 = Y30)))))) => ((Y23 = Y24)))) & named(Z31) & p_r(Z31, X13) & p_r(Z31, Y14)) => (X13 = Y14)))).
tff(ax_5, axiom, (![X32 : obj, Y33 : obj, Z42 : obj, W43 : dat] : ((named(X32) & named(Y33) & (?[Y34 : obj, Y35 : obj] : (p_s(Y34, X32) & (![V36 : dat] : (dp_d(Y34, V36) => dt_integer(V36))) & p_s(Y35, X32) & (![V37 : dat] : (dp_d(Y35, V37) => dt_integer(V37))) & (Y34 != Y35))) & (?[Y38 : obj, Y39 : obj] : (p_s(Y38, Y33) & (![V40 : dat] : (dp_d(Y38, V40) => dt_integer(V40))) & p_s(Y39, Y33) & (![V41 : dat] : (dp_d(Y39, V41) => dt_integer(V41))) & (Y38 != Y39))) & named(Z42) & p_s(Z42, X32) & p_s(Z42, Y33) & dp_d(X32, W43) & dp_d(Y33, W43)) => (X32 = Y33)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
