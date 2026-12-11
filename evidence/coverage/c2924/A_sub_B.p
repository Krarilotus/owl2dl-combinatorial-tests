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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_r(X1, Y2) & p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Z5 : obj] : (($false & $false) => $false))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, Z26 : obj] : ((named(X6) & named(Y7) & ((?[Y8 : obj] : (p_s(Y8, X6) & (![Y9 : obj, Y10 : obj] : ((p_s(Y9, Y8) & p_r(Y9, i_a) & p_s(Y10, Y8) & p_r(Y10, i_a)) => ((Y9 = Y10)))))) & (![Y11 : obj, Y12 : obj] : ((p_s(Y11, X6) & (![Y13 : obj, Y14 : obj] : ((p_s(Y13, Y11) & p_r(Y13, i_a) & p_s(Y14, Y11) & p_r(Y14, i_a)) => ((Y13 = Y14)))) & p_s(Y12, X6) & (![Y15 : obj, Y16 : obj] : ((p_s(Y15, Y12) & p_r(Y15, i_a) & p_s(Y16, Y12) & p_r(Y16, i_a)) => ((Y15 = Y16))))) => ((Y11 = Y12))))) & ((?[Y17 : obj] : (p_s(Y17, Y7) & (![Y18 : obj, Y19 : obj] : ((p_s(Y18, Y17) & p_r(Y18, i_a) & p_s(Y19, Y17) & p_r(Y19, i_a)) => ((Y18 = Y19)))))) & (![Y20 : obj, Y21 : obj] : ((p_s(Y20, Y7) & (![Y22 : obj, Y23 : obj] : ((p_s(Y22, Y20) & p_r(Y22, i_a) & p_s(Y23, Y20) & p_r(Y23, i_a)) => ((Y22 = Y23)))) & p_s(Y21, Y7) & (![Y24 : obj, Y25 : obj] : ((p_s(Y24, Y21) & p_r(Y24, i_a) & p_s(Y25, Y21) & p_r(Y25, i_a)) => ((Y24 = Y25))))) => ((Y20 = Y21))))) & named(Z26) & p_s(Z26, X6) & p_s(Z26, Y7)) => (X6 = Y7)))).
tff(ax_4, axiom, (![X27 : obj, Y28 : obj, Z47 : obj, W48 : dat] : ((named(X27) & named(Y28) & ((?[Y29 : obj] : (p_r(X27, Y29) & (![Y30 : obj, Y31 : obj] : ((p_s(Y29, Y30) & p_r(Y30, i_b) & p_s(Y29, Y31) & p_r(Y31, i_b)) => ((Y30 = Y31)))))) & (![Y32 : obj, Y33 : obj] : ((p_r(X27, Y32) & (![Y34 : obj, Y35 : obj] : ((p_s(Y32, Y34) & p_r(Y34, i_b) & p_s(Y32, Y35) & p_r(Y35, i_b)) => ((Y34 = Y35)))) & p_r(X27, Y33) & (![Y36 : obj, Y37 : obj] : ((p_s(Y33, Y36) & p_r(Y36, i_b) & p_s(Y33, Y37) & p_r(Y37, i_b)) => ((Y36 = Y37))))) => ((Y32 = Y33))))) & ((?[Y38 : obj] : (p_r(Y28, Y38) & (![Y39 : obj, Y40 : obj] : ((p_s(Y38, Y39) & p_r(Y39, i_b) & p_s(Y38, Y40) & p_r(Y40, i_b)) => ((Y39 = Y40)))))) & (![Y41 : obj, Y42 : obj] : ((p_r(Y28, Y41) & (![Y43 : obj, Y44 : obj] : ((p_s(Y41, Y43) & p_r(Y43, i_b) & p_s(Y41, Y44) & p_r(Y44, i_b)) => ((Y43 = Y44)))) & p_r(Y28, Y42) & (![Y45 : obj, Y46 : obj] : ((p_s(Y42, Y45) & p_r(Y45, i_b) & p_s(Y42, Y46) & p_r(Y46, i_b)) => ((Y45 = Y46))))) => ((Y41 = Y42))))) & named(Z47) & p_r(Z47, X27) & p_r(Z47, Y28) & dp_d(X27, W48) & dp_d(Y28, W48)) => (X27 = Y28)))).
tff(ax_5, axiom, (![X49 : obj, Y50 : obj, W55 : dat] : ((named(X49) & named(Y50) & (![Y51 : obj] : (p_s(Y51, X49) => (?[Y52 : obj] : (p_s(Y52, Y51) & p_s(Y52, Y52))))) & (![Y53 : obj] : (p_s(Y53, Y50) => (?[Y54 : obj] : (p_s(Y54, Y53) & p_s(Y54, Y54))))) & dp_d(X49, W55) & dp_d(Y50, W55)) => (X49 = Y50)))).
tff(ax_6, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
