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
tff(ax_1, axiom, (![X1 : obj] : ($false => ((?[V2 : dat, V3 : dat] : (dp_d(X1, V2) & (dt_integer(V2) & dt_int_le0(V2)) & dp_d(X1, V3) & (dt_integer(V3) & dt_int_le0(V3)) & (V2 != V3))) & (![V4 : dat, V5 : dat, V6 : dat] : ((dp_d(X1, V4) & (dt_integer(V4) & dt_int_le0(V4)) & dp_d(X1, V5) & (dt_integer(V5) & dt_int_le0(V5)) & dp_d(X1, V6) & (dt_integer(V6) & dt_int_le0(V6))) => ((V4 = V5) | (V4 = V6) | (V5 = V6)))))))).
tff(ax_2, axiom, (![X7 : obj] : (p_r(X7, X7) <=> (![Y8 : obj, Y9 : obj, Y10 : obj] : ((p_s(X7, Y8) & $false & p_s(X7, Y9) & $false & p_s(X7, Y10) & $false) => ((Y8 = Y9) | (Y8 = Y10) | (Y9 = Y10))))))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj] : ~(p_r(X11, Y12) & p_s(X11, Y12)))).
tff(ax_4, axiom, (![X13 : obj, V14 : dat] : (dp_d(X13, V14) <=> $false))).
tff(ax_5, axiom, (![X15 : obj, Y16 : obj, Z47 : obj, W48 : dat] : ((named(X15) & named(Y16) & ((?[Y17 : obj, Y18 : obj] : (p_s(X15, Y17) & (![V19 : dat, V20 : dat] : (($false & dt_integer(V19) & $false & dt_integer(V20)) => ((V19 = V20)))) & p_s(X15, Y18) & (![V21 : dat, V22 : dat] : (($false & dt_integer(V21) & $false & dt_integer(V22)) => ((V21 = V22)))) & (Y17 != Y18))) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(X15, Y23) & (![V26 : dat, V27 : dat] : (($false & dt_integer(V26) & $false & dt_integer(V27)) => ((V26 = V27)))) & p_s(X15, Y24) & (![V28 : dat, V29 : dat] : (($false & dt_integer(V28) & $false & dt_integer(V29)) => ((V28 = V29)))) & p_s(X15, Y25) & (![V30 : dat, V31 : dat] : (($false & dt_integer(V30) & $false & dt_integer(V31)) => ((V30 = V31))))) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) & ((?[Y32 : obj, Y33 : obj] : (p_s(Y16, Y32) & (![V34 : dat, V35 : dat] : (($false & dt_integer(V34) & $false & dt_integer(V35)) => ((V34 = V35)))) & p_s(Y16, Y33) & (![V36 : dat, V37 : dat] : (($false & dt_integer(V36) & $false & dt_integer(V37)) => ((V36 = V37)))) & (Y32 != Y33))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_s(Y16, Y38) & (![V41 : dat, V42 : dat] : (($false & dt_integer(V41) & $false & dt_integer(V42)) => ((V41 = V42)))) & p_s(Y16, Y39) & (![V43 : dat, V44 : dat] : (($false & dt_integer(V43) & $false & dt_integer(V44)) => ((V43 = V44)))) & p_s(Y16, Y40) & (![V45 : dat, V46 : dat] : (($false & dt_integer(V45) & $false & dt_integer(V46)) => ((V45 = V46))))) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))) & named(Z47) & p_s(Z47, X15) & p_s(Z47, Y16) & dp_d(X15, W48) & dp_d(Y16, W48)) => (X15 = Y16)))).
tff(ax_6, axiom, ~(p_r(i_b, i_a))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
