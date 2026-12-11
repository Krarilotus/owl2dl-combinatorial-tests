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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj, Z3 : obj] : (($true & $true) => $true))).
tff(ax_2, axiom, (![X4 : obj, V5 : dat] : (dp_d(X4, V5) => (((V5 = lit_int_0)) | ((V5 = lit_int_1)))))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, W16 : dat] : ((named(X6) & named(Y7) & (?[Y8 : obj] : (p_s(X6, Y8) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(Y8, Y9) & c_B(Y9) & p_r(Y8, Y10) & c_B(Y10) & p_r(Y8, Y11) & c_B(Y11)) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))))) & (?[Y12 : obj] : (p_s(Y7, Y12) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y12, Y13) & c_B(Y13) & p_r(Y12, Y14) & c_B(Y14) & p_r(Y12, Y15) & c_B(Y15)) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))))) & dp_d(X6, W16) & dp_d(Y7, W16)) => (X6 = Y7)))).
tff(ax_4, axiom, (![X17 : obj, Y18 : obj, Z35 : obj] : ((named(X17) & named(Y18) & (![Y19 : obj, Y20 : obj] : ((p_r(Y19, X17) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y21, Y19) & p_r(i_a, Y21) & p_r(Y22, Y19) & p_r(i_a, Y22) & p_r(Y23, Y19) & p_r(i_a, Y23)) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & p_r(Y20, X17) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y24, Y20) & p_r(i_a, Y24) & p_r(Y25, Y20) & p_r(i_a, Y25) & p_r(Y26, Y20) & p_r(i_a, Y26)) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))) => ((Y19 = Y20)))) & (![Y27 : obj, Y28 : obj] : ((p_r(Y27, Y18) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y29, Y27) & p_r(i_a, Y29) & p_r(Y30, Y27) & p_r(i_a, Y30) & p_r(Y31, Y27) & p_r(i_a, Y31)) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))) & p_r(Y28, Y18) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(Y32, Y28) & p_r(i_a, Y32) & p_r(Y33, Y28) & p_r(i_a, Y33) & p_r(Y34, Y28) & p_r(i_a, Y34)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))) => ((Y27 = Y28)))) & named(Z35) & p_s(Z35, X17) & p_s(Z35, Y18)) => (X17 = Y18)))).
tff(ax_5, axiom, (![X36 : obj, Y37 : obj, Z78 : obj, W79 : dat] : ((named(X36) & named(Y37) & ((?[Y38 : obj, Y39 : obj] : (p_r(Y38, X36) & ((?[V40 : dat] : (dp_d(Y38, V40) & ((V40 = lit_int_1)))) & (![V41 : dat, V42 : dat] : ((dp_d(Y38, V41) & ((V41 = lit_int_1)) & dp_d(Y38, V42) & ((V42 = lit_int_1))) => ((V41 = V42))))) & p_r(Y39, X36) & ((?[V43 : dat] : (dp_d(Y39, V43) & ((V43 = lit_int_1)))) & (![V44 : dat, V45 : dat] : ((dp_d(Y39, V44) & ((V44 = lit_int_1)) & dp_d(Y39, V45) & ((V45 = lit_int_1))) => ((V44 = V45))))) & (Y38 != Y39))) & (![Y46 : obj, Y47 : obj, Y48 : obj] : ((p_r(Y46, X36) & ((?[V49 : dat] : (dp_d(Y46, V49) & ((V49 = lit_int_1)))) & (![V50 : dat, V51 : dat] : ((dp_d(Y46, V50) & ((V50 = lit_int_1)) & dp_d(Y46, V51) & ((V51 = lit_int_1))) => ((V50 = V51))))) & p_r(Y47, X36) & ((?[V52 : dat] : (dp_d(Y47, V52) & ((V52 = lit_int_1)))) & (![V53 : dat, V54 : dat] : ((dp_d(Y47, V53) & ((V53 = lit_int_1)) & dp_d(Y47, V54) & ((V54 = lit_int_1))) => ((V53 = V54))))) & p_r(Y48, X36) & ((?[V55 : dat] : (dp_d(Y48, V55) & ((V55 = lit_int_1)))) & (![V56 : dat, V57 : dat] : ((dp_d(Y48, V56) & ((V56 = lit_int_1)) & dp_d(Y48, V57) & ((V57 = lit_int_1))) => ((V56 = V57)))))) => ((Y46 = Y47) | (Y46 = Y48) | (Y47 = Y48))))) & ((?[Y58 : obj, Y59 : obj] : (p_r(Y58, Y37) & ((?[V60 : dat] : (dp_d(Y58, V60) & ((V60 = lit_int_1)))) & (![V61 : dat, V62 : dat] : ((dp_d(Y58, V61) & ((V61 = lit_int_1)) & dp_d(Y58, V62) & ((V62 = lit_int_1))) => ((V61 = V62))))) & p_r(Y59, Y37) & ((?[V63 : dat] : (dp_d(Y59, V63) & ((V63 = lit_int_1)))) & (![V64 : dat, V65 : dat] : ((dp_d(Y59, V64) & ((V64 = lit_int_1)) & dp_d(Y59, V65) & ((V65 = lit_int_1))) => ((V64 = V65))))) & (Y58 != Y59))) & (![Y66 : obj, Y67 : obj, Y68 : obj] : ((p_r(Y66, Y37) & ((?[V69 : dat] : (dp_d(Y66, V69) & ((V69 = lit_int_1)))) & (![V70 : dat, V71 : dat] : ((dp_d(Y66, V70) & ((V70 = lit_int_1)) & dp_d(Y66, V71) & ((V71 = lit_int_1))) => ((V70 = V71))))) & p_r(Y67, Y37) & ((?[V72 : dat] : (dp_d(Y67, V72) & ((V72 = lit_int_1)))) & (![V73 : dat, V74 : dat] : ((dp_d(Y67, V73) & ((V73 = lit_int_1)) & dp_d(Y67, V74) & ((V74 = lit_int_1))) => ((V73 = V74))))) & p_r(Y68, Y37) & ((?[V75 : dat] : (dp_d(Y68, V75) & ((V75 = lit_int_1)))) & (![V76 : dat, V77 : dat] : ((dp_d(Y68, V76) & ((V76 = lit_int_1)) & dp_d(Y68, V77) & ((V77 = lit_int_1))) => ((V76 = V77)))))) => ((Y66 = Y67) | (Y66 = Y68) | (Y67 = Y68))))) & named(Z78) & p_r(X36, Z78) & p_r(Y37, Z78) & dp_d(X36, W79) & dp_d(Y37, W79)) => (X36 = Y37)))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
