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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => (?[Y3 : obj] : (p_r(Y2, Y3) & ((?[Y4 : obj, Y5 : obj] : (p_r(Y4, Y3) & dp_d(Y4, lit_int_1) & p_r(Y5, Y3) & dp_d(Y5, lit_int_1) & (Y4 != Y5))) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_r(Y6, Y3) & dp_d(Y6, lit_int_1) & p_r(Y7, Y3) & dp_d(Y7, lit_int_1) & p_r(Y8, Y3) & dp_d(Y8, lit_int_1)) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))))))))).
tff(ax_2, axiom, (![X9 : obj, Y10 : obj] : ($false => $false))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj] : (p_r(Y12, X11) => ~(p_r(X11, Y12))))).
tff(ax_4, axiom, (![X13 : obj, Y14 : obj, Z39 : obj, W40 : dat] : ((named(X13) & named(Y14) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y15, X13) & ((?[Y18 : obj] : (p_s(Y15, Y18) & $true)) & (![Y19 : obj, Y20 : obj] : ((p_s(Y15, Y19) & $true & p_s(Y15, Y20) & $true) => ((Y19 = Y20))))) & p_r(Y16, X13) & ((?[Y21 : obj] : (p_s(Y16, Y21) & $true)) & (![Y22 : obj, Y23 : obj] : ((p_s(Y16, Y22) & $true & p_s(Y16, Y23) & $true) => ((Y22 = Y23))))) & p_r(Y17, X13) & ((?[Y24 : obj] : (p_s(Y17, Y24) & $true)) & (![Y25 : obj, Y26 : obj] : ((p_s(Y17, Y25) & $true & p_s(Y17, Y26) & $true) => ((Y25 = Y26)))))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17)))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_r(Y27, Y14) & ((?[Y30 : obj] : (p_s(Y27, Y30) & $true)) & (![Y31 : obj, Y32 : obj] : ((p_s(Y27, Y31) & $true & p_s(Y27, Y32) & $true) => ((Y31 = Y32))))) & p_r(Y28, Y14) & ((?[Y33 : obj] : (p_s(Y28, Y33) & $true)) & (![Y34 : obj, Y35 : obj] : ((p_s(Y28, Y34) & $true & p_s(Y28, Y35) & $true) => ((Y34 = Y35))))) & p_r(Y29, Y14) & ((?[Y36 : obj] : (p_s(Y29, Y36) & $true)) & (![Y37 : obj, Y38 : obj] : ((p_s(Y29, Y37) & $true & p_s(Y29, Y38) & $true) => ((Y37 = Y38)))))) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))) & named(Z39) & p_r(Z39, X13) & p_r(Z39, Y14) & dp_d(X13, W40) & dp_d(Y14, W40)) => (X13 = Y14)))).
tff(ax_5, axiom, (![X41 : obj, Y42 : obj, Z51 : obj] : ((named(X41) & named(Y42) & (![Y43 : obj, Y44 : obj] : ((p_r(X41, Y43) & (?[Y45 : obj] : (p_r(Y43, Y45) & dp_d(Y45, lit_int_0))) & p_r(X41, Y44) & (?[Y46 : obj] : (p_r(Y44, Y46) & dp_d(Y46, lit_int_0)))) => ((Y43 = Y44)))) & (![Y47 : obj, Y48 : obj] : ((p_r(Y42, Y47) & (?[Y49 : obj] : (p_r(Y47, Y49) & dp_d(Y49, lit_int_0))) & p_r(Y42, Y48) & (?[Y50 : obj] : (p_r(Y48, Y50) & dp_d(Y50, lit_int_0)))) => ((Y47 = Y48)))) & named(Z51) & p_s(X41, Z51) & p_s(Y42, Z51)) => (X41 = Y42)))).
tff(ax_6, axiom, $false).
