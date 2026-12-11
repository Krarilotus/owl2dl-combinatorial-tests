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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ((![Y2 : obj, Y3 : obj, Y4 : obj] : ((p_s(X1, Y2) & $false & p_s(X1, Y3) & $false & p_s(X1, Y4) & $false) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4)))) | $true)))).
tff(ax_2, axiom, (![X5 : obj] : ~((![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_s(X5, Y6) & $false & p_s(X5, Y7) & $false & p_s(X5, Y8) & $false) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))) & $true))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : (p_s(X9, Y10) => (?[Y11 : obj] : (p_r(Y11, Y10) & (![Y12 : obj] : ~(p_r(Y12, Y11) & dp_d(Y12, lit_int_1)))))))).
tff(ax_4, axiom, (![X13 : obj, V14 : dat] : ~(dp_d(X13, V14) & $false))).
tff(ax_5, axiom, (![X15 : obj, V16 : dat] : ($false => (((V16 = lit_int_0)) | dt_string(V16))))).
tff(ax_6, axiom, (![X17 : obj, Y18 : obj, Z59 : obj, W60 : dat] : ((named(X17) & named(Y18) & ((?[Y19 : obj, Y20 : obj] : (p_s(Y19, X17) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(Y19, Y21) & $true & p_s(Y19, Y22) & $true & p_s(Y19, Y23) & $true) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & p_s(Y20, X17) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y20, Y24) & $true & p_s(Y20, Y25) & $true & p_s(Y20, Y26) & $true) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))) & (Y19 != Y20))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y27, X17) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y27, Y30) & $true & p_s(Y27, Y31) & $true & p_s(Y27, Y32) & $true) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))) & p_s(Y28, X17) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_s(Y28, Y33) & $true & p_s(Y28, Y34) & $true & p_s(Y28, Y35) & $true) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35)))) & p_s(Y29, X17) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_s(Y29, Y36) & $true & p_s(Y29, Y37) & $true & p_s(Y29, Y38) & $true) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38))))) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) & ((?[Y39 : obj, Y40 : obj] : (p_s(Y39, Y18) & (![Y41 : obj, Y42 : obj, Y43 : obj] : ((p_s(Y39, Y41) & $true & p_s(Y39, Y42) & $true & p_s(Y39, Y43) & $true) => ((Y41 = Y42) | (Y41 = Y43) | (Y42 = Y43)))) & p_s(Y40, Y18) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_s(Y40, Y44) & $true & p_s(Y40, Y45) & $true & p_s(Y40, Y46) & $true) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46)))) & (Y39 != Y40))) & (![Y47 : obj, Y48 : obj, Y49 : obj] : ((p_s(Y47, Y18) & (![Y50 : obj, Y51 : obj, Y52 : obj] : ((p_s(Y47, Y50) & $true & p_s(Y47, Y51) & $true & p_s(Y47, Y52) & $true) => ((Y50 = Y51) | (Y50 = Y52) | (Y51 = Y52)))) & p_s(Y48, Y18) & (![Y53 : obj, Y54 : obj, Y55 : obj] : ((p_s(Y48, Y53) & $true & p_s(Y48, Y54) & $true & p_s(Y48, Y55) & $true) => ((Y53 = Y54) | (Y53 = Y55) | (Y54 = Y55)))) & p_s(Y49, Y18) & (![Y56 : obj, Y57 : obj, Y58 : obj] : ((p_s(Y49, Y56) & $true & p_s(Y49, Y57) & $true & p_s(Y49, Y58) & $true) => ((Y56 = Y57) | (Y56 = Y58) | (Y57 = Y58))))) => ((Y47 = Y48) | (Y47 = Y49) | (Y48 = Y49))))) & named(Z59) & p_s(Z59, X17) & p_s(Z59, Y18) & dp_d(X17, W60) & dp_d(Y18, W60)) => (X17 = Y18)))).
tff(ax_7, axiom, (![X61 : obj, Y62 : obj, Z63 : obj, W64 : dat] : ((named(X61) & named(Y62) & (p_r(i_a, X61) | $false) & (p_r(i_a, Y62) | $false) & named(Z63) & $true & $true & dp_d(X61, W64) & dp_d(Y62, W64)) => (X61 = Y62)))).
