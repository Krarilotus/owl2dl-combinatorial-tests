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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false <=> $false))).
tff(ax_2, axiom, (![X3 : obj, X4 : obj, Y5 : obj] : ((p_r(X3, Y5) & p_r(X4, Y5)) => (X3 = X4)))).
tff(ax_3, axiom, (![X6 : obj] : p_r(X6, X6))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z17 : obj, W18 : dat] : ((named(X7) & named(Y8) & (![Y9 : obj] : ($true => ((?[Y10 : obj] : (p_s(Y9, Y10) & p_s(Y10, i_b))) & (![Y11 : obj, Y12 : obj] : ((p_s(Y9, Y11) & p_s(Y11, i_b) & p_s(Y9, Y12) & p_s(Y12, i_b)) => ((Y11 = Y12))))))) & (![Y13 : obj] : ($true => ((?[Y14 : obj] : (p_s(Y13, Y14) & p_s(Y14, i_b))) & (![Y15 : obj, Y16 : obj] : ((p_s(Y13, Y15) & p_s(Y15, i_b) & p_s(Y13, Y16) & p_s(Y16, i_b)) => ((Y15 = Y16))))))) & named(Z17) & p_r(Z17, X7) & p_r(Z17, Y8) & dp_d(X7, W18) & dp_d(Y8, W18)) => (X7 = Y8)))).
tff(ax_5, axiom, (![X19 : obj, Y20 : obj, Z21 : obj] : ((named(X19) & named(Y20) & $true & $true & named(Z21) & p_s(Z21, X19) & p_s(Z21, Y20)) => (X19 = Y20)))).
tff(ax_6, axiom, (![X22 : obj, Y23 : obj, Z36 : obj] : ((named(X22) & named(Y23) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(X22, Y24) & (?[Y27 : obj] : (p_s(Y27, Y24) & $false)) & p_r(X22, Y25) & (?[Y28 : obj] : (p_s(Y28, Y25) & $false)) & p_r(X22, Y26) & (?[Y29 : obj] : (p_s(Y29, Y26) & $false))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y23, Y30) & (?[Y33 : obj] : (p_s(Y33, Y30) & $false)) & p_r(Y23, Y31) & (?[Y34 : obj] : (p_s(Y34, Y31) & $false)) & p_r(Y23, Y32) & (?[Y35 : obj] : (p_s(Y35, Y32) & $false))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))) & named(Z36) & $true & $true) => (X22 = Y23)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
