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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ((?[V2 : dat] : ($false & (dt_integer(V2) & dt_int_ge1(V2)))) | p_r(X1, X1))))).
tff(ax_2, axiom, (![X3 : obj] : ~((?[V4 : dat] : ($false & (dt_integer(V4) & dt_int_ge1(V4)))) & p_r(X3, X3)))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : ($false => $true))).
tff(ax_4, axiom, (![V7 : dat] : (dt_def_dt(V7) <=> (dt_integer(V7) & dt_string(V7))))).
tff(ax_5, axiom, (![X8 : obj, Y9 : obj, Z22 : obj, W23 : dat] : ((named(X8) & named(Y9) & ($true & (![Y10 : obj] : ~(p_r(X8, Y10) & ((?[Y11 : obj, Y12 : obj] : (p_s(Y11, Y10) & $false & p_s(Y12, Y10) & $false & (Y11 != Y12))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y13, Y10) & $false & p_s(Y14, Y10) & $false & p_s(Y15, Y10) & $false) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))))))) & ($true & (![Y16 : obj] : ~(p_r(Y9, Y16) & ((?[Y17 : obj, Y18 : obj] : (p_s(Y17, Y16) & $false & p_s(Y18, Y16) & $false & (Y17 != Y18))) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(Y19, Y16) & $false & p_s(Y20, Y16) & $false & p_s(Y21, Y16) & $false) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21)))))))) & named(Z22) & p_s(Z22, X8) & p_s(Z22, Y9) & dp_d(X8, W23) & dp_d(Y9, W23)) => (X8 = Y9)))).
tff(ax_6, axiom, (![X24 : obj, Y25 : obj, Z38 : obj, W39 : dat] : ((named(X24) & named(Y25) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y26, X24) & ($true & (![V29 : dat] : ~(dp_d(Y26, V29) & dt_string(V29)))) & p_r(Y27, X24) & ($true & (![V30 : dat] : ~(dp_d(Y27, V30) & dt_string(V30)))) & p_r(Y28, X24) & ($true & (![V31 : dat] : ~(dp_d(Y28, V31) & dt_string(V31))))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28)))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(Y32, Y25) & ($true & (![V35 : dat] : ~(dp_d(Y32, V35) & dt_string(V35)))) & p_r(Y33, Y25) & ($true & (![V36 : dat] : ~(dp_d(Y33, V36) & dt_string(V36)))) & p_r(Y34, Y25) & ($true & (![V37 : dat] : ~(dp_d(Y34, V37) & dt_string(V37))))) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34)))) & named(Z38) & p_s(Z38, X24) & p_s(Z38, Y25) & dp_d(X24, W39) & dp_d(Y25, W39)) => (X24 = Y25)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
