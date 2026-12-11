% Question: consistency
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_r(X1, Y3) & $true & p_r(X1, Y4) & $true & p_r(X1, Y5) & $true) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X6 : obj, Y7 : obj] : (p_r(Y7, X6) => ((?[Y8 : obj] : (p_r(Y8, X6) & ((?[Y9 : obj, Y10 : obj] : (p_r(Y9, Y8) & $false & p_r(Y10, Y8) & $false & (Y9 != Y10))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_r(Y11, Y8) & $false & p_r(Y12, Y8) & $false & p_r(Y13, Y8) & $false) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13))))))) & (![Y14 : obj, Y15 : obj] : ((p_r(Y14, X6) & ((?[Y16 : obj, Y17 : obj] : (p_r(Y16, Y14) & $false & p_r(Y17, Y14) & $false & (Y16 != Y17))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y18, Y14) & $false & p_r(Y19, Y14) & $false & p_r(Y20, Y14) & $false) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) & p_r(Y15, X6) & ((?[Y21 : obj, Y22 : obj] : (p_r(Y21, Y15) & $false & p_r(Y22, Y15) & $false & (Y21 != Y22))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y23, Y15) & $false & p_r(Y24, Y15) & $false & p_r(Y25, Y15) & $false) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))))) => ((Y14 = Y15)))))))).
tff(ax_3, axiom, (![X26 : obj, V27 : dat] : ($false => (((V27 = lit_int_0)) | (dt_integer(V27) & dt_int_le0(V27)))))).
tff(ax_4, axiom, (![X28 : obj, V29 : dat, V30 : dat] : (($false & $false) => (V29 = V30)))).
tff(ax_5, axiom, (![X31 : obj, Y32 : obj, Z41 : obj] : ((named(X31) & named(Y32) & (?[Y33 : obj] : (p_r(Y33, X31) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_r(Y33, Y34) & p_s(Y34, Y34) & p_r(Y33, Y35) & p_s(Y35, Y35) & p_r(Y33, Y36) & p_s(Y36, Y36)) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36)))))) & (?[Y37 : obj] : (p_r(Y37, Y32) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_r(Y37, Y38) & p_s(Y38, Y38) & p_r(Y37, Y39) & p_s(Y39, Y39) & p_r(Y37, Y40) & p_s(Y40, Y40)) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40)))))) & named(Z41) & p_r(X31, Z41) & p_r(Y32, Z41)) => (X31 = Y32)))).
tff(ax_6, axiom, $false).
