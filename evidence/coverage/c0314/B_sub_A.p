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
tff(ax_1, axiom, (![X1 : obj] : (p_s(X1, X1) => (![Y2 : obj] : (p_s(X1, Y2) => dp_d(Y2, lit_int_0)))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) <=> p_r(Y4, X3)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj, Z47 : obj, W48 : dat] : ((named(X5) & named(Y6) & ((?[Y7 : obj, Y8 : obj] : (p_r(Y7, X5) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(Y9, Y7) & c_A(Y9) & p_r(Y10, Y7) & c_A(Y10) & p_r(Y11, Y7) & c_A(Y11)) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))) & p_r(Y8, X5) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y12, Y8) & c_A(Y12) & p_r(Y13, Y8) & c_A(Y13) & p_r(Y14, Y8) & c_A(Y14)) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & (Y7 != Y8))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y15, X5) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y18, Y15) & c_A(Y18) & p_r(Y19, Y15) & c_A(Y19) & p_r(Y20, Y15) & c_A(Y20)) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20)))) & p_r(Y16, X5) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y21, Y16) & c_A(Y21) & p_r(Y22, Y16) & c_A(Y22) & p_r(Y23, Y16) & c_A(Y23)) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))) & p_r(Y17, X5) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y24, Y17) & c_A(Y24) & p_r(Y25, Y17) & c_A(Y25) & p_r(Y26, Y17) & c_A(Y26)) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & ((?[Y27 : obj, Y28 : obj] : (p_r(Y27, Y6) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y29, Y27) & c_A(Y29) & p_r(Y30, Y27) & c_A(Y30) & p_r(Y31, Y27) & c_A(Y31)) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))) & p_r(Y28, Y6) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(Y32, Y28) & c_A(Y32) & p_r(Y33, Y28) & c_A(Y33) & p_r(Y34, Y28) & c_A(Y34)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34)))) & (Y27 != Y28))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_r(Y35, Y6) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_r(Y38, Y35) & c_A(Y38) & p_r(Y39, Y35) & c_A(Y39) & p_r(Y40, Y35) & c_A(Y40)) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40)))) & p_r(Y36, Y6) & (![Y41 : obj, Y42 : obj, Y43 : obj] : ((p_r(Y41, Y36) & c_A(Y41) & p_r(Y42, Y36) & c_A(Y42) & p_r(Y43, Y36) & c_A(Y43)) => ((Y41 = Y42) | (Y41 = Y43) | (Y42 = Y43)))) & p_r(Y37, Y6) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_r(Y44, Y37) & c_A(Y44) & p_r(Y45, Y37) & c_A(Y45) & p_r(Y46, Y37) & c_A(Y46)) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46))))) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) & named(Z47) & p_r(X5, Z47) & p_r(Y6, Z47) & dp_d(X5, W48) & dp_d(Y6, W48)) => (X5 = Y6)))).
tff(ax_4, axiom, (![X49 : obj, Y50 : obj, Z55 : obj] : ((named(X49) & named(Y50) & (?[Y51 : obj] : (p_r(X49, Y51) & (![Y52 : obj] : (p_r(Y52, Y51) => p_s(Y52, Y52))))) & (?[Y53 : obj] : (p_r(Y50, Y53) & (![Y54 : obj] : (p_r(Y54, Y53) => p_s(Y54, Y54))))) & named(Z55) & $true & $true) => (X49 = Y50)))).
tff(ax_5, axiom, (?[Y56 : obj, Y57 : obj] : (p_s(Y56, i_a) & (?[Y58 : obj] : ($true & p_s(Y58, Y58))) & p_s(Y57, i_a) & (?[Y59 : obj] : ($true & p_s(Y59, Y59))) & (Y56 != Y57)))).
tff(ax_6, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
