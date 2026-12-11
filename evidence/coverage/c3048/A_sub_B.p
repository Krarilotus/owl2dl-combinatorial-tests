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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (?[Y3 : obj] : ($true & ($true & (![Y4 : obj] : ~(p_r(Y4, Y3) & c_B(Y4))))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) => ((?[Y7 : obj, Y8 : obj] : (p_r(Y6, Y7) & ((?[Y9 : obj] : (p_r(Y9, Y7) & $true)) & (![Y10 : obj, Y11 : obj] : ((p_r(Y10, Y7) & $true & p_r(Y11, Y7) & $true) => ((Y10 = Y11))))) & p_r(Y6, Y8) & ((?[Y12 : obj] : (p_r(Y12, Y8) & $true)) & (![Y13 : obj, Y14 : obj] : ((p_r(Y13, Y8) & $true & p_r(Y14, Y8) & $true) => ((Y13 = Y14))))) & (Y7 != Y8))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y6, Y15) & ((?[Y18 : obj] : (p_r(Y18, Y15) & $true)) & (![Y19 : obj, Y20 : obj] : ((p_r(Y19, Y15) & $true & p_r(Y20, Y15) & $true) => ((Y19 = Y20))))) & p_r(Y6, Y16) & ((?[Y21 : obj] : (p_r(Y21, Y16) & $true)) & (![Y22 : obj, Y23 : obj] : ((p_r(Y22, Y16) & $true & p_r(Y23, Y16) & $true) => ((Y22 = Y23))))) & p_r(Y6, Y17) & ((?[Y24 : obj] : (p_r(Y24, Y17) & $true)) & (![Y25 : obj, Y26 : obj] : ((p_r(Y25, Y17) & $true & p_r(Y26, Y17) & $true) => ((Y25 = Y26)))))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))))))).
tff(ax_3, axiom, (![X27 : obj] : ~(p_r(X27, X27)))).
tff(ax_4, axiom, (![X28 : obj, Y29 : obj, Z30 : obj] : (($false & $false) => $false))).
tff(ax_5, axiom, (![X31 : obj, V32 : dat] : ~(dp_d(X31, V32) & $false))).
tff(ax_6, axiom, (![X33 : obj, Y34 : obj, Z47 : obj, W48 : dat] : ((named(X33) & named(Y34) & (![Y35 : obj, Y36 : obj] : ((p_s(Y35, X33) & (?[Y37 : obj, Y38 : obj] : (p_s(Y37, Y35) & dp_d(Y37, lit_int_0) & p_s(Y38, Y35) & dp_d(Y38, lit_int_0) & (Y37 != Y38))) & p_s(Y36, X33) & (?[Y39 : obj, Y40 : obj] : (p_s(Y39, Y36) & dp_d(Y39, lit_int_0) & p_s(Y40, Y36) & dp_d(Y40, lit_int_0) & (Y39 != Y40)))) => ((Y35 = Y36)))) & (![Y41 : obj, Y42 : obj] : ((p_s(Y41, Y34) & (?[Y43 : obj, Y44 : obj] : (p_s(Y43, Y41) & dp_d(Y43, lit_int_0) & p_s(Y44, Y41) & dp_d(Y44, lit_int_0) & (Y43 != Y44))) & p_s(Y42, Y34) & (?[Y45 : obj, Y46 : obj] : (p_s(Y45, Y42) & dp_d(Y45, lit_int_0) & p_s(Y46, Y42) & dp_d(Y46, lit_int_0) & (Y45 != Y46)))) => ((Y41 = Y42)))) & named(Z47) & p_r(Z47, X33) & p_r(Z47, Y34) & dp_d(X33, W48) & dp_d(Y34, W48)) => (X33 = Y34)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
