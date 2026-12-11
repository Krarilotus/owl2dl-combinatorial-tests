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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => (~((![Y3 : obj, Y4 : obj] : ((p_s(Y2, Y3) & ((Y3 = i_b)) & p_s(Y2, Y4) & ((Y4 = i_b))) => ((Y3 = Y4))))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_s(Y6, X5) => (![Y7 : obj, Y8 : obj] : ((p_r(Y6, Y7) & (?[V9 : dat, V10 : dat] : ($false & dt_integer(V9) & $false & dt_integer(V10) & (V9 != V10))) & p_r(Y6, Y8) & (?[V11 : dat, V12 : dat] : ($false & dt_integer(V11) & $false & dt_integer(V12) & (V11 != V12)))) => ((Y7 = Y8))))))).
tff(ax_3, axiom, (![X13 : obj, V14 : dat] : ($false => $true))).
tff(ax_4, axiom, (![X15 : obj, V16 : dat] : (dp_d(X15, V16) <=> $false))).
tff(ax_5, axiom, (![X17 : obj, Y18 : obj, Z25 : obj, W26 : dat] : ((named(X17) & named(Y18) & ($true & (![Y19 : obj] : ~(p_r(Y19, X17) & (?[Y20 : obj, Y21 : obj] : (p_s(Y20, Y19) & p_s(i_a, Y20) & p_s(Y21, Y19) & p_s(i_a, Y21) & (Y20 != Y21)))))) & ($true & (![Y22 : obj] : ~(p_r(Y22, Y18) & (?[Y23 : obj, Y24 : obj] : (p_s(Y23, Y22) & p_s(i_a, Y23) & p_s(Y24, Y22) & p_s(i_a, Y24) & (Y23 != Y24)))))) & named(Z25) & p_s(X17, Z25) & p_s(Y18, Z25) & dp_d(X17, W26) & dp_d(Y18, W26)) => (X17 = Y18)))).
tff(ax_6, axiom, (![X27 : obj, Y28 : obj, Z33 : obj] : ((named(X27) & named(Y28) & (![Y29 : obj] : (p_s(X27, Y29) => (![V30 : dat] : ($false => ((V30 = lit_int_0)))))) & (![Y31 : obj] : (p_s(Y28, Y31) => (![V32 : dat] : ($false => ((V32 = lit_int_0)))))) & named(Z33) & p_r(X27, Z33) & p_r(Y28, Z33)) => (X27 = Y28)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
