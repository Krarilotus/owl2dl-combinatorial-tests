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
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($false => ((?[Y5 : obj, Y6 : obj] : (p_s(Y5, X3) & (?[Y7 : obj, Y8 : obj] : (p_s(Y7, Y5) & p_s(Y7, i_a) & p_s(Y8, Y5) & p_s(Y8, i_a) & (Y7 != Y8))) & p_s(Y6, X3) & (?[Y9 : obj, Y10 : obj] : (p_s(Y9, Y6) & p_s(Y9, i_a) & p_s(Y10, Y6) & p_s(Y10, i_a) & (Y9 != Y10))) & (Y5 != Y6))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(Y11, X3) & (?[Y14 : obj, Y15 : obj] : (p_s(Y14, Y11) & p_s(Y14, i_a) & p_s(Y15, Y11) & p_s(Y15, i_a) & (Y14 != Y15))) & p_s(Y12, X3) & (?[Y16 : obj, Y17 : obj] : (p_s(Y16, Y12) & p_s(Y16, i_a) & p_s(Y17, Y12) & p_s(Y17, i_a) & (Y16 != Y17))) & p_s(Y13, X3) & (?[Y18 : obj, Y19 : obj] : (p_s(Y18, Y13) & p_s(Y18, i_a) & p_s(Y19, Y13) & p_s(Y19, i_a) & (Y18 != Y19)))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))))))).
tff(ax_3, axiom, (![X20 : obj, Y21 : obj, Z22 : obj] : (($true & $true) => $true))).
tff(ax_4, axiom, (![X23 : obj, V24 : dat] : ($false => (![V25 : dat, V26 : dat, V27 : dat] : ((dp_d(X23, V25) & (~((dt_integer(V25) & dt_int_le0(V25)))) & dp_d(X23, V26) & (~((dt_integer(V26) & dt_int_le0(V26)))) & dp_d(X23, V27) & (~((dt_integer(V27) & dt_int_le0(V27))))) => ((V25 = V26) | (V25 = V27) | (V26 = V27))))))).
tff(ax_5, axiom, (![X28 : obj, Y29 : obj, Z50 : obj, W51 : dat] : ((named(X28) & named(Y29) & ((?[Y30 : obj, Y31 : obj] : (p_r(X28, Y30) & (?[Y32 : obj] : (p_r(Y32, Y30) & p_s(i_a, Y32))) & p_r(X28, Y31) & (?[Y33 : obj] : (p_r(Y33, Y31) & p_s(i_a, Y33))) & (Y30 != Y31))) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_r(X28, Y34) & (?[Y37 : obj] : (p_r(Y37, Y34) & p_s(i_a, Y37))) & p_r(X28, Y35) & (?[Y38 : obj] : (p_r(Y38, Y35) & p_s(i_a, Y38))) & p_r(X28, Y36) & (?[Y39 : obj] : (p_r(Y39, Y36) & p_s(i_a, Y39)))) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36))))) & ((?[Y40 : obj, Y41 : obj] : (p_r(Y29, Y40) & (?[Y42 : obj] : (p_r(Y42, Y40) & p_s(i_a, Y42))) & p_r(Y29, Y41) & (?[Y43 : obj] : (p_r(Y43, Y41) & p_s(i_a, Y43))) & (Y40 != Y41))) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_r(Y29, Y44) & (?[Y47 : obj] : (p_r(Y47, Y44) & p_s(i_a, Y47))) & p_r(Y29, Y45) & (?[Y48 : obj] : (p_r(Y48, Y45) & p_s(i_a, Y48))) & p_r(Y29, Y46) & (?[Y49 : obj] : (p_r(Y49, Y46) & p_s(i_a, Y49)))) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46))))) & named(Z50) & p_r(X28, Z50) & p_r(Y29, Z50) & dp_d(X28, W51) & dp_d(Y29, W51)) => (X28 = Y29)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
