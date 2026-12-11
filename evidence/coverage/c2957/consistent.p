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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => ((?[Y3 : obj] : (p_s(Y3, Y2) & (![V4 : dat] : ($false => ((V4 = lit_int_1)))))) & (![Y5 : obj, Y6 : obj] : ((p_s(Y5, Y2) & (![V7 : dat] : ($false => ((V7 = lit_int_1)))) & p_s(Y6, Y2) & (![V8 : dat] : ($false => ((V8 = lit_int_1))))) => ((Y5 = Y6)))))))).
tff(ax_2, axiom, (![X9 : obj, Y10 : obj, Z19 : obj, W20 : dat] : ((named(X9) & named(Y10) & (![Y11 : obj, Y12 : obj] : ((p_s(X9, Y11) & (![Y13 : obj] : ($false => ((Y13 = i_b)))) & p_s(X9, Y12) & (![Y14 : obj] : ($false => ((Y14 = i_b))))) => ((Y11 = Y12)))) & (![Y15 : obj, Y16 : obj] : ((p_s(Y10, Y15) & (![Y17 : obj] : ($false => ((Y17 = i_b)))) & p_s(Y10, Y16) & (![Y18 : obj] : ($false => ((Y18 = i_b))))) => ((Y15 = Y16)))) & named(Z19) & $true & $true & dp_d(X9, W20) & dp_d(Y10, W20)) => (X9 = Y10)))).
tff(ax_3, axiom, (![X21 : obj, Y22 : obj, Z35 : obj] : ((named(X21) & named(Y22) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, X21) & (?[Y26 : obj] : (p_s(Y23, Y26) & p_r(Y26, i_a))) & p_s(Y24, X21) & (?[Y27 : obj] : (p_s(Y24, Y27) & p_r(Y27, i_a))) & p_s(Y25, X21) & (?[Y28 : obj] : (p_s(Y25, Y28) & p_r(Y28, i_a)))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y29, Y22) & (?[Y32 : obj] : (p_s(Y29, Y32) & p_r(Y32, i_a))) & p_s(Y30, Y22) & (?[Y33 : obj] : (p_s(Y30, Y33) & p_r(Y33, i_a))) & p_s(Y31, Y22) & (?[Y34 : obj] : (p_s(Y31, Y34) & p_r(Y34, i_a)))) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))) & named(Z35) & p_s(X21, Z35) & p_s(Y22, Z35)) => (X21 = Y22)))).
tff(ax_4, axiom, (![X36 : obj, Y37 : obj, Z38 : obj] : ((named(X36) & named(Y37) & $true & $true & named(Z38) & p_r(Z38, X36) & p_r(Z38, Y37)) => (X36 = Y37)))).
tff(ax_5, axiom, ($false | p_r(i_a, i_a))).
tff(ax_6, axiom, $false).
