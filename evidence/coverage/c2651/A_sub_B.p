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
tff(ax_1, axiom, (![X1 : obj, V2 : dat] : ($false => (![Y3 : obj] : ~(p_r(Y3, X1) & ((?[Y4 : obj] : (p_r(Y3, Y4) & dp_d(Y4, lit_int_1))) & (![Y5 : obj, Y6 : obj] : ((p_r(Y3, Y5) & dp_d(Y5, lit_int_1) & p_r(Y3, Y6) & dp_d(Y6, lit_int_1)) => ((Y5 = Y6)))))))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj, Z33 : obj] : ((named(X7) & named(Y8) & ((?[Y9 : obj] : (p_s(Y9, X7) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_s(Y9, Y10) & $true & p_s(Y9, Y11) & $true & p_s(Y9, Y12) & $true) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12)))))) & (![Y13 : obj, Y14 : obj] : ((p_s(Y13, X7) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y13, Y15) & $true & p_s(Y13, Y16) & $true & p_s(Y13, Y17) & $true) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))) & p_s(Y14, X7) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(Y14, Y18) & $true & p_s(Y14, Y19) & $true & p_s(Y14, Y20) & $true) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) => ((Y13 = Y14))))) & ((?[Y21 : obj] : (p_s(Y21, Y8) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y21, Y22) & $true & p_s(Y21, Y23) & $true & p_s(Y21, Y24) & $true) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))))) & (![Y25 : obj, Y26 : obj] : ((p_s(Y25, Y8) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y25, Y27) & $true & p_s(Y25, Y28) & $true & p_s(Y25, Y29) & $true) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))) & p_s(Y26, Y8) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y26, Y30) & $true & p_s(Y26, Y31) & $true & p_s(Y26, Y32) & $true) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) => ((Y25 = Y26))))) & named(Z33) & p_s(Z33, X7) & p_s(Z33, Y8)) => (X7 = Y8)))).
tff(ax_3, axiom, (![X34 : obj, Y35 : obj, Z40 : obj, W41 : dat] : ((named(X34) & named(Y35) & (![Y36 : obj] : ($true => (![Y37 : obj] : (p_r(Y37, Y36) => $false)))) & (![Y38 : obj] : ($true => (![Y39 : obj] : (p_r(Y39, Y38) => $false)))) & named(Z40) & $true & $true & dp_d(X34, W41) & dp_d(Y35, W41)) => (X34 = Y35)))).
tff(ax_4, axiom, (![X42 : obj, Y43 : obj, Z44 : obj] : ((named(X42) & named(Y43) & (((X42 = i_a) | (X42 = i_b)) | $true) & (((Y43 = i_a) | (Y43 = i_b)) | $true) & named(Z44) & p_s(X42, Z44) & p_s(Y43, Z44)) => (X42 = Y43)))).
tff(ax_5, axiom, ~(p_r(i_a, i_a))).
tff(ax_6, axiom, dp_d(i_a, lit_int_0)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
