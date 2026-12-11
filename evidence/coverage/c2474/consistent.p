% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => (![Y3 : obj] : ($true => (![V4 : dat] : (dp_d(Y3, V4) => $true))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_s(X5, Y6) => (?[Y7 : obj] : (p_s(Y7, Y6) & (![V8 : dat, V9 : dat] : (($false & dt_string(V8) & $false & dt_string(V9)) => ((V8 = V9))))))))).
tff(ax_3, axiom, (![X10 : obj, Y11 : obj, Z30 : obj, W31 : dat] : ((named(X10) & named(Y11) & ((?[Y12 : obj] : (p_r(X10, Y12) & (![Y13 : obj, Y14 : obj] : ((p_r(Y12, Y13) & $true & p_r(Y12, Y14) & $true) => ((Y13 = Y14)))))) & (![Y15 : obj, Y16 : obj] : ((p_r(X10, Y15) & (![Y17 : obj, Y18 : obj] : ((p_r(Y15, Y17) & $true & p_r(Y15, Y18) & $true) => ((Y17 = Y18)))) & p_r(X10, Y16) & (![Y19 : obj, Y20 : obj] : ((p_r(Y16, Y19) & $true & p_r(Y16, Y20) & $true) => ((Y19 = Y20))))) => ((Y15 = Y16))))) & ((?[Y21 : obj] : (p_r(Y11, Y21) & (![Y22 : obj, Y23 : obj] : ((p_r(Y21, Y22) & $true & p_r(Y21, Y23) & $true) => ((Y22 = Y23)))))) & (![Y24 : obj, Y25 : obj] : ((p_r(Y11, Y24) & (![Y26 : obj, Y27 : obj] : ((p_r(Y24, Y26) & $true & p_r(Y24, Y27) & $true) => ((Y26 = Y27)))) & p_r(Y11, Y25) & (![Y28 : obj, Y29 : obj] : ((p_r(Y25, Y28) & $true & p_r(Y25, Y29) & $true) => ((Y28 = Y29))))) => ((Y24 = Y25))))) & named(Z30) & p_r(Z30, X10) & p_r(Z30, Y11) & dp_d(X10, W31) & dp_d(Y11, W31)) => (X10 = Y11)))).
tff(ax_4, axiom, (![X32 : obj, Y33 : obj, Z38 : obj] : ((named(X32) & named(Y33) & (?[Y34 : obj] : (p_s(Y34, X32) & (?[V35 : dat] : (dp_d(Y34, V35) & ((V35 = lit_int_0) | (V35 = lit_int_1)))))) & (?[Y36 : obj] : (p_s(Y36, Y33) & (?[V37 : dat] : (dp_d(Y36, V37) & ((V37 = lit_int_0) | (V37 = lit_int_1)))))) & named(Z38) & p_s(Z38, X32) & p_s(Z38, Y33)) => (X32 = Y33)))).
tff(ax_5, axiom, $false).
