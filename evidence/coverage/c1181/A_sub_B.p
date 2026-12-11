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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj, Y3 : obj] : ((p_s(X1, Y2) & p_s(X1, Y3)) => (Y2 = Y3)))).
tff(ax_2, axiom, (![X4 : obj, V5 : dat] : (dp_d(X4, V5) => (?[Y6 : obj] : (p_r(X4, Y6) & (?[V7 : dat] : ($false & $true))))))).
tff(ax_3, axiom, (![V8 : dat] : (dt_def_dt(V8) <=> (((V8 = lit_int_1)) | (dt_integer(V8) & dt_int_le0(V8)))))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj, Z27 : obj, W28 : dat] : ((named(X9) & named(Y10) & (?[Y11 : obj, Y12 : obj] : (p_r(X9, Y11) & ((?[Y13 : obj] : (p_s(Y11, Y13) & $false)) & (![Y14 : obj, Y15 : obj] : ((p_s(Y11, Y14) & $false & p_s(Y11, Y15) & $false) => ((Y14 = Y15))))) & p_r(X9, Y12) & ((?[Y16 : obj] : (p_s(Y12, Y16) & $false)) & (![Y17 : obj, Y18 : obj] : ((p_s(Y12, Y17) & $false & p_s(Y12, Y18) & $false) => ((Y17 = Y18))))) & (Y11 != Y12))) & (?[Y19 : obj, Y20 : obj] : (p_r(Y10, Y19) & ((?[Y21 : obj] : (p_s(Y19, Y21) & $false)) & (![Y22 : obj, Y23 : obj] : ((p_s(Y19, Y22) & $false & p_s(Y19, Y23) & $false) => ((Y22 = Y23))))) & p_r(Y10, Y20) & ((?[Y24 : obj] : (p_s(Y20, Y24) & $false)) & (![Y25 : obj, Y26 : obj] : ((p_s(Y20, Y25) & $false & p_s(Y20, Y26) & $false) => ((Y25 = Y26))))) & (Y19 != Y20))) & named(Z27) & p_r(X9, Z27) & p_r(Y10, Z27) & dp_d(X9, W28) & dp_d(Y10, W28)) => (X9 = Y10)))).
tff(ax_5, axiom, (![X29 : obj, Y30 : obj, Z35 : obj] : ((named(X29) & named(Y30) & ($true & (![Y31 : obj] : ~(p_r(Y31, X29) & (![Y32 : obj] : ($false => $false))))) & ($true & (![Y33 : obj] : ~(p_r(Y33, Y30) & (![Y34 : obj] : ($false => $false))))) & named(Z35) & p_r(X29, Z35) & p_r(Y30, Z35)) => (X29 = Y30)))).
tff(ax_6, axiom, ~(p_s(i_a, i_b))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
