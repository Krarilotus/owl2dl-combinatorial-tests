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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (![Y3 : obj] : (p_s(X1, Y3) => ((?[Y4 : obj, Y5 : obj] : (p_s(Y3, Y4) & p_r(Y4, i_a) & p_s(Y3, Y5) & p_r(Y5, i_a) & (Y4 != Y5))) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_s(Y3, Y6) & p_r(Y6, i_a) & p_s(Y3, Y7) & p_r(Y7, i_a) & p_s(Y3, Y8) & p_r(Y8, i_a)) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))))))))).
tff(ax_2, axiom, (![X9 : obj, Y10 : obj] : (p_r(X9, Y10) => ~(p_r(Y10, X9))))).
tff(ax_3, axiom, (![X11 : obj, Y12 : obj, Z13 : obj] : (($false & $false) => $false))).
tff(ax_4, axiom, (![X14 : obj, Y15 : obj, Z40 : obj] : ((named(X14) & named(Y15) & ((?[Y16 : obj] : (p_s(Y16, X14) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y16, Y17) & $true & p_s(Y16, Y18) & $true & p_s(Y16, Y19) & $true) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))))) & (![Y20 : obj, Y21 : obj] : ((p_s(Y20, X14) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_s(Y20, Y22) & $true & p_s(Y20, Y23) & $true & p_s(Y20, Y24) & $true) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24)))) & p_s(Y21, X14) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_s(Y21, Y25) & $true & p_s(Y21, Y26) & $true & p_s(Y21, Y27) & $true) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27))))) => ((Y20 = Y21))))) & ((?[Y28 : obj] : (p_s(Y28, Y15) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y28, Y29) & $true & p_s(Y28, Y30) & $true & p_s(Y28, Y31) & $true) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))))) & (![Y32 : obj, Y33 : obj] : ((p_s(Y32, Y15) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_s(Y32, Y34) & $true & p_s(Y32, Y35) & $true & p_s(Y32, Y36) & $true) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36)))) & p_s(Y33, Y15) & (![Y37 : obj, Y38 : obj, Y39 : obj] : ((p_s(Y33, Y37) & $true & p_s(Y33, Y38) & $true & p_s(Y33, Y39) & $true) => ((Y37 = Y38) | (Y37 = Y39) | (Y38 = Y39))))) => ((Y32 = Y33))))) & named(Z40) & $true & $true) => (X14 = Y15)))).
tff(ax_5, axiom, (![X41 : obj, Y42 : obj, Z51 : obj] : ((named(X41) & named(Y42) & (?[Y43 : obj, Y44 : obj] : (p_r(Y43, X41) & (![V45 : dat] : (dp_d(Y43, V45) => (dt_integer(V45) & dt_int_le0(V45)))) & p_r(Y44, X41) & (![V46 : dat] : (dp_d(Y44, V46) => (dt_integer(V46) & dt_int_le0(V46)))) & (Y43 != Y44))) & (?[Y47 : obj, Y48 : obj] : (p_r(Y47, Y42) & (![V49 : dat] : (dp_d(Y47, V49) => (dt_integer(V49) & dt_int_le0(V49)))) & p_r(Y48, Y42) & (![V50 : dat] : (dp_d(Y48, V50) => (dt_integer(V50) & dt_int_le0(V50)))) & (Y47 != Y48))) & named(Z51) & p_s(X41, Z51) & p_s(Y42, Z51)) => (X41 = Y42)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
