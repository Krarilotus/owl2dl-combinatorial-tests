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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj] : ~(dp_d(X1, lit_int_1) & (![V2 : dat, V3 : dat] : (($false & ((V2 = lit_int_1)) & $false & ((V3 = lit_int_1))) => ((V2 = V3))))))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : ($true => ($false & $true)))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : ($true => $true))).
tff(ax_4, axiom, (![V8 : dat] : (dt_def_dt(V8) <=> (~((~((dt_integer(V8) & dt_int_le0(V8))))))))).
tff(ax_5, axiom, (![X9 : obj, Y10 : obj, Z31 : obj, W32 : dat] : ((named(X9) & named(Y10) & ((?[Y11 : obj, Y12 : obj] : (p_s(Y11, X9) & ($true & (![Y13 : obj] : ~(p_r(Y11, Y13) & dp_d(Y13, lit_int_0)))) & p_s(Y12, X9) & ($true & (![Y14 : obj] : ~(p_r(Y12, Y14) & dp_d(Y14, lit_int_0)))) & (Y11 != Y12))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y15, X9) & ($true & (![Y18 : obj] : ~(p_r(Y15, Y18) & dp_d(Y18, lit_int_0)))) & p_s(Y16, X9) & ($true & (![Y19 : obj] : ~(p_r(Y16, Y19) & dp_d(Y19, lit_int_0)))) & p_s(Y17, X9) & ($true & (![Y20 : obj] : ~(p_r(Y17, Y20) & dp_d(Y20, lit_int_0))))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & ((?[Y21 : obj, Y22 : obj] : (p_s(Y21, Y10) & ($true & (![Y23 : obj] : ~(p_r(Y21, Y23) & dp_d(Y23, lit_int_0)))) & p_s(Y22, Y10) & ($true & (![Y24 : obj] : ~(p_r(Y22, Y24) & dp_d(Y24, lit_int_0)))) & (Y21 != Y22))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y25, Y10) & ($true & (![Y28 : obj] : ~(p_r(Y25, Y28) & dp_d(Y28, lit_int_0)))) & p_s(Y26, Y10) & ($true & (![Y29 : obj] : ~(p_r(Y26, Y29) & dp_d(Y29, lit_int_0)))) & p_s(Y27, Y10) & ($true & (![Y30 : obj] : ~(p_r(Y27, Y30) & dp_d(Y30, lit_int_0))))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) & named(Z31) & p_r(Z31, X9) & p_r(Z31, Y10) & dp_d(X9, W32) & dp_d(Y10, W32)) => (X9 = Y10)))).
