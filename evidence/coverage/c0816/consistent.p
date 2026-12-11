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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) <=> p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Y5 : obj] : ((p_s(Y4, X3) & p_s(Y5, X3)) => (Y4 = Y5)))).
tff(ax_3, axiom, (![X6 : obj] : $false)).
tff(ax_4, axiom, (![X7 : obj, V8 : dat] : (dp_d(X7, V8) => (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(X7, Y9) & (?[Y12 : obj] : (p_s(Y9, Y12) & ((Y12 = i_a)))) & p_r(X7, Y10) & (?[Y13 : obj] : (p_s(Y10, Y13) & ((Y13 = i_a)))) & p_r(X7, Y11) & (?[Y14 : obj] : (p_s(Y11, Y14) & ((Y14 = i_a))))) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11))))))).
tff(ax_5, axiom, (![X15 : obj, Y16 : obj, Z17 : obj, W18 : dat] : ((named(X15) & named(Y16) & $true & $true & named(Z17) & $true & $true & dp_d(X15, W18) & dp_d(Y16, W18)) => (X15 = Y16)))).
tff(ax_6, axiom, (![X19 : obj, Y20 : obj, Z57 : obj, W58 : dat] : ((named(X19) & named(Y20) & ((?[Y21 : obj] : (p_s(X19, Y21) & ((?[Y22 : obj, Y23 : obj] : (p_r(Y21, Y22) & p_r(Y22, Y22) & p_r(Y21, Y23) & p_r(Y23, Y23) & (Y22 != Y23))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y21, Y24) & p_r(Y24, Y24) & p_r(Y21, Y25) & p_r(Y25, Y25) & p_r(Y21, Y26) & p_r(Y26, Y26)) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))))) & (![Y27 : obj, Y28 : obj] : ((p_s(X19, Y27) & ((?[Y29 : obj, Y30 : obj] : (p_r(Y27, Y29) & p_r(Y29, Y29) & p_r(Y27, Y30) & p_r(Y30, Y30) & (Y29 != Y30))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y27, Y31) & p_r(Y31, Y31) & p_r(Y27, Y32) & p_r(Y32, Y32) & p_r(Y27, Y33) & p_r(Y33, Y33)) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & p_s(X19, Y28) & ((?[Y34 : obj, Y35 : obj] : (p_r(Y28, Y34) & p_r(Y34, Y34) & p_r(Y28, Y35) & p_r(Y35, Y35) & (Y34 != Y35))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(Y28, Y36) & p_r(Y36, Y36) & p_r(Y28, Y37) & p_r(Y37, Y37) & p_r(Y28, Y38) & p_r(Y38, Y38)) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))))) => ((Y27 = Y28))))) & ((?[Y39 : obj] : (p_s(Y20, Y39) & ((?[Y40 : obj, Y41 : obj] : (p_r(Y39, Y40) & p_r(Y40, Y40) & p_r(Y39, Y41) & p_r(Y41, Y41) & (Y40 != Y41))) & (![Y42 : obj, Y43 : obj, Y44 : obj] : ((p_r(Y39, Y42) & p_r(Y42, Y42) & p_r(Y39, Y43) & p_r(Y43, Y43) & p_r(Y39, Y44) & p_r(Y44, Y44)) => ((Y42 = Y43) | (Y42 = Y44) | (Y43 = Y44))))))) & (![Y45 : obj, Y46 : obj] : ((p_s(Y20, Y45) & ((?[Y47 : obj, Y48 : obj] : (p_r(Y45, Y47) & p_r(Y47, Y47) & p_r(Y45, Y48) & p_r(Y48, Y48) & (Y47 != Y48))) & (![Y49 : obj, Y50 : obj, Y51 : obj] : ((p_r(Y45, Y49) & p_r(Y49, Y49) & p_r(Y45, Y50) & p_r(Y50, Y50) & p_r(Y45, Y51) & p_r(Y51, Y51)) => ((Y49 = Y50) | (Y49 = Y51) | (Y50 = Y51))))) & p_s(Y20, Y46) & ((?[Y52 : obj, Y53 : obj] : (p_r(Y46, Y52) & p_r(Y52, Y52) & p_r(Y46, Y53) & p_r(Y53, Y53) & (Y52 != Y53))) & (![Y54 : obj, Y55 : obj, Y56 : obj] : ((p_r(Y46, Y54) & p_r(Y54, Y54) & p_r(Y46, Y55) & p_r(Y55, Y55) & p_r(Y46, Y56) & p_r(Y56, Y56)) => ((Y54 = Y55) | (Y54 = Y56) | (Y55 = Y56)))))) => ((Y45 = Y46))))) & named(Z57) & p_s(X19, Z57) & p_s(Y20, Z57) & dp_d(X19, W58) & dp_d(Y20, W58)) => (X19 = Y20)))).
