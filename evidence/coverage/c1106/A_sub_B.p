% Question: A_sub_B
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => $true))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => ((?[Y5 : obj, Y6 : obj] : (p_r(Y5, Y4) & (![Y7 : obj] : ($false => p_s(Y7, Y7))) & p_r(Y6, Y4) & (![Y8 : obj] : ($false => p_s(Y8, Y8))) & (Y5 != Y6))) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(Y9, Y4) & (![Y12 : obj] : ($false => p_s(Y12, Y12))) & p_r(Y10, Y4) & (![Y13 : obj] : ($false => p_s(Y13, Y13))) & p_r(Y11, Y4) & (![Y14 : obj] : ($false => p_s(Y14, Y14)))) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))))))).
tff(ax_3, axiom, (![X15 : obj, V16 : dat] : ($false => (![Y17 : obj] : ~(p_s(X15, Y17) & ((?[V18 : dat] : ($false & dt_string(V18))) & (![V19 : dat, V20 : dat] : (($false & dt_string(V19) & $false & dt_string(V20)) => ((V19 = V20)))))))))).
tff(ax_4, axiom, (![X21 : obj, V22 : dat] : ($false => (~((~((dt_integer(V22) & dt_int_ge1(V22))))))))).
tff(ax_5, axiom, (![X23 : obj, Y24 : obj, Z37 : obj] : ((named(X23) & named(Y24) & (![Y25 : obj, Y26 : obj] : ((p_r(Y25, X23) & (![Y27 : obj, Y28 : obj] : ((p_r(Y27, Y25) & p_r(Y27, Y27) & p_r(Y28, Y25) & p_r(Y28, Y28)) => ((Y27 = Y28)))) & p_r(Y26, X23) & (![Y29 : obj, Y30 : obj] : ((p_r(Y29, Y26) & p_r(Y29, Y29) & p_r(Y30, Y26) & p_r(Y30, Y30)) => ((Y29 = Y30))))) => ((Y25 = Y26)))) & (![Y31 : obj, Y32 : obj] : ((p_r(Y31, Y24) & (![Y33 : obj, Y34 : obj] : ((p_r(Y33, Y31) & p_r(Y33, Y33) & p_r(Y34, Y31) & p_r(Y34, Y34)) => ((Y33 = Y34)))) & p_r(Y32, Y24) & (![Y35 : obj, Y36 : obj] : ((p_r(Y35, Y32) & p_r(Y35, Y35) & p_r(Y36, Y32) & p_r(Y36, Y36)) => ((Y35 = Y36))))) => ((Y31 = Y32)))) & named(Z37) & $true & $true) => (X23 = Y24)))).
tff(ax_6, axiom, ~(p_s(i_b, i_a))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
