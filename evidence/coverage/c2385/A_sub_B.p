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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => (?[Y3 : obj] : (p_s(X1, Y3) & (![Y4 : obj, Y5 : obj] : ((p_s(Y4, Y3) & c_A(Y4) & p_s(Y5, Y3) & c_A(Y5)) => ((Y4 = Y5))))))))).
tff(ax_2, axiom, (![X6 : obj, V7 : dat] : ~(dp_d(X6, V7) & $false))).
tff(ax_3, axiom, (![X8 : obj, Y9 : obj, W46 : dat] : ((named(X8) & named(Y9) & ((?[Y10 : obj] : (p_r(X8, Y10) & ((?[Y11 : obj, Y12 : obj] : (p_s(Y10, Y11) & p_s(Y11, Y11) & p_s(Y10, Y12) & p_s(Y12, Y12) & (Y11 != Y12))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y10, Y13) & p_s(Y13, Y13) & p_s(Y10, Y14) & p_s(Y14, Y14) & p_s(Y10, Y15) & p_s(Y15, Y15)) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))))) & (![Y16 : obj, Y17 : obj] : ((p_r(X8, Y16) & ((?[Y18 : obj, Y19 : obj] : (p_s(Y16, Y18) & p_s(Y18, Y18) & p_s(Y16, Y19) & p_s(Y19, Y19) & (Y18 != Y19))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y16, Y20) & p_s(Y20, Y20) & p_s(Y16, Y21) & p_s(Y21, Y21) & p_s(Y16, Y22) & p_s(Y22, Y22)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) & p_r(X8, Y17) & ((?[Y23 : obj, Y24 : obj] : (p_s(Y17, Y23) & p_s(Y23, Y23) & p_s(Y17, Y24) & p_s(Y24, Y24) & (Y23 != Y24))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y17, Y25) & p_s(Y25, Y25) & p_s(Y17, Y26) & p_s(Y26, Y26) & p_s(Y17, Y27) & p_s(Y27, Y27)) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))))) => ((Y16 = Y17))))) & ((?[Y28 : obj] : (p_r(Y9, Y28) & ((?[Y29 : obj, Y30 : obj] : (p_s(Y28, Y29) & p_s(Y29, Y29) & p_s(Y28, Y30) & p_s(Y30, Y30) & (Y29 != Y30))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y28, Y31) & p_s(Y31, Y31) & p_s(Y28, Y32) & p_s(Y32, Y32) & p_s(Y28, Y33) & p_s(Y33, Y33)) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))))) & (![Y34 : obj, Y35 : obj] : ((p_r(Y9, Y34) & ((?[Y36 : obj, Y37 : obj] : (p_s(Y34, Y36) & p_s(Y36, Y36) & p_s(Y34, Y37) & p_s(Y37, Y37) & (Y36 != Y37))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_s(Y34, Y38) & p_s(Y38, Y38) & p_s(Y34, Y39) & p_s(Y39, Y39) & p_s(Y34, Y40) & p_s(Y40, Y40)) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))) & p_r(Y9, Y35) & ((?[Y41 : obj, Y42 : obj] : (p_s(Y35, Y41) & p_s(Y41, Y41) & p_s(Y35, Y42) & p_s(Y42, Y42) & (Y41 != Y42))) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_s(Y35, Y43) & p_s(Y43, Y43) & p_s(Y35, Y44) & p_s(Y44, Y44) & p_s(Y35, Y45) & p_s(Y45, Y45)) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45)))))) => ((Y34 = Y35))))) & dp_d(X8, W46) & dp_d(Y9, W46)) => (X8 = Y9)))).
tff(ax_4, axiom, ($true & (![V47 : dat] : ~($false & (~(dt_integer(V47))))))).
tff(ax_5, axiom, ~($false)).
tff(ax_6, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
