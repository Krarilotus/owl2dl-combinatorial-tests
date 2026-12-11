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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ((?[V2 : dat] : ($false & (dt_integer(V2) & dt_int_ge1(V2)))) | $true)))).
tff(ax_2, axiom, (![X3 : obj] : ~((?[V4 : dat] : ($false & (dt_integer(V4) & dt_int_ge1(V4)))) & $true))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ~(p_r(Y6, X5) & p_s(Y6, X5)))).
tff(ax_4, axiom, (![X7 : obj, V8 : dat, V9 : dat] : ((dp_d(X7, V8) & dp_d(X7, V9)) => (V8 = V9)))).
tff(ax_5, axiom, (![X10 : obj, Y11 : obj, Z30 : obj, W31 : dat] : ((named(X10) & named(Y11) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, X10) & (![Y15 : obj, Y16 : obj] : ((p_s(Y12, Y15) & p_r(Y15, i_a) & p_s(Y12, Y16) & p_r(Y16, i_a)) => ((Y15 = Y16)))) & p_s(Y13, X10) & (![Y17 : obj, Y18 : obj] : ((p_s(Y13, Y17) & p_r(Y17, i_a) & p_s(Y13, Y18) & p_r(Y18, i_a)) => ((Y17 = Y18)))) & p_s(Y14, X10) & (![Y19 : obj, Y20 : obj] : ((p_s(Y14, Y19) & p_r(Y19, i_a) & p_s(Y14, Y20) & p_r(Y20, i_a)) => ((Y19 = Y20))))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(Y21, Y11) & (![Y24 : obj, Y25 : obj] : ((p_s(Y21, Y24) & p_r(Y24, i_a) & p_s(Y21, Y25) & p_r(Y25, i_a)) => ((Y24 = Y25)))) & p_s(Y22, Y11) & (![Y26 : obj, Y27 : obj] : ((p_s(Y22, Y26) & p_r(Y26, i_a) & p_s(Y22, Y27) & p_r(Y27, i_a)) => ((Y26 = Y27)))) & p_s(Y23, Y11) & (![Y28 : obj, Y29 : obj] : ((p_s(Y23, Y28) & p_r(Y28, i_a) & p_s(Y23, Y29) & p_r(Y29, i_a)) => ((Y28 = Y29))))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & named(Z30) & $true & $true & dp_d(X10, W31) & dp_d(Y11, W31)) => (X10 = Y11)))).
tff(ax_6, axiom, (![X32 : obj, Y33 : obj, Z54 : obj] : ((named(X32) & named(Y33) & ((?[Y34 : obj, Y35 : obj] : (p_s(X32, Y34) & (![V36 : dat] : ~(dp_d(Y34, V36) & $true)) & p_s(X32, Y35) & (![V37 : dat] : ~(dp_d(Y35, V37) & $true)) & (Y34 != Y35))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_s(X32, Y38) & (![V41 : dat] : ~(dp_d(Y38, V41) & $true)) & p_s(X32, Y39) & (![V42 : dat] : ~(dp_d(Y39, V42) & $true)) & p_s(X32, Y40) & (![V43 : dat] : ~(dp_d(Y40, V43) & $true))) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))) & ((?[Y44 : obj, Y45 : obj] : (p_s(Y33, Y44) & (![V46 : dat] : ~(dp_d(Y44, V46) & $true)) & p_s(Y33, Y45) & (![V47 : dat] : ~(dp_d(Y45, V47) & $true)) & (Y44 != Y45))) & (![Y48 : obj, Y49 : obj, Y50 : obj] : ((p_s(Y33, Y48) & (![V51 : dat] : ~(dp_d(Y48, V51) & $true)) & p_s(Y33, Y49) & (![V52 : dat] : ~(dp_d(Y49, V52) & $true)) & p_s(Y33, Y50) & (![V53 : dat] : ~(dp_d(Y50, V53) & $true))) => ((Y48 = Y49) | (Y48 = Y50) | (Y49 = Y50))))) & named(Z54) & p_s(X32, Z54) & p_s(Y33, Z54)) => (X32 = Y33)))).
tff(ax_7, axiom, (![X55 : obj, Y56 : obj, Z73 : obj] : ((named(X55) & named(Y56) & (![Y57 : obj, Y58 : obj] : ((p_s(Y57, X55) & ((?[V59 : dat] : ($false & (dt_integer(V59) & dt_int_ge1(V59)))) & (![V60 : dat, V61 : dat] : (($false & (dt_integer(V60) & dt_int_ge1(V60)) & $false & (dt_integer(V61) & dt_int_ge1(V61))) => ((V60 = V61))))) & p_s(Y58, X55) & ((?[V62 : dat] : ($false & (dt_integer(V62) & dt_int_ge1(V62)))) & (![V63 : dat, V64 : dat] : (($false & (dt_integer(V63) & dt_int_ge1(V63)) & $false & (dt_integer(V64) & dt_int_ge1(V64))) => ((V63 = V64)))))) => ((Y57 = Y58)))) & (![Y65 : obj, Y66 : obj] : ((p_s(Y65, Y56) & ((?[V67 : dat] : ($false & (dt_integer(V67) & dt_int_ge1(V67)))) & (![V68 : dat, V69 : dat] : (($false & (dt_integer(V68) & dt_int_ge1(V68)) & $false & (dt_integer(V69) & dt_int_ge1(V69))) => ((V68 = V69))))) & p_s(Y66, Y56) & ((?[V70 : dat] : ($false & (dt_integer(V70) & dt_int_ge1(V70)))) & (![V71 : dat, V72 : dat] : (($false & (dt_integer(V71) & dt_int_ge1(V71)) & $false & (dt_integer(V72) & dt_int_ge1(V72))) => ((V71 = V72)))))) => ((Y65 = Y66)))) & named(Z73) & p_s(X55, Z73) & p_s(Y56, Z73)) => (X55 = Y56)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
