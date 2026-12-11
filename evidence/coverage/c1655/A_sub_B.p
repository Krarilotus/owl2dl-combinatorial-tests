% Question: A_sub_B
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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (p_s(i_a, X1) | (?[Y2 : obj] : (p_r(Y2, X1) & $true)))))).
tff(ax_2, axiom, (![X3 : obj] : ~(p_s(i_a, X3) & (?[Y4 : obj] : (p_r(Y4, X3) & $true))))).
tff(ax_3, axiom, (![X5 : obj] : (c_B(X5) <=> ($false | ($true & (![Y6 : obj] : ~(p_s(Y6, X5) & c_B(Y6)))))))).
tff(ax_4, axiom, (![X7 : obj] : ~($false & ($true & (![Y8 : obj] : ~(p_s(Y8, X7) & c_B(Y8))))))).
tff(ax_5, axiom, (![X9 : obj, Y10 : obj] : (p_s(X9, Y10) <=> p_s(Y10, X9)))).
tff(ax_6, axiom, (![X11 : obj] : ~(p_r(X11, X11)))).
tff(ax_7, axiom, (![X12 : obj, Y13 : obj, Z24 : obj] : ((named(X12) & named(Y13) & (~(((?[Y14 : obj, Y15 : obj] : (p_r(X12, Y14) & p_r(i_a, Y14) & p_r(X12, Y15) & p_r(i_a, Y15) & (Y14 != Y15))) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_r(X12, Y16) & p_r(i_a, Y16) & p_r(X12, Y17) & p_r(i_a, Y17) & p_r(X12, Y18) & p_r(i_a, Y18)) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18))))))) & (~(((?[Y19 : obj, Y20 : obj] : (p_r(Y13, Y19) & p_r(i_a, Y19) & p_r(Y13, Y20) & p_r(i_a, Y20) & (Y19 != Y20))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y13, Y21) & p_r(i_a, Y21) & p_r(Y13, Y22) & p_r(i_a, Y22) & p_r(Y13, Y23) & p_r(i_a, Y23)) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))))) & named(Z24) & p_r(Z24, X12) & p_r(Z24, Y13)) => (X12 = Y13)))).
tff(ax_8, axiom, ~(p_s(i_b, i_a))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
