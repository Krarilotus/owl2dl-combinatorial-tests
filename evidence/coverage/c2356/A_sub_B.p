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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => (?[Y3 : obj, Y4 : obj] : (p_r(Y3, X1) & ((?[V5 : dat, V6 : dat] : ($false & $true & $false & $true & (V5 != V6))) & (![V7 : dat, V8 : dat, V9 : dat] : (($false & $true & $false & $true & $false & $true) => ((V7 = V8) | (V7 = V9) | (V8 = V9))))) & p_r(Y4, X1) & ((?[V10 : dat, V11 : dat] : ($false & $true & $false & $true & (V10 != V11))) & (![V12 : dat, V13 : dat, V14 : dat] : (($false & $true & $false & $true & $false & $true) => ((V12 = V13) | (V12 = V14) | (V13 = V14))))) & (Y3 != Y4)))))).
tff(ax_2, axiom, (![X15 : obj, Y16 : obj] : (p_r(X15, Y16) => p_r(Y16, X15)))).
tff(ax_3, axiom, (![X17 : obj, Y18 : obj] : (p_s(X17, Y18) => ~(p_s(Y18, X17))))).
tff(ax_4, axiom, (![X19 : obj, Y20 : obj, Z33 : obj] : ((named(X19) & named(Y20) & (?[Y21 : obj] : (p_s(Y21, X19) & ((?[Y22 : obj, Y23 : obj] : (p_s(Y21, Y22) & ((Y22 = i_b)) & p_s(Y21, Y23) & ((Y23 = i_b)) & (Y22 != Y23))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y21, Y24) & ((Y24 = i_b)) & p_s(Y21, Y25) & ((Y25 = i_b)) & p_s(Y21, Y26) & ((Y26 = i_b))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))))) & (?[Y27 : obj] : (p_s(Y27, Y20) & ((?[Y28 : obj, Y29 : obj] : (p_s(Y27, Y28) & ((Y28 = i_b)) & p_s(Y27, Y29) & ((Y29 = i_b)) & (Y28 != Y29))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y27, Y30) & ((Y30 = i_b)) & p_s(Y27, Y31) & ((Y31 = i_b)) & p_s(Y27, Y32) & ((Y32 = i_b))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))))) & named(Z33) & p_s(Z33, X19) & p_s(Z33, Y20)) => (X19 = Y20)))).
tff(ax_5, axiom, (![X34 : obj, Y35 : obj, Z36 : obj, W37 : dat] : ((named(X34) & named(Y35) & $true & $true & named(Z36) & p_s(Z36, X34) & p_s(Z36, Y35) & dp_d(X34, W37) & dp_d(Y35, W37)) => (X34 = Y35)))).
tff(ax_6, axiom, ~(dp_d(i_a, lit_int_1))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
