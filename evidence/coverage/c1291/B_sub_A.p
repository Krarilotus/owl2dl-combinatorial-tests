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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => ((?[Y3 : obj] : (p_r(Y3, Y2) & (![Y4 : obj, Y5 : obj, Y6 : obj] : ((p_r(Y4, Y3) & $true & p_r(Y5, Y3) & $true & p_r(Y6, Y3) & $true) => ((Y4 = Y5) | (Y4 = Y6) | (Y5 = Y6)))))) & (![Y7 : obj, Y8 : obj] : ((p_r(Y7, Y2) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(Y9, Y7) & $true & p_r(Y10, Y7) & $true & p_r(Y11, Y7) & $true) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))) & p_r(Y8, Y2) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y12, Y8) & $true & p_r(Y13, Y8) & $true & p_r(Y14, Y8) & $true) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) => ((Y7 = Y8)))))))).
tff(ax_2, axiom, (![X15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y16, X15) & p_s(Y17, X15)) => (Y16 = Y17)))).
tff(ax_3, axiom, (![X18 : obj, V19 : dat, V20 : dat] : ((dp_d(X18, V19) & dp_d(X18, V20)) => (V19 = V20)))).
tff(ax_4, axiom, (![X21 : obj, Y22 : obj, Z35 : obj] : ((named(X21) & named(Y22) & ((?[Y23 : obj] : (p_r(X21, Y23) & (?[V24 : dat] : (dp_d(Y23, V24) & (dt_integer(V24) & dt_int_ge1(V24)))))) & (![Y25 : obj, Y26 : obj] : ((p_r(X21, Y25) & (?[V27 : dat] : (dp_d(Y25, V27) & (dt_integer(V27) & dt_int_ge1(V27)))) & p_r(X21, Y26) & (?[V28 : dat] : (dp_d(Y26, V28) & (dt_integer(V28) & dt_int_ge1(V28))))) => ((Y25 = Y26))))) & ((?[Y29 : obj] : (p_r(Y22, Y29) & (?[V30 : dat] : (dp_d(Y29, V30) & (dt_integer(V30) & dt_int_ge1(V30)))))) & (![Y31 : obj, Y32 : obj] : ((p_r(Y22, Y31) & (?[V33 : dat] : (dp_d(Y31, V33) & (dt_integer(V33) & dt_int_ge1(V33)))) & p_r(Y22, Y32) & (?[V34 : dat] : (dp_d(Y32, V34) & (dt_integer(V34) & dt_int_ge1(V34))))) => ((Y31 = Y32))))) & named(Z35) & p_r(X21, Z35) & p_r(Y22, Z35)) => (X21 = Y22)))).
tff(ax_5, axiom, (![X36 : obj, Y37 : obj, Z38 : obj] : ((named(X36) & named(Y37) & (p_s(i_a, X36) & $false) & (p_s(i_a, Y37) & $false) & named(Z38) & p_r(X36, Z38) & p_r(Y37, Z38)) => (X36 = Y37)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
