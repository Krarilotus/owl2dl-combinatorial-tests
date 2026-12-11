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
tff(ax_1, axiom, (![X1 : obj] : ($false <=> ((?[Y2 : obj, Y3 : obj] : (p_s(X1, Y2) & $true & p_s(X1, Y3) & $true & (Y2 != Y3))) & (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_s(X1, Y4) & $true & p_s(X1, Y5) & $true & p_s(X1, Y6) & $true) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6)))))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) => ((?[Y9 : obj] : (p_r(X7, Y9) & ((?[Y10 : obj] : (p_s(Y10, Y9) & p_s(Y10, Y10))) & (![Y11 : obj, Y12 : obj] : ((p_s(Y11, Y9) & p_s(Y11, Y11) & p_s(Y12, Y9) & p_s(Y12, Y12)) => ((Y11 = Y12))))))) & (![Y13 : obj, Y14 : obj] : ((p_r(X7, Y13) & ((?[Y15 : obj] : (p_s(Y15, Y13) & p_s(Y15, Y15))) & (![Y16 : obj, Y17 : obj] : ((p_s(Y16, Y13) & p_s(Y16, Y16) & p_s(Y17, Y13) & p_s(Y17, Y17)) => ((Y16 = Y17))))) & p_r(X7, Y14) & ((?[Y18 : obj] : (p_s(Y18, Y14) & p_s(Y18, Y18))) & (![Y19 : obj, Y20 : obj] : ((p_s(Y19, Y14) & p_s(Y19, Y19) & p_s(Y20, Y14) & p_s(Y20, Y20)) => ((Y19 = Y20)))))) => ((Y13 = Y14)))))))).
tff(ax_3, axiom, (![X21 : obj, Y22 : obj] : (p_r(X21, Y22) => ((?[Y23 : obj] : (p_s(Y22, Y23) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y24, Y23) & $true & p_s(Y25, Y23) & $true & p_s(Y26, Y23) & $true) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))))) & (![Y27 : obj, Y28 : obj] : ((p_s(Y22, Y27) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y29, Y27) & $true & p_s(Y30, Y27) & $true & p_s(Y31, Y27) & $true) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))) & p_s(Y22, Y28) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y32, Y28) & $true & p_s(Y33, Y28) & $true & p_s(Y34, Y28) & $true) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))) => ((Y27 = Y28)))))))).
tff(ax_4, axiom, (![X35 : obj, Y36 : obj, Z45 : obj, W46 : dat] : ((named(X35) & named(Y36) & (?[Y37 : obj, Y38 : obj] : (p_r(Y37, X35) & (![Y39 : obj] : (p_r(Y39, Y37) => p_r(Y39, i_b))) & p_r(Y38, X35) & (![Y40 : obj] : (p_r(Y40, Y38) => p_r(Y40, i_b))) & (Y37 != Y38))) & (?[Y41 : obj, Y42 : obj] : (p_r(Y41, Y36) & (![Y43 : obj] : (p_r(Y43, Y41) => p_r(Y43, i_b))) & p_r(Y42, Y36) & (![Y44 : obj] : (p_r(Y44, Y42) => p_r(Y44, i_b))) & (Y41 != Y42))) & named(Z45) & $true & $true & dp_d(X35, W46) & dp_d(Y36, W46)) => (X35 = Y36)))).
tff(ax_5, axiom, (![X47 : obj, Y48 : obj, Z49 : obj] : ((named(X47) & named(Y48) & (p_r(i_a, X47) & $false) & (p_r(i_a, Y48) & $false) & named(Z49) & p_r(Z49, X47) & p_r(Z49, Y48)) => (X47 = Y48)))).
tff(ax_6, axiom, ~(dp_d(i_a, lit_int_0))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
