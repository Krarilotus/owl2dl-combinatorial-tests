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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_r(X1, Y2) & p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => ((?[Y5 : obj, Y6 : obj] : (p_s(Y4, Y5) & ($true & (![Y7 : obj] : ~(p_s(Y7, Y5) & $false))) & p_s(Y4, Y6) & ($true & (![Y8 : obj] : ~(p_s(Y8, Y6) & $false))) & (Y5 != Y6))) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_s(Y4, Y9) & ($true & (![Y12 : obj] : ~(p_s(Y12, Y9) & $false))) & p_s(Y4, Y10) & ($true & (![Y13 : obj] : ~(p_s(Y13, Y10) & $false))) & p_s(Y4, Y11) & ($true & (![Y14 : obj] : ~(p_s(Y14, Y11) & $false)))) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))))))).
tff(ax_3, axiom, (![X15 : obj, Y16 : obj, Z17 : obj] : (($true & $true) => $true))).
tff(ax_4, axiom, (![X18 : obj, Y19 : obj, Z28 : obj, W29 : dat] : ((named(X18) & named(Y19) & (?[Y20 : obj] : ($false & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(Y20, Y21) & p_r(Y21, i_b) & p_s(Y20, Y22) & p_r(Y22, i_b) & p_s(Y20, Y23) & p_r(Y23, i_b)) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))))) & (?[Y24 : obj] : ($false & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y24, Y25) & p_r(Y25, i_b) & p_s(Y24, Y26) & p_r(Y26, i_b) & p_s(Y24, Y27) & p_r(Y27, i_b)) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))))) & named(Z28) & p_r(X18, Z28) & p_r(Y19, Z28) & dp_d(X18, W29) & dp_d(Y19, W29)) => (X18 = Y19)))).
tff(ax_5, axiom, (![X30 : obj, Y31 : obj, Z38 : obj] : ((named(X30) & named(Y31) & (?[Y32 : obj] : (p_s(X30, Y32) & (![Y33 : obj, Y34 : obj] : ((p_s(Y32, Y33) & $false & p_s(Y32, Y34) & $false) => ((Y33 = Y34)))))) & (?[Y35 : obj] : (p_s(Y31, Y35) & (![Y36 : obj, Y37 : obj] : ((p_s(Y35, Y36) & $false & p_s(Y35, Y37) & $false) => ((Y36 = Y37)))))) & named(Z38) & p_s(Z38, X30) & p_s(Z38, Y31)) => (X30 = Y31)))).
tff(ax_6, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
