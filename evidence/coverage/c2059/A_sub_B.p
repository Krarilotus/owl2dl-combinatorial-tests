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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_s(X1, Y2) & p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => (![Y5 : obj, Y6 : obj, Y7 : obj] : ((p_r(X3, Y5) & (?[Y8 : obj] : (p_s(Y8, Y5) & p_r(Y8, Y8))) & p_r(X3, Y6) & (?[Y9 : obj] : (p_s(Y9, Y6) & p_r(Y9, Y9))) & p_r(X3, Y7) & (?[Y10 : obj] : (p_s(Y10, Y7) & p_r(Y10, Y10)))) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7))))))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj, Z13 : obj] : (($true & $true) => $true))).
tff(ax_4, axiom, (![V14 : dat] : (dt_def_dt(V14) <=> ((dt_integer(V14) & dt_int_le0(V14)) & $true)))).
tff(ax_5, axiom, (![X15 : obj, Y16 : obj, Z21 : obj] : ((named(X15) & named(Y16) & (![Y17 : obj] : (p_r(Y17, X15) => (![Y18 : obj] : (p_r(Y18, Y17) => dp_d(Y18, lit_int_1))))) & (![Y19 : obj] : (p_r(Y19, Y16) => (![Y20 : obj] : (p_r(Y20, Y19) => dp_d(Y20, lit_int_1))))) & named(Z21) & $true & $true) => (X15 = Y16)))).
tff(ax_6, axiom, (![X22 : obj, Y23 : obj, Z36 : obj, W37 : dat] : ((named(X22) & named(Y23) & (?[Y24 : obj] : (p_s(X22, Y24) & ((?[Y25 : obj, Y26 : obj] : (p_s(Y24, Y25) & $false & p_s(Y24, Y26) & $false & (Y25 != Y26))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y24, Y27) & $false & p_s(Y24, Y28) & $false & p_s(Y24, Y29) & $false) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))))) & (?[Y30 : obj] : (p_s(Y23, Y30) & ((?[Y31 : obj, Y32 : obj] : (p_s(Y30, Y31) & $false & p_s(Y30, Y32) & $false & (Y31 != Y32))) & (![Y33 : obj, Y34 : obj, Y35 : obj] : ((p_s(Y30, Y33) & $false & p_s(Y30, Y34) & $false & p_s(Y30, Y35) & $false) => ((Y33 = Y34) | (Y33 = Y35) | (Y34 = Y35))))))) & named(Z36) & p_r(Z36, X22) & p_r(Z36, Y23) & dp_d(X22, W37) & dp_d(Y23, W37)) => (X22 = Y23)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
