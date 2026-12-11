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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => $true))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(Y4, X3) => (![Y5 : obj, Y6 : obj, Y7 : obj] : ((p_r(X3, Y5) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_s(Y8, Y5) & $false & p_s(Y9, Y5) & $false & p_s(Y10, Y5) & $false) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10)))) & p_r(X3, Y6) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(Y11, Y6) & $false & p_s(Y12, Y6) & $false & p_s(Y13, Y6) & $false) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))) & p_r(X3, Y7) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y14, Y7) & $false & p_s(Y15, Y7) & $false & p_s(Y16, Y7) & $false) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7))))))).
tff(ax_3, axiom, (![X17 : obj, V18 : dat] : (dp_d(X17, V18) => $true))).
tff(ax_4, axiom, (![X19 : obj, V20 : dat] : ($false => (?[Y21 : obj, Y22 : obj] : (p_r(Y21, X19) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y21, Y23) & p_s(Y23, i_a) & p_r(Y21, Y24) & p_s(Y24, i_a) & p_r(Y21, Y25) & p_s(Y25, i_a)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & p_r(Y22, X19) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y22, Y26) & p_s(Y26, i_a) & p_r(Y22, Y27) & p_s(Y27, i_a) & p_r(Y22, Y28) & p_s(Y28, i_a)) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28)))) & (Y21 != Y22)))))).
tff(ax_5, axiom, (![V29 : dat] : (dt_def_dt(V29) <=> (((V29 = lit_int_1)) | dt_string(V29))))).
tff(ax_6, axiom, (![X30 : obj, Y31 : obj, Z36 : obj, W37 : dat] : ((named(X30) & named(Y31) & (?[Y32 : obj] : (p_r(Y32, X30) & (![V33 : dat] : ~(dp_d(Y32, V33) & (dt_integer(V33) & dt_int_ge1(V33)))))) & (?[Y34 : obj] : (p_r(Y34, Y31) & (![V35 : dat] : ~(dp_d(Y34, V35) & (dt_integer(V35) & dt_int_ge1(V35)))))) & named(Z36) & p_r(X30, Z36) & p_r(Y31, Z36) & dp_d(X30, W37) & dp_d(Y31, W37)) => (X30 = Y31)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
