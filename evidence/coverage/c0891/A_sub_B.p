% Question: A_sub_B
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => (p_s(X1, X1) | $false)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($false => (![Y5 : obj, Y6 : obj, Y7 : obj] : ((p_s(Y4, Y5) & ($true & (![V8 : dat] : ~($false & dt_integer(V8)))) & p_s(Y4, Y6) & ($true & (![V9 : dat] : ~($false & dt_integer(V9)))) & p_s(Y4, Y7) & ($true & (![V10 : dat] : ~($false & dt_integer(V10))))) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7))))))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj, Y13 : obj] : ((p_s(X11, Y12) & p_s(X11, Y13)) => (Y12 = Y13)))).
tff(ax_4, axiom, (![X14 : obj, Y15 : obj] : ($true => $true))).
tff(ax_5, axiom, (![X16 : obj, Y17 : obj, Z26 : obj] : ((named(X16) & named(Y17) & ($true & (![Y18 : obj] : ~(p_r(X16, Y18) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(Y18, Y19) & p_s(i_b, Y19) & p_s(Y18, Y20) & p_s(i_b, Y20) & p_s(Y18, Y21) & p_s(i_b, Y21)) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21))))))) & ($true & (![Y22 : obj] : ~(p_r(Y17, Y22) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y22, Y23) & p_s(i_b, Y23) & p_s(Y22, Y24) & p_s(i_b, Y24) & p_s(Y22, Y25) & p_s(i_b, Y25)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))))) & named(Z26) & p_r(X16, Z26) & p_r(Y17, Z26)) => (X16 = Y17)))).
tff(ax_6, axiom, (![X27 : obj, Y28 : obj, Z59 : obj] : ((named(X27) & named(Y28) & ((?[Y29 : obj, Y30 : obj] : (p_r(Y29, X27) & (?[V31 : dat, V32 : dat] : ($false & ((V31 = lit_int_1)) & $false & ((V32 = lit_int_1)) & (V31 != V32))) & p_r(Y30, X27) & (?[V33 : dat, V34 : dat] : ($false & ((V33 = lit_int_1)) & $false & ((V34 = lit_int_1)) & (V33 != V34))) & (Y29 != Y30))) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_r(Y35, X27) & (?[V38 : dat, V39 : dat] : ($false & ((V38 = lit_int_1)) & $false & ((V39 = lit_int_1)) & (V38 != V39))) & p_r(Y36, X27) & (?[V40 : dat, V41 : dat] : ($false & ((V40 = lit_int_1)) & $false & ((V41 = lit_int_1)) & (V40 != V41))) & p_r(Y37, X27) & (?[V42 : dat, V43 : dat] : ($false & ((V42 = lit_int_1)) & $false & ((V43 = lit_int_1)) & (V42 != V43)))) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) & ((?[Y44 : obj, Y45 : obj] : (p_r(Y44, Y28) & (?[V46 : dat, V47 : dat] : ($false & ((V46 = lit_int_1)) & $false & ((V47 = lit_int_1)) & (V46 != V47))) & p_r(Y45, Y28) & (?[V48 : dat, V49 : dat] : ($false & ((V48 = lit_int_1)) & $false & ((V49 = lit_int_1)) & (V48 != V49))) & (Y44 != Y45))) & (![Y50 : obj, Y51 : obj, Y52 : obj] : ((p_r(Y50, Y28) & (?[V53 : dat, V54 : dat] : ($false & ((V53 = lit_int_1)) & $false & ((V54 = lit_int_1)) & (V53 != V54))) & p_r(Y51, Y28) & (?[V55 : dat, V56 : dat] : ($false & ((V55 = lit_int_1)) & $false & ((V56 = lit_int_1)) & (V55 != V56))) & p_r(Y52, Y28) & (?[V57 : dat, V58 : dat] : ($false & ((V57 = lit_int_1)) & $false & ((V58 = lit_int_1)) & (V57 != V58)))) => ((Y50 = Y51) | (Y50 = Y52) | (Y51 = Y52))))) & named(Z59) & p_r(Z59, X27) & p_r(Z59, Y28)) => (X27 = Y28)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
