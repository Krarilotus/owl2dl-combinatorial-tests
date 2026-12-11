% Question: A_sub_B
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => (![Y5 : obj] : ($true => (![Y6 : obj] : ($false => p_r(i_b, Y6)))))))).
tff(ax_3, axiom, (![X7 : obj] : p_s(X7, X7))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z34 : obj, W35 : dat] : ((named(X8) & named(Y9) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_s(Y10, X8) & ((?[Y13 : obj] : (p_r(Y13, Y10) & dp_d(Y13, lit_int_0))) & (![Y14 : obj, Y15 : obj] : ((p_r(Y14, Y10) & dp_d(Y14, lit_int_0) & p_r(Y15, Y10) & dp_d(Y15, lit_int_0)) => ((Y14 = Y15))))) & p_s(Y11, X8) & ((?[Y16 : obj] : (p_r(Y16, Y11) & dp_d(Y16, lit_int_0))) & (![Y17 : obj, Y18 : obj] : ((p_r(Y17, Y11) & dp_d(Y17, lit_int_0) & p_r(Y18, Y11) & dp_d(Y18, lit_int_0)) => ((Y17 = Y18))))) & p_s(Y12, X8) & ((?[Y19 : obj] : (p_r(Y19, Y12) & dp_d(Y19, lit_int_0))) & (![Y20 : obj, Y21 : obj] : ((p_r(Y20, Y12) & dp_d(Y20, lit_int_0) & p_r(Y21, Y12) & dp_d(Y21, lit_int_0)) => ((Y20 = Y21)))))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12)))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y22, Y9) & ((?[Y25 : obj] : (p_r(Y25, Y22) & dp_d(Y25, lit_int_0))) & (![Y26 : obj, Y27 : obj] : ((p_r(Y26, Y22) & dp_d(Y26, lit_int_0) & p_r(Y27, Y22) & dp_d(Y27, lit_int_0)) => ((Y26 = Y27))))) & p_s(Y23, Y9) & ((?[Y28 : obj] : (p_r(Y28, Y23) & dp_d(Y28, lit_int_0))) & (![Y29 : obj, Y30 : obj] : ((p_r(Y29, Y23) & dp_d(Y29, lit_int_0) & p_r(Y30, Y23) & dp_d(Y30, lit_int_0)) => ((Y29 = Y30))))) & p_s(Y24, Y9) & ((?[Y31 : obj] : (p_r(Y31, Y24) & dp_d(Y31, lit_int_0))) & (![Y32 : obj, Y33 : obj] : ((p_r(Y32, Y24) & dp_d(Y32, lit_int_0) & p_r(Y33, Y24) & dp_d(Y33, lit_int_0)) => ((Y32 = Y33)))))) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))) & named(Z34) & p_s(Z34, X8) & p_s(Z34, Y9) & dp_d(X8, W35) & dp_d(Y9, W35)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X36 : obj, Y37 : obj, Z54 : obj, W55 : dat] : ((named(X36) & named(Y37) & (![Y38 : obj, Y39 : obj] : ((p_s(Y38, X36) & ((?[V40 : dat] : (dp_d(Y38, V40) & ((V40 = lit_int_1)))) & (![V41 : dat, V42 : dat] : ((dp_d(Y38, V41) & ((V41 = lit_int_1)) & dp_d(Y38, V42) & ((V42 = lit_int_1))) => ((V41 = V42))))) & p_s(Y39, X36) & ((?[V43 : dat] : (dp_d(Y39, V43) & ((V43 = lit_int_1)))) & (![V44 : dat, V45 : dat] : ((dp_d(Y39, V44) & ((V44 = lit_int_1)) & dp_d(Y39, V45) & ((V45 = lit_int_1))) => ((V44 = V45)))))) => ((Y38 = Y39)))) & (![Y46 : obj, Y47 : obj] : ((p_s(Y46, Y37) & ((?[V48 : dat] : (dp_d(Y46, V48) & ((V48 = lit_int_1)))) & (![V49 : dat, V50 : dat] : ((dp_d(Y46, V49) & ((V49 = lit_int_1)) & dp_d(Y46, V50) & ((V50 = lit_int_1))) => ((V49 = V50))))) & p_s(Y47, Y37) & ((?[V51 : dat] : (dp_d(Y47, V51) & ((V51 = lit_int_1)))) & (![V52 : dat, V53 : dat] : ((dp_d(Y47, V52) & ((V52 = lit_int_1)) & dp_d(Y47, V53) & ((V53 = lit_int_1))) => ((V52 = V53)))))) => ((Y46 = Y47)))) & named(Z54) & $true & $true & dp_d(X36, W55) & dp_d(Y37, W55)) => (X36 = Y37)))).
tff(ax_6, axiom, ~(dp_d(i_a, lit_int_0))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
