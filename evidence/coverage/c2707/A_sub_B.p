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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_s(X1, X2) & $true) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(X4, Y5) <=> p_s(Y5, X4)))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj] : (p_s(X6, Y7) => (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_r(X6, Y8) & (![Y11 : obj] : ~(p_s(Y11, Y8) & $true)) & p_r(X6, Y9) & (![Y12 : obj] : ~(p_s(Y12, Y9) & $true)) & p_r(X6, Y10) & (![Y13 : obj] : ~(p_s(Y13, Y10) & $true))) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10))))))).
tff(ax_4, axiom, (![X14 : obj, Y15 : obj] : (p_s(X14, Y15) => ((?[Y16 : obj, Y17 : obj] : (p_s(X14, Y16) & (![V18 : dat] : ($false => dt_string(V18))) & p_s(X14, Y17) & (![V19 : dat] : ($false => dt_string(V19))) & (Y16 != Y17))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(X14, Y20) & (![V23 : dat] : ($false => dt_string(V23))) & p_s(X14, Y21) & (![V24 : dat] : ($false => dt_string(V24))) & p_s(X14, Y22) & (![V25 : dat] : ($false => dt_string(V25)))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))))))).
tff(ax_5, axiom, (![X26 : obj, Y27 : obj, Z40 : obj] : ((named(X26) & named(Y27) & (?[Y28 : obj, Y29 : obj] : (p_s(Y28, X26) & (?[Y30 : obj, Y31 : obj] : (p_r(Y28, Y30) & p_s(Y30, Y30) & p_r(Y28, Y31) & p_s(Y31, Y31) & (Y30 != Y31))) & p_s(Y29, X26) & (?[Y32 : obj, Y33 : obj] : (p_r(Y29, Y32) & p_s(Y32, Y32) & p_r(Y29, Y33) & p_s(Y33, Y33) & (Y32 != Y33))) & (Y28 != Y29))) & (?[Y34 : obj, Y35 : obj] : (p_s(Y34, Y27) & (?[Y36 : obj, Y37 : obj] : (p_r(Y34, Y36) & p_s(Y36, Y36) & p_r(Y34, Y37) & p_s(Y37, Y37) & (Y36 != Y37))) & p_s(Y35, Y27) & (?[Y38 : obj, Y39 : obj] : (p_r(Y35, Y38) & p_s(Y38, Y38) & p_r(Y35, Y39) & p_s(Y39, Y39) & (Y38 != Y39))) & (Y34 != Y35))) & named(Z40) & p_s(Z40, X26) & p_s(Z40, Y27)) => (X26 = Y27)))).
tff(ax_6, axiom, dp_d(i_a, lit_int_1)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
