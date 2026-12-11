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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) <=> p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj] : p_r(X3, X3))).
tff(ax_3, axiom, (![X4 : obj, Y5 : obj] : (p_s(Y5, X4) => ~(p_s(X4, Y5))))).
tff(ax_4, axiom, (![X6 : obj, Y7 : obj, Z26 : obj, W27 : dat] : ((named(X6) & named(Y7) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_s(X6, Y8) & (![Y11 : obj, Y12 : obj] : ((p_r(Y8, Y11) & p_s(i_a, Y11) & p_r(Y8, Y12) & p_s(i_a, Y12)) => ((Y11 = Y12)))) & p_s(X6, Y9) & (![Y13 : obj, Y14 : obj] : ((p_r(Y9, Y13) & p_s(i_a, Y13) & p_r(Y9, Y14) & p_s(i_a, Y14)) => ((Y13 = Y14)))) & p_s(X6, Y10) & (![Y15 : obj, Y16 : obj] : ((p_r(Y10, Y15) & p_s(i_a, Y15) & p_r(Y10, Y16) & p_s(i_a, Y16)) => ((Y15 = Y16))))) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10)))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y7, Y17) & (![Y20 : obj, Y21 : obj] : ((p_r(Y17, Y20) & p_s(i_a, Y20) & p_r(Y17, Y21) & p_s(i_a, Y21)) => ((Y20 = Y21)))) & p_s(Y7, Y18) & (![Y22 : obj, Y23 : obj] : ((p_r(Y18, Y22) & p_s(i_a, Y22) & p_r(Y18, Y23) & p_s(i_a, Y23)) => ((Y22 = Y23)))) & p_s(Y7, Y19) & (![Y24 : obj, Y25 : obj] : ((p_r(Y19, Y24) & p_s(i_a, Y24) & p_r(Y19, Y25) & p_s(i_a, Y25)) => ((Y24 = Y25))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))) & named(Z26) & p_r(X6, Z26) & p_r(Y7, Z26) & dp_d(X6, W27) & dp_d(Y7, W27)) => (X6 = Y7)))).
tff(ax_5, axiom, (![X28 : obj, Y29 : obj, Z42 : obj, W43 : dat] : ((named(X28) & named(Y29) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y30, X28) & ($true & (![Y33 : obj] : ~(p_r(Y30, Y33) & dp_d(Y33, lit_int_1)))) & p_s(Y31, X28) & ($true & (![Y34 : obj] : ~(p_r(Y31, Y34) & dp_d(Y34, lit_int_1)))) & p_s(Y32, X28) & ($true & (![Y35 : obj] : ~(p_r(Y32, Y35) & dp_d(Y35, lit_int_1))))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_s(Y36, Y29) & ($true & (![Y39 : obj] : ~(p_r(Y36, Y39) & dp_d(Y39, lit_int_1)))) & p_s(Y37, Y29) & ($true & (![Y40 : obj] : ~(p_r(Y37, Y40) & dp_d(Y40, lit_int_1)))) & p_s(Y38, Y29) & ($true & (![Y41 : obj] : ~(p_r(Y38, Y41) & dp_d(Y41, lit_int_1))))) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))) & named(Z42) & $true & $true & dp_d(X28, W43) & dp_d(Y29, W43)) => (X28 = Y29)))).
tff(ax_6, axiom, (![X44 : obj, Y45 : obj, Z50 : obj, W51 : dat] : ((named(X44) & named(Y45) & (?[Y46 : obj] : (p_r(Y46, X44) & ($true & (![Y47 : obj] : ~(p_r(Y46, Y47) & $false))))) & (?[Y48 : obj] : (p_r(Y48, Y45) & ($true & (![Y49 : obj] : ~(p_r(Y48, Y49) & $false))))) & named(Z50) & p_r(X44, Z50) & p_r(Y45, Z50) & dp_d(X44, W51) & dp_d(Y45, W51)) => (X44 = Y45)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
