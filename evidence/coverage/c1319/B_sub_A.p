% Question: B_sub_A
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) <=> p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) => (?[Y5 : obj] : (p_s(Y5, X3) & ((?[Y6 : obj, Y7 : obj] : (p_r(Y5, Y6) & $false & p_r(Y5, Y7) & $false & (Y6 != Y7))) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_r(Y5, Y8) & $false & p_r(Y5, Y9) & $false & p_r(Y5, Y10) & $false) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10)))))))))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj] : (p_s(Y12, X11) => (![Y13 : obj] : (p_r(X11, Y13) => (~(p_r(i_a, Y13)))))))).
tff(ax_4, axiom, (![X14 : obj, Y15 : obj] : (p_s(Y15, X14) => ((?[Y16 : obj, Y17 : obj] : (p_r(X14, Y16) & ((?[Y18 : obj, Y19 : obj] : (p_r(Y16, Y18) & p_r(i_b, Y18) & p_r(Y16, Y19) & p_r(i_b, Y19) & (Y18 != Y19))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y16, Y20) & p_r(i_b, Y20) & p_r(Y16, Y21) & p_r(i_b, Y21) & p_r(Y16, Y22) & p_r(i_b, Y22)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) & p_r(X14, Y17) & ((?[Y23 : obj, Y24 : obj] : (p_r(Y17, Y23) & p_r(i_b, Y23) & p_r(Y17, Y24) & p_r(i_b, Y24) & (Y23 != Y24))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y17, Y25) & p_r(i_b, Y25) & p_r(Y17, Y26) & p_r(i_b, Y26) & p_r(Y17, Y27) & p_r(i_b, Y27)) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) & (Y16 != Y17))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_r(X14, Y28) & ((?[Y31 : obj, Y32 : obj] : (p_r(Y28, Y31) & p_r(i_b, Y31) & p_r(Y28, Y32) & p_r(i_b, Y32) & (Y31 != Y32))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_r(Y28, Y33) & p_r(i_b, Y33) & p_r(Y28, Y34) & p_r(i_b, Y34) & p_r(Y28, Y35) & p_r(i_b, Y35)) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35))))) & p_r(X14, Y29) & ((?[Y36 : obj, Y37 : obj] : (p_r(Y29, Y36) & p_r(i_b, Y36) & p_r(Y29, Y37) & p_r(i_b, Y37) & (Y36 != Y37))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_r(Y29, Y38) & p_r(i_b, Y38) & p_r(Y29, Y39) & p_r(i_b, Y39) & p_r(Y29, Y40) & p_r(i_b, Y40)) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))) & p_r(X14, Y30) & ((?[Y41 : obj, Y42 : obj] : (p_r(Y30, Y41) & p_r(i_b, Y41) & p_r(Y30, Y42) & p_r(i_b, Y42) & (Y41 != Y42))) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_r(Y30, Y43) & p_r(i_b, Y43) & p_r(Y30, Y44) & p_r(i_b, Y44) & p_r(Y30, Y45) & p_r(i_b, Y45)) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45)))))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))))))).
tff(ax_5, axiom, (![X46 : obj, V47 : dat] : (dp_d(X46, V47) => $true))).
tff(ax_6, axiom, (![X48 : obj, V49 : dat] : (dp_d(X48, V49) => ((dt_integer(V49) & dt_int_le0(V49)) | dt_integer(V49))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
