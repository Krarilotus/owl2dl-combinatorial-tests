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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) <=> p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => ((?[V5 : dat] : (dp_d(X3, V5) & (~((dt_integer(V5) & dt_int_ge1(V5)))))) & (![V6 : dat, V7 : dat] : ((dp_d(X3, V6) & (~((dt_integer(V6) & dt_int_ge1(V6)))) & dp_d(X3, V7) & (~((dt_integer(V7) & dt_int_ge1(V7))))) => ((V6 = V7)))))))).
tff(ax_3, axiom, (![X8 : obj, Y9 : obj, Z30 : obj, W31 : dat] : ((named(X8) & named(Y9) & ((?[Y10 : obj, Y11 : obj] : (p_r(X8, Y10) & (?[Y12 : obj] : (p_r(Y10, Y12) & $true)) & p_r(X8, Y11) & (?[Y13 : obj] : (p_r(Y11, Y13) & $true)) & (Y10 != Y11))) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_r(X8, Y14) & (?[Y17 : obj] : (p_r(Y14, Y17) & $true)) & p_r(X8, Y15) & (?[Y18 : obj] : (p_r(Y15, Y18) & $true)) & p_r(X8, Y16) & (?[Y19 : obj] : (p_r(Y16, Y19) & $true))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))) & ((?[Y20 : obj, Y21 : obj] : (p_r(Y9, Y20) & (?[Y22 : obj] : (p_r(Y20, Y22) & $true)) & p_r(Y9, Y21) & (?[Y23 : obj] : (p_r(Y21, Y23) & $true)) & (Y20 != Y21))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y9, Y24) & (?[Y27 : obj] : (p_r(Y24, Y27) & $true)) & p_r(Y9, Y25) & (?[Y28 : obj] : (p_r(Y25, Y28) & $true)) & p_r(Y9, Y26) & (?[Y29 : obj] : (p_r(Y26, Y29) & $true))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))) & named(Z30) & p_s(X8, Z30) & p_s(Y9, Z30) & dp_d(X8, W31) & dp_d(Y9, W31)) => (X8 = Y9)))).
tff(ax_4, axiom, (![X32 : obj, Y33 : obj, Z42 : obj, W43 : dat] : ((named(X32) & named(Y33) & (?[Y34 : obj] : (p_r(X32, Y34) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_r(Y35, Y34) & p_s(i_b, Y35) & p_r(Y36, Y34) & p_s(i_b, Y36) & p_r(Y37, Y34) & p_s(i_b, Y37)) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37)))))) & (?[Y38 : obj] : (p_r(Y33, Y38) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_r(Y39, Y38) & p_s(i_b, Y39) & p_r(Y40, Y38) & p_s(i_b, Y40) & p_r(Y41, Y38) & p_s(i_b, Y41)) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41)))))) & named(Z42) & $true & $true & dp_d(X32, W43) & dp_d(Y33, W43)) => (X32 = Y33)))).
tff(ax_5, axiom, (![X44 : obj, Y45 : obj, Z46 : obj, W47 : dat] : ((named(X44) & named(Y45) & $true & $true & named(Z46) & p_r(X44, Z46) & p_r(Y45, Z46) & dp_d(X44, W47) & dp_d(Y45, W47)) => (X44 = Y45)))).
tff(ax_6, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
