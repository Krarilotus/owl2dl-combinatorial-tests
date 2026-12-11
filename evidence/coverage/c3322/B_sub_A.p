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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, Y3 : obj] : ((p_s(X1, Y3) & p_s(X2, Y3)) => (X1 = X2)))).
tff(ax_2, axiom, (![X4 : obj, V5 : dat] : (dp_d(X4, V5) => (~((dt_integer(V5) & dt_int_le0(V5))))))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat, V8 : dat] : (($false & $false) => (V7 = V8)))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj, Z31 : obj, W32 : dat] : ((named(X9) & named(Y10) & ((?[Y11 : obj, Y12 : obj] : (p_s(X9, Y11) & ($true & (![Y13 : obj] : ~(p_r(Y11, Y13) & $false))) & p_s(X9, Y12) & ($true & (![Y14 : obj] : ~(p_r(Y12, Y14) & $false))) & (Y11 != Y12))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(X9, Y15) & ($true & (![Y18 : obj] : ~(p_r(Y15, Y18) & $false))) & p_s(X9, Y16) & ($true & (![Y19 : obj] : ~(p_r(Y16, Y19) & $false))) & p_s(X9, Y17) & ($true & (![Y20 : obj] : ~(p_r(Y17, Y20) & $false)))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & ((?[Y21 : obj, Y22 : obj] : (p_s(Y10, Y21) & ($true & (![Y23 : obj] : ~(p_r(Y21, Y23) & $false))) & p_s(Y10, Y22) & ($true & (![Y24 : obj] : ~(p_r(Y22, Y24) & $false))) & (Y21 != Y22))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y10, Y25) & ($true & (![Y28 : obj] : ~(p_r(Y25, Y28) & $false))) & p_s(Y10, Y26) & ($true & (![Y29 : obj] : ~(p_r(Y26, Y29) & $false))) & p_s(Y10, Y27) & ($true & (![Y30 : obj] : ~(p_r(Y27, Y30) & $false)))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) & named(Z31) & $true & $true & dp_d(X9, W32) & dp_d(Y10, W32)) => (X9 = Y10)))).
tff(ax_5, axiom, (![X33 : obj, Y34 : obj, Z39 : obj, W40 : dat] : ((named(X33) & named(Y34) & (![Y35 : obj, Y36 : obj] : ((p_s(Y35, X33) & $true & p_s(Y36, X33) & $true) => ((Y35 = Y36)))) & (![Y37 : obj, Y38 : obj] : ((p_s(Y37, Y34) & $true & p_s(Y38, Y34) & $true) => ((Y37 = Y38)))) & named(Z39) & $true & $true & dp_d(X33, W40) & dp_d(Y34, W40)) => (X33 = Y34)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
