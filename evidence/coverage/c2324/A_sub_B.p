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
tff(ax_1, axiom, (![X1 : obj] : ~(((X1 = i_b)) & (?[Y2 : obj] : (p_s(Y2, X1) & p_s(Y2, i_a)))))).
tff(ax_2, axiom, (![X3 : obj] : ~(p_s(X3, X3)))).
tff(ax_3, axiom, (![X4 : obj, V5 : dat, V6 : dat] : (($false & $false) => (V5 = V6)))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z33 : obj] : ((named(X7) & named(Y8) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_s(Y9, X7) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, Y9) & p_s(i_b, Y12) & p_s(Y13, Y9) & p_s(i_b, Y13) & p_s(Y14, Y9) & p_s(i_b, Y14)) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & p_s(Y10, X7) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y15, Y10) & p_s(i_b, Y15) & p_s(Y16, Y10) & p_s(i_b, Y16) & p_s(Y17, Y10) & p_s(i_b, Y17)) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))) & p_s(Y11, X7) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(Y18, Y11) & p_s(i_b, Y18) & p_s(Y19, Y11) & p_s(i_b, Y19) & p_s(Y20, Y11) & p_s(i_b, Y20)) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(Y21, Y8) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y24, Y21) & p_s(i_b, Y24) & p_s(Y25, Y21) & p_s(i_b, Y25) & p_s(Y26, Y21) & p_s(i_b, Y26)) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))) & p_s(Y22, Y8) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y27, Y22) & p_s(i_b, Y27) & p_s(Y28, Y22) & p_s(i_b, Y28) & p_s(Y29, Y22) & p_s(i_b, Y29)) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))) & p_s(Y23, Y8) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y30, Y23) & p_s(i_b, Y30) & p_s(Y31, Y23) & p_s(i_b, Y31) & p_s(Y32, Y23) & p_s(i_b, Y32)) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & named(Z33) & p_r(Z33, X7) & p_r(Z33, Y8)) => (X7 = Y8)))).
tff(ax_5, axiom, (![X34 : obj, Y35 : obj, Z42 : obj, W43 : dat] : ((named(X34) & named(Y35) & (?[Y36 : obj] : (p_r(X34, Y36) & (?[Y37 : obj, Y38 : obj] : (p_s(Y37, Y36) & p_s(Y37, Y37) & p_s(Y38, Y36) & p_s(Y38, Y38) & (Y37 != Y38))))) & (?[Y39 : obj] : (p_r(Y35, Y39) & (?[Y40 : obj, Y41 : obj] : (p_s(Y40, Y39) & p_s(Y40, Y40) & p_s(Y41, Y39) & p_s(Y41, Y41) & (Y40 != Y41))))) & named(Z42) & p_r(Z42, X34) & p_r(Z42, Y35) & dp_d(X34, W43) & dp_d(Y35, W43)) => (X34 = Y35)))).
tff(ax_6, axiom, p_r(i_a, i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
