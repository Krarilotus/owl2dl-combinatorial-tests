% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj] : (p_r(X1, X1) => (?[Y2 : obj, Y3 : obj] : (p_r(Y2, X1) & p_r(i_b, Y2) & p_r(Y3, X1) & p_r(i_b, Y3) & (Y2 != Y3)))))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(X4, Y5) => ~(p_s(Y5, X4))))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat, V8 : dat] : (($false & $false) => (V7 = V8)))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj, Z17 : obj, W18 : dat] : ((named(X9) & named(Y10) & (![Y11 : obj] : ~(p_r(X9, Y11) & (?[Y12 : obj, Y13 : obj] : (p_s(Y12, Y11) & c_B(Y12) & p_s(Y13, Y11) & c_B(Y13) & (Y12 != Y13))))) & (![Y14 : obj] : ~(p_r(Y10, Y14) & (?[Y15 : obj, Y16 : obj] : (p_s(Y15, Y14) & c_B(Y15) & p_s(Y16, Y14) & c_B(Y16) & (Y15 != Y16))))) & named(Z17) & $true & $true & dp_d(X9, W18) & dp_d(Y10, W18)) => (X9 = Y10)))).
tff(ax_5, axiom, (![X19 : obj, Y20 : obj, Z33 : obj, W34 : dat] : ((named(X19) & named(Y20) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(X19, Y21) & (?[Y24 : obj] : (p_s(Y21, Y24) & p_r(Y24, i_a))) & p_s(X19, Y22) & (?[Y25 : obj] : (p_s(Y22, Y25) & p_r(Y25, i_a))) & p_s(X19, Y23) & (?[Y26 : obj] : (p_s(Y23, Y26) & p_r(Y26, i_a)))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y20, Y27) & (?[Y30 : obj] : (p_s(Y27, Y30) & p_r(Y30, i_a))) & p_s(Y20, Y28) & (?[Y31 : obj] : (p_s(Y28, Y31) & p_r(Y31, i_a))) & p_s(Y20, Y29) & (?[Y32 : obj] : (p_s(Y29, Y32) & p_r(Y32, i_a)))) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))) & named(Z33) & p_s(Z33, X19) & p_s(Z33, Y20) & dp_d(X19, W34) & dp_d(Y20, W34)) => (X19 = Y20)))).
tff(ax_6, axiom, ~($true)).
