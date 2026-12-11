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
tff(ax_1, axiom, (![X1 : obj] : ~(dp_d(X1, lit_int_0) & (![Y2 : obj, Y3 : obj, Y4 : obj] : ((p_r(Y2, X1) & $false & p_r(Y3, X1) & $false & p_r(Y4, X1) & $false) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4))))))).
tff(ax_2, axiom, (![X5 : obj, X6 : obj, X7 : obj] : ((p_r(X5, X6) & p_s(X6, X7)) => $true))).
tff(ax_3, axiom, (![X8 : obj, Y9 : obj] : (p_s(Y9, X8) => (![Y10 : obj, Y11 : obj] : ((p_r(X8, Y10) & (![V12 : dat, V13 : dat] : (($false & (dt_integer(V12) & dt_int_ge1(V12)) & $false & (dt_integer(V13) & dt_int_ge1(V13))) => ((V12 = V13)))) & p_r(X8, Y11) & (![V14 : dat, V15 : dat] : (($false & (dt_integer(V14) & dt_int_ge1(V14)) & $false & (dt_integer(V15) & dt_int_ge1(V15))) => ((V14 = V15))))) => ((Y10 = Y11))))))).
tff(ax_4, axiom, (![X16 : obj, Y17 : obj] : ($false => (?[Y18 : obj, Y19 : obj] : (p_r(Y17, Y18) & (![Y20 : obj] : ~(p_r(Y18, Y20) & p_s(Y20, i_b))) & p_r(Y17, Y19) & (![Y21 : obj] : ~(p_r(Y19, Y21) & p_s(Y21, i_b))) & (Y18 != Y19)))))).
tff(ax_5, axiom, (![X22 : obj, X23 : obj, Y24 : obj] : ((p_s(Y24, X22) & p_s(Y24, X23)) => (X22 = X23)))).
tff(ax_6, axiom, (![X25 : obj, Y26 : obj, Z45 : obj, W46 : dat] : ((named(X25) & named(Y26) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(X25, Y27) & (?[Y30 : obj, Y31 : obj] : (p_s(Y30, Y27) & $true & p_s(Y31, Y27) & $true & (Y30 != Y31))) & p_s(X25, Y28) & (?[Y32 : obj, Y33 : obj] : (p_s(Y32, Y28) & $true & p_s(Y33, Y28) & $true & (Y32 != Y33))) & p_s(X25, Y29) & (?[Y34 : obj, Y35 : obj] : (p_s(Y34, Y29) & $true & p_s(Y35, Y29) & $true & (Y34 != Y35)))) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_s(Y26, Y36) & (?[Y39 : obj, Y40 : obj] : (p_s(Y39, Y36) & $true & p_s(Y40, Y36) & $true & (Y39 != Y40))) & p_s(Y26, Y37) & (?[Y41 : obj, Y42 : obj] : (p_s(Y41, Y37) & $true & p_s(Y42, Y37) & $true & (Y41 != Y42))) & p_s(Y26, Y38) & (?[Y43 : obj, Y44 : obj] : (p_s(Y43, Y38) & $true & p_s(Y44, Y38) & $true & (Y43 != Y44)))) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))) & named(Z45) & p_r(X25, Z45) & p_r(Y26, Z45) & dp_d(X25, W46) & dp_d(Y26, W46)) => (X25 = Y26)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
