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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_r(X1, Y2) & p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(Y4, X3) => ($false | $true)))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat, V7 : dat] : ((dp_d(X5, V6) & dp_d(X5, V7)) => (V6 = V7)))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, W14 : dat] : ((named(X8) & named(Y9) & ($true & (![Y10 : obj] : ~(p_r(Y10, X8) & (![Y11 : obj] : (p_s(Y11, Y10) => p_s(Y11, Y11)))))) & ($true & (![Y12 : obj] : ~(p_r(Y12, Y9) & (![Y13 : obj] : (p_s(Y13, Y12) => p_s(Y13, Y13)))))) & dp_d(X8, W14) & dp_d(Y9, W14)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X15 : obj, Y16 : obj, Z37 : obj] : ((named(X15) & named(Y16) & ((?[Y17 : obj, Y18 : obj] : (p_s(Y17, X15) & ($true & (![V19 : dat] : ~(dp_d(Y17, V19) & $true))) & p_s(Y18, X15) & ($true & (![V20 : dat] : ~(dp_d(Y18, V20) & $true))) & (Y17 != Y18))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(Y21, X15) & ($true & (![V24 : dat] : ~(dp_d(Y21, V24) & $true))) & p_s(Y22, X15) & ($true & (![V25 : dat] : ~(dp_d(Y22, V25) & $true))) & p_s(Y23, X15) & ($true & (![V26 : dat] : ~(dp_d(Y23, V26) & $true)))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))) & ((?[Y27 : obj, Y28 : obj] : (p_s(Y27, Y16) & ($true & (![V29 : dat] : ~(dp_d(Y27, V29) & $true))) & p_s(Y28, Y16) & ($true & (![V30 : dat] : ~(dp_d(Y28, V30) & $true))) & (Y27 != Y28))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y31, Y16) & ($true & (![V34 : dat] : ~(dp_d(Y31, V34) & $true))) & p_s(Y32, Y16) & ($true & (![V35 : dat] : ~(dp_d(Y32, V35) & $true))) & p_s(Y33, Y16) & ($true & (![V36 : dat] : ~(dp_d(Y33, V36) & $true)))) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & named(Z37) & $true & $true) => (X15 = Y16)))).
tff(ax_6, axiom, (![X38 : obj, Y39 : obj, Z46 : obj] : ((named(X38) & named(Y39) & (![V40 : dat, V41 : dat, V42 : dat] : (($false & (~((dt_integer(V40) & dt_int_le0(V40)))) & $false & (~((dt_integer(V41) & dt_int_le0(V41)))) & $false & (~((dt_integer(V42) & dt_int_le0(V42))))) => ((V40 = V41) | (V40 = V42) | (V41 = V42)))) & (![V43 : dat, V44 : dat, V45 : dat] : (($false & (~((dt_integer(V43) & dt_int_le0(V43)))) & $false & (~((dt_integer(V44) & dt_int_le0(V44)))) & $false & (~((dt_integer(V45) & dt_int_le0(V45))))) => ((V43 = V44) | (V43 = V45) | (V44 = V45)))) & named(Z46) & p_r(Z46, X38) & p_r(Z46, Y39)) => (X38 = Y39)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
