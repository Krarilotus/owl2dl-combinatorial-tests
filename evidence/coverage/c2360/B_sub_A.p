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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj, Y3 : obj] : ((p_s(Y2, X1) & p_s(Y3, X1)) => (Y2 = Y3)))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : ($false => $false))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, Z8 : obj, W9 : dat] : ((named(X6) & named(Y7) & $true & $true & named(Z8) & p_s(X6, Z8) & p_s(Y7, Z8) & dp_d(X6, W9) & dp_d(Y7, W9)) => (X6 = Y7)))).
tff(ax_4, axiom, (![X10 : obj, Y11 : obj, Z36 : obj] : ((named(X10) & named(Y11) & (?[Y12 : obj, Y13 : obj] : (p_s(Y12, X10) & ((?[Y14 : obj, Y15 : obj] : (p_s(Y14, Y12) & $false & p_s(Y15, Y12) & $false & (Y14 != Y15))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(Y16, Y12) & $false & p_s(Y17, Y12) & $false & p_s(Y18, Y12) & $false) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))) & p_s(Y13, X10) & ((?[Y19 : obj, Y20 : obj] : (p_s(Y19, Y13) & $false & p_s(Y20, Y13) & $false & (Y19 != Y20))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(Y21, Y13) & $false & p_s(Y22, Y13) & $false & p_s(Y23, Y13) & $false) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))) & (Y12 != Y13))) & (?[Y24 : obj, Y25 : obj] : (p_s(Y24, Y11) & ((?[Y26 : obj, Y27 : obj] : (p_s(Y26, Y24) & $false & p_s(Y27, Y24) & $false & (Y26 != Y27))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, Y24) & $false & p_s(Y29, Y24) & $false & p_s(Y30, Y24) & $false) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))) & p_s(Y25, Y11) & ((?[Y31 : obj, Y32 : obj] : (p_s(Y31, Y25) & $false & p_s(Y32, Y25) & $false & (Y31 != Y32))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_s(Y33, Y25) & $false & p_s(Y34, Y25) & $false & p_s(Y35, Y25) & $false) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35))))) & (Y24 != Y25))) & named(Z36) & p_r(X10, Z36) & p_r(Y11, Z36)) => (X10 = Y11)))).
tff(ax_5, axiom, (![X37 : obj, Y38 : obj, Z51 : obj, W52 : dat] : ((named(X37) & named(Y38) & ((?[Y39 : obj] : (p_r(Y39, X37) & (?[Y40 : obj] : ($true & p_r(Y40, Y40))))) & (![Y41 : obj, Y42 : obj] : ((p_r(Y41, X37) & (?[Y43 : obj] : ($true & p_r(Y43, Y43))) & p_r(Y42, X37) & (?[Y44 : obj] : ($true & p_r(Y44, Y44)))) => ((Y41 = Y42))))) & ((?[Y45 : obj] : (p_r(Y45, Y38) & (?[Y46 : obj] : ($true & p_r(Y46, Y46))))) & (![Y47 : obj, Y48 : obj] : ((p_r(Y47, Y38) & (?[Y49 : obj] : ($true & p_r(Y49, Y49))) & p_r(Y48, Y38) & (?[Y50 : obj] : ($true & p_r(Y50, Y50)))) => ((Y47 = Y48))))) & named(Z51) & p_s(Z51, X37) & p_s(Z51, Y38) & dp_d(X37, W52) & dp_d(Y38, W52)) => (X37 = Y38)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
