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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => ($true & (![Y3 : obj] : ~(p_r(X1, Y3) & (![Y4 : obj] : ~(p_s(Y4, Y3) & p_r(i_b, Y4))))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_s(X5, Y6) => ~(p_s(Y6, X5))))).
tff(ax_3, axiom, (![X7 : obj, V8 : dat] : ($false => (((V8 = lit_int_1)) | dt_integer(V8))))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj, W23 : dat] : ((named(X9) & named(Y10) & ((?[Y11 : obj] : (p_s(X9, Y11) & ($true & (![Y12 : obj] : ~(p_s(Y11, Y12) & $true))))) & (![Y13 : obj, Y14 : obj] : ((p_s(X9, Y13) & ($true & (![Y15 : obj] : ~(p_s(Y13, Y15) & $true))) & p_s(X9, Y14) & ($true & (![Y16 : obj] : ~(p_s(Y14, Y16) & $true)))) => ((Y13 = Y14))))) & ((?[Y17 : obj] : (p_s(Y10, Y17) & ($true & (![Y18 : obj] : ~(p_s(Y17, Y18) & $true))))) & (![Y19 : obj, Y20 : obj] : ((p_s(Y10, Y19) & ($true & (![Y21 : obj] : ~(p_s(Y19, Y21) & $true))) & p_s(Y10, Y20) & ($true & (![Y22 : obj] : ~(p_s(Y20, Y22) & $true)))) => ((Y19 = Y20))))) & dp_d(X9, W23) & dp_d(Y10, W23)) => (X9 = Y10)))).
tff(ax_5, axiom, (![X24 : obj, Y25 : obj, W62 : dat] : ((named(X24) & named(Y25) & ((?[Y26 : obj] : (p_s(X24, Y26) & ((?[V27 : dat, V28 : dat] : ($false & dt_string(V27) & $false & dt_string(V28) & (V27 != V28))) & (![V29 : dat, V30 : dat, V31 : dat] : (($false & dt_string(V29) & $false & dt_string(V30) & $false & dt_string(V31)) => ((V29 = V30) | (V29 = V31) | (V30 = V31))))))) & (![Y32 : obj, Y33 : obj] : ((p_s(X24, Y32) & ((?[V34 : dat, V35 : dat] : ($false & dt_string(V34) & $false & dt_string(V35) & (V34 != V35))) & (![V36 : dat, V37 : dat, V38 : dat] : (($false & dt_string(V36) & $false & dt_string(V37) & $false & dt_string(V38)) => ((V36 = V37) | (V36 = V38) | (V37 = V38))))) & p_s(X24, Y33) & ((?[V39 : dat, V40 : dat] : ($false & dt_string(V39) & $false & dt_string(V40) & (V39 != V40))) & (![V41 : dat, V42 : dat, V43 : dat] : (($false & dt_string(V41) & $false & dt_string(V42) & $false & dt_string(V43)) => ((V41 = V42) | (V41 = V43) | (V42 = V43)))))) => ((Y32 = Y33))))) & ((?[Y44 : obj] : (p_s(Y25, Y44) & ((?[V45 : dat, V46 : dat] : ($false & dt_string(V45) & $false & dt_string(V46) & (V45 != V46))) & (![V47 : dat, V48 : dat, V49 : dat] : (($false & dt_string(V47) & $false & dt_string(V48) & $false & dt_string(V49)) => ((V47 = V48) | (V47 = V49) | (V48 = V49))))))) & (![Y50 : obj, Y51 : obj] : ((p_s(Y25, Y50) & ((?[V52 : dat, V53 : dat] : ($false & dt_string(V52) & $false & dt_string(V53) & (V52 != V53))) & (![V54 : dat, V55 : dat, V56 : dat] : (($false & dt_string(V54) & $false & dt_string(V55) & $false & dt_string(V56)) => ((V54 = V55) | (V54 = V56) | (V55 = V56))))) & p_s(Y25, Y51) & ((?[V57 : dat, V58 : dat] : ($false & dt_string(V57) & $false & dt_string(V58) & (V57 != V58))) & (![V59 : dat, V60 : dat, V61 : dat] : (($false & dt_string(V59) & $false & dt_string(V60) & $false & dt_string(V61)) => ((V59 = V60) | (V59 = V61) | (V60 = V61)))))) => ((Y50 = Y51))))) & dp_d(X24, W62) & dp_d(Y25, W62)) => (X24 = Y25)))).
tff(ax_6, axiom, ~(dp_d(i_b, lit_int_0))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
