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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : ((p_r(X2, X1) & p_r(X3, X2)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(X4, Y5) => ((?[Y6 : obj, Y7 : obj] : (p_s(Y5, Y6) & ((?[Y8 : obj] : (p_r(Y6, Y8) & $false)) & (![Y9 : obj, Y10 : obj] : ((p_r(Y6, Y9) & $false & p_r(Y6, Y10) & $false) => ((Y9 = Y10))))) & p_s(Y5, Y7) & ((?[Y11 : obj] : (p_r(Y7, Y11) & $false)) & (![Y12 : obj, Y13 : obj] : ((p_r(Y7, Y12) & $false & p_r(Y7, Y13) & $false) => ((Y12 = Y13))))) & (Y6 != Y7))) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y5, Y14) & ((?[Y17 : obj] : (p_r(Y14, Y17) & $false)) & (![Y18 : obj, Y19 : obj] : ((p_r(Y14, Y18) & $false & p_r(Y14, Y19) & $false) => ((Y18 = Y19))))) & p_s(Y5, Y15) & ((?[Y20 : obj] : (p_r(Y15, Y20) & $false)) & (![Y21 : obj, Y22 : obj] : ((p_r(Y15, Y21) & $false & p_r(Y15, Y22) & $false) => ((Y21 = Y22))))) & p_s(Y5, Y16) & ((?[Y23 : obj] : (p_r(Y16, Y23) & $false)) & (![Y24 : obj, Y25 : obj] : ((p_r(Y16, Y24) & $false & p_r(Y16, Y25) & $false) => ((Y24 = Y25)))))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16)))))))).
tff(ax_3, axiom, (![V26 : dat] : (dt_def_dt(V26) <=> (((V26 = lit_int_0) | (V26 = lit_int_1)) | dt_string(V26))))).
tff(ax_4, axiom, (![X27 : obj, Y28 : obj, Z37 : obj, W38 : dat] : ((named(X27) & named(Y28) & ($true & (![Y29 : obj] : ~(p_s(Y29, X27) & ((?[Y30 : obj] : (p_s(Y30, Y29) & p_r(Y30, Y30))) & (![Y31 : obj, Y32 : obj] : ((p_s(Y31, Y29) & p_r(Y31, Y31) & p_s(Y32, Y29) & p_r(Y32, Y32)) => ((Y31 = Y32)))))))) & ($true & (![Y33 : obj] : ~(p_s(Y33, Y28) & ((?[Y34 : obj] : (p_s(Y34, Y33) & p_r(Y34, Y34))) & (![Y35 : obj, Y36 : obj] : ((p_s(Y35, Y33) & p_r(Y35, Y35) & p_s(Y36, Y33) & p_r(Y36, Y36)) => ((Y35 = Y36)))))))) & named(Z37) & p_s(X27, Z37) & p_s(Y28, Z37) & dp_d(X27, W38) & dp_d(Y28, W38)) => (X27 = Y28)))).
tff(ax_5, axiom, (![X39 : obj, Y40 : obj, Z45 : obj] : ((named(X39) & named(Y40) & (?[Y41 : obj] : (p_s(X39, Y41) & (?[Y42 : obj] : (p_r(Y41, Y42) & dp_d(Y42, lit_int_0))))) & (?[Y43 : obj] : (p_s(Y40, Y43) & (?[Y44 : obj] : (p_r(Y43, Y44) & dp_d(Y44, lit_int_0))))) & named(Z45) & p_r(Z45, X39) & p_r(Z45, Y40)) => (X39 = Y40)))).
tff(ax_6, axiom, (![X46 : obj, Y47 : obj, Z52 : obj, W53 : dat] : ((named(X46) & named(Y47) & (?[Y48 : obj] : (p_s(X46, Y48) & (?[V49 : dat] : ($false & ((V49 = lit_int_0) | (V49 = lit_int_1)))))) & (?[Y50 : obj] : (p_s(Y47, Y50) & (?[V51 : dat] : ($false & ((V51 = lit_int_0) | (V51 = lit_int_1)))))) & named(Z52) & p_s(Z52, X46) & p_s(Z52, Y47) & dp_d(X46, W53) & dp_d(Y47, W53)) => (X46 = Y47)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
