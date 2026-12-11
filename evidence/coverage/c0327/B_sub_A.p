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
tff(ax_1, axiom, (![X1 : obj] : ~((?[Y2 : obj, Y3 : obj] : (p_r(X1, Y2) & $false & p_r(X1, Y3) & $false & (Y2 != Y3))) & ((X1 = i_b))))).
tff(ax_2, axiom, (![X4 : obj, X5 : obj, X6 : obj] : ((p_s(X4, X5) & p_r(X6, X5)) => $true))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : ($false => (![Y9 : obj] : (p_r(Y9, Y8) => (![V10 : dat] : ~($false & ((V10 = lit_int_0))))))))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj, Z21 : obj] : ((named(X11) & named(Y12) & (![Y13 : obj, Y14 : obj] : ((p_r(Y13, X11) & (![Y15 : obj] : ($true => p_s(i_a, Y15))) & p_r(Y14, X11) & (![Y16 : obj] : ($true => p_s(i_a, Y16)))) => ((Y13 = Y14)))) & (![Y17 : obj, Y18 : obj] : ((p_r(Y17, Y12) & (![Y19 : obj] : ($true => p_s(i_a, Y19))) & p_r(Y18, Y12) & (![Y20 : obj] : ($true => p_s(i_a, Y20)))) => ((Y17 = Y18)))) & named(Z21) & p_s(Z21, X11) & p_s(Z21, Y12)) => (X11 = Y12)))).
tff(ax_5, axiom, (![X22 : obj, Y23 : obj, Z30 : obj, W31 : dat] : ((named(X22) & named(Y23) & (![Y24 : obj] : ~(p_s(Y24, X22) & (![Y25 : obj, Y26 : obj] : ((p_r(Y24, Y25) & p_s(Y25, Y25) & p_r(Y24, Y26) & p_s(Y26, Y26)) => ((Y25 = Y26)))))) & (![Y27 : obj] : ~(p_s(Y27, Y23) & (![Y28 : obj, Y29 : obj] : ((p_r(Y27, Y28) & p_s(Y28, Y28) & p_r(Y27, Y29) & p_s(Y29, Y29)) => ((Y28 = Y29)))))) & named(Z30) & $true & $true & dp_d(X22, W31) & dp_d(Y23, W31)) => (X22 = Y23)))).
tff(ax_6, axiom, (![X32 : obj, Y33 : obj, W38 : dat] : ((named(X32) & named(Y33) & (?[Y34 : obj] : (p_s(Y34, X32) & (![V35 : dat] : ($false => $true)))) & (?[Y36 : obj] : (p_s(Y36, Y33) & (![V37 : dat] : ($false => $true)))) & dp_d(X32, W38) & dp_d(Y33, W38)) => (X32 = Y33)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
