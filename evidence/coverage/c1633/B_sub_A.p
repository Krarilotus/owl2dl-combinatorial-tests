% Question: B_sub_A
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) <=> p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(X3, Y4) => ((?[Y5 : obj] : (p_r(Y5, Y4) & (![V6 : dat, V7 : dat, V8 : dat] : (($false & (dt_integer(V6) & dt_int_le0(V6)) & $false & (dt_integer(V7) & dt_int_le0(V7)) & $false & (dt_integer(V8) & dt_int_le0(V8))) => ((V6 = V7) | (V6 = V8) | (V7 = V8)))))) & (![Y9 : obj, Y10 : obj] : ((p_r(Y9, Y4) & (![V11 : dat, V12 : dat, V13 : dat] : (($false & (dt_integer(V11) & dt_int_le0(V11)) & $false & (dt_integer(V12) & dt_int_le0(V12)) & $false & (dt_integer(V13) & dt_int_le0(V13))) => ((V11 = V12) | (V11 = V13) | (V12 = V13)))) & p_r(Y10, Y4) & (![V14 : dat, V15 : dat, V16 : dat] : (($false & (dt_integer(V14) & dt_int_le0(V14)) & $false & (dt_integer(V15) & dt_int_le0(V15)) & $false & (dt_integer(V16) & dt_int_le0(V16))) => ((V14 = V15) | (V14 = V16) | (V15 = V16))))) => ((Y9 = Y10)))))))).
tff(ax_3, axiom, (![X17 : obj, Y18 : obj] : ($false => (?[Y19 : obj] : (p_r(Y18, Y19) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y19, Y20) & p_s(Y20, i_a) & p_r(Y19, Y21) & p_s(Y21, i_a) & p_r(Y19, Y22) & p_s(Y22, i_a)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))))))).
tff(ax_4, axiom, (![X23 : obj, Y24 : obj] : (p_s(Y24, X23) => ((?[Y25 : obj] : (p_s(Y24, Y25) & (![Y26 : obj] : ($true => $false)))) & (![Y27 : obj, Y28 : obj] : ((p_s(Y24, Y27) & (![Y29 : obj] : ($true => $false)) & p_s(Y24, Y28) & (![Y30 : obj] : ($true => $false))) => ((Y27 = Y28)))))))).
tff(ax_5, axiom, (![X31 : obj, V32 : dat] : ($false => $true))).
tff(ax_6, axiom, (![X33 : obj, V34 : dat, V35 : dat] : ((dp_d(X33, V34) & dp_d(X33, V35)) => (V34 = V35)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
