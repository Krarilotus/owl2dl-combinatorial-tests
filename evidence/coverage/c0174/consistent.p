% Question: consistency
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj] : ~(p_r(i_a, X1) & (![Y2 : obj, Y3 : obj, Y4 : obj] : ((p_s(Y2, X1) & p_s(Y2, i_a) & p_s(Y3, X1) & p_s(Y3, i_a) & p_s(Y4, X1) & p_s(Y4, i_a)) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) => (p_r(X5, X5) | p_r(X5, X5))))).
tff(ax_3, axiom, (![X7 : obj, V8 : dat] : ($false => $true))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj, Z51 : obj] : ((named(X9) & named(Y10) & ((?[Y11 : obj, Y12 : obj] : (p_s(X9, Y11) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y11, Y13) & $false & p_r(Y11, Y14) & $false & p_r(Y11, Y15) & $false) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))) & p_s(X9, Y12) & (![Y16 : obj, Y17 : obj, Y18 : obj] : ((p_r(Y12, Y16) & $false & p_r(Y12, Y17) & $false & p_r(Y12, Y18) & $false) => ((Y16 = Y17) | (Y16 = Y18) | (Y17 = Y18)))) & (Y11 != Y12))) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(X9, Y19) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(Y19, Y22) & $false & p_r(Y19, Y23) & $false & p_r(Y19, Y24) & $false) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))) & p_s(X9, Y20) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y20, Y25) & $false & p_r(Y20, Y26) & $false & p_r(Y20, Y27) & $false) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))) & p_s(X9, Y21) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_r(Y21, Y28) & $false & p_r(Y21, Y29) & $false & p_r(Y21, Y30) & $false) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21))))) & ((?[Y31 : obj, Y32 : obj] : (p_s(Y10, Y31) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_r(Y31, Y33) & $false & p_r(Y31, Y34) & $false & p_r(Y31, Y35) & $false) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35)))) & p_s(Y10, Y32) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(Y32, Y36) & $false & p_r(Y32, Y37) & $false & p_r(Y32, Y38) & $false) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))) & (Y31 != Y32))) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_s(Y10, Y39) & (![Y42 : obj, Y43 : obj, Y44 : obj] : ((p_r(Y39, Y42) & $false & p_r(Y39, Y43) & $false & p_r(Y39, Y44) & $false) => ((Y42 = Y43) | (Y42 = Y44) | (Y43 = Y44)))) & p_s(Y10, Y40) & (![Y45 : obj, Y46 : obj, Y47 : obj] : ((p_r(Y40, Y45) & $false & p_r(Y40, Y46) & $false & p_r(Y40, Y47) & $false) => ((Y45 = Y46) | (Y45 = Y47) | (Y46 = Y47)))) & p_s(Y10, Y41) & (![Y48 : obj, Y49 : obj, Y50 : obj] : ((p_r(Y41, Y48) & $false & p_r(Y41, Y49) & $false & p_r(Y41, Y50) & $false) => ((Y48 = Y49) | (Y48 = Y50) | (Y49 = Y50))))) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41))))) & named(Z51) & $true & $true) => (X9 = Y10)))).
tff(ax_5, axiom, ($true & (![Y52 : obj] : ~(p_r(i_b, Y52) & ((?[Y53 : obj, Y54 : obj] : (p_s(Y52, Y53) & p_s(Y53, Y53) & p_s(Y52, Y54) & p_s(Y54, Y54) & (Y53 != Y54))) & (![Y55 : obj, Y56 : obj, Y57 : obj] : ((p_s(Y52, Y55) & p_s(Y55, Y55) & p_s(Y52, Y56) & p_s(Y56, Y56) & p_s(Y52, Y57) & p_s(Y57, Y57)) => ((Y55 = Y56) | (Y55 = Y57) | (Y56 = Y57))))))))).
tff(ax_6, axiom, ~($true)).
