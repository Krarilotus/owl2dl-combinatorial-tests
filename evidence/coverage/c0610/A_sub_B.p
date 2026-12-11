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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (?[Y3 : obj, Y4 : obj] : (p_r(Y3, Y2) & (![Y5 : obj] : (p_r(Y5, Y3) => c_B(Y5))) & p_r(Y4, Y2) & (![Y6 : obj] : (p_r(Y6, Y4) => c_B(Y6))) & (Y3 != Y4)))))).
tff(ax_2, axiom, (![V7 : dat] : (dt_def_dt(V7) <=> (~((~((dt_integer(V7) & dt_int_le0(V7))))))))).
tff(ax_3, axiom, (![X8 : obj, Y9 : obj, Z30 : obj] : ((named(X8) & named(Y9) & ((?[Y10 : obj, Y11 : obj] : (p_s(Y10, X8) & (![V12 : dat] : (dp_d(Y10, V12) => dt_def_dt(V12))) & p_s(Y11, X8) & (![V13 : dat] : (dp_d(Y11, V13) => dt_def_dt(V13))) & (Y10 != Y11))) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y14, X8) & (![V17 : dat] : (dp_d(Y14, V17) => dt_def_dt(V17))) & p_s(Y15, X8) & (![V18 : dat] : (dp_d(Y15, V18) => dt_def_dt(V18))) & p_s(Y16, X8) & (![V19 : dat] : (dp_d(Y16, V19) => dt_def_dt(V19)))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))) & ((?[Y20 : obj, Y21 : obj] : (p_s(Y20, Y9) & (![V22 : dat] : (dp_d(Y20, V22) => dt_def_dt(V22))) & p_s(Y21, Y9) & (![V23 : dat] : (dp_d(Y21, V23) => dt_def_dt(V23))) & (Y20 != Y21))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y24, Y9) & (![V27 : dat] : (dp_d(Y24, V27) => dt_def_dt(V27))) & p_s(Y25, Y9) & (![V28 : dat] : (dp_d(Y25, V28) => dt_def_dt(V28))) & p_s(Y26, Y9) & (![V29 : dat] : (dp_d(Y26, V29) => dt_def_dt(V29)))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))) & named(Z30) & p_r(X8, Z30) & p_r(Y9, Z30)) => (X8 = Y9)))).
tff(ax_4, axiom, (![X31 : obj, Y32 : obj, Z33 : obj, W34 : dat] : ((named(X31) & named(Y32) & (p_s(X31, i_a) | $false) & (p_s(Y32, i_a) | $false) & named(Z33) & $true & $true & dp_d(X31, W34) & dp_d(Y32, W34)) => (X31 = Y32)))).
tff(ax_5, axiom, (?[Y35 : obj] : (p_s(Y35, i_b) & (?[Y36 : obj] : ($true & c_A(Y36)))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
