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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> (dp_d(X1, lit_int_0) | (![Y2 : obj] : ($true => ((Y2 = i_a) | (Y2 = i_b)))))))).
tff(ax_2, axiom, (![X3 : obj] : ~(dp_d(X3, lit_int_0) & (![Y4 : obj] : ($true => ((Y4 = i_a) | (Y4 = i_b))))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ~(p_r(X5, Y6) & p_r(Y6, X5)))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj] : ($true => ((?[Y9 : obj] : (p_r(X7, Y9) & (?[Y10 : obj] : (p_r(Y9, Y10) & p_s(Y10, Y10))))) & (![Y11 : obj, Y12 : obj] : ((p_r(X7, Y11) & (?[Y13 : obj] : (p_r(Y11, Y13) & p_s(Y13, Y13))) & p_r(X7, Y12) & (?[Y14 : obj] : (p_r(Y12, Y14) & p_s(Y14, Y14)))) => ((Y11 = Y12)))))))).
tff(ax_5, axiom, (![X15 : obj, Y16 : obj] : (p_r(Y16, X15) => (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y17, Y16) & ((?[Y20 : obj, Y21 : obj] : (p_s(Y17, Y20) & ((Y20 = i_b)) & p_s(Y17, Y21) & ((Y21 = i_b)) & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y17, Y22) & ((Y22 = i_b)) & p_s(Y17, Y23) & ((Y23 = i_b)) & p_s(Y17, Y24) & ((Y24 = i_b))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & p_s(Y18, Y16) & ((?[Y25 : obj, Y26 : obj] : (p_s(Y18, Y25) & ((Y25 = i_b)) & p_s(Y18, Y26) & ((Y26 = i_b)) & (Y25 != Y26))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y18, Y27) & ((Y27 = i_b)) & p_s(Y18, Y28) & ((Y28 = i_b)) & p_s(Y18, Y29) & ((Y29 = i_b))) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) & p_s(Y19, Y16) & ((?[Y30 : obj, Y31 : obj] : (p_s(Y19, Y30) & ((Y30 = i_b)) & p_s(Y19, Y31) & ((Y31 = i_b)) & (Y30 != Y31))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y19, Y32) & ((Y32 = i_b)) & p_s(Y19, Y33) & ((Y33 = i_b)) & p_s(Y19, Y34) & ((Y34 = i_b))) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34)))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))))).
tff(ax_6, axiom, (![X35 : obj] : $false)).
tff(ax_7, axiom, (![X36 : obj, Y37 : obj, W54 : dat] : ((named(X36) & named(Y37) & (![Y38 : obj, Y39 : obj] : ((p_s(X36, Y38) & (![V40 : dat, V41 : dat, V42 : dat] : ((dp_d(Y38, V40) & (dt_integer(V40) & dt_int_le0(V40)) & dp_d(Y38, V41) & (dt_integer(V41) & dt_int_le0(V41)) & dp_d(Y38, V42) & (dt_integer(V42) & dt_int_le0(V42))) => ((V40 = V41) | (V40 = V42) | (V41 = V42)))) & p_s(X36, Y39) & (![V43 : dat, V44 : dat, V45 : dat] : ((dp_d(Y39, V43) & (dt_integer(V43) & dt_int_le0(V43)) & dp_d(Y39, V44) & (dt_integer(V44) & dt_int_le0(V44)) & dp_d(Y39, V45) & (dt_integer(V45) & dt_int_le0(V45))) => ((V43 = V44) | (V43 = V45) | (V44 = V45))))) => ((Y38 = Y39)))) & (![Y46 : obj, Y47 : obj] : ((p_s(Y37, Y46) & (![V48 : dat, V49 : dat, V50 : dat] : ((dp_d(Y46, V48) & (dt_integer(V48) & dt_int_le0(V48)) & dp_d(Y46, V49) & (dt_integer(V49) & dt_int_le0(V49)) & dp_d(Y46, V50) & (dt_integer(V50) & dt_int_le0(V50))) => ((V48 = V49) | (V48 = V50) | (V49 = V50)))) & p_s(Y37, Y47) & (![V51 : dat, V52 : dat, V53 : dat] : ((dp_d(Y47, V51) & (dt_integer(V51) & dt_int_le0(V51)) & dp_d(Y47, V52) & (dt_integer(V52) & dt_int_le0(V52)) & dp_d(Y47, V53) & (dt_integer(V53) & dt_int_le0(V53))) => ((V51 = V52) | (V51 = V53) | (V52 = V53))))) => ((Y46 = Y47)))) & dp_d(X36, W54) & dp_d(Y37, W54)) => (X36 = Y37)))).
