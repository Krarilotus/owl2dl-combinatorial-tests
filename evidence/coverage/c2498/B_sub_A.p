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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => (?[Y3 : obj, Y4 : obj] : (p_s(X1, Y3) & ((?[Y5 : obj, Y6 : obj] : (p_r(Y3, Y5) & $false & p_r(Y3, Y6) & $false & (Y5 != Y6))) & (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_r(Y3, Y7) & $false & p_r(Y3, Y8) & $false & p_r(Y3, Y9) & $false) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9))))) & p_s(X1, Y4) & ((?[Y10 : obj, Y11 : obj] : (p_r(Y4, Y10) & $false & p_r(Y4, Y11) & $false & (Y10 != Y11))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y4, Y12) & $false & p_r(Y4, Y13) & $false & p_r(Y4, Y14) & $false) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) & (Y3 != Y4)))))).
tff(ax_2, axiom, (![X15 : obj, Y16 : obj] : ($true => (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(X15, Y17) & (![Y20 : obj] : (p_r(Y20, Y17) => $true)) & p_s(X15, Y18) & (![Y21 : obj] : (p_r(Y21, Y18) => $true)) & p_s(X15, Y19) & (![Y22 : obj] : (p_r(Y22, Y19) => $true))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))))).
tff(ax_3, axiom, (![X23 : obj] : ~(p_r(X23, X23)))).
tff(ax_4, axiom, (![X24 : obj, V25 : dat] : (dp_d(X24, V25) <=> $false))).
tff(ax_5, axiom, (![V26 : dat] : (dt_def_dt(V26) <=> (((V26 = lit_int_0) | (V26 = lit_int_1)) | (dt_integer(V26) & dt_int_ge1(V26)))))).
tff(ax_6, axiom, (![X27 : obj, Y28 : obj, Z41 : obj] : ((named(X27) & named(Y28) & (?[Y29 : obj] : (p_s(Y29, X27) & ((?[Y30 : obj, Y31 : obj] : (p_r(Y30, Y29) & c_B(Y30) & p_r(Y31, Y29) & c_B(Y31) & (Y30 != Y31))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(Y32, Y29) & c_B(Y32) & p_r(Y33, Y29) & c_B(Y33) & p_r(Y34, Y29) & c_B(Y34)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))))) & (?[Y35 : obj] : (p_s(Y35, Y28) & ((?[Y36 : obj, Y37 : obj] : (p_r(Y36, Y35) & c_B(Y36) & p_r(Y37, Y35) & c_B(Y37) & (Y36 != Y37))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_r(Y38, Y35) & c_B(Y38) & p_r(Y39, Y35) & c_B(Y39) & p_r(Y40, Y35) & c_B(Y40)) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))))) & named(Z41) & p_s(X27, Z41) & p_s(Y28, Z41)) => (X27 = Y28)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
