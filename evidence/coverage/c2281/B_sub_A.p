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
tff(ax_1, axiom, (![X1 : obj] : ($true => (![V2 : dat] : (dp_d(X1, V2) => (dt_integer(V2) & dt_int_ge1(V2))))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => ((?[Y5 : obj] : (p_s(X3, Y5) & ((?[Y6 : obj] : (p_r(Y6, Y5) & dp_d(Y6, lit_int_1))) & (![Y7 : obj, Y8 : obj] : ((p_r(Y7, Y5) & dp_d(Y7, lit_int_1) & p_r(Y8, Y5) & dp_d(Y8, lit_int_1)) => ((Y7 = Y8))))))) & (![Y9 : obj, Y10 : obj] : ((p_s(X3, Y9) & ((?[Y11 : obj] : (p_r(Y11, Y9) & dp_d(Y11, lit_int_1))) & (![Y12 : obj, Y13 : obj] : ((p_r(Y12, Y9) & dp_d(Y12, lit_int_1) & p_r(Y13, Y9) & dp_d(Y13, lit_int_1)) => ((Y12 = Y13))))) & p_s(X3, Y10) & ((?[Y14 : obj] : (p_r(Y14, Y10) & dp_d(Y14, lit_int_1))) & (![Y15 : obj, Y16 : obj] : ((p_r(Y15, Y10) & dp_d(Y15, lit_int_1) & p_r(Y16, Y10) & dp_d(Y16, lit_int_1)) => ((Y15 = Y16)))))) => ((Y9 = Y10)))))))).
tff(ax_3, axiom, (![X17 : obj, Y18 : obj] : (p_r(X17, Y18) => ($true & (![Y19 : obj] : ~(p_s(Y19, Y18) & (?[Y20 : obj] : (p_r(Y20, Y19) & p_s(Y20, Y20))))))))).
tff(ax_4, axiom, (![X21 : obj, Y22 : obj, Z23 : obj] : (($true & $true) => $true))).
tff(ax_5, axiom, (![X24 : obj, V25 : dat] : (dp_d(X24, V25) => (((V25 = lit_int_0) | (V25 = lit_int_1)) | dt_integer(V25))))).
tff(ax_6, axiom, (![X26 : obj, Y27 : obj, Z40 : obj, W41 : dat] : ((named(X26) & named(Y27) & ((?[Y28 : obj] : (p_s(Y28, X26) & ($true & (![Y29 : obj] : ~(p_r(Y28, Y29) & $false))))) & (![Y30 : obj, Y31 : obj] : ((p_s(Y30, X26) & ($true & (![Y32 : obj] : ~(p_r(Y30, Y32) & $false))) & p_s(Y31, X26) & ($true & (![Y33 : obj] : ~(p_r(Y31, Y33) & $false)))) => ((Y30 = Y31))))) & ((?[Y34 : obj] : (p_s(Y34, Y27) & ($true & (![Y35 : obj] : ~(p_r(Y34, Y35) & $false))))) & (![Y36 : obj, Y37 : obj] : ((p_s(Y36, Y27) & ($true & (![Y38 : obj] : ~(p_r(Y36, Y38) & $false))) & p_s(Y37, Y27) & ($true & (![Y39 : obj] : ~(p_r(Y37, Y39) & $false)))) => ((Y36 = Y37))))) & named(Z40) & p_s(X26, Z40) & p_s(Y27, Z40) & dp_d(X26, W41) & dp_d(Y27, W41)) => (X26 = Y27)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
