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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => ((?[Y3 : obj, Y4 : obj] : (p_r(X1, Y3) & ($true & (![Y5 : obj] : ~(p_r(Y3, Y5) & c_B(Y5)))) & p_r(X1, Y4) & ($true & (![Y6 : obj] : ~(p_r(Y4, Y6) & c_B(Y6)))) & (Y3 != Y4))) & (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_r(X1, Y7) & ($true & (![Y10 : obj] : ~(p_r(Y7, Y10) & c_B(Y10)))) & p_r(X1, Y8) & ($true & (![Y11 : obj] : ~(p_r(Y8, Y11) & c_B(Y11)))) & p_r(X1, Y9) & ($true & (![Y12 : obj] : ~(p_r(Y9, Y12) & c_B(Y12))))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))))))).
tff(ax_2, axiom, (![X13 : obj, Y14 : obj] : (p_s(X13, Y14) => p_s(Y14, X13)))).
tff(ax_3, axiom, (![X15 : obj, V16 : dat] : (dp_d(X15, V16) => (![Y17 : obj, Y18 : obj] : ((p_r(X15, Y17) & (?[Y19 : obj] : (p_s(Y19, Y17) & p_s(Y19, i_a))) & p_r(X15, Y18) & (?[Y20 : obj] : (p_s(Y20, Y18) & p_s(Y20, i_a)))) => ((Y17 = Y18))))))).
tff(ax_4, axiom, (![X21 : obj, V22 : dat, V23 : dat] : (($false & $false) => (V22 = V23)))).
tff(ax_5, axiom, (![X24 : obj, Y25 : obj, Z44 : obj] : ((named(X24) & named(Y25) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_s(X24, Y26) & (?[V29 : dat, V30 : dat] : (dp_d(Y26, V29) & (dt_integer(V29) & dt_int_ge1(V29)) & dp_d(Y26, V30) & (dt_integer(V30) & dt_int_ge1(V30)) & (V29 != V30))) & p_s(X24, Y27) & (?[V31 : dat, V32 : dat] : (dp_d(Y27, V31) & (dt_integer(V31) & dt_int_ge1(V31)) & dp_d(Y27, V32) & (dt_integer(V32) & dt_int_ge1(V32)) & (V31 != V32))) & p_s(X24, Y28) & (?[V33 : dat, V34 : dat] : (dp_d(Y28, V33) & (dt_integer(V33) & dt_int_ge1(V33)) & dp_d(Y28, V34) & (dt_integer(V34) & dt_int_ge1(V34)) & (V33 != V34)))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28)))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_s(Y25, Y35) & (?[V38 : dat, V39 : dat] : (dp_d(Y35, V38) & (dt_integer(V38) & dt_int_ge1(V38)) & dp_d(Y35, V39) & (dt_integer(V39) & dt_int_ge1(V39)) & (V38 != V39))) & p_s(Y25, Y36) & (?[V40 : dat, V41 : dat] : (dp_d(Y36, V40) & (dt_integer(V40) & dt_int_ge1(V40)) & dp_d(Y36, V41) & (dt_integer(V41) & dt_int_ge1(V41)) & (V40 != V41))) & p_s(Y25, Y37) & (?[V42 : dat, V43 : dat] : (dp_d(Y37, V42) & (dt_integer(V42) & dt_int_ge1(V42)) & dp_d(Y37, V43) & (dt_integer(V43) & dt_int_ge1(V43)) & (V42 != V43)))) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37)))) & named(Z44) & $true & $true) => (X24 = Y25)))).
tff(ax_6, axiom, (![X45 : obj, Y46 : obj, Z49 : obj, W50 : dat] : ((named(X45) & named(Y46) & ($true & (![V47 : dat] : ~(dp_d(X45, V47) & (~(((V47 = lit_int_1))))))) & ($true & (![V48 : dat] : ~(dp_d(Y46, V48) & (~(((V48 = lit_int_1))))))) & named(Z49) & $true & $true & dp_d(X45, W50) & dp_d(Y46, W50)) => (X45 = Y46)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
