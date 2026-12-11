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
tff(ax_2, axiom, (![X4 : obj, Y5 : obj, Z16 : obj, W17 : dat] : ((named(X4) & named(Y5) & ((?[Y6 : obj, Y7 : obj] : (p_s(Y6, X4) & $true & p_s(Y7, X4) & $true & (Y6 != Y7))) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_s(Y8, X4) & $true & p_s(Y9, X4) & $true & p_s(Y10, X4) & $true) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10))))) & ((?[Y11 : obj, Y12 : obj] : (p_s(Y11, Y5) & $true & p_s(Y12, Y5) & $true & (Y11 != Y12))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y13, Y5) & $true & p_s(Y14, Y5) & $true & p_s(Y15, Y5) & $true) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))) & named(Z16) & p_s(Z16, X4) & p_s(Z16, Y5) & dp_d(X4, W17) & dp_d(Y5, W17)) => (X4 = Y5)))).
tff(ax_3, axiom, (![X18 : obj, Y19 : obj, Z28 : obj, W29 : dat] : ((named(X18) & named(Y19) & (?[Y20 : obj, Y21 : obj] : (p_r(Y20, X18) & (?[V22 : dat] : ($false & ((V22 = lit_int_0)))) & p_r(Y21, X18) & (?[V23 : dat] : ($false & ((V23 = lit_int_0)))) & (Y20 != Y21))) & (?[Y24 : obj, Y25 : obj] : (p_r(Y24, Y19) & (?[V26 : dat] : ($false & ((V26 = lit_int_0)))) & p_r(Y25, Y19) & (?[V27 : dat] : ($false & ((V27 = lit_int_0)))) & (Y24 != Y25))) & named(Z28) & p_s(X18, Z28) & p_s(Y19, Z28) & dp_d(X18, W29) & dp_d(Y19, W29)) => (X18 = Y19)))).
tff(ax_4, axiom, (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(i_a, Y30) & ((?[Y33 : obj] : (p_s(Y33, Y30) & p_s(Y33, i_b))) & (![Y34 : obj, Y35 : obj] : ((p_s(Y34, Y30) & p_s(Y34, i_b) & p_s(Y35, Y30) & p_s(Y35, i_b)) => ((Y34 = Y35))))) & p_s(i_a, Y31) & ((?[Y36 : obj] : (p_s(Y36, Y31) & p_s(Y36, i_b))) & (![Y37 : obj, Y38 : obj] : ((p_s(Y37, Y31) & p_s(Y37, i_b) & p_s(Y38, Y31) & p_s(Y38, i_b)) => ((Y37 = Y38))))) & p_s(i_a, Y32) & ((?[Y39 : obj] : (p_s(Y39, Y32) & p_s(Y39, i_b))) & (![Y40 : obj, Y41 : obj] : ((p_s(Y40, Y32) & p_s(Y40, i_b) & p_s(Y41, Y32) & p_s(Y41, i_b)) => ((Y40 = Y41)))))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))).
tff(ax_5, axiom, (?[Y42 : obj] : (p_r(Y42, i_a) & (~(p_r(Y42, Y42)))))).
tff(ax_6, axiom, ~(dp_d(i_a, lit_int_1))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
