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
tff(ax_1, axiom, (![X1 : obj] : (dp_d(X1, lit_int_1) => (![Y2 : obj] : (p_s(X1, Y2) => ((Y2 = i_a) | (Y2 = i_b))))))).
tff(ax_2, axiom, (![X3 : obj] : (((?[Y4 : obj, Y5 : obj] : (p_r(Y4, X3) & p_s(Y4, Y4) & p_r(Y5, X3) & p_s(Y5, Y5) & (Y4 != Y5))) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_r(Y6, X3) & p_s(Y6, Y6) & p_r(Y7, X3) & p_s(Y7, Y7) & p_r(Y8, X3) & p_s(Y8, Y8)) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8))))) <=> ((X3 = i_b))))).
tff(ax_3, axiom, (![X9 : obj] : ~(c_B(X9) & ((?[V10 : dat] : (dp_d(X9, V10) & (dt_integer(V10) & dt_int_le0(V10)))) & (![V11 : dat, V12 : dat] : ((dp_d(X9, V11) & (dt_integer(V11) & dt_int_le0(V11)) & dp_d(X9, V12) & (dt_integer(V12) & dt_int_le0(V12))) => ((V11 = V12)))))))).
tff(ax_4, axiom, (![X13 : obj, Y14 : obj] : (p_r(X13, Y14) <=> p_s(X13, Y14)))).
tff(ax_5, axiom, (![X15 : obj, V16 : dat] : (dp_d(X15, V16) <=> $false))).
tff(ax_6, axiom, (![X17 : obj, Y18 : obj, Z49 : obj, W50 : dat] : ((named(X17) & named(Y18) & ((?[Y19 : obj, Y20 : obj] : (p_r(X17, Y19) & (![Y21 : obj, Y22 : obj] : ((p_r(Y21, Y19) & $false & p_r(Y22, Y19) & $false) => ((Y21 = Y22)))) & p_r(X17, Y20) & (![Y23 : obj, Y24 : obj] : ((p_r(Y23, Y20) & $false & p_r(Y24, Y20) & $false) => ((Y23 = Y24)))) & (Y19 != Y20))) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(X17, Y25) & (![Y28 : obj, Y29 : obj] : ((p_r(Y28, Y25) & $false & p_r(Y29, Y25) & $false) => ((Y28 = Y29)))) & p_r(X17, Y26) & (![Y30 : obj, Y31 : obj] : ((p_r(Y30, Y26) & $false & p_r(Y31, Y26) & $false) => ((Y30 = Y31)))) & p_r(X17, Y27) & (![Y32 : obj, Y33 : obj] : ((p_r(Y32, Y27) & $false & p_r(Y33, Y27) & $false) => ((Y32 = Y33))))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) & ((?[Y34 : obj, Y35 : obj] : (p_r(Y18, Y34) & (![Y36 : obj, Y37 : obj] : ((p_r(Y36, Y34) & $false & p_r(Y37, Y34) & $false) => ((Y36 = Y37)))) & p_r(Y18, Y35) & (![Y38 : obj, Y39 : obj] : ((p_r(Y38, Y35) & $false & p_r(Y39, Y35) & $false) => ((Y38 = Y39)))) & (Y34 != Y35))) & (![Y40 : obj, Y41 : obj, Y42 : obj] : ((p_r(Y18, Y40) & (![Y43 : obj, Y44 : obj] : ((p_r(Y43, Y40) & $false & p_r(Y44, Y40) & $false) => ((Y43 = Y44)))) & p_r(Y18, Y41) & (![Y45 : obj, Y46 : obj] : ((p_r(Y45, Y41) & $false & p_r(Y46, Y41) & $false) => ((Y45 = Y46)))) & p_r(Y18, Y42) & (![Y47 : obj, Y48 : obj] : ((p_r(Y47, Y42) & $false & p_r(Y48, Y42) & $false) => ((Y47 = Y48))))) => ((Y40 = Y41) | (Y40 = Y42) | (Y41 = Y42))))) & named(Z49) & p_s(Z49, X17) & p_s(Z49, Y18) & dp_d(X17, W50) & dp_d(Y18, W50)) => (X17 = Y18)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
