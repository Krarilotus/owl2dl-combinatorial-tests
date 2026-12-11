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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj, Z3 : obj] : (($false & $false) => $false))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj, Z26 : obj] : ((named(X4) & named(Y5) & ((?[Y6 : obj, Y7 : obj] : (p_s(Y6, X4) & (?[Y8 : obj] : (p_s(Y8, Y6) & c_B(Y8))) & p_s(Y7, X4) & (?[Y9 : obj] : (p_s(Y9, Y7) & c_B(Y9))) & (Y6 != Y7))) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_s(Y10, X4) & (?[Y13 : obj] : (p_s(Y13, Y10) & c_B(Y13))) & p_s(Y11, X4) & (?[Y14 : obj] : (p_s(Y14, Y11) & c_B(Y14))) & p_s(Y12, X4) & (?[Y15 : obj] : (p_s(Y15, Y12) & c_B(Y15)))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))) & ((?[Y16 : obj, Y17 : obj] : (p_s(Y16, Y5) & (?[Y18 : obj] : (p_s(Y18, Y16) & c_B(Y18))) & p_s(Y17, Y5) & (?[Y19 : obj] : (p_s(Y19, Y17) & c_B(Y19))) & (Y16 != Y17))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y20, Y5) & (?[Y23 : obj] : (p_s(Y23, Y20) & c_B(Y23))) & p_s(Y21, Y5) & (?[Y24 : obj] : (p_s(Y24, Y21) & c_B(Y24))) & p_s(Y22, Y5) & (?[Y25 : obj] : (p_s(Y25, Y22) & c_B(Y25)))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) & named(Z26) & p_r(X4, Z26) & p_r(Y5, Z26)) => (X4 = Y5)))).
tff(ax_3, axiom, (![X27 : obj, Y28 : obj, Z41 : obj, W42 : dat] : ((named(X27) & named(Y28) & (![Y29 : obj] : ($true => ((?[Y30 : obj, Y31 : obj] : (p_s(Y29, Y30) & p_s(Y30, i_a) & p_s(Y29, Y31) & p_s(Y31, i_a) & (Y30 != Y31))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y29, Y32) & p_s(Y32, i_a) & p_s(Y29, Y33) & p_s(Y33, i_a) & p_s(Y29, Y34) & p_s(Y34, i_a)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))))) & (![Y35 : obj] : ($true => ((?[Y36 : obj, Y37 : obj] : (p_s(Y35, Y36) & p_s(Y36, i_a) & p_s(Y35, Y37) & p_s(Y37, i_a) & (Y36 != Y37))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_s(Y35, Y38) & p_s(Y38, i_a) & p_s(Y35, Y39) & p_s(Y39, i_a) & p_s(Y35, Y40) & p_s(Y40, i_a)) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))))) & named(Z41) & $true & $true & dp_d(X27, W42) & dp_d(Y28, W42)) => (X27 = Y28)))).
tff(ax_4, axiom, (![Y43 : obj, Y44 : obj] : ((p_s(Y43, i_a) & $true & p_s(Y44, i_a) & $true) => ((Y43 = Y44))))).
tff(ax_5, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
