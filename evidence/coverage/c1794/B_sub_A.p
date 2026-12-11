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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => (~($true))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => (![V5 : dat, V6 : dat] : ((dp_d(Y4, V5) & (~((dt_integer(V5) & dt_int_le0(V5)))) & dp_d(Y4, V6) & (~((dt_integer(V6) & dt_int_le0(V6))))) => ((V5 = V6))))))).
tff(ax_3, axiom, (![X7 : obj] : ~(p_r(X7, X7)))).
tff(ax_4, axiom, (![X8 : obj, V9 : dat] : ($false => (?[Y10 : obj, Y11 : obj] : (p_s(Y10, X8) & (?[Y12 : obj] : (p_r(Y10, Y12) & p_s(i_a, Y12))) & p_s(Y11, X8) & (?[Y13 : obj] : (p_r(Y11, Y13) & p_s(i_a, Y13))) & (Y10 != Y11)))))).
tff(ax_5, axiom, (![X14 : obj, V15 : dat] : ($false => (((V15 = lit_int_0) | (V15 = lit_int_1)) | (dt_integer(V15) & dt_int_le0(V15)))))).
tff(ax_6, axiom, (![X16 : obj, Y17 : obj, Z34 : obj, W35 : dat] : ((named(X16) & named(Y17) & (![Y18 : obj, Y19 : obj] : ((p_r(X16, Y18) & ((?[Y20 : obj] : (p_s(Y20, Y18) & $true)) & (![Y21 : obj, Y22 : obj] : ((p_s(Y21, Y18) & $true & p_s(Y22, Y18) & $true) => ((Y21 = Y22))))) & p_r(X16, Y19) & ((?[Y23 : obj] : (p_s(Y23, Y19) & $true)) & (![Y24 : obj, Y25 : obj] : ((p_s(Y24, Y19) & $true & p_s(Y25, Y19) & $true) => ((Y24 = Y25)))))) => ((Y18 = Y19)))) & (![Y26 : obj, Y27 : obj] : ((p_r(Y17, Y26) & ((?[Y28 : obj] : (p_s(Y28, Y26) & $true)) & (![Y29 : obj, Y30 : obj] : ((p_s(Y29, Y26) & $true & p_s(Y30, Y26) & $true) => ((Y29 = Y30))))) & p_r(Y17, Y27) & ((?[Y31 : obj] : (p_s(Y31, Y27) & $true)) & (![Y32 : obj, Y33 : obj] : ((p_s(Y32, Y27) & $true & p_s(Y33, Y27) & $true) => ((Y32 = Y33)))))) => ((Y26 = Y27)))) & named(Z34) & $true & $true & dp_d(X16, W35) & dp_d(Y17, W35)) => (X16 = Y17)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
