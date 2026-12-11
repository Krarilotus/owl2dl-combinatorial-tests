% Question: B_sub_A
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj] : (($true & (![V2 : dat] : ~($false & (dt_integer(V2) & dt_int_le0(V2))))) <=> p_r(i_b, X1)))).
tff(ax_2, axiom, (![X3 : obj] : (c_B(X3) <=> ($false | (?[Y4 : obj] : (p_s(X3, Y4) & ((Y4 = i_a)))))))).
tff(ax_3, axiom, (![X5 : obj] : ~($false & (?[Y6 : obj] : (p_s(X5, Y6) & ((Y6 = i_a))))))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj] : ($false => $true))).
tff(ax_5, axiom, (![X9 : obj, V10 : dat] : ($false => ((?[Y11 : obj, Y12 : obj] : (p_s(X9, Y11) & ((?[Y13 : obj, Y14 : obj] : (p_r(Y13, Y11) & c_A(Y13) & p_r(Y14, Y11) & c_A(Y14) & (Y13 != Y14))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_r(Y15, Y11) & c_A(Y15) & p_r(Y16, Y11) & c_A(Y16) & p_r(Y17, Y11) & c_A(Y17)) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & p_s(X9, Y12) & ((?[Y18 : obj, Y19 : obj] : (p_r(Y18, Y12) & c_A(Y18) & p_r(Y19, Y12) & c_A(Y19) & (Y18 != Y19))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y20, Y12) & c_A(Y20) & p_r(Y21, Y12) & c_A(Y21) & p_r(Y22, Y12) & c_A(Y22)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) & (Y11 != Y12))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(X9, Y23) & ((?[Y26 : obj, Y27 : obj] : (p_r(Y26, Y23) & c_A(Y26) & p_r(Y27, Y23) & c_A(Y27) & (Y26 != Y27))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_r(Y28, Y23) & c_A(Y28) & p_r(Y29, Y23) & c_A(Y29) & p_r(Y30, Y23) & c_A(Y30)) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))) & p_s(X9, Y24) & ((?[Y31 : obj, Y32 : obj] : (p_r(Y31, Y24) & c_A(Y31) & p_r(Y32, Y24) & c_A(Y32) & (Y31 != Y32))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_r(Y33, Y24) & c_A(Y33) & p_r(Y34, Y24) & c_A(Y34) & p_r(Y35, Y24) & c_A(Y35)) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35))))) & p_s(X9, Y25) & ((?[Y36 : obj, Y37 : obj] : (p_r(Y36, Y25) & c_A(Y36) & p_r(Y37, Y25) & c_A(Y37) & (Y36 != Y37))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_r(Y38, Y25) & c_A(Y38) & p_r(Y39, Y25) & c_A(Y39) & p_r(Y40, Y25) & c_A(Y40)) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40)))))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))))))).
tff(ax_6, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
