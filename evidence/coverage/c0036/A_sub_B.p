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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => $true))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => $true))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ($true => (![Y7 : obj, Y8 : obj] : ((p_s(Y7, Y6) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_s(Y9, Y7) & c_A(Y9) & p_s(Y10, Y7) & c_A(Y10) & p_s(Y11, Y7) & c_A(Y11)) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))) & p_s(Y8, Y6) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, Y8) & c_A(Y12) & p_s(Y13, Y8) & c_A(Y13) & p_s(Y14, Y8) & c_A(Y14)) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) => ((Y7 = Y8))))))).
tff(ax_4, axiom, (![X15 : obj, Y16 : obj] : (p_r(Y16, X15) => (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y17, Y16) & $true & p_r(Y18, Y16) & $true & p_r(Y19, Y16) & $true) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))))).
tff(ax_5, axiom, (![V20 : dat] : (dt_def_dt(V20) <=> (((V20 = lit_int_0)) & (dt_integer(V20) & dt_int_le0(V20)))))).
tff(ax_6, axiom, (![X21 : obj, Y22 : obj, Z39 : obj, W40 : dat] : ((named(X21) & named(Y22) & (?[Y23 : obj, Y24 : obj] : (p_s(Y23, X21) & ((?[Y25 : obj] : (p_s(Y25, Y23) & $false)) & (![Y26 : obj, Y27 : obj] : ((p_s(Y26, Y23) & $false & p_s(Y27, Y23) & $false) => ((Y26 = Y27))))) & p_s(Y24, X21) & ((?[Y28 : obj] : (p_s(Y28, Y24) & $false)) & (![Y29 : obj, Y30 : obj] : ((p_s(Y29, Y24) & $false & p_s(Y30, Y24) & $false) => ((Y29 = Y30))))) & (Y23 != Y24))) & (?[Y31 : obj, Y32 : obj] : (p_s(Y31, Y22) & ((?[Y33 : obj] : (p_s(Y33, Y31) & $false)) & (![Y34 : obj, Y35 : obj] : ((p_s(Y34, Y31) & $false & p_s(Y35, Y31) & $false) => ((Y34 = Y35))))) & p_s(Y32, Y22) & ((?[Y36 : obj] : (p_s(Y36, Y32) & $false)) & (![Y37 : obj, Y38 : obj] : ((p_s(Y37, Y32) & $false & p_s(Y38, Y32) & $false) => ((Y37 = Y38))))) & (Y31 != Y32))) & named(Z39) & p_r(Z39, X21) & p_r(Z39, Y22) & dp_d(X21, W40) & dp_d(Y22, W40)) => (X21 = Y22)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
