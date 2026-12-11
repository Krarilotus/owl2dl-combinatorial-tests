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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ((![V2 : dat] : ($false => $true)) | p_s(X1, i_a))))).
tff(ax_2, axiom, (![X3 : obj] : ~((![V4 : dat] : ($false => $true)) & p_s(X3, i_a)))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ($false => ($true & (![Y7 : obj] : ~(p_s(X5, Y7) & ((?[Y8 : obj] : (p_r(Y8, Y7) & ((Y8 = i_a)))) & (![Y9 : obj, Y10 : obj] : ((p_r(Y9, Y7) & ((Y9 = i_a)) & p_r(Y10, Y7) & ((Y10 = i_a))) => ((Y9 = Y10))))))))))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj, Y13 : obj] : ((p_s(Y12, X11) & p_s(Y13, X11)) => (Y12 = Y13)))).
tff(ax_5, axiom, (![X14 : obj, V15 : dat] : (dp_d(X14, V15) => ((?[Y16 : obj] : (p_s(X14, Y16) & ((?[Y17 : obj, Y18 : obj] : (p_s(Y16, Y17) & p_s(i_a, Y17) & p_s(Y16, Y18) & p_s(i_a, Y18) & (Y17 != Y18))) & (![Y19 : obj, Y20 : obj, Y21 : obj] : ((p_s(Y16, Y19) & p_s(i_a, Y19) & p_s(Y16, Y20) & p_s(i_a, Y20) & p_s(Y16, Y21) & p_s(i_a, Y21)) => ((Y19 = Y20) | (Y19 = Y21) | (Y20 = Y21))))))) & (![Y22 : obj, Y23 : obj] : ((p_s(X14, Y22) & ((?[Y24 : obj, Y25 : obj] : (p_s(Y22, Y24) & p_s(i_a, Y24) & p_s(Y22, Y25) & p_s(i_a, Y25) & (Y24 != Y25))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_s(Y22, Y26) & p_s(i_a, Y26) & p_s(Y22, Y27) & p_s(i_a, Y27) & p_s(Y22, Y28) & p_s(i_a, Y28)) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))) & p_s(X14, Y23) & ((?[Y29 : obj, Y30 : obj] : (p_s(Y23, Y29) & p_s(i_a, Y29) & p_s(Y23, Y30) & p_s(i_a, Y30) & (Y29 != Y30))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_s(Y23, Y31) & p_s(i_a, Y31) & p_s(Y23, Y32) & p_s(i_a, Y32) & p_s(Y23, Y33) & p_s(i_a, Y33)) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33)))))) => ((Y22 = Y23)))))))).
tff(ax_6, axiom, (![X34 : obj, Y35 : obj, Z48 : obj, W49 : dat] : ((named(X34) & named(Y35) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(X34, Y36) & (?[V39 : dat] : (dp_d(Y36, V39) & dt_integer(V39))) & p_r(X34, Y37) & (?[V40 : dat] : (dp_d(Y37, V40) & dt_integer(V40))) & p_r(X34, Y38) & (?[V41 : dat] : (dp_d(Y38, V41) & dt_integer(V41)))) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))) & (![Y42 : obj, Y43 : obj, Y44 : obj] : ((p_r(Y35, Y42) & (?[V45 : dat] : (dp_d(Y42, V45) & dt_integer(V45))) & p_r(Y35, Y43) & (?[V46 : dat] : (dp_d(Y43, V46) & dt_integer(V46))) & p_r(Y35, Y44) & (?[V47 : dat] : (dp_d(Y44, V47) & dt_integer(V47)))) => ((Y42 = Y43) | (Y42 = Y44) | (Y43 = Y44)))) & named(Z48) & p_s(X34, Z48) & p_s(Y35, Z48) & dp_d(X34, W49) & dp_d(Y35, W49)) => (X34 = Y35)))).
tff(ax_7, axiom, (![X50 : obj, Y51 : obj, Z60 : obj] : ((named(X50) & named(Y51) & (![Y52 : obj] : ~(p_r(Y52, X50) & (![V53 : dat, V54 : dat, V55 : dat] : (($false & ((V53 = lit_int_1)) & $false & ((V54 = lit_int_1)) & $false & ((V55 = lit_int_1))) => ((V53 = V54) | (V53 = V55) | (V54 = V55)))))) & (![Y56 : obj] : ~(p_r(Y56, Y51) & (![V57 : dat, V58 : dat, V59 : dat] : (($false & ((V57 = lit_int_1)) & $false & ((V58 = lit_int_1)) & $false & ((V59 = lit_int_1))) => ((V57 = V58) | (V57 = V59) | (V58 = V59)))))) & named(Z60) & $true & $true) => (X50 = Y51)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
