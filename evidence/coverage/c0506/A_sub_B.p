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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : (($true & p_r(X2, X3)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : ($false => (![Y6 : obj] : ~(p_s(Y6, Y5) & (?[Y7 : obj, Y8 : obj] : (p_r(Y6, Y7) & $false & p_r(Y6, Y8) & $false & (Y7 != Y8)))))))).
tff(ax_3, axiom, (![X9 : obj, V10 : dat, V11 : dat] : ((dp_d(X9, V10) & dp_d(X9, V11)) => (V10 = V11)))).
tff(ax_4, axiom, (![X12 : obj, Y13 : obj, W26 : dat] : ((named(X12) & named(Y13) & (![Y14 : obj] : ($true => ((?[Y15 : obj, Y16 : obj] : (p_r(Y15, Y14) & c_A(Y15) & p_r(Y16, Y14) & c_A(Y16) & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y17, Y14) & c_A(Y17) & p_r(Y18, Y14) & c_A(Y18) & p_r(Y19, Y14) & c_A(Y19)) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))))) & (![Y20 : obj] : ($true => ((?[Y21 : obj, Y22 : obj] : (p_r(Y21, Y20) & c_A(Y21) & p_r(Y22, Y20) & c_A(Y22) & (Y21 != Y22))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y23, Y20) & c_A(Y23) & p_r(Y24, Y20) & c_A(Y24) & p_r(Y25, Y20) & c_A(Y25)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))))) & dp_d(X12, W26) & dp_d(Y13, W26)) => (X12 = Y13)))).
tff(ax_5, axiom, (![X27 : obj, Y28 : obj, Z41 : obj] : ((named(X27) & named(Y28) & ((?[Y29 : obj] : (p_s(Y29, X27) & (?[Y30 : obj] : ($false & p_s(Y30, Y30))))) & (![Y31 : obj, Y32 : obj] : ((p_s(Y31, X27) & (?[Y33 : obj] : ($false & p_s(Y33, Y33))) & p_s(Y32, X27) & (?[Y34 : obj] : ($false & p_s(Y34, Y34)))) => ((Y31 = Y32))))) & ((?[Y35 : obj] : (p_s(Y35, Y28) & (?[Y36 : obj] : ($false & p_s(Y36, Y36))))) & (![Y37 : obj, Y38 : obj] : ((p_s(Y37, Y28) & (?[Y39 : obj] : ($false & p_s(Y39, Y39))) & p_s(Y38, Y28) & (?[Y40 : obj] : ($false & p_s(Y40, Y40)))) => ((Y37 = Y38))))) & named(Z41) & p_s(Z41, X27) & p_s(Z41, Y28)) => (X27 = Y28)))).
tff(ax_6, axiom, ~(dp_d(i_a, lit_int_0))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
