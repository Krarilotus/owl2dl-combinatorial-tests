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
tff(ax_1, axiom, (![X1 : obj, V2 : dat] : ($false => $true))).
tff(ax_2, axiom, (![X3 : obj, V4 : dat] : ($false => ($true & (![Y5 : obj] : ~(p_r(X3, Y5) & ($true & (![Y6 : obj] : ~(p_s(Y5, Y6) & ((Y6 = i_a) | (Y6 = i_b))))))))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj, Z27 : obj, W28 : dat] : ((named(X7) & named(Y8) & ((?[Y9 : obj] : (p_r(Y9, X7) & (![Y10 : obj, Y11 : obj] : ((p_s(Y10, Y9) & p_s(Y10, i_b) & p_s(Y11, Y9) & p_s(Y11, i_b)) => ((Y10 = Y11)))))) & (![Y12 : obj, Y13 : obj] : ((p_r(Y12, X7) & (![Y14 : obj, Y15 : obj] : ((p_s(Y14, Y12) & p_s(Y14, i_b) & p_s(Y15, Y12) & p_s(Y15, i_b)) => ((Y14 = Y15)))) & p_r(Y13, X7) & (![Y16 : obj, Y17 : obj] : ((p_s(Y16, Y13) & p_s(Y16, i_b) & p_s(Y17, Y13) & p_s(Y17, i_b)) => ((Y16 = Y17))))) => ((Y12 = Y13))))) & ((?[Y18 : obj] : (p_r(Y18, Y8) & (![Y19 : obj, Y20 : obj] : ((p_s(Y19, Y18) & p_s(Y19, i_b) & p_s(Y20, Y18) & p_s(Y20, i_b)) => ((Y19 = Y20)))))) & (![Y21 : obj, Y22 : obj] : ((p_r(Y21, Y8) & (![Y23 : obj, Y24 : obj] : ((p_s(Y23, Y21) & p_s(Y23, i_b) & p_s(Y24, Y21) & p_s(Y24, i_b)) => ((Y23 = Y24)))) & p_r(Y22, Y8) & (![Y25 : obj, Y26 : obj] : ((p_s(Y25, Y22) & p_s(Y25, i_b) & p_s(Y26, Y22) & p_s(Y26, i_b)) => ((Y25 = Y26))))) => ((Y21 = Y22))))) & named(Z27) & p_r(X7, Z27) & p_r(Y8, Z27) & dp_d(X7, W28) & dp_d(Y8, W28)) => (X7 = Y8)))).
tff(ax_4, axiom, (![X29 : obj, Y30 : obj, Z35 : obj] : ((named(X29) & named(Y30) & (![Y31 : obj] : ~(p_r(X29, Y31) & (![V32 : dat] : ~($false & $true)))) & (![Y33 : obj] : ~(p_r(Y30, Y33) & (![V34 : dat] : ~($false & $true)))) & named(Z35) & p_r(X29, Z35) & p_r(Y30, Z35)) => (X29 = Y30)))).
tff(ax_5, axiom, (![X36 : obj, Y37 : obj, Z42 : obj] : ((named(X36) & named(Y37) & (![Y38 : obj] : ($true => (?[V39 : dat] : (dp_d(Y38, V39) & ((V39 = lit_int_0) | (V39 = lit_int_1)))))) & (![Y40 : obj] : ($true => (?[V41 : dat] : (dp_d(Y40, V41) & ((V41 = lit_int_0) | (V41 = lit_int_1)))))) & named(Z42) & p_s(Z42, X36) & p_s(Z42, Y37)) => (X36 = Y37)))).
tff(ax_6, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
