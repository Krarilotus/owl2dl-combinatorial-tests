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
tff(ax_1, axiom, (![X1 : obj] : ((![V2 : dat, V3 : dat] : ((dp_d(X1, V2) & ((V2 = lit_int_1)) & dp_d(X1, V3) & ((V3 = lit_int_1))) => ((V2 = V3)))) => c_B(X1)))).
tff(ax_2, axiom, (![X4 : obj] : ~(p_s(X4, X4) & (?[Y5 : obj] : (p_r(Y5, X4) & $true))))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : (p_s(Y7, X6) => (?[Y8 : obj] : (p_r(Y8, Y7) & ((?[Y9 : obj, Y10 : obj] : (p_s(Y8, Y9) & ((Y9 = i_a) | (Y9 = i_b)) & p_s(Y8, Y10) & ((Y10 = i_a) | (Y10 = i_b)) & (Y9 != Y10))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(Y8, Y11) & ((Y11 = i_a) | (Y11 = i_b)) & p_s(Y8, Y12) & ((Y12 = i_a) | (Y12 = i_b)) & p_s(Y8, Y13) & ((Y13 = i_a) | (Y13 = i_b))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))))))))).
tff(ax_4, axiom, (![X14 : obj, Y15 : obj] : (p_s(X14, Y15) => p_s(Y15, X14)))).
tff(ax_5, axiom, (![X16 : obj, Y17 : obj, Z38 : obj] : ((named(X16) & named(Y17) & ((?[Y18 : obj, Y19 : obj] : (p_s(X16, Y18) & (![Y20 : obj] : (p_r(Y20, Y18) => $false)) & p_s(X16, Y19) & (![Y21 : obj] : (p_r(Y21, Y19) => $false)) & (Y18 != Y19))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(X16, Y22) & (![Y25 : obj] : (p_r(Y25, Y22) => $false)) & p_s(X16, Y23) & (![Y26 : obj] : (p_r(Y26, Y23) => $false)) & p_s(X16, Y24) & (![Y27 : obj] : (p_r(Y27, Y24) => $false))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & ((?[Y28 : obj, Y29 : obj] : (p_s(Y17, Y28) & (![Y30 : obj] : (p_r(Y30, Y28) => $false)) & p_s(Y17, Y29) & (![Y31 : obj] : (p_r(Y31, Y29) => $false)) & (Y28 != Y29))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y17, Y32) & (![Y35 : obj] : (p_r(Y35, Y32) => $false)) & p_s(Y17, Y33) & (![Y36 : obj] : (p_r(Y36, Y33) => $false)) & p_s(Y17, Y34) & (![Y37 : obj] : (p_r(Y37, Y34) => $false))) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))) & named(Z38) & p_r(Z38, X16) & p_r(Z38, Y17)) => (X16 = Y17)))).
tff(ax_6, axiom, p_r(i_b, i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
