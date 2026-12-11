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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => (?[Y3 : obj] : (p_s(Y3, X1) & (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_r(Y3, Y4) & ((Y4 = i_a)) & p_r(Y3, Y5) & ((Y5 = i_a)) & p_r(Y3, Y6) & ((Y6 = i_a))) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6))))))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj, Y9 : obj] : ((p_s(Y8, X7) & p_s(Y9, X7)) => (Y8 = Y9)))).
tff(ax_3, axiom, (![X10 : obj, V11 : dat] : ($false => $true))).
tff(ax_4, axiom, (![X12 : obj, V13 : dat] : ($false => (![Y14 : obj] : ~(p_r(X12, Y14) & ((?[Y15 : obj] : (p_s(Y15, Y14) & p_s(Y15, Y15))) & (![Y16 : obj, Y17 : obj] : ((p_s(Y16, Y14) & p_s(Y16, Y16) & p_s(Y17, Y14) & p_s(Y17, Y17)) => ((Y16 = Y17)))))))))).
tff(ax_5, axiom, (![X18 : obj, Y19 : obj, W28 : dat] : ((named(X18) & named(Y19) & (?[Y20 : obj] : (p_s(Y20, X18) & ((?[Y21 : obj] : (p_r(Y21, Y20) & dp_d(Y21, lit_int_0))) & (![Y22 : obj, Y23 : obj] : ((p_r(Y22, Y20) & dp_d(Y22, lit_int_0) & p_r(Y23, Y20) & dp_d(Y23, lit_int_0)) => ((Y22 = Y23))))))) & (?[Y24 : obj] : (p_s(Y24, Y19) & ((?[Y25 : obj] : (p_r(Y25, Y24) & dp_d(Y25, lit_int_0))) & (![Y26 : obj, Y27 : obj] : ((p_r(Y26, Y24) & dp_d(Y26, lit_int_0) & p_r(Y27, Y24) & dp_d(Y27, lit_int_0)) => ((Y26 = Y27))))))) & dp_d(X18, W28) & dp_d(Y19, W28)) => (X18 = Y19)))).
tff(ax_6, axiom, (![X29 : obj, Y30 : obj, W33 : dat] : ((named(X29) & named(Y30) & ($true & (![V31 : dat] : ~(dp_d(X29, V31) & (~(((V31 = lit_int_0))))))) & ($true & (![V32 : dat] : ~(dp_d(Y30, V32) & (~(((V32 = lit_int_0))))))) & dp_d(X29, W33) & dp_d(Y30, W33)) => (X29 = Y30)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
