% Question: consistency
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (((?[V2 : dat, V3 : dat] : ($false & dt_def_dt(V2) & $false & dt_def_dt(V3) & (V2 != V3))) & (![V4 : dat, V5 : dat, V6 : dat] : (($false & dt_def_dt(V4) & $false & dt_def_dt(V5) & $false & dt_def_dt(V6)) => ((V4 = V5) | (V4 = V6) | (V5 = V6))))) | $true)))).
tff(ax_2, axiom, (![X7 : obj] : ~(((?[V8 : dat, V9 : dat] : ($false & dt_def_dt(V8) & $false & dt_def_dt(V9) & (V8 != V9))) & (![V10 : dat, V11 : dat, V12 : dat] : (($false & dt_def_dt(V10) & $false & dt_def_dt(V11) & $false & dt_def_dt(V12)) => ((V10 = V11) | (V10 = V12) | (V11 = V12))))) & $true))).
tff(ax_3, axiom, (![X13 : obj, Y14 : obj] : ($false => (![Y15 : obj] : (p_r(Y15, X13) => (![Y16 : obj] : ~(p_s(Y15, Y16) & $false))))))).
tff(ax_4, axiom, (![X17 : obj, Y18 : obj] : ($false => (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(Y19, X17) & (![Y22 : obj, Y23 : obj] : ((p_s(Y19, Y22) & $false & p_s(Y19, Y23) & $false) => ((Y22 = Y23)))) & p_s(Y20, X17) & (![Y24 : obj, Y25 : obj] : ((p_s(Y20, Y24) & $false & p_s(Y20, Y25) & $false) => ((Y24 = Y25)))) & p_s(Y21, X17) & (![Y26 : obj, Y27 : obj] : ((p_s(Y21, Y26) & $false & p_s(Y21, Y27) & $false) => ((Y26 = Y27))))) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21))))))).
tff(ax_5, axiom, (![X28 : obj, Y29 : obj] : ($true => ($false | p_r(Y29, i_a))))).
tff(ax_6, axiom, (![V30 : dat] : (dt_def_dt(V30) <=> (((V30 = lit_int_0) | (V30 = lit_int_1)) | ((V30 = lit_int_1)))))).
tff(ax_7, axiom, ~($true)).
