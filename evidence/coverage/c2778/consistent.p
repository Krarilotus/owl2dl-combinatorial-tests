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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (dp_d(X1, lit_int_1) | (?[Y2 : obj] : (p_s(X1, Y2) & $true)))))).
tff(ax_2, axiom, (![X3 : obj] : ~(dp_d(X3, lit_int_1) & (?[Y4 : obj] : (p_s(X3, Y4) & $true))))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : ~(dp_d(X5, V6) & $false))).
tff(ax_4, axiom, (![X7 : obj, V8 : dat, V9 : dat] : (($false & $false) => (V8 = V9)))).
tff(ax_5, axiom, (![X10 : obj, Y11 : obj, Z12 : obj] : ((named(X10) & named(Y11) & $true & $true & named(Z12) & p_r(X10, Z12) & p_r(Y11, Z12)) => (X10 = Y11)))).
tff(ax_6, axiom, ((?[Y13 : obj] : (p_r(Y13, i_a) & ((?[Y14 : obj, Y15 : obj] : (p_s(Y14, Y13) & dp_d(Y14, lit_int_1) & p_s(Y15, Y13) & dp_d(Y15, lit_int_1) & (Y14 != Y15))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(Y16, Y13) & dp_d(Y16, lit_int_1) & p_s(Y17, Y13) & dp_d(Y17, lit_int_1) & p_s(Y18, Y13) & dp_d(Y18, lit_int_1)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))))) & (![Y19 : obj, Y20 : obj] : ((p_r(Y19, i_a) & ((?[Y21 : obj, Y22 : obj] : (p_s(Y21, Y19) & dp_d(Y21, lit_int_1) & p_s(Y22, Y19) & dp_d(Y22, lit_int_1) & (Y21 != Y22))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, Y19) & dp_d(Y23, lit_int_1) & p_s(Y24, Y19) & dp_d(Y24, lit_int_1) & p_s(Y25, Y19) & dp_d(Y25, lit_int_1)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & p_r(Y20, i_a) & ((?[Y26 : obj, Y27 : obj] : (p_s(Y26, Y20) & dp_d(Y26, lit_int_1) & p_s(Y27, Y20) & dp_d(Y27, lit_int_1) & (Y26 != Y27))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, Y20) & dp_d(Y28, lit_int_1) & p_s(Y29, Y20) & dp_d(Y29, lit_int_1) & p_s(Y30, Y20) & dp_d(Y30, lit_int_1)) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))))) => ((Y19 = Y20)))))).
tff(ax_7, axiom, ~($false)).
