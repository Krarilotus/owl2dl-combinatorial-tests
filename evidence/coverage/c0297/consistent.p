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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => ($true & (![Y3 : obj] : ~(p_r(X1, Y3) & (?[Y4 : obj] : (p_s(Y4, Y3) & p_r(Y4, Y4))))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_r(Y6, X5) => (![V7 : dat] : ~(dp_d(X5, V7) & (~(((V7 = lit_int_1))))))))).
tff(ax_3, axiom, (![X8 : obj, Y9 : obj] : (p_r(X8, Y9) => ((?[Y10 : obj, Y11 : obj] : (p_r(Y9, Y10) & ((?[Y12 : obj, Y13 : obj] : (p_r(Y10, Y12) & $false & p_r(Y10, Y13) & $false & (Y12 != Y13))) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_r(Y10, Y14) & $false & p_r(Y10, Y15) & $false & p_r(Y10, Y16) & $false) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))) & p_r(Y9, Y11) & ((?[Y17 : obj, Y18 : obj] : (p_r(Y11, Y17) & $false & p_r(Y11, Y18) & $false & (Y17 != Y18))) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_r(Y11, Y19) & $false & p_r(Y11, Y20) & $false & p_r(Y11, Y21) & $false) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21))))) & (Y10 != Y11))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(Y9, Y22) & ((?[Y25 : obj, Y26 : obj] : (p_r(Y22, Y25) & $false & p_r(Y22, Y26) & $false & (Y25 != Y26))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_r(Y22, Y27) & $false & p_r(Y22, Y28) & $false & p_r(Y22, Y29) & $false) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) & p_r(Y9, Y23) & ((?[Y30 : obj, Y31 : obj] : (p_r(Y23, Y30) & $false & p_r(Y23, Y31) & $false & (Y30 != Y31))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(Y23, Y32) & $false & p_r(Y23, Y33) & $false & p_r(Y23, Y34) & $false) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))) & p_r(Y9, Y24) & ((?[Y35 : obj, Y36 : obj] : (p_r(Y24, Y35) & $false & p_r(Y24, Y36) & $false & (Y35 != Y36))) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_r(Y24, Y37) & $false & p_r(Y24, Y38) & $false & p_r(Y24, Y39) & $false) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39)))))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))))))).
tff(ax_4, axiom, (![X40 : obj, Y41 : obj, Z58 : obj, W59 : dat] : ((named(X40) & named(Y41) & (?[Y42 : obj, Y43 : obj] : (p_s(Y42, X40) & ((?[V44 : dat] : (dp_d(Y42, V44) & (dt_integer(V44) & dt_int_ge1(V44)))) & (![V45 : dat, V46 : dat] : ((dp_d(Y42, V45) & (dt_integer(V45) & dt_int_ge1(V45)) & dp_d(Y42, V46) & (dt_integer(V46) & dt_int_ge1(V46))) => ((V45 = V46))))) & p_s(Y43, X40) & ((?[V47 : dat] : (dp_d(Y43, V47) & (dt_integer(V47) & dt_int_ge1(V47)))) & (![V48 : dat, V49 : dat] : ((dp_d(Y43, V48) & (dt_integer(V48) & dt_int_ge1(V48)) & dp_d(Y43, V49) & (dt_integer(V49) & dt_int_ge1(V49))) => ((V48 = V49))))) & (Y42 != Y43))) & (?[Y50 : obj, Y51 : obj] : (p_s(Y50, Y41) & ((?[V52 : dat] : (dp_d(Y50, V52) & (dt_integer(V52) & dt_int_ge1(V52)))) & (![V53 : dat, V54 : dat] : ((dp_d(Y50, V53) & (dt_integer(V53) & dt_int_ge1(V53)) & dp_d(Y50, V54) & (dt_integer(V54) & dt_int_ge1(V54))) => ((V53 = V54))))) & p_s(Y51, Y41) & ((?[V55 : dat] : (dp_d(Y51, V55) & (dt_integer(V55) & dt_int_ge1(V55)))) & (![V56 : dat, V57 : dat] : ((dp_d(Y51, V56) & (dt_integer(V56) & dt_int_ge1(V56)) & dp_d(Y51, V57) & (dt_integer(V57) & dt_int_ge1(V57))) => ((V56 = V57))))) & (Y50 != Y51))) & named(Z58) & p_s(X40, Z58) & p_s(Y41, Z58) & dp_d(X40, W59) & dp_d(Y41, W59)) => (X40 = Y41)))).
tff(ax_5, axiom, $false).
tff(ax_6, axiom, (i_a != i_b)).
