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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj, Y3 : obj] : ((p_s(Y2, X1) & p_s(Y3, X1)) => (Y2 = Y3)))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj, Z6 : obj] : (($true & $true) => $true))).
tff(ax_3, axiom, (![V7 : dat] : (dt_def_dt(V7) <=> (((V7 = lit_int_0) | (V7 = lit_int_1)) | dt_integer(V7))))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, W12 : dat] : ((named(X8) & named(Y9) & (![Y10 : obj] : ~(p_s(X8, Y10) & $true)) & (![Y11 : obj] : ~(p_s(Y9, Y11) & $true)) & dp_d(X8, W12) & dp_d(Y9, W12)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X13 : obj, Y14 : obj, Z27 : obj, W28 : dat] : ((named(X13) & named(Y14) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y15, X13) & (?[Y18 : obj] : (p_s(Y18, Y15) & p_r(Y18, Y18))) & p_s(Y16, X13) & (?[Y19 : obj] : (p_s(Y19, Y16) & p_r(Y19, Y19))) & p_s(Y17, X13) & (?[Y20 : obj] : (p_s(Y20, Y17) & p_r(Y20, Y20)))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(Y21, Y14) & (?[Y24 : obj] : (p_s(Y24, Y21) & p_r(Y24, Y24))) & p_s(Y22, Y14) & (?[Y25 : obj] : (p_s(Y25, Y22) & p_r(Y25, Y25))) & p_s(Y23, Y14) & (?[Y26 : obj] : (p_s(Y26, Y23) & p_r(Y26, Y26)))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & named(Z27) & $true & $true & dp_d(X13, W28) & dp_d(Y14, W28)) => (X13 = Y14)))).
tff(ax_6, axiom, (![X29 : obj, Y30 : obj, Z55 : obj, W56 : dat] : ((named(X29) & named(Y30) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y31, X29) & ((?[V34 : dat] : ($false & dt_def_dt(V34))) & (![V35 : dat, V36 : dat] : (($false & dt_def_dt(V35) & $false & dt_def_dt(V36)) => ((V35 = V36))))) & p_r(Y32, X29) & ((?[V37 : dat] : ($false & dt_def_dt(V37))) & (![V38 : dat, V39 : dat] : (($false & dt_def_dt(V38) & $false & dt_def_dt(V39)) => ((V38 = V39))))) & p_r(Y33, X29) & ((?[V40 : dat] : ($false & dt_def_dt(V40))) & (![V41 : dat, V42 : dat] : (($false & dt_def_dt(V41) & $false & dt_def_dt(V42)) => ((V41 = V42)))))) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33)))) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_r(Y43, Y30) & ((?[V46 : dat] : ($false & dt_def_dt(V46))) & (![V47 : dat, V48 : dat] : (($false & dt_def_dt(V47) & $false & dt_def_dt(V48)) => ((V47 = V48))))) & p_r(Y44, Y30) & ((?[V49 : dat] : ($false & dt_def_dt(V49))) & (![V50 : dat, V51 : dat] : (($false & dt_def_dt(V50) & $false & dt_def_dt(V51)) => ((V50 = V51))))) & p_r(Y45, Y30) & ((?[V52 : dat] : ($false & dt_def_dt(V52))) & (![V53 : dat, V54 : dat] : (($false & dt_def_dt(V53) & $false & dt_def_dt(V54)) => ((V53 = V54)))))) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45)))) & named(Z55) & $true & $true & dp_d(X29, W56) & dp_d(Y30, W56)) => (X29 = Y30)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
