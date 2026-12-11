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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => (?[Y3 : obj, Y4 : obj] : (p_r(Y2, Y3) & ((?[V5 : dat] : ($false & dt_integer(V5))) & (![V6 : dat, V7 : dat] : (($false & dt_integer(V6) & $false & dt_integer(V7)) => ((V6 = V7))))) & p_r(Y2, Y4) & ((?[V8 : dat] : ($false & dt_integer(V8))) & (![V9 : dat, V10 : dat] : (($false & dt_integer(V9) & $false & dt_integer(V10)) => ((V9 = V10))))) & (Y3 != Y4)))))).
tff(ax_2, axiom, (![X11 : obj] : ~(p_s(X11, X11)))).
tff(ax_3, axiom, (![X12 : obj, Y13 : obj, Z26 : obj] : ((named(X12) & named(Y13) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y14, X12) & ($true & (![Y17 : obj] : ~(p_r(Y14, Y17) & $false))) & p_s(Y15, X12) & ($true & (![Y18 : obj] : ~(p_r(Y15, Y18) & $false))) & p_s(Y16, X12) & ($true & (![Y19 : obj] : ~(p_r(Y16, Y19) & $false)))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16)))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y20, Y13) & ($true & (![Y23 : obj] : ~(p_r(Y20, Y23) & $false))) & p_s(Y21, Y13) & ($true & (![Y24 : obj] : ~(p_r(Y21, Y24) & $false))) & p_s(Y22, Y13) & ($true & (![Y25 : obj] : ~(p_r(Y22, Y25) & $false)))) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))) & named(Z26) & p_s(X12, Z26) & p_s(Y13, Z26)) => (X12 = Y13)))).
tff(ax_4, axiom, (![X27 : obj, Y28 : obj, Z29 : obj, W30 : dat] : ((named(X27) & named(Y28) & ($false & p_r(X27, X27)) & ($false & p_r(Y28, Y28)) & named(Z29) & p_s(X27, Z29) & p_s(Y28, Z29) & dp_d(X27, W30) & dp_d(Y28, W30)) => (X27 = Y28)))).
tff(ax_5, axiom, (![Y31 : obj] : (p_r(Y31, i_a) => (?[Y32 : obj] : (p_s(Y32, Y31) & $false))))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
