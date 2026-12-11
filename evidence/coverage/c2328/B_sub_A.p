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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> ((![V2 : dat] : ($false => dt_string(V2))) | p_s(i_a, X1))))).
tff(ax_2, axiom, (![X3 : obj] : ~((![V4 : dat] : ($false => dt_string(V4))) & p_s(i_a, X3)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_s(Y6, X5) => (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_s(X5, Y7) & (![Y10 : obj, Y11 : obj] : ((p_s(Y10, Y7) & $false & p_s(Y11, Y7) & $false) => ((Y10 = Y11)))) & p_s(X5, Y8) & (![Y12 : obj, Y13 : obj] : ((p_s(Y12, Y8) & $false & p_s(Y13, Y8) & $false) => ((Y12 = Y13)))) & p_s(X5, Y9) & (![Y14 : obj, Y15 : obj] : ((p_s(Y14, Y9) & $false & p_s(Y15, Y9) & $false) => ((Y14 = Y15))))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9))))))).
tff(ax_4, axiom, (![X16 : obj, Y17 : obj] : (p_s(X16, Y17) => ((?[Y18 : obj, Y19 : obj] : (p_s(Y17, Y18) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y18, Y20) & $false & p_r(Y18, Y21) & $false & p_r(Y18, Y22) & $false) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))) & p_s(Y17, Y19) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y19, Y23) & $false & p_r(Y19, Y24) & $false & p_r(Y19, Y25) & $false) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & (Y18 != Y19))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_s(Y17, Y26) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y26, Y29) & $false & p_r(Y26, Y30) & $false & p_r(Y26, Y31) & $false) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))) & p_s(Y17, Y27) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(Y27, Y32) & $false & p_r(Y27, Y33) & $false & p_r(Y27, Y34) & $false) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34)))) & p_s(Y17, Y28) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_r(Y28, Y35) & $false & p_r(Y28, Y36) & $false & p_r(Y28, Y37) & $false) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28)))))))).
tff(ax_5, axiom, (![X38 : obj, X39 : obj, Y40 : obj] : ((p_s(X38, Y40) & p_s(X39, Y40)) => (X38 = X39)))).
tff(ax_6, axiom, (![X41 : obj, Y42 : obj, Z43 : obj] : (($false & $false) => $false))).
tff(ax_7, axiom, (![X44 : obj, Y45 : obj, Z48 : obj, W49 : dat] : ((named(X44) & named(Y45) & (~((![Y46 : obj] : ~(p_s(Y46, X44) & dp_d(Y46, lit_int_1))))) & (~((![Y47 : obj] : ~(p_s(Y47, Y45) & dp_d(Y47, lit_int_1))))) & named(Z48) & p_r(Z48, X44) & p_r(Z48, Y45) & dp_d(X44, W49) & dp_d(Y45, W49)) => (X44 = Y45)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
