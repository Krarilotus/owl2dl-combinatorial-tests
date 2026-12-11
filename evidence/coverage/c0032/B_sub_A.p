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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> ($false | ($true & (![Y2 : obj] : ~(p_r(Y2, X1) & p_s(Y2, Y2)))))))).
tff(ax_2, axiom, (![X3 : obj] : ~($false & ($true & (![Y4 : obj] : ~(p_r(Y4, X3) & p_s(Y4, Y4))))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ($false => (?[Y7 : obj] : (p_r(Y7, Y6) & (![V8 : dat, V9 : dat] : ((dp_d(Y7, V8) & $true & dp_d(Y7, V9) & $true) => ((V8 = V9))))))))).
tff(ax_4, axiom, (![X10 : obj, Y11 : obj] : (p_s(Y11, X10) => (?[Y12 : obj, Y13 : obj] : (p_r(Y11, Y12) & ($true & (![Y14 : obj] : ~(p_s(Y12, Y14) & ((Y14 = i_b))))) & p_r(Y11, Y13) & ($true & (![Y15 : obj] : ~(p_s(Y13, Y15) & ((Y15 = i_b))))) & (Y12 != Y13)))))).
tff(ax_5, axiom, (![X16 : obj, Y17 : obj, Z30 : obj] : ((named(X16) & named(Y17) & ((?[Y18 : obj] : (p_r(Y18, X16) & (![Y19 : obj] : ($false => p_s(Y19, i_a))))) & (![Y20 : obj, Y21 : obj] : ((p_r(Y20, X16) & (![Y22 : obj] : ($false => p_s(Y22, i_a))) & p_r(Y21, X16) & (![Y23 : obj] : ($false => p_s(Y23, i_a)))) => ((Y20 = Y21))))) & ((?[Y24 : obj] : (p_r(Y24, Y17) & (![Y25 : obj] : ($false => p_s(Y25, i_a))))) & (![Y26 : obj, Y27 : obj] : ((p_r(Y26, Y17) & (![Y28 : obj] : ($false => p_s(Y28, i_a))) & p_r(Y27, Y17) & (![Y29 : obj] : ($false => p_s(Y29, i_a)))) => ((Y26 = Y27))))) & named(Z30) & p_r(X16, Z30) & p_r(Y17, Z30)) => (X16 = Y17)))).
tff(ax_6, axiom, (![X31 : obj, Y32 : obj, Z45 : obj] : ((named(X31) & named(Y32) & ((?[Y33 : obj] : (p_r(Y33, X31) & (![V34 : dat] : ($false => (dt_integer(V34) & dt_int_le0(V34)))))) & (![Y35 : obj, Y36 : obj] : ((p_r(Y35, X31) & (![V37 : dat] : ($false => (dt_integer(V37) & dt_int_le0(V37)))) & p_r(Y36, X31) & (![V38 : dat] : ($false => (dt_integer(V38) & dt_int_le0(V38))))) => ((Y35 = Y36))))) & ((?[Y39 : obj] : (p_r(Y39, Y32) & (![V40 : dat] : ($false => (dt_integer(V40) & dt_int_le0(V40)))))) & (![Y41 : obj, Y42 : obj] : ((p_r(Y41, Y32) & (![V43 : dat] : ($false => (dt_integer(V43) & dt_int_le0(V43)))) & p_r(Y42, Y32) & (![V44 : dat] : ($false => (dt_integer(V44) & dt_int_le0(V44))))) => ((Y41 = Y42))))) & named(Z45) & p_r(X31, Z45) & p_r(Y32, Z45)) => (X31 = Y32)))).
tff(ax_7, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
