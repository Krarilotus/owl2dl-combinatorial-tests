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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) => (![Y3 : obj] : ~(p_s(Y3, Y2) & (?[V4 : dat] : ($false & ((V4 = lit_int_0) | (V4 = lit_int_1))))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_r(Y6, X5) => ($true & (![V7 : dat] : ~($false & (~((dt_integer(V7) & dt_int_ge1(V7)))))))))).
tff(ax_3, axiom, (![X8 : obj, V9 : dat] : (dp_d(X8, V9) => $true))).
tff(ax_4, axiom, (![X10 : obj, Y11 : obj, Z36 : obj, W37 : dat] : ((named(X10) & named(Y11) & ((?[Y12 : obj] : (p_s(X10, Y12) & ((?[Y13 : obj] : (p_s(Y12, Y13) & c_B(Y13))) & (![Y14 : obj, Y15 : obj] : ((p_s(Y12, Y14) & c_B(Y14) & p_s(Y12, Y15) & c_B(Y15)) => ((Y14 = Y15))))))) & (![Y16 : obj, Y17 : obj] : ((p_s(X10, Y16) & ((?[Y18 : obj] : (p_s(Y16, Y18) & c_B(Y18))) & (![Y19 : obj, Y20 : obj] : ((p_s(Y16, Y19) & c_B(Y19) & p_s(Y16, Y20) & c_B(Y20)) => ((Y19 = Y20))))) & p_s(X10, Y17) & ((?[Y21 : obj] : (p_s(Y17, Y21) & c_B(Y21))) & (![Y22 : obj, Y23 : obj] : ((p_s(Y17, Y22) & c_B(Y22) & p_s(Y17, Y23) & c_B(Y23)) => ((Y22 = Y23)))))) => ((Y16 = Y17))))) & ((?[Y24 : obj] : (p_s(Y11, Y24) & ((?[Y25 : obj] : (p_s(Y24, Y25) & c_B(Y25))) & (![Y26 : obj, Y27 : obj] : ((p_s(Y24, Y26) & c_B(Y26) & p_s(Y24, Y27) & c_B(Y27)) => ((Y26 = Y27))))))) & (![Y28 : obj, Y29 : obj] : ((p_s(Y11, Y28) & ((?[Y30 : obj] : (p_s(Y28, Y30) & c_B(Y30))) & (![Y31 : obj, Y32 : obj] : ((p_s(Y28, Y31) & c_B(Y31) & p_s(Y28, Y32) & c_B(Y32)) => ((Y31 = Y32))))) & p_s(Y11, Y29) & ((?[Y33 : obj] : (p_s(Y29, Y33) & c_B(Y33))) & (![Y34 : obj, Y35 : obj] : ((p_s(Y29, Y34) & c_B(Y34) & p_s(Y29, Y35) & c_B(Y35)) => ((Y34 = Y35)))))) => ((Y28 = Y29))))) & named(Z36) & $true & $true & dp_d(X10, W37) & dp_d(Y11, W37)) => (X10 = Y11)))).
tff(ax_5, axiom, (![X38 : obj, Y39 : obj, Z40 : obj, W41 : dat] : ((named(X38) & named(Y39) & $true & $true & named(Z40) & p_r(X38, Z40) & p_r(Y39, Z40) & dp_d(X38, W41) & dp_d(Y39, W41)) => (X38 = Y39)))).
tff(ax_6, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
