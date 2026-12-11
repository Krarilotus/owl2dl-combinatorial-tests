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
tff(ax_1, axiom, (![X1 : obj] : ((?[V2 : dat] : (dp_d(X1, V2) & ((V2 = lit_int_0)))) => $false))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) => p_r(Y4, X3)))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : ($false => (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_r(X5, Y7) & (?[Y10 : obj] : (p_s(Y10, Y7) & p_s(Y10, i_a))) & p_r(X5, Y8) & (?[Y11 : obj] : (p_s(Y11, Y8) & p_s(Y11, i_a))) & p_r(X5, Y9) & (?[Y12 : obj] : (p_s(Y12, Y9) & p_s(Y12, i_a)))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9))))))).
tff(ax_4, axiom, (![V13 : dat] : (dt_def_dt(V13) <=> (~((~(((V13 = lit_int_0))))))))).
tff(ax_5, axiom, (![X14 : obj, Y15 : obj, Z52 : obj, W53 : dat] : ((named(X14) & named(Y15) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_s(Y16, X14) & ((?[Y19 : obj, Y20 : obj] : (p_r(Y19, Y16) & $false & p_r(Y20, Y16) & $false & (Y19 != Y20))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y21, Y16) & $false & p_r(Y22, Y16) & $false & p_r(Y23, Y16) & $false) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))) & p_s(Y17, X14) & ((?[Y24 : obj, Y25 : obj] : (p_r(Y24, Y17) & $false & p_r(Y25, Y17) & $false & (Y24 != Y25))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y26, Y17) & $false & p_r(Y27, Y17) & $false & p_r(Y28, Y17) & $false) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))) & p_s(Y18, X14) & ((?[Y29 : obj, Y30 : obj] : (p_r(Y29, Y18) & $false & p_r(Y30, Y18) & $false & (Y29 != Y30))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y31, Y18) & $false & p_r(Y32, Y18) & $false & p_r(Y33, Y18) & $false) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33)))))) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18)))) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_s(Y34, Y15) & ((?[Y37 : obj, Y38 : obj] : (p_r(Y37, Y34) & $false & p_r(Y38, Y34) & $false & (Y37 != Y38))) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_r(Y39, Y34) & $false & p_r(Y40, Y34) & $false & p_r(Y41, Y34) & $false) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41))))) & p_s(Y35, Y15) & ((?[Y42 : obj, Y43 : obj] : (p_r(Y42, Y35) & $false & p_r(Y43, Y35) & $false & (Y42 != Y43))) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_r(Y44, Y35) & $false & p_r(Y45, Y35) & $false & p_r(Y46, Y35) & $false) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46))))) & p_s(Y36, Y15) & ((?[Y47 : obj, Y48 : obj] : (p_r(Y47, Y36) & $false & p_r(Y48, Y36) & $false & (Y47 != Y48))) & (![Y49 : obj, Y50 : obj, Y51 : obj] : ((p_r(Y49, Y36) & $false & p_r(Y50, Y36) & $false & p_r(Y51, Y36) & $false) => ((Y49 = Y50) | (Y49 = Y51) | (Y50 = Y51)))))) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36)))) & named(Z52) & p_s(Z52, X14) & p_s(Z52, Y15) & dp_d(X14, W53) & dp_d(Y15, W53)) => (X14 = Y15)))).
tff(ax_6, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
