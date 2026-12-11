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
tff(ax_1, axiom, (![X1 : obj] : (p_s(X1, X1) => ((?[V2 : dat, V3 : dat] : (dp_d(X1, V2) & $true & dp_d(X1, V3) & $true & (V2 != V3))) & (![V4 : dat, V5 : dat, V6 : dat] : ((dp_d(X1, V4) & $true & dp_d(X1, V5) & $true & dp_d(X1, V6) & $true) => ((V4 = V5) | (V4 = V6) | (V5 = V6)))))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj] : ($true => ((?[Y9 : obj, Y10 : obj] : (p_s(Y9, X7) & (![Y11 : obj] : ($true => p_r(i_a, Y11))) & p_s(Y10, X7) & (![Y12 : obj] : ($true => p_r(i_a, Y12))) & (Y9 != Y10))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y13, X7) & (![Y16 : obj] : ($true => p_r(i_a, Y16))) & p_s(Y14, X7) & (![Y17 : obj] : ($true => p_r(i_a, Y17))) & p_s(Y15, X7) & (![Y18 : obj] : ($true => p_r(i_a, Y18)))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))))))).
tff(ax_3, axiom, (![X19 : obj, Y20 : obj] : ($true => ($true & (![Y21 : obj] : ~(p_r(Y20, Y21) & ((?[Y22 : obj, Y23 : obj] : (p_r(Y21, Y22) & p_r(Y22, i_b) & p_r(Y21, Y23) & p_r(Y23, i_b) & (Y22 != Y23))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y21, Y24) & p_r(Y24, i_b) & p_r(Y21, Y25) & p_r(Y25, i_b) & p_r(Y21, Y26) & p_r(Y26, i_b)) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))))))))).
tff(ax_4, axiom, (![X27 : obj, Y28 : obj] : (p_r(Y28, X27) => ~(p_r(X27, Y28))))).
tff(ax_5, axiom, (![X29 : obj, Y30 : obj, Z31 : obj] : (($false & $false) => $false))).
tff(ax_6, axiom, (![X32 : obj, Y33 : obj, Z46 : obj, W47 : dat] : ((named(X32) & named(Y33) & (?[Y34 : obj, Y35 : obj] : (p_s(X32, Y34) & (?[Y36 : obj, Y37 : obj] : (p_s(Y36, Y34) & $false & p_s(Y37, Y34) & $false & (Y36 != Y37))) & p_s(X32, Y35) & (?[Y38 : obj, Y39 : obj] : (p_s(Y38, Y35) & $false & p_s(Y39, Y35) & $false & (Y38 != Y39))) & (Y34 != Y35))) & (?[Y40 : obj, Y41 : obj] : (p_s(Y33, Y40) & (?[Y42 : obj, Y43 : obj] : (p_s(Y42, Y40) & $false & p_s(Y43, Y40) & $false & (Y42 != Y43))) & p_s(Y33, Y41) & (?[Y44 : obj, Y45 : obj] : (p_s(Y44, Y41) & $false & p_s(Y45, Y41) & $false & (Y44 != Y45))) & (Y40 != Y41))) & named(Z46) & p_s(X32, Z46) & p_s(Y33, Z46) & dp_d(X32, W47) & dp_d(Y33, W47)) => (X32 = Y33)))).
