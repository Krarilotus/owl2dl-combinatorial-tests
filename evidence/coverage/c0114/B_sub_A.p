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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => ($true & (![Y3 : obj] : ~(p_s(Y3, X1) & ($true & (![Y4 : obj] : ~(p_s(Y4, Y3) & ((Y4 = i_a) | (Y4 = i_b))))))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_r(X5, Y6) => ((?[Y7 : obj, Y8 : obj] : (p_s(Y7, Y6) & (![V9 : dat, V10 : dat] : ((dp_d(Y7, V9) & $true & dp_d(Y7, V10) & $true) => ((V9 = V10)))) & p_s(Y8, Y6) & (![V11 : dat, V12 : dat] : ((dp_d(Y8, V11) & $true & dp_d(Y8, V12) & $true) => ((V11 = V12)))) & (Y7 != Y8))) & (![Y13 : obj, Y14 : obj, Y15 : obj] : ((p_s(Y13, Y6) & (![V16 : dat, V17 : dat] : ((dp_d(Y13, V16) & $true & dp_d(Y13, V17) & $true) => ((V16 = V17)))) & p_s(Y14, Y6) & (![V18 : dat, V19 : dat] : ((dp_d(Y14, V18) & $true & dp_d(Y14, V19) & $true) => ((V18 = V19)))) & p_s(Y15, Y6) & (![V20 : dat, V21 : dat] : ((dp_d(Y15, V20) & $true & dp_d(Y15, V21) & $true) => ((V20 = V21))))) => ((Y13 = Y14) | (Y13 = Y15) | (Y14 = Y15)))))))).
tff(ax_3, axiom, (![X22 : obj, Y23 : obj] : (p_s(Y23, X22) => (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y24, Y23) & ((?[Y27 : obj, Y28 : obj] : (p_s(Y24, Y27) & ((Y27 = i_a) | (Y27 = i_b)) & p_s(Y24, Y28) & ((Y28 = i_a) | (Y28 = i_b)) & (Y27 != Y28))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y24, Y29) & ((Y29 = i_a) | (Y29 = i_b)) & p_s(Y24, Y30) & ((Y30 = i_a) | (Y30 = i_b)) & p_s(Y24, Y31) & ((Y31 = i_a) | (Y31 = i_b))) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31))))) & p_s(Y25, Y23) & ((?[Y32 : obj, Y33 : obj] : (p_s(Y25, Y32) & ((Y32 = i_a) | (Y32 = i_b)) & p_s(Y25, Y33) & ((Y33 = i_a) | (Y33 = i_b)) & (Y32 != Y33))) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_s(Y25, Y34) & ((Y34 = i_a) | (Y34 = i_b)) & p_s(Y25, Y35) & ((Y35 = i_a) | (Y35 = i_b)) & p_s(Y25, Y36) & ((Y36 = i_a) | (Y36 = i_b))) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36))))) & p_s(Y26, Y23) & ((?[Y37 : obj, Y38 : obj] : (p_s(Y26, Y37) & ((Y37 = i_a) | (Y37 = i_b)) & p_s(Y26, Y38) & ((Y38 = i_a) | (Y38 = i_b)) & (Y37 != Y38))) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_s(Y26, Y39) & ((Y39 = i_a) | (Y39 = i_b)) & p_s(Y26, Y40) & ((Y40 = i_a) | (Y40 = i_b)) & p_s(Y26, Y41) & ((Y41 = i_a) | (Y41 = i_b))) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41)))))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26))))))).
tff(ax_4, axiom, (![X42 : obj, Y43 : obj, Z44 : obj] : (($true & $true) => $true))).
tff(ax_5, axiom, (![X45 : obj, V46 : dat] : (dp_d(X45, V46) => (![Y47 : obj, Y48 : obj, Y49 : obj] : ((p_s(X45, Y47) & (?[Y50 : obj] : ($true & p_s(Y50, i_a))) & p_s(X45, Y48) & (?[Y51 : obj] : ($true & p_s(Y51, i_a))) & p_s(X45, Y49) & (?[Y52 : obj] : ($true & p_s(Y52, i_a)))) => ((Y47 = Y48) | (Y47 = Y49) | (Y48 = Y49))))))).
tff(ax_6, axiom, (![X53 : obj, Y54 : obj, Z59 : obj, W60 : dat] : ((named(X53) & named(Y54) & (?[Y55 : obj] : ($false & (![V56 : dat] : (dp_d(Y55, V56) => ((V56 = lit_int_0)))))) & (?[Y57 : obj] : ($false & (![V58 : dat] : (dp_d(Y57, V58) => ((V58 = lit_int_0)))))) & named(Z59) & p_s(Z59, X53) & p_s(Z59, Y54) & dp_d(X53, W60) & dp_d(Y54, W60)) => (X53 = Y54)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
