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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_r(X1, X2) & p_r(X2, X3)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(Y5, X4) => ((?[Y6 : obj] : (p_s(Y6, X4) & (?[V7 : dat, V8 : dat] : (dp_d(Y6, V7) & (dt_integer(V7) & dt_int_ge1(V7)) & dp_d(Y6, V8) & (dt_integer(V8) & dt_int_ge1(V8)) & (V7 != V8))))) & (![Y9 : obj, Y10 : obj] : ((p_s(Y9, X4) & (?[V11 : dat, V12 : dat] : (dp_d(Y9, V11) & (dt_integer(V11) & dt_int_ge1(V11)) & dp_d(Y9, V12) & (dt_integer(V12) & dt_int_ge1(V12)) & (V11 != V12))) & p_s(Y10, X4) & (?[V13 : dat, V14 : dat] : (dp_d(Y10, V13) & (dt_integer(V13) & dt_int_ge1(V13)) & dp_d(Y10, V14) & (dt_integer(V14) & dt_int_ge1(V14)) & (V13 != V14)))) => ((Y9 = Y10)))))))).
tff(ax_3, axiom, (![X15 : obj, Y16 : obj] : (p_s(Y16, X15) => (?[Y17 : obj, Y18 : obj] : (p_r(Y17, Y16) & ($true & (![Y19 : obj] : ~(p_s(Y19, Y17) & $true))) & p_r(Y18, Y16) & ($true & (![Y20 : obj] : ~(p_s(Y20, Y18) & $true))) & (Y17 != Y18)))))).
tff(ax_4, axiom, (![X21 : obj] : ~(p_r(X21, X21)))).
tff(ax_5, axiom, (![X22 : obj, Y23 : obj] : (p_r(X22, Y23) => p_r(Y23, X22)))).
tff(ax_6, axiom, (![X24 : obj, Y25 : obj, Z44 : obj] : ((named(X24) & named(Y25) & ((?[Y26 : obj] : (p_r(Y26, X24) & (![V27 : dat, V28 : dat] : (($false & (dt_integer(V27) & dt_int_ge1(V27)) & $false & (dt_integer(V28) & dt_int_ge1(V28))) => ((V27 = V28)))))) & (![Y29 : obj, Y30 : obj] : ((p_r(Y29, X24) & (![V31 : dat, V32 : dat] : (($false & (dt_integer(V31) & dt_int_ge1(V31)) & $false & (dt_integer(V32) & dt_int_ge1(V32))) => ((V31 = V32)))) & p_r(Y30, X24) & (![V33 : dat, V34 : dat] : (($false & (dt_integer(V33) & dt_int_ge1(V33)) & $false & (dt_integer(V34) & dt_int_ge1(V34))) => ((V33 = V34))))) => ((Y29 = Y30))))) & ((?[Y35 : obj] : (p_r(Y35, Y25) & (![V36 : dat, V37 : dat] : (($false & (dt_integer(V36) & dt_int_ge1(V36)) & $false & (dt_integer(V37) & dt_int_ge1(V37))) => ((V36 = V37)))))) & (![Y38 : obj, Y39 : obj] : ((p_r(Y38, Y25) & (![V40 : dat, V41 : dat] : (($false & (dt_integer(V40) & dt_int_ge1(V40)) & $false & (dt_integer(V41) & dt_int_ge1(V41))) => ((V40 = V41)))) & p_r(Y39, Y25) & (![V42 : dat, V43 : dat] : (($false & (dt_integer(V42) & dt_int_ge1(V42)) & $false & (dt_integer(V43) & dt_int_ge1(V43))) => ((V42 = V43))))) => ((Y38 = Y39))))) & named(Z44) & p_s(X24, Z44) & p_s(Y25, Z44)) => (X24 = Y25)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
