% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_r(Y3, X1) & (?[Y6 : obj, Y7 : obj] : (p_r(Y3, Y6) & $true & p_r(Y3, Y7) & $true & (Y6 != Y7))) & p_r(Y4, X1) & (?[Y8 : obj, Y9 : obj] : (p_r(Y4, Y8) & $true & p_r(Y4, Y9) & $true & (Y8 != Y9))) & p_r(Y5, X1) & (?[Y10 : obj, Y11 : obj] : (p_r(Y5, Y10) & $true & p_r(Y5, Y11) & $true & (Y10 != Y11)))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X12 : obj, Y13 : obj] : ($true => (?[Y14 : obj] : (p_r(Y14, X12) & ((?[Y15 : obj, Y16 : obj] : (p_r(Y14, Y15) & $true & p_r(Y14, Y16) & $true & (Y15 != Y16))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y14, Y17) & $true & p_r(Y14, Y18) & $true & p_r(Y14, Y19) & $true) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))))))).
tff(ax_3, axiom, (![X20 : obj, Y21 : obj] : (p_s(X20, Y21) => (?[V22 : dat] : (dp_d(Y21, V22) & (~(((V22 = lit_int_0))))))))).
tff(ax_4, axiom, (![X23 : obj, Y24 : obj] : ($false => ((?[Y25 : obj, Y26 : obj] : (p_r(Y24, Y25) & ($true & (![Y27 : obj] : ~(p_r(Y27, Y25) & p_s(i_a, Y27)))) & p_r(Y24, Y26) & ($true & (![Y28 : obj] : ~(p_r(Y28, Y26) & p_s(i_a, Y28)))) & (Y25 != Y26))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y24, Y29) & ($true & (![Y32 : obj] : ~(p_r(Y32, Y29) & p_s(i_a, Y32)))) & p_r(Y24, Y30) & ($true & (![Y33 : obj] : ~(p_r(Y33, Y30) & p_s(i_a, Y33)))) & p_r(Y24, Y31) & ($true & (![Y34 : obj] : ~(p_r(Y34, Y31) & p_s(i_a, Y34))))) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))))))).
tff(ax_5, axiom, (![X35 : obj, Y36 : obj] : ($true => $true))).
tff(ax_6, axiom, ~($true)).
