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
tff(ax_1, axiom, (![X1 : obj] : (((?[V2 : dat, V3 : dat] : ($false & dt_string(V2) & $false & dt_string(V3) & (V2 != V3))) & (![V4 : dat, V5 : dat, V6 : dat] : (($false & dt_string(V4) & $false & dt_string(V5) & $false & dt_string(V6)) => ((V4 = V5) | (V4 = V6) | (V5 = V6))))) <=> $true))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj, Y9 : obj] : ((p_r(Y8, X7) & p_r(Y9, X7)) => (Y8 = Y9)))).
tff(ax_3, axiom, (![X10 : obj, Y11 : obj, Z12 : obj] : (($false & $false) => $false))).
tff(ax_4, axiom, (![X13 : obj, Y14 : obj, Z19 : obj, W20 : dat] : ((named(X13) & named(Y14) & (?[Y15 : obj] : (p_r(Y15, X13) & (![Y16 : obj] : (p_s(Y16, Y15) => ((Y16 = i_b)))))) & (?[Y17 : obj] : (p_r(Y17, Y14) & (![Y18 : obj] : (p_s(Y18, Y17) => ((Y18 = i_b)))))) & named(Z19) & p_s(Z19, X13) & p_s(Z19, Y14) & dp_d(X13, W20) & dp_d(Y14, W20)) => (X13 = Y14)))).
tff(ax_5, axiom, (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(Y21, i_b) & (?[Y24 : obj, Y25 : obj] : (p_s(Y24, Y21) & ((Y24 = i_b)) & p_s(Y25, Y21) & ((Y25 = i_b)) & (Y24 != Y25))) & p_r(Y22, i_b) & (?[Y26 : obj, Y27 : obj] : (p_s(Y26, Y22) & ((Y26 = i_b)) & p_s(Y27, Y22) & ((Y27 = i_b)) & (Y26 != Y27))) & p_r(Y23, i_b) & (?[Y28 : obj, Y29 : obj] : (p_s(Y28, Y23) & ((Y28 = i_b)) & p_s(Y29, Y23) & ((Y29 = i_b)) & (Y28 != Y29)))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))).
tff(ax_6, axiom, (?[Y30 : obj] : (p_s(i_a, Y30) & (?[Y31 : obj] : (p_s(Y30, Y31) & $true))))).
