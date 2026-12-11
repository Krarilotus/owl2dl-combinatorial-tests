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
tff(ax_1, axiom, (![X1 : obj] : ~((?[Y2 : obj] : (p_r(Y2, X1) & p_r(Y2, Y2))) & ((X1 = i_a) | (X1 = i_b))))).
tff(ax_2, axiom, (![X3 : obj, X4 : obj, X5 : obj] : (($true & p_s(X5, X4)) => $true))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : (p_s(X6, Y7) => ((?[Y8 : obj] : (p_r(Y8, X6) & ((?[Y9 : obj, Y10 : obj] : (p_r(Y8, Y9) & $true & p_r(Y8, Y10) & $true & (Y9 != Y10))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_r(Y8, Y11) & $true & p_r(Y8, Y12) & $true & p_r(Y8, Y13) & $true) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13))))))) & (![Y14 : obj, Y15 : obj] : ((p_r(Y14, X6) & ((?[Y16 : obj, Y17 : obj] : (p_r(Y14, Y16) & $true & p_r(Y14, Y17) & $true & (Y16 != Y17))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y14, Y18) & $true & p_r(Y14, Y19) & $true & p_r(Y14, Y20) & $true) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) & p_r(Y15, X6) & ((?[Y21 : obj, Y22 : obj] : (p_r(Y15, Y21) & $true & p_r(Y15, Y22) & $true & (Y21 != Y22))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y15, Y23) & $true & p_r(Y15, Y24) & $true & p_r(Y15, Y25) & $true) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))))) => ((Y14 = Y15)))))))).
tff(ax_4, axiom, (![X26 : obj, V27 : dat] : (dp_d(X26, V27) => (![Y28 : obj] : (p_r(X26, Y28) => (![Y29 : obj] : ~(p_s(Y28, Y29) & $false))))))).
tff(ax_5, axiom, (![V30 : dat] : (dt_def_dt(V30) <=> (~((~(((V30 = lit_int_0) | (V30 = lit_int_1))))))))).
tff(ax_6, axiom, (![X31 : obj, Y32 : obj, Z33 : obj, W34 : dat] : ((named(X31) & named(Y32) & ($false & $false) & ($false & $false) & named(Z33) & p_s(Z33, X31) & p_s(Z33, Y32) & dp_d(X31, W34) & dp_d(Y32, W34)) => (X31 = Y32)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
