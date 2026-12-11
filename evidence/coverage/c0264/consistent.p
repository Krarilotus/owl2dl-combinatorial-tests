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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_s(X1, Y2) & p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj] : p_s(X3, X3))).
tff(ax_3, axiom, (![X4 : obj, Y5 : obj] : (p_s(X4, Y5) => ~(p_s(Y5, X4))))).
tff(ax_4, axiom, (![X6 : obj, Y7 : obj, W20 : dat] : ((named(X6) & named(Y7) & ((?[Y8 : obj] : (p_s(Y8, X6) & (?[Y9 : obj] : ($false & p_r(Y9, Y9))))) & (![Y10 : obj, Y11 : obj] : ((p_s(Y10, X6) & (?[Y12 : obj] : ($false & p_r(Y12, Y12))) & p_s(Y11, X6) & (?[Y13 : obj] : ($false & p_r(Y13, Y13)))) => ((Y10 = Y11))))) & ((?[Y14 : obj] : (p_s(Y14, Y7) & (?[Y15 : obj] : ($false & p_r(Y15, Y15))))) & (![Y16 : obj, Y17 : obj] : ((p_s(Y16, Y7) & (?[Y18 : obj] : ($false & p_r(Y18, Y18))) & p_s(Y17, Y7) & (?[Y19 : obj] : ($false & p_r(Y19, Y19)))) => ((Y16 = Y17))))) & dp_d(X6, W20) & dp_d(Y7, W20)) => (X6 = Y7)))).
tff(ax_5, axiom, (![X21 : obj, Y22 : obj, Z31 : obj, W32 : dat] : ((named(X21) & named(Y22) & (![Y23 : obj] : ($false => ((?[Y24 : obj] : (p_s(Y23, Y24) & p_s(Y24, Y24))) & (![Y25 : obj, Y26 : obj] : ((p_s(Y23, Y25) & p_s(Y25, Y25) & p_s(Y23, Y26) & p_s(Y26, Y26)) => ((Y25 = Y26))))))) & (![Y27 : obj] : ($false => ((?[Y28 : obj] : (p_s(Y27, Y28) & p_s(Y28, Y28))) & (![Y29 : obj, Y30 : obj] : ((p_s(Y27, Y29) & p_s(Y29, Y29) & p_s(Y27, Y30) & p_s(Y30, Y30)) => ((Y29 = Y30))))))) & named(Z31) & p_s(Z31, X21) & p_s(Z31, Y22) & dp_d(X21, W32) & dp_d(Y22, W32)) => (X21 = Y22)))).
tff(ax_6, axiom, (?[Y33 : obj] : (p_r(Y33, i_a) & ((?[Y34 : obj, Y35 : obj] : (p_r(Y33, Y34) & $true & p_r(Y33, Y35) & $true & (Y34 != Y35))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(Y33, Y36) & $true & p_r(Y33, Y37) & $true & p_r(Y33, Y38) & $true) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))))))).
