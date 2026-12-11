% Question: B_sub_A
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj] : ~(p_r(i_a, X1) & (![Y2 : obj, Y3 : obj, Y4 : obj] : ((p_r(Y2, X1) & p_r(Y2, Y2) & p_r(Y3, X1) & p_r(Y3, Y3) & p_r(Y4, X1) & p_r(Y4, Y4)) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4))))))).
tff(ax_2, axiom, (![X5 : obj] : (c_B(X5) <=> (c_A(X5) | ($true & (![V6 : dat] : ~($false & (dt_integer(V6) & dt_int_le0(V6))))))))).
tff(ax_3, axiom, (![X7 : obj] : ~(c_A(X7) & ($true & (![V8 : dat] : ~($false & (dt_integer(V8) & dt_int_le0(V8)))))))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj] : ($false => $true))).
tff(ax_5, axiom, (![X11 : obj, Y12 : obj] : ($false => (c_B(Y12) | p_s(Y12, Y12))))).
tff(ax_6, axiom, (![X13 : obj, X14 : obj, Y15 : obj] : ((p_r(X13, Y15) & p_r(X14, Y15)) => (X13 = X14)))).
tff(ax_7, axiom, (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(i_b, Y16) & ((?[Y19 : obj] : (p_r(Y19, Y16) & ((Y19 = i_a) | (Y19 = i_b)))) & (![Y20 : obj, Y21 : obj] : ((p_r(Y20, Y16) & ((Y20 = i_a) | (Y20 = i_b)) & p_r(Y21, Y16) & ((Y21 = i_a) | (Y21 = i_b))) => ((Y20 = Y21))))) & p_s(i_b, Y17) & ((?[Y22 : obj] : (p_r(Y22, Y17) & ((Y22 = i_a) | (Y22 = i_b)))) & (![Y23 : obj, Y24 : obj] : ((p_r(Y23, Y17) & ((Y23 = i_a) | (Y23 = i_b)) & p_r(Y24, Y17) & ((Y24 = i_a) | (Y24 = i_b))) => ((Y23 = Y24))))) & p_s(i_b, Y18) & ((?[Y25 : obj] : (p_r(Y25, Y18) & ((Y25 = i_a) | (Y25 = i_b)))) & (![Y26 : obj, Y27 : obj] : ((p_r(Y26, Y18) & ((Y26 = i_a) | (Y26 = i_b)) & p_r(Y27, Y18) & ((Y27 = i_a) | (Y27 = i_b))) => ((Y26 = Y27)))))) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
