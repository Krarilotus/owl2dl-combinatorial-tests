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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => ((?[Y3 : obj, Y4 : obj] : (p_s(X1, Y3) & (?[Y5 : obj] : (p_s(Y3, Y5) & $false)) & p_s(X1, Y4) & (?[Y6 : obj] : (p_s(Y4, Y6) & $false)) & (Y3 != Y4))) & (![Y7 : obj, Y8 : obj, Y9 : obj] : ((p_s(X1, Y7) & (?[Y10 : obj] : (p_s(Y7, Y10) & $false)) & p_s(X1, Y8) & (?[Y11 : obj] : (p_s(Y8, Y11) & $false)) & p_s(X1, Y9) & (?[Y12 : obj] : (p_s(Y9, Y12) & $false))) => ((Y7 = Y8) | (Y7 = Y9) | (Y8 = Y9)))))))).
tff(ax_2, axiom, (![X13 : obj, V14 : dat] : (dp_d(X13, V14) => (((V14 = lit_int_1)) | (dt_integer(V14) & dt_int_ge1(V14)))))).
tff(ax_3, axiom, (![X15 : obj, Y16 : obj, Z21 : obj, W22 : dat] : ((named(X15) & named(Y16) & (~((?[Y17 : obj, Y18 : obj] : (p_s(Y17, X15) & $false & p_s(Y18, X15) & $false & (Y17 != Y18))))) & (~((?[Y19 : obj, Y20 : obj] : (p_s(Y19, Y16) & $false & p_s(Y20, Y16) & $false & (Y19 != Y20))))) & named(Z21) & $true & $true & dp_d(X15, W22) & dp_d(Y16, W22)) => (X15 = Y16)))).
tff(ax_4, axiom, (![X23 : obj, Y24 : obj, Z33 : obj, W34 : dat] : ((named(X23) & named(Y24) & (![Y25 : obj, Y26 : obj] : ((p_s(X23, Y25) & (![Y27 : obj] : (p_r(Y25, Y27) => $false)) & p_s(X23, Y26) & (![Y28 : obj] : (p_r(Y26, Y28) => $false))) => ((Y25 = Y26)))) & (![Y29 : obj, Y30 : obj] : ((p_s(Y24, Y29) & (![Y31 : obj] : (p_r(Y29, Y31) => $false)) & p_s(Y24, Y30) & (![Y32 : obj] : (p_r(Y30, Y32) => $false))) => ((Y29 = Y30)))) & named(Z33) & p_s(Z33, X23) & p_s(Z33, Y24) & dp_d(X23, W34) & dp_d(Y24, W34)) => (X23 = Y24)))).
tff(ax_5, axiom, (![X35 : obj, Y36 : obj, Z41 : obj] : ((named(X35) & named(Y36) & (?[Y37 : obj] : (p_r(X35, Y37) & (![Y38 : obj] : (p_s(Y37, Y38) => p_r(Y38, Y38))))) & (?[Y39 : obj] : (p_r(Y36, Y39) & (![Y40 : obj] : (p_s(Y39, Y40) => p_r(Y40, Y40))))) & named(Z41) & $true & $true) => (X35 = Y36)))).
tff(ax_6, axiom, (![X42 : obj, Y43 : obj, Z48 : obj] : ((named(X42) & named(Y43) & (?[Y44 : obj] : ($false & (?[V45 : dat] : (dp_d(Y44, V45) & dt_string(V45))))) & (?[Y46 : obj] : ($false & (?[V47 : dat] : (dp_d(Y46, V47) & dt_string(V47))))) & named(Z48) & p_r(X42, Z48) & p_r(Y43, Z48)) => (X42 = Y43)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
