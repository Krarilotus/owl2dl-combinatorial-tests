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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : (($true & p_s(X2, X3)) => $true))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : ($true => ((?[Y6 : obj, Y7 : obj] : (p_s(Y5, Y6) & (![V8 : dat, V9 : dat] : (($false & (dt_integer(V8) & dt_int_ge1(V8)) & $false & (dt_integer(V9) & dt_int_ge1(V9))) => ((V8 = V9)))) & p_s(Y5, Y7) & (![V10 : dat, V11 : dat] : (($false & (dt_integer(V10) & dt_int_ge1(V10)) & $false & (dt_integer(V11) & dt_int_ge1(V11))) => ((V10 = V11)))) & (Y6 != Y7))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y5, Y12) & (![V15 : dat, V16 : dat] : (($false & (dt_integer(V15) & dt_int_ge1(V15)) & $false & (dt_integer(V16) & dt_int_ge1(V16))) => ((V15 = V16)))) & p_s(Y5, Y13) & (![V17 : dat, V18 : dat] : (($false & (dt_integer(V17) & dt_int_ge1(V17)) & $false & (dt_integer(V18) & dt_int_ge1(V18))) => ((V17 = V18)))) & p_s(Y5, Y14) & (![V19 : dat, V20 : dat] : (($false & (dt_integer(V19) & dt_int_ge1(V19)) & $false & (dt_integer(V20) & dt_int_ge1(V20))) => ((V19 = V20))))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))))))).
tff(ax_3, axiom, (![X21 : obj, Y22 : obj] : ($true => $true))).
tff(ax_4, axiom, (![X23 : obj, V24 : dat] : (dp_d(X23, V24) => (![Y25 : obj, Y26 : obj] : ((p_r(Y25, X23) & c_A(Y25) & p_r(Y26, X23) & c_A(Y26)) => ((Y25 = Y26))))))).
tff(ax_5, axiom, (![X27 : obj, Y28 : obj, Z33 : obj, W34 : dat] : ((named(X27) & named(Y28) & (?[Y29 : obj] : ($true & (?[Y30 : obj] : (p_s(Y30, Y29) & p_r(Y30, i_a))))) & (?[Y31 : obj] : ($true & (?[Y32 : obj] : (p_s(Y32, Y31) & p_r(Y32, i_a))))) & named(Z33) & p_s(X27, Z33) & p_s(Y28, Z33) & dp_d(X27, W34) & dp_d(Y28, W34)) => (X27 = Y28)))).
tff(ax_6, axiom, (![X35 : obj, Y36 : obj, Z43 : obj] : ((named(X35) & named(Y36) & (?[Y37 : obj] : (p_r(Y37, X35) & (![Y38 : obj, Y39 : obj] : ((p_r(Y37, Y38) & dp_d(Y38, lit_int_1) & p_r(Y37, Y39) & dp_d(Y39, lit_int_1)) => ((Y38 = Y39)))))) & (?[Y40 : obj] : (p_r(Y40, Y36) & (![Y41 : obj, Y42 : obj] : ((p_r(Y40, Y41) & dp_d(Y41, lit_int_1) & p_r(Y40, Y42) & dp_d(Y42, lit_int_1)) => ((Y41 = Y42)))))) & named(Z43) & p_r(X35, Z43) & p_r(Y36, Z43)) => (X35 = Y36)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
