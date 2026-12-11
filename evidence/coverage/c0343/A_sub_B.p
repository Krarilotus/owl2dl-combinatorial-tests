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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) <=> p_r(X3, Y4)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) => ((?[Y7 : obj] : (p_s(Y7, X5) & (?[V8 : dat] : (dp_d(Y7, V8) & dt_string(V8))))) & (![Y9 : obj, Y10 : obj] : ((p_s(Y9, X5) & (?[V11 : dat] : (dp_d(Y9, V11) & dt_string(V11))) & p_s(Y10, X5) & (?[V12 : dat] : (dp_d(Y10, V12) & dt_string(V12)))) => ((Y9 = Y10)))))))).
tff(ax_4, axiom, (![X13 : obj, Y14 : obj] : (p_s(X13, Y14) => (![Y15 : obj] : ~(p_s(Y15, X13) & (![Y16 : obj] : ($false => ((Y16 = i_a) | (Y16 = i_b))))))))).
tff(ax_5, axiom, (![X17 : obj, Y18 : obj, Z35 : obj] : ((named(X17) & named(Y18) & (![Y19 : obj, Y20 : obj] : ((p_s(Y19, X17) & ((?[V21 : dat] : (dp_d(Y19, V21) & $true)) & (![V22 : dat, V23 : dat] : ((dp_d(Y19, V22) & $true & dp_d(Y19, V23) & $true) => ((V22 = V23))))) & p_s(Y20, X17) & ((?[V24 : dat] : (dp_d(Y20, V24) & $true)) & (![V25 : dat, V26 : dat] : ((dp_d(Y20, V25) & $true & dp_d(Y20, V26) & $true) => ((V25 = V26)))))) => ((Y19 = Y20)))) & (![Y27 : obj, Y28 : obj] : ((p_s(Y27, Y18) & ((?[V29 : dat] : (dp_d(Y27, V29) & $true)) & (![V30 : dat, V31 : dat] : ((dp_d(Y27, V30) & $true & dp_d(Y27, V31) & $true) => ((V30 = V31))))) & p_s(Y28, Y18) & ((?[V32 : dat] : (dp_d(Y28, V32) & $true)) & (![V33 : dat, V34 : dat] : ((dp_d(Y28, V33) & $true & dp_d(Y28, V34) & $true) => ((V33 = V34)))))) => ((Y27 = Y28)))) & named(Z35) & p_s(X17, Z35) & p_s(Y18, Z35)) => (X17 = Y18)))).
tff(ax_6, axiom, (![X36 : obj, Y37 : obj, Z46 : obj] : ((named(X36) & named(Y37) & (?[Y38 : obj, Y39 : obj] : (p_s(X36, Y38) & (![V40 : dat] : ($false => (dt_integer(V40) & dt_int_le0(V40)))) & p_s(X36, Y39) & (![V41 : dat] : ($false => (dt_integer(V41) & dt_int_le0(V41)))) & (Y38 != Y39))) & (?[Y42 : obj, Y43 : obj] : (p_s(Y37, Y42) & (![V44 : dat] : ($false => (dt_integer(V44) & dt_int_le0(V44)))) & p_s(Y37, Y43) & (![V45 : dat] : ($false => (dt_integer(V45) & dt_int_le0(V45)))) & (Y42 != Y43))) & named(Z46) & p_s(Z46, X36) & p_s(Z46, Y37)) => (X36 = Y37)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
