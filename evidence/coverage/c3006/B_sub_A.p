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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, Y3 : obj] : ((p_s(X1, Y3) & p_s(X2, Y3)) => (X1 = X2)))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(Y5, X4) => ~(p_s(X4, Y5))))).
tff(ax_3, axiom, (![X6 : obj, Y7 : obj, Z20 : obj] : ((named(X6) & named(Y7) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_r(Y8, X6) & (![Y11 : obj] : ($false => ((Y11 = i_b)))) & p_r(Y9, X6) & (![Y12 : obj] : ($false => ((Y12 = i_b)))) & p_r(Y10, X6) & (![Y13 : obj] : ($false => ((Y13 = i_b))))) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10)))) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_r(Y14, Y7) & (![Y17 : obj] : ($false => ((Y17 = i_b)))) & p_r(Y15, Y7) & (![Y18 : obj] : ($false => ((Y18 = i_b)))) & p_r(Y16, Y7) & (![Y19 : obj] : ($false => ((Y19 = i_b))))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16)))) & named(Z20) & p_r(Z20, X6) & p_r(Z20, Y7)) => (X6 = Y7)))).
tff(ax_4, axiom, (![X21 : obj, Y22 : obj, Z35 : obj, W36 : dat] : ((named(X21) & named(Y22) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(X21, Y23) & (![V26 : dat] : (dp_d(Y23, V26) => dt_string(V26))) & p_r(X21, Y24) & (![V27 : dat] : (dp_d(Y24, V27) => dt_string(V27))) & p_r(X21, Y25) & (![V28 : dat] : (dp_d(Y25, V28) => dt_string(V28)))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y22, Y29) & (![V32 : dat] : (dp_d(Y29, V32) => dt_string(V32))) & p_r(Y22, Y30) & (![V33 : dat] : (dp_d(Y30, V33) => dt_string(V33))) & p_r(Y22, Y31) & (![V34 : dat] : (dp_d(Y31, V34) => dt_string(V34)))) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))) & named(Z35) & p_r(Z35, X21) & p_r(Z35, Y22) & dp_d(X21, W36) & dp_d(Y22, W36)) => (X21 = Y22)))).
tff(ax_5, axiom, (![X37 : obj, Y38 : obj, Z47 : obj, W48 : dat] : ((named(X37) & named(Y38) & (?[Y39 : obj] : (p_s(X37, Y39) & (![V40 : dat, V41 : dat, V42 : dat] : (($false & ((V40 = lit_int_0) | (V40 = lit_int_1)) & $false & ((V41 = lit_int_0) | (V41 = lit_int_1)) & $false & ((V42 = lit_int_0) | (V42 = lit_int_1))) => ((V40 = V41) | (V40 = V42) | (V41 = V42)))))) & (?[Y43 : obj] : (p_s(Y38, Y43) & (![V44 : dat, V45 : dat, V46 : dat] : (($false & ((V44 = lit_int_0) | (V44 = lit_int_1)) & $false & ((V45 = lit_int_0) | (V45 = lit_int_1)) & $false & ((V46 = lit_int_0) | (V46 = lit_int_1))) => ((V44 = V45) | (V44 = V46) | (V45 = V46)))))) & named(Z47) & p_s(Z47, X37) & p_s(Z47, Y38) & dp_d(X37, W48) & dp_d(Y38, W48)) => (X37 = Y38)))).
tff(ax_6, axiom, ~(dp_d(i_b, lit_int_1))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
