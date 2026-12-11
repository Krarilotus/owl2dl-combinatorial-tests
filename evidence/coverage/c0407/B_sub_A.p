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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => ((?[Y3 : obj] : (p_s(Y3, Y2) & (![Y4 : obj] : ~(p_s(Y3, Y4) & c_A(Y4))))) & (![Y5 : obj, Y6 : obj] : ((p_s(Y5, Y2) & (![Y7 : obj] : ~(p_s(Y5, Y7) & c_A(Y7))) & p_s(Y6, Y2) & (![Y8 : obj] : ~(p_s(Y6, Y8) & c_A(Y8)))) => ((Y5 = Y6)))))))).
tff(ax_2, axiom, (![X9 : obj, Y10 : obj] : (p_s(Y10, X9) => (![Y11 : obj] : ($false => (![Y12 : obj] : ~(p_s(Y12, Y11) & p_r(i_a, Y12)))))))).
tff(ax_3, axiom, (![X13 : obj] : $true)).
tff(ax_4, axiom, (![X14 : obj, Y15 : obj, Z24 : obj] : ((named(X14) & named(Y15) & (![Y16 : obj, Y17 : obj] : ((p_r(Y16, X14) & ($true & (![Y18 : obj] : ~(p_r(Y16, Y18) & p_r(Y18, i_b)))) & p_r(Y17, X14) & ($true & (![Y19 : obj] : ~(p_r(Y17, Y19) & p_r(Y19, i_b))))) => ((Y16 = Y17)))) & (![Y20 : obj, Y21 : obj] : ((p_r(Y20, Y15) & ($true & (![Y22 : obj] : ~(p_r(Y20, Y22) & p_r(Y22, i_b)))) & p_r(Y21, Y15) & ($true & (![Y23 : obj] : ~(p_r(Y21, Y23) & p_r(Y23, i_b))))) => ((Y20 = Y21)))) & named(Z24) & p_s(Z24, X14) & p_s(Z24, Y15)) => (X14 = Y15)))).
tff(ax_5, axiom, (![X25 : obj, Y26 : obj, Z39 : obj] : ((named(X25) & named(Y26) & ((?[Y27 : obj] : (p_s(X25, Y27) & ($true & (![V28 : dat] : ~(dp_d(Y27, V28) & $true))))) & (![Y29 : obj, Y30 : obj] : ((p_s(X25, Y29) & ($true & (![V31 : dat] : ~(dp_d(Y29, V31) & $true))) & p_s(X25, Y30) & ($true & (![V32 : dat] : ~(dp_d(Y30, V32) & $true)))) => ((Y29 = Y30))))) & ((?[Y33 : obj] : (p_s(Y26, Y33) & ($true & (![V34 : dat] : ~(dp_d(Y33, V34) & $true))))) & (![Y35 : obj, Y36 : obj] : ((p_s(Y26, Y35) & ($true & (![V37 : dat] : ~(dp_d(Y35, V37) & $true))) & p_s(Y26, Y36) & ($true & (![V38 : dat] : ~(dp_d(Y36, V38) & $true)))) => ((Y35 = Y36))))) & named(Z39) & p_r(X25, Z39) & p_r(Y26, Z39)) => (X25 = Y26)))).
tff(ax_6, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
