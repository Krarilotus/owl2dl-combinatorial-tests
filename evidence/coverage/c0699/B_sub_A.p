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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> ($false | (![Y2 : obj] : (p_r(Y2, X1) => $true)))))).
tff(ax_2, axiom, (![X3 : obj] : ~($false & (![Y4 : obj] : (p_r(Y4, X3) => $true))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) => ((?[Y7 : obj, Y8 : obj] : (p_s(X5, Y7) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(Y9, Y7) & ((Y9 = i_b)) & p_r(Y10, Y7) & ((Y10 = i_b)) & p_r(Y11, Y7) & ((Y11 = i_b))) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))) & p_s(X5, Y8) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y12, Y8) & ((Y12 = i_b)) & p_r(Y13, Y8) & ((Y13 = i_b)) & p_r(Y14, Y8) & ((Y14 = i_b))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & (Y7 != Y8))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(X5, Y15) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y18, Y15) & ((Y18 = i_b)) & p_r(Y19, Y15) & ((Y19 = i_b)) & p_r(Y20, Y15) & ((Y20 = i_b))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20)))) & p_s(X5, Y16) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y21, Y16) & ((Y21 = i_b)) & p_r(Y22, Y16) & ((Y22 = i_b)) & p_r(Y23, Y16) & ((Y23 = i_b))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & p_s(X5, Y17) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y24, Y17) & ((Y24 = i_b)) & p_r(Y25, Y17) & ((Y25 = i_b)) & p_r(Y26, Y17) & ((Y26 = i_b))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))))))).
tff(ax_4, axiom, (![X27 : obj] : p_s(X27, X27))).
tff(ax_5, axiom, (![X28 : obj] : ~(p_r(X28, X28)))).
tff(ax_6, axiom, (![X29 : obj, Y30 : obj, Z51 : obj, W52 : dat] : ((named(X29) & named(Y30) & ((?[Y31 : obj, Y32 : obj] : (p_s(X29, Y31) & (?[Y33 : obj] : (p_s(Y33, Y31) & ((Y33 = i_a)))) & p_s(X29, Y32) & (?[Y34 : obj] : (p_s(Y34, Y32) & ((Y34 = i_a)))) & (Y31 != Y32))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_s(X29, Y35) & (?[Y38 : obj] : (p_s(Y38, Y35) & ((Y38 = i_a)))) & p_s(X29, Y36) & (?[Y39 : obj] : (p_s(Y39, Y36) & ((Y39 = i_a)))) & p_s(X29, Y37) & (?[Y40 : obj] : (p_s(Y40, Y37) & ((Y40 = i_a))))) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) & ((?[Y41 : obj, Y42 : obj] : (p_s(Y30, Y41) & (?[Y43 : obj] : (p_s(Y43, Y41) & ((Y43 = i_a)))) & p_s(Y30, Y42) & (?[Y44 : obj] : (p_s(Y44, Y42) & ((Y44 = i_a)))) & (Y41 != Y42))) & (![Y45 : obj, Y46 : obj, Y47 : obj] : ((p_s(Y30, Y45) & (?[Y48 : obj] : (p_s(Y48, Y45) & ((Y48 = i_a)))) & p_s(Y30, Y46) & (?[Y49 : obj] : (p_s(Y49, Y46) & ((Y49 = i_a)))) & p_s(Y30, Y47) & (?[Y50 : obj] : (p_s(Y50, Y47) & ((Y50 = i_a))))) => ((Y45 = Y46) | (Y45 = Y47) | (Y46 = Y47))))) & named(Z51) & p_s(X29, Z51) & p_s(Y30, Z51) & dp_d(X29, W52) & dp_d(Y30, W52)) => (X29 = Y30)))).
tff(ax_7, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
