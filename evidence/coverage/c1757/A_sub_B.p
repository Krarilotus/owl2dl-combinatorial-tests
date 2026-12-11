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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => (![Y3 : obj] : (p_s(X1, Y3) => ((?[Y4 : obj] : (p_s(Y3, Y4) & p_s(Y4, i_a))) & (![Y5 : obj, Y6 : obj] : ((p_s(Y3, Y5) & p_s(Y5, i_a) & p_s(Y3, Y6) & p_s(Y6, i_a)) => ((Y5 = Y6)))))))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj] : (p_r(X7, Y8) => p_r(Y8, X7)))).
tff(ax_3, axiom, (![X9 : obj, V10 : dat] : ($false => $true))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj, Z17 : obj, W18 : dat] : ((named(X11) & named(Y12) & ($true & (![Y13 : obj] : ~(p_r(X11, Y13) & (![Y14 : obj] : (p_r(Y14, Y13) => c_B(Y14)))))) & ($true & (![Y15 : obj] : ~(p_r(Y12, Y15) & (![Y16 : obj] : (p_r(Y16, Y15) => c_B(Y16)))))) & named(Z17) & $true & $true & dp_d(X11, W18) & dp_d(Y12, W18)) => (X11 = Y12)))).
tff(ax_5, axiom, (![X19 : obj, Y20 : obj, W39 : dat] : ((named(X19) & named(Y20) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y21, X19) & (?[V24 : dat, V25 : dat] : ($false & (dt_integer(V24) & dt_int_ge1(V24)) & $false & (dt_integer(V25) & dt_int_ge1(V25)) & (V24 != V25))) & p_r(Y22, X19) & (?[V26 : dat, V27 : dat] : ($false & (dt_integer(V26) & dt_int_ge1(V26)) & $false & (dt_integer(V27) & dt_int_ge1(V27)) & (V26 != V27))) & p_r(Y23, X19) & (?[V28 : dat, V29 : dat] : ($false & (dt_integer(V28) & dt_int_ge1(V28)) & $false & (dt_integer(V29) & dt_int_ge1(V29)) & (V28 != V29)))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y30, Y20) & (?[V33 : dat, V34 : dat] : ($false & (dt_integer(V33) & dt_int_ge1(V33)) & $false & (dt_integer(V34) & dt_int_ge1(V34)) & (V33 != V34))) & p_r(Y31, Y20) & (?[V35 : dat, V36 : dat] : ($false & (dt_integer(V35) & dt_int_ge1(V35)) & $false & (dt_integer(V36) & dt_int_ge1(V36)) & (V35 != V36))) & p_r(Y32, Y20) & (?[V37 : dat, V38 : dat] : ($false & (dt_integer(V37) & dt_int_ge1(V37)) & $false & (dt_integer(V38) & dt_int_ge1(V38)) & (V37 != V38)))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))) & dp_d(X19, W39) & dp_d(Y20, W39)) => (X19 = Y20)))).
tff(ax_6, axiom, dp_d(i_a, lit_int_1)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
