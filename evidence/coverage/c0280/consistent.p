% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj] : ((![V2 : dat] : ($false => ((V2 = lit_int_0)))) <=> p_s(X1, i_b)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => ~(p_s(Y4, X3))))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : (dp_d(X5, V6) <=> $false))).
tff(ax_4, axiom, (![V7 : dat] : (dt_def_dt(V7) <=> (((V7 = lit_int_0)) | dt_integer(V7))))).
tff(ax_5, axiom, (![X8 : obj, Y9 : obj, Z22 : obj] : ((named(X8) & named(Y9) & ((?[Y10 : obj] : (p_s(Y10, X8) & (?[Y11 : obj] : ($false & p_r(i_b, Y11))))) & (![Y12 : obj, Y13 : obj] : ((p_s(Y12, X8) & (?[Y14 : obj] : ($false & p_r(i_b, Y14))) & p_s(Y13, X8) & (?[Y15 : obj] : ($false & p_r(i_b, Y15)))) => ((Y12 = Y13))))) & ((?[Y16 : obj] : (p_s(Y16, Y9) & (?[Y17 : obj] : ($false & p_r(i_b, Y17))))) & (![Y18 : obj, Y19 : obj] : ((p_s(Y18, Y9) & (?[Y20 : obj] : ($false & p_r(i_b, Y20))) & p_s(Y19, Y9) & (?[Y21 : obj] : ($false & p_r(i_b, Y21)))) => ((Y18 = Y19))))) & named(Z22) & p_s(Z22, X8) & p_s(Z22, Y9)) => (X8 = Y9)))).
tff(ax_6, axiom, (![X23 : obj, Y24 : obj, Z37 : obj, W38 : dat] : ((named(X23) & named(Y24) & ((?[Y25 : obj] : (p_r(X23, Y25) & (![Y26 : obj] : (p_s(Y25, Y26) => p_s(Y26, Y26))))) & (![Y27 : obj, Y28 : obj] : ((p_r(X23, Y27) & (![Y29 : obj] : (p_s(Y27, Y29) => p_s(Y29, Y29))) & p_r(X23, Y28) & (![Y30 : obj] : (p_s(Y28, Y30) => p_s(Y30, Y30)))) => ((Y27 = Y28))))) & ((?[Y31 : obj] : (p_r(Y24, Y31) & (![Y32 : obj] : (p_s(Y31, Y32) => p_s(Y32, Y32))))) & (![Y33 : obj, Y34 : obj] : ((p_r(Y24, Y33) & (![Y35 : obj] : (p_s(Y33, Y35) => p_s(Y35, Y35))) & p_r(Y24, Y34) & (![Y36 : obj] : (p_s(Y34, Y36) => p_s(Y36, Y36)))) => ((Y33 = Y34))))) & named(Z37) & p_r(X23, Z37) & p_r(Y24, Z37) & dp_d(X23, W38) & dp_d(Y24, W38)) => (X23 = Y24)))).
