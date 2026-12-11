% Question: B_sub_A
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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (p_s(X1, X1) | (![Y2 : obj, Y3 : obj] : ((p_s(Y2, X1) & ((Y2 = i_a)) & p_s(Y3, X1) & ((Y3 = i_a))) => ((Y2 = Y3)))))))).
tff(ax_2, axiom, (![X4 : obj] : ~(p_s(X4, X4) & (![Y5 : obj, Y6 : obj] : ((p_s(Y5, X4) & ((Y5 = i_a)) & p_s(Y6, X4) & ((Y6 = i_a))) => ((Y5 = Y6))))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : ~(p_r(X7, Y8) & p_s(X7, Y8)))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj] : (p_r(X9, Y10) => ((?[V11 : dat] : ($false & (~($true)))) & (![V12 : dat, V13 : dat] : (($false & (~($true)) & $false & (~($true))) => ((V12 = V13)))))))).
tff(ax_5, axiom, (![X14 : obj, Y15 : obj] : ($false => $false))).
tff(ax_6, axiom, (![X16 : obj, Y17 : obj, Z22 : obj] : ((named(X16) & named(Y17) & ($true & (![Y18 : obj] : ~(p_r(X16, Y18) & ($true & (![Y19 : obj] : ~(p_s(Y18, Y19) & $true)))))) & ($true & (![Y20 : obj] : ~(p_r(Y17, Y20) & ($true & (![Y21 : obj] : ~(p_s(Y20, Y21) & $true)))))) & named(Z22) & p_r(Z22, X16) & p_r(Z22, Y17)) => (X16 = Y17)))).
tff(ax_7, axiom, (![X23 : obj, Y24 : obj, Z37 : obj] : ((named(X23) & named(Y24) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(X23, Y25) & ($true & (![Y28 : obj] : ~(p_r(Y28, Y25) & $false))) & p_r(X23, Y26) & ($true & (![Y29 : obj] : ~(p_r(Y29, Y26) & $false))) & p_r(X23, Y27) & ($true & (![Y30 : obj] : ~(p_r(Y30, Y27) & $false)))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y24, Y31) & ($true & (![Y34 : obj] : ~(p_r(Y34, Y31) & $false))) & p_r(Y24, Y32) & ($true & (![Y35 : obj] : ~(p_r(Y35, Y32) & $false))) & p_r(Y24, Y33) & ($true & (![Y36 : obj] : ~(p_r(Y36, Y33) & $false)))) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33)))) & named(Z37) & $true & $true) => (X23 = Y24)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
