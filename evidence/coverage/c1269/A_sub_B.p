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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) <=> p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => ((?[Y5 : obj] : (p_s(Y5, Y4) & ($true & (![Y6 : obj] : ~(p_r(Y6, Y5) & $true))))) & (![Y7 : obj, Y8 : obj] : ((p_s(Y7, Y4) & ($true & (![Y9 : obj] : ~(p_r(Y9, Y7) & $true))) & p_s(Y8, Y4) & ($true & (![Y10 : obj] : ~(p_r(Y10, Y8) & $true)))) => ((Y7 = Y8)))))))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj, Y13 : obj] : ((p_r(X11, Y12) & p_r(X11, Y13)) => (Y12 = Y13)))).
tff(ax_4, axiom, (![V14 : dat] : (dt_def_dt(V14) <=> $true))).
tff(ax_5, axiom, (![X15 : obj, Y16 : obj, Z19 : obj] : ((named(X15) & named(Y16) & (?[Y17 : obj] : (p_s(X15, Y17) & $true)) & (?[Y18 : obj] : (p_s(Y16, Y18) & $true)) & named(Z19) & $true & $true) => (X15 = Y16)))).
tff(ax_6, axiom, (![X20 : obj, Y21 : obj, Z46 : obj, W47 : dat] : ((named(X20) & named(Y21) & (?[Y22 : obj, Y23 : obj] : (p_s(Y22, X20) & ((?[V24 : dat, V25 : dat] : ($false & ((V24 = lit_int_0) | (V24 = lit_int_1)) & $false & ((V25 = lit_int_0) | (V25 = lit_int_1)) & (V24 != V25))) & (![V26 : dat, V27 : dat, V28 : dat] : (($false & ((V26 = lit_int_0) | (V26 = lit_int_1)) & $false & ((V27 = lit_int_0) | (V27 = lit_int_1)) & $false & ((V28 = lit_int_0) | (V28 = lit_int_1))) => ((V26 = V27) | (V26 = V28) | (V27 = V28))))) & p_s(Y23, X20) & ((?[V29 : dat, V30 : dat] : ($false & ((V29 = lit_int_0) | (V29 = lit_int_1)) & $false & ((V30 = lit_int_0) | (V30 = lit_int_1)) & (V29 != V30))) & (![V31 : dat, V32 : dat, V33 : dat] : (($false & ((V31 = lit_int_0) | (V31 = lit_int_1)) & $false & ((V32 = lit_int_0) | (V32 = lit_int_1)) & $false & ((V33 = lit_int_0) | (V33 = lit_int_1))) => ((V31 = V32) | (V31 = V33) | (V32 = V33))))) & (Y22 != Y23))) & (?[Y34 : obj, Y35 : obj] : (p_s(Y34, Y21) & ((?[V36 : dat, V37 : dat] : ($false & ((V36 = lit_int_0) | (V36 = lit_int_1)) & $false & ((V37 = lit_int_0) | (V37 = lit_int_1)) & (V36 != V37))) & (![V38 : dat, V39 : dat, V40 : dat] : (($false & ((V38 = lit_int_0) | (V38 = lit_int_1)) & $false & ((V39 = lit_int_0) | (V39 = lit_int_1)) & $false & ((V40 = lit_int_0) | (V40 = lit_int_1))) => ((V38 = V39) | (V38 = V40) | (V39 = V40))))) & p_s(Y35, Y21) & ((?[V41 : dat, V42 : dat] : ($false & ((V41 = lit_int_0) | (V41 = lit_int_1)) & $false & ((V42 = lit_int_0) | (V42 = lit_int_1)) & (V41 != V42))) & (![V43 : dat, V44 : dat, V45 : dat] : (($false & ((V43 = lit_int_0) | (V43 = lit_int_1)) & $false & ((V44 = lit_int_0) | (V44 = lit_int_1)) & $false & ((V45 = lit_int_0) | (V45 = lit_int_1))) => ((V43 = V44) | (V43 = V45) | (V44 = V45))))) & (Y34 != Y35))) & named(Z46) & p_r(Z46, X20) & p_r(Z46, Y21) & dp_d(X20, W47) & dp_d(Y21, W47)) => (X20 = Y21)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
