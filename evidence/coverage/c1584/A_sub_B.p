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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_r(X1, Y2) & p_s(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, V4 : dat] : ($false => (?[Y5 : obj] : (p_r(Y5, X3) & (![Y6 : obj] : ~(p_r(Y6, Y5) & $true))))))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj, Z33 : obj, W34 : dat] : ((named(X7) & named(Y8) & (![Y9 : obj, Y10 : obj] : ((p_r(X7, Y9) & ((?[Y11 : obj, Y12 : obj] : (p_s(Y9, Y11) & $true & p_s(Y9, Y12) & $true & (Y11 != Y12))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y9, Y13) & $true & p_s(Y9, Y14) & $true & p_s(Y9, Y15) & $true) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15))))) & p_r(X7, Y10) & ((?[Y16 : obj, Y17 : obj] : (p_s(Y10, Y16) & $true & p_s(Y10, Y17) & $true & (Y16 != Y17))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(Y10, Y18) & $true & p_s(Y10, Y19) & $true & p_s(Y10, Y20) & $true) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20)))))) => ((Y9 = Y10)))) & (![Y21 : obj, Y22 : obj] : ((p_r(Y8, Y21) & ((?[Y23 : obj, Y24 : obj] : (p_s(Y21, Y23) & $true & p_s(Y21, Y24) & $true & (Y23 != Y24))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y21, Y25) & $true & p_s(Y21, Y26) & $true & p_s(Y21, Y27) & $true) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) & p_r(Y8, Y22) & ((?[Y28 : obj, Y29 : obj] : (p_s(Y22, Y28) & $true & p_s(Y22, Y29) & $true & (Y28 != Y29))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y22, Y30) & $true & p_s(Y22, Y31) & $true & p_s(Y22, Y32) & $true) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))))) => ((Y21 = Y22)))) & named(Z33) & p_r(Z33, X7) & p_r(Z33, Y8) & dp_d(X7, W34) & dp_d(Y8, W34)) => (X7 = Y8)))).
tff(ax_4, axiom, (![X35 : obj, Y36 : obj, Z41 : obj] : ((named(X35) & named(Y36) & (![Y37 : obj, Y38 : obj] : ((p_s(X35, Y37) & (~($true)) & p_s(X35, Y38) & (~($true))) => ((Y37 = Y38)))) & (![Y39 : obj, Y40 : obj] : ((p_s(Y36, Y39) & (~($true)) & p_s(Y36, Y40) & (~($true))) => ((Y39 = Y40)))) & named(Z41) & p_s(Z41, X35) & p_s(Z41, Y36)) => (X35 = Y36)))).
tff(ax_5, axiom, (![X42 : obj, Y43 : obj, Z44 : obj] : ((named(X42) & named(Y43) & (p_r(X42, X42) | p_s(X42, i_a)) & (p_r(Y43, Y43) | p_s(Y43, i_a)) & named(Z44) & $true & $true) => (X42 = Y43)))).
tff(ax_6, axiom, ($true & (![V45 : dat] : ~(dp_d(i_b, V45) & (~(((V45 = lit_int_0) | (V45 = lit_int_1)))))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
