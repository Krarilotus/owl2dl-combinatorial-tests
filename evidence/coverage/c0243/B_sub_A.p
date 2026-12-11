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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) <=> p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(X3, Y4) => (![Y5 : obj, Y6 : obj, Y7 : obj] : ((p_r(Y5, Y4) & $true & p_r(Y6, Y4) & $true & p_r(Y7, Y4) & $true) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7))))))).
tff(ax_3, axiom, (![X8 : obj, Y9 : obj] : ($true => (![Y10 : obj, Y11 : obj, Y12 : obj] : ((p_r(Y10, Y9) & (?[Y13 : obj, Y14 : obj] : (p_r(Y13, Y10) & p_s(Y13, i_a) & p_r(Y14, Y10) & p_s(Y14, i_a) & (Y13 != Y14))) & p_r(Y11, Y9) & (?[Y15 : obj, Y16 : obj] : (p_r(Y15, Y11) & p_s(Y15, i_a) & p_r(Y16, Y11) & p_s(Y16, i_a) & (Y15 != Y16))) & p_r(Y12, Y9) & (?[Y17 : obj, Y18 : obj] : (p_r(Y17, Y12) & p_s(Y17, i_a) & p_r(Y18, Y12) & p_s(Y18, i_a) & (Y17 != Y18)))) => ((Y10 = Y11) | (Y10 = Y12) | (Y11 = Y12))))))).
tff(ax_4, axiom, (![X19 : obj, V20 : dat] : ($false => $true))).
tff(ax_5, axiom, (![X21 : obj, V22 : dat] : (dp_d(X21, V22) => (((V22 = lit_int_0)) | dt_integer(V22))))).
tff(ax_6, axiom, (![X23 : obj, Y24 : obj, Z37 : obj, W38 : dat] : ((named(X23) & named(Y24) & ($true & (![Y25 : obj] : ~(p_r(X23, Y25) & ((?[Y26 : obj, Y27 : obj] : (p_r(Y25, Y26) & $false & p_r(Y25, Y27) & $false & (Y26 != Y27))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_r(Y25, Y28) & $false & p_r(Y25, Y29) & $false & p_r(Y25, Y30) & $false) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30)))))))) & ($true & (![Y31 : obj] : ~(p_r(Y24, Y31) & ((?[Y32 : obj, Y33 : obj] : (p_r(Y31, Y32) & $false & p_r(Y31, Y33) & $false & (Y32 != Y33))) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_r(Y31, Y34) & $false & p_r(Y31, Y35) & $false & p_r(Y31, Y36) & $false) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36)))))))) & named(Z37) & p_r(X23, Z37) & p_r(Y24, Z37) & dp_d(X23, W38) & dp_d(Y24, W38)) => (X23 = Y24)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
