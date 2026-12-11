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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (((Y2 = i_a)) & $false)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Z21 : obj, W22 : dat] : ((named(X3) & named(Y4) & (![Y5 : obj, Y6 : obj] : ((p_s(Y5, X3) & (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_r(Y5, Y7) & $true & p_r(Y5, Y8) & $true & p_r(Y5, Y9) & $true) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))) & p_s(Y6, X3) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_r(Y6, Y10) & $true & p_r(Y6, Y11) & $true & p_r(Y6, Y12) & $true) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))) => ((Y5 = Y6)))) & (![Y13 : obj, Y14 : obj] : ((p_s(Y13, Y4) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y13, Y15) & $true & p_r(Y13, Y16) & $true & p_r(Y13, Y17) & $true) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))) & p_s(Y14, Y4) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y14, Y18) & $true & p_r(Y14, Y19) & $true & p_r(Y14, Y20) & $true) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) => ((Y13 = Y14)))) & named(Z21) & p_r(Z21, X3) & p_r(Z21, Y4) & dp_d(X3, W22) & dp_d(Y4, W22)) => (X3 = Y4)))).
tff(ax_3, axiom, (![X23 : obj, Y24 : obj, Z61 : obj] : ((named(X23) & named(Y24) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(X23, Y25) & ((?[V28 : dat, V29 : dat] : ($false & $true & $false & $true & (V28 != V29))) & (![V30 : dat, V31 : dat, V32 : dat] : (($false & $true & $false & $true & $false & $true) => ((V30 = V31) | (V30 = V32) | (V31 = V32))))) & p_r(X23, Y26) & ((?[V33 : dat, V34 : dat] : ($false & $true & $false & $true & (V33 != V34))) & (![V35 : dat, V36 : dat, V37 : dat] : (($false & $true & $false & $true & $false & $true) => ((V35 = V36) | (V35 = V37) | (V36 = V37))))) & p_r(X23, Y27) & ((?[V38 : dat, V39 : dat] : ($false & $true & $false & $true & (V38 != V39))) & (![V40 : dat, V41 : dat, V42 : dat] : (($false & $true & $false & $true & $false & $true) => ((V40 = V41) | (V40 = V42) | (V41 = V42)))))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_r(Y24, Y43) & ((?[V46 : dat, V47 : dat] : ($false & $true & $false & $true & (V46 != V47))) & (![V48 : dat, V49 : dat, V50 : dat] : (($false & $true & $false & $true & $false & $true) => ((V48 = V49) | (V48 = V50) | (V49 = V50))))) & p_r(Y24, Y44) & ((?[V51 : dat, V52 : dat] : ($false & $true & $false & $true & (V51 != V52))) & (![V53 : dat, V54 : dat, V55 : dat] : (($false & $true & $false & $true & $false & $true) => ((V53 = V54) | (V53 = V55) | (V54 = V55))))) & p_r(Y24, Y45) & ((?[V56 : dat, V57 : dat] : ($false & $true & $false & $true & (V56 != V57))) & (![V58 : dat, V59 : dat, V60 : dat] : (($false & $true & $false & $true & $false & $true) => ((V58 = V59) | (V58 = V60) | (V59 = V60)))))) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45)))) & named(Z61) & $true & $true) => (X23 = Y24)))).
tff(ax_4, axiom, (i_a = i_b)).
tff(ax_5, axiom, (i_a != i_b)).
