% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj] : ((?[Y2 : obj] : (p_s(X1, Y2) & $false)) => ((X1 = i_b))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($false => (![Y5 : obj, Y6 : obj, Y7 : obj] : ((p_r(Y4, Y5) & ((?[Y8 : obj, Y9 : obj] : (p_s(Y8, Y5) & $false & p_s(Y9, Y5) & $false & (Y8 != Y9))) & (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_s(Y10, Y5) & $false & p_s(Y11, Y5) & $false & p_s(Y12, Y5) & $false) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))) & p_r(Y4, Y6) & ((?[Y13 : obj, Y14 : obj] : (p_s(Y13, Y6) & $false & p_s(Y14, Y6) & $false & (Y13 != Y14))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(Y15, Y6) & $false & p_s(Y16, Y6) & $false & p_s(Y17, Y6) & $false) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & p_r(Y4, Y7) & ((?[Y18 : obj, Y19 : obj] : (p_s(Y18, Y7) & $false & p_s(Y19, Y7) & $false & (Y18 != Y19))) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y20, Y7) & $false & p_s(Y21, Y7) & $false & p_s(Y22, Y7) & $false) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))))) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7))))))).
tff(ax_3, axiom, (![X23 : obj, Y24 : obj] : (p_s(Y24, X23) => (![Y25 : obj] : (p_s(Y24, Y25) => (?[V26 : dat, V27 : dat] : (dp_d(Y25, V26) & (dt_integer(V26) & dt_int_le0(V26)) & dp_d(Y25, V27) & (dt_integer(V27) & dt_int_le0(V27)) & (V26 != V27)))))))).
tff(ax_4, axiom, (![X28 : obj, Y29 : obj, Z36 : obj] : ((named(X28) & named(Y29) & (~((![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(X28, Y30) & $true & p_r(X28, Y31) & $true & p_r(X28, Y32) & $true) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))))) & (~((![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_r(Y29, Y33) & $true & p_r(Y29, Y34) & $true & p_r(Y29, Y35) & $true) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35)))))) & named(Z36) & p_r(Z36, X28) & p_r(Z36, Y29)) => (X28 = Y29)))).
tff(ax_5, axiom, $false).
tff(ax_6, axiom, ~($true)).
