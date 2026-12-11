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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> ($false | (?[Y2 : obj] : (p_s(X1, Y2) & c_B(Y2))))))).
tff(ax_2, axiom, (![X3 : obj] : ~($false & (?[Y4 : obj] : (p_s(X3, Y4) & c_B(Y4)))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : (p_s(X5, Y6) => p_s(Y6, X5)))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z9 : obj] : (($false & $false) => $false))).
tff(ax_5, axiom, (![X10 : obj, Y11 : obj, Z24 : obj, W25 : dat] : ((named(X10) & named(Y11) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(X10, Y12) & (![Y15 : obj] : ~(p_s(Y12, Y15) & p_r(Y15, Y15))) & p_s(X10, Y13) & (![Y16 : obj] : ~(p_s(Y13, Y16) & p_r(Y16, Y16))) & p_s(X10, Y14) & (![Y17 : obj] : ~(p_s(Y14, Y17) & p_r(Y17, Y17)))) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(Y11, Y18) & (![Y21 : obj] : ~(p_s(Y18, Y21) & p_r(Y21, Y21))) & p_s(Y11, Y19) & (![Y22 : obj] : ~(p_s(Y19, Y22) & p_r(Y22, Y22))) & p_s(Y11, Y20) & (![Y23 : obj] : ~(p_s(Y20, Y23) & p_r(Y23, Y23)))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20)))) & named(Z24) & p_s(Z24, X10) & p_s(Z24, Y11) & dp_d(X10, W25) & dp_d(Y11, W25)) => (X10 = Y11)))).
tff(ax_6, axiom, (![X26 : obj, Y27 : obj, Z36 : obj, W37 : dat] : ((named(X26) & named(Y27) & (?[Y28 : obj] : (p_r(Y28, X26) & ((?[Y29 : obj] : (p_s(Y28, Y29) & $false)) & (![Y30 : obj, Y31 : obj] : ((p_s(Y28, Y30) & $false & p_s(Y28, Y31) & $false) => ((Y30 = Y31))))))) & (?[Y32 : obj] : (p_r(Y32, Y27) & ((?[Y33 : obj] : (p_s(Y32, Y33) & $false)) & (![Y34 : obj, Y35 : obj] : ((p_s(Y32, Y34) & $false & p_s(Y32, Y35) & $false) => ((Y34 = Y35))))))) & named(Z36) & $true & $true & dp_d(X26, W37) & dp_d(Y27, W37)) => (X26 = Y27)))).
tff(ax_7, axiom, (![X38 : obj, Y39 : obj, Z52 : obj, W53 : dat] : ((named(X38) & named(Y39) & ((?[Y40 : obj] : (p_s(Y40, X38) & (![V41 : dat] : ($false => ((V41 = lit_int_0) | (V41 = lit_int_1)))))) & (![Y42 : obj, Y43 : obj] : ((p_s(Y42, X38) & (![V44 : dat] : ($false => ((V44 = lit_int_0) | (V44 = lit_int_1)))) & p_s(Y43, X38) & (![V45 : dat] : ($false => ((V45 = lit_int_0) | (V45 = lit_int_1))))) => ((Y42 = Y43))))) & ((?[Y46 : obj] : (p_s(Y46, Y39) & (![V47 : dat] : ($false => ((V47 = lit_int_0) | (V47 = lit_int_1)))))) & (![Y48 : obj, Y49 : obj] : ((p_s(Y48, Y39) & (![V50 : dat] : ($false => ((V50 = lit_int_0) | (V50 = lit_int_1)))) & p_s(Y49, Y39) & (![V51 : dat] : ($false => ((V51 = lit_int_0) | (V51 = lit_int_1))))) => ((Y48 = Y49))))) & named(Z52) & p_r(Z52, X38) & p_r(Z52, Y39) & dp_d(X38, W53) & dp_d(Y39, W53)) => (X38 = Y39)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
