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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_r(X1, X2) & p_r(X3, X2)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_r(Y5, X4) => ((?[Y6 : obj, Y7 : obj] : (p_s(Y6, Y5) & (?[V8 : dat] : ($false & dt_string(V8))) & p_s(Y7, Y5) & (?[V9 : dat] : ($false & dt_string(V9))) & (Y6 != Y7))) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_s(Y10, Y5) & (?[V13 : dat] : ($false & dt_string(V13))) & p_s(Y11, Y5) & (?[V14 : dat] : ($false & dt_string(V14))) & p_s(Y12, Y5) & (?[V15 : dat] : ($false & dt_string(V15)))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12)))))))).
tff(ax_3, axiom, (![X16 : obj, Y17 : obj, Z36 : obj, W37 : dat] : ((named(X16) & named(Y17) & ((?[Y18 : obj] : (p_s(Y18, X16) & (![Y19 : obj, Y20 : obj] : ((p_s(Y18, Y19) & p_r(Y19, Y19) & p_s(Y18, Y20) & p_r(Y20, Y20)) => ((Y19 = Y20)))))) & (![Y21 : obj, Y22 : obj] : ((p_s(Y21, X16) & (![Y23 : obj, Y24 : obj] : ((p_s(Y21, Y23) & p_r(Y23, Y23) & p_s(Y21, Y24) & p_r(Y24, Y24)) => ((Y23 = Y24)))) & p_s(Y22, X16) & (![Y25 : obj, Y26 : obj] : ((p_s(Y22, Y25) & p_r(Y25, Y25) & p_s(Y22, Y26) & p_r(Y26, Y26)) => ((Y25 = Y26))))) => ((Y21 = Y22))))) & ((?[Y27 : obj] : (p_s(Y27, Y17) & (![Y28 : obj, Y29 : obj] : ((p_s(Y27, Y28) & p_r(Y28, Y28) & p_s(Y27, Y29) & p_r(Y29, Y29)) => ((Y28 = Y29)))))) & (![Y30 : obj, Y31 : obj] : ((p_s(Y30, Y17) & (![Y32 : obj, Y33 : obj] : ((p_s(Y30, Y32) & p_r(Y32, Y32) & p_s(Y30, Y33) & p_r(Y33, Y33)) => ((Y32 = Y33)))) & p_s(Y31, Y17) & (![Y34 : obj, Y35 : obj] : ((p_s(Y31, Y34) & p_r(Y34, Y34) & p_s(Y31, Y35) & p_r(Y35, Y35)) => ((Y34 = Y35))))) => ((Y30 = Y31))))) & named(Z36) & p_r(X16, Z36) & p_r(Y17, Z36) & dp_d(X16, W37) & dp_d(Y17, W37)) => (X16 = Y17)))).
tff(ax_4, axiom, (![X38 : obj, Y39 : obj, Z56 : obj] : ((named(X38) & named(Y39) & (![Y40 : obj, Y41 : obj] : ((p_s(Y40, X38) & ((?[V42 : dat] : (dp_d(Y40, V42) & dt_string(V42))) & (![V43 : dat, V44 : dat] : ((dp_d(Y40, V43) & dt_string(V43) & dp_d(Y40, V44) & dt_string(V44)) => ((V43 = V44))))) & p_s(Y41, X38) & ((?[V45 : dat] : (dp_d(Y41, V45) & dt_string(V45))) & (![V46 : dat, V47 : dat] : ((dp_d(Y41, V46) & dt_string(V46) & dp_d(Y41, V47) & dt_string(V47)) => ((V46 = V47)))))) => ((Y40 = Y41)))) & (![Y48 : obj, Y49 : obj] : ((p_s(Y48, Y39) & ((?[V50 : dat] : (dp_d(Y48, V50) & dt_string(V50))) & (![V51 : dat, V52 : dat] : ((dp_d(Y48, V51) & dt_string(V51) & dp_d(Y48, V52) & dt_string(V52)) => ((V51 = V52))))) & p_s(Y49, Y39) & ((?[V53 : dat] : (dp_d(Y49, V53) & dt_string(V53))) & (![V54 : dat, V55 : dat] : ((dp_d(Y49, V54) & dt_string(V54) & dp_d(Y49, V55) & dt_string(V55)) => ((V54 = V55)))))) => ((Y48 = Y49)))) & named(Z56) & p_r(X38, Z56) & p_r(Y39, Z56)) => (X38 = Y39)))).
tff(ax_5, axiom, ((?[Y57 : obj] : (p_s(i_b, Y57) & (![V58 : dat, V59 : dat, V60 : dat] : ((dp_d(Y57, V58) & $true & dp_d(Y57, V59) & $true & dp_d(Y57, V60) & $true) => ((V58 = V59) | (V58 = V60) | (V59 = V60)))))) & (![Y61 : obj, Y62 : obj] : ((p_s(i_b, Y61) & (![V63 : dat, V64 : dat, V65 : dat] : ((dp_d(Y61, V63) & $true & dp_d(Y61, V64) & $true & dp_d(Y61, V65) & $true) => ((V63 = V64) | (V63 = V65) | (V64 = V65)))) & p_s(i_b, Y62) & (![V66 : dat, V67 : dat, V68 : dat] : ((dp_d(Y62, V66) & $true & dp_d(Y62, V67) & $true & dp_d(Y62, V68) & $true) => ((V66 = V67) | (V66 = V68) | (V67 = V68))))) => ((Y61 = Y62)))))).
tff(ax_6, axiom, $false).
