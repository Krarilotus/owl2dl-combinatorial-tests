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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ((?[V2 : dat, V3 : dat] : (dp_d(X1, V2) & ((V2 = lit_int_1)) & dp_d(X1, V3) & ((V3 = lit_int_1)) & (V2 != V3))) | $true)))).
tff(ax_2, axiom, (![X4 : obj] : ~((?[V5 : dat, V6 : dat] : (dp_d(X4, V5) & ((V5 = lit_int_1)) & dp_d(X4, V6) & ((V6 = lit_int_1)) & (V5 != V6))) & $true))).
tff(ax_3, axiom, (![X7 : obj, Y8 : obj] : (p_r(Y8, X7) <=> p_s(X7, Y8)))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj] : ($true => ($true & (![Y11 : obj] : ~(p_r(Y11, X9) & ((?[Y12 : obj] : (p_r(Y12, Y11) & p_r(i_b, Y12))) & (![Y13 : obj, Y14 : obj] : ((p_r(Y13, Y11) & p_r(i_b, Y13) & p_r(Y14, Y11) & p_r(i_b, Y14)) => ((Y13 = Y14))))))))))).
tff(ax_5, axiom, (![V15 : dat] : (dt_def_dt(V15) <=> (~((~($true))))))).
tff(ax_6, axiom, (![X16 : obj, Y17 : obj, Z22 : obj, W23 : dat] : ((named(X16) & named(Y17) & (~((![Y18 : obj, Y19 : obj] : ((p_s(X16, Y18) & ((Y18 = i_a)) & p_s(X16, Y19) & ((Y19 = i_a))) => ((Y18 = Y19)))))) & (~((![Y20 : obj, Y21 : obj] : ((p_s(Y17, Y20) & ((Y20 = i_a)) & p_s(Y17, Y21) & ((Y21 = i_a))) => ((Y20 = Y21)))))) & named(Z22) & p_s(Z22, X16) & p_s(Z22, Y17) & dp_d(X16, W23) & dp_d(Y17, W23)) => (X16 = Y17)))).
tff(ax_7, axiom, (![X24 : obj, Y25 : obj, Z46 : obj] : ((named(X24) & named(Y25) & ((?[Y26 : obj, Y27 : obj] : (p_r(X24, Y26) & (![Y28 : obj] : (p_s(Y26, Y28) => $true)) & p_r(X24, Y27) & (![Y29 : obj] : (p_s(Y27, Y29) => $true)) & (Y26 != Y27))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(X24, Y30) & (![Y33 : obj] : (p_s(Y30, Y33) => $true)) & p_r(X24, Y31) & (![Y34 : obj] : (p_s(Y31, Y34) => $true)) & p_r(X24, Y32) & (![Y35 : obj] : (p_s(Y32, Y35) => $true))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & ((?[Y36 : obj, Y37 : obj] : (p_r(Y25, Y36) & (![Y38 : obj] : (p_s(Y36, Y38) => $true)) & p_r(Y25, Y37) & (![Y39 : obj] : (p_s(Y37, Y39) => $true)) & (Y36 != Y37))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_r(Y25, Y40) & (![Y43 : obj] : (p_s(Y40, Y43) => $true)) & p_r(Y25, Y41) & (![Y44 : obj] : (p_s(Y41, Y44) => $true)) & p_r(Y25, Y42) & (![Y45 : obj] : (p_s(Y42, Y45) => $true))) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42))))) & named(Z46) & p_s(Z46, X24) & p_s(Z46, Y25)) => (X24 = Y25)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
