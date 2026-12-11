% Question: A_sub_B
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
tff(ax_1, axiom, (![X1 : obj] : (p_s(i_b, X1) => (![V2 : dat, V3 : dat, V4 : dat] : (($false & ((V2 = lit_int_0)) & $false & ((V3 = lit_int_0)) & $false & ((V4 = lit_int_0))) => ((V2 = V3) | (V2 = V4) | (V3 = V4))))))).
tff(ax_2, axiom, (![X5 : obj] : (dp_d(X5, lit_int_1) => (?[Y6 : obj] : (p_s(Y6, X5) & p_s(Y6, i_b)))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : (p_s(X7, Y8) => ((?[Y9 : obj, Y10 : obj] : (p_s(X7, Y9) & ((?[Y11 : obj, Y12 : obj] : (p_r(Y9, Y11) & $false & p_r(Y9, Y12) & $false & (Y11 != Y12))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_r(Y9, Y13) & $false & p_r(Y9, Y14) & $false & p_r(Y9, Y15) & $false) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))) & p_s(X7, Y10) & ((?[Y16 : obj, Y17 : obj] : (p_r(Y10, Y16) & $false & p_r(Y10, Y17) & $false & (Y16 != Y17))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y10, Y18) & $false & p_r(Y10, Y19) & $false & p_r(Y10, Y20) & $false) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) & (Y9 != Y10))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_s(X7, Y21) & ((?[Y24 : obj, Y25 : obj] : (p_r(Y21, Y24) & $false & p_r(Y21, Y25) & $false & (Y24 != Y25))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_r(Y21, Y26) & $false & p_r(Y21, Y27) & $false & p_r(Y21, Y28) & $false) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))) & p_s(X7, Y22) & ((?[Y29 : obj, Y30 : obj] : (p_r(Y22, Y29) & $false & p_r(Y22, Y30) & $false & (Y29 != Y30))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y22, Y31) & $false & p_r(Y22, Y32) & $false & p_r(Y22, Y33) & $false) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & p_s(X7, Y23) & ((?[Y34 : obj, Y35 : obj] : (p_r(Y23, Y34) & $false & p_r(Y23, Y35) & $false & (Y34 != Y35))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(Y23, Y36) & $false & p_r(Y23, Y37) & $false & p_r(Y23, Y38) & $false) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23)))))))).
tff(ax_4, axiom, (![X39 : obj, Y40 : obj] : (p_r(X39, Y40) => ~(p_r(Y40, X39))))).
tff(ax_5, axiom, (![X41 : obj, V42 : dat] : (dp_d(X41, V42) <=> $false))).
tff(ax_6, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
