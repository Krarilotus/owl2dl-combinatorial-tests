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
tff(ax_1, axiom, (![X1 : obj] : ~(p_s(X1, X1)))).
tff(ax_2, axiom, (![X2 : obj, Y3 : obj, Z24 : obj, W25 : dat] : ((named(X2) & named(Y3) & ((?[Y4 : obj, Y5 : obj] : (p_r(Y4, X2) & ($true & (![Y6 : obj] : ~(p_r(Y6, Y4) & p_s(i_b, Y6)))) & p_r(Y5, X2) & ($true & (![Y7 : obj] : ~(p_r(Y7, Y5) & p_s(i_b, Y7)))) & (Y4 != Y5))) & (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_r(Y8, X2) & ($true & (![Y11 : obj] : ~(p_r(Y11, Y8) & p_s(i_b, Y11)))) & p_r(Y9, X2) & ($true & (![Y12 : obj] : ~(p_r(Y12, Y9) & p_s(i_b, Y12)))) & p_r(Y10, X2) & ($true & (![Y13 : obj] : ~(p_r(Y13, Y10) & p_s(i_b, Y13))))) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10))))) & ((?[Y14 : obj, Y15 : obj] : (p_r(Y14, Y3) & ($true & (![Y16 : obj] : ~(p_r(Y16, Y14) & p_s(i_b, Y16)))) & p_r(Y15, Y3) & ($true & (![Y17 : obj] : ~(p_r(Y17, Y15) & p_s(i_b, Y17)))) & (Y14 != Y15))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(Y18, Y3) & ($true & (![Y21 : obj] : ~(p_r(Y21, Y18) & p_s(i_b, Y21)))) & p_r(Y19, Y3) & ($true & (![Y22 : obj] : ~(p_r(Y22, Y19) & p_s(i_b, Y22)))) & p_r(Y20, Y3) & ($true & (![Y23 : obj] : ~(p_r(Y23, Y20) & p_s(i_b, Y23))))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) & named(Z24) & $true & $true & dp_d(X2, W25) & dp_d(Y3, W25)) => (X2 = Y3)))).
tff(ax_3, axiom, (![X26 : obj, Y27 : obj, Z64 : obj, W65 : dat] : ((named(X26) & named(Y27) & ((?[Y28 : obj] : (p_s(X26, Y28) & ((?[V29 : dat, V30 : dat] : ($false & ((V29 = lit_int_0)) & $false & ((V30 = lit_int_0)) & (V29 != V30))) & (![V31 : dat, V32 : dat, V33 : dat] : (($false & ((V31 = lit_int_0)) & $false & ((V32 = lit_int_0)) & $false & ((V33 = lit_int_0))) => ((V31 = V32) | (V31 = V33) | (V32 = V33))))))) & (![Y34 : obj, Y35 : obj] : ((p_s(X26, Y34) & ((?[V36 : dat, V37 : dat] : ($false & ((V36 = lit_int_0)) & $false & ((V37 = lit_int_0)) & (V36 != V37))) & (![V38 : dat, V39 : dat, V40 : dat] : (($false & ((V38 = lit_int_0)) & $false & ((V39 = lit_int_0)) & $false & ((V40 = lit_int_0))) => ((V38 = V39) | (V38 = V40) | (V39 = V40))))) & p_s(X26, Y35) & ((?[V41 : dat, V42 : dat] : ($false & ((V41 = lit_int_0)) & $false & ((V42 = lit_int_0)) & (V41 != V42))) & (![V43 : dat, V44 : dat, V45 : dat] : (($false & ((V43 = lit_int_0)) & $false & ((V44 = lit_int_0)) & $false & ((V45 = lit_int_0))) => ((V43 = V44) | (V43 = V45) | (V44 = V45)))))) => ((Y34 = Y35))))) & ((?[Y46 : obj] : (p_s(Y27, Y46) & ((?[V47 : dat, V48 : dat] : ($false & ((V47 = lit_int_0)) & $false & ((V48 = lit_int_0)) & (V47 != V48))) & (![V49 : dat, V50 : dat, V51 : dat] : (($false & ((V49 = lit_int_0)) & $false & ((V50 = lit_int_0)) & $false & ((V51 = lit_int_0))) => ((V49 = V50) | (V49 = V51) | (V50 = V51))))))) & (![Y52 : obj, Y53 : obj] : ((p_s(Y27, Y52) & ((?[V54 : dat, V55 : dat] : ($false & ((V54 = lit_int_0)) & $false & ((V55 = lit_int_0)) & (V54 != V55))) & (![V56 : dat, V57 : dat, V58 : dat] : (($false & ((V56 = lit_int_0)) & $false & ((V57 = lit_int_0)) & $false & ((V58 = lit_int_0))) => ((V56 = V57) | (V56 = V58) | (V57 = V58))))) & p_s(Y27, Y53) & ((?[V59 : dat, V60 : dat] : ($false & ((V59 = lit_int_0)) & $false & ((V60 = lit_int_0)) & (V59 != V60))) & (![V61 : dat, V62 : dat, V63 : dat] : (($false & ((V61 = lit_int_0)) & $false & ((V62 = lit_int_0)) & $false & ((V63 = lit_int_0))) => ((V61 = V62) | (V61 = V63) | (V62 = V63)))))) => ((Y52 = Y53))))) & named(Z64) & p_s(X26, Z64) & p_s(Y27, Z64) & dp_d(X26, W65) & dp_d(Y27, W65)) => (X26 = Y27)))).
tff(ax_4, axiom, ~(dp_d(i_b, lit_int_0))).
tff(ax_5, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
