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
tff(ax_1, axiom, (![X1 : obj] : (p_r(i_b, X1) <=> (![Y2 : obj, Y3 : obj, Y4 : obj] : ((p_s(X1, Y2) & p_r(Y2, Y2) & p_s(X1, Y3) & p_r(Y3, Y3) & p_s(X1, Y4) & p_r(Y4, Y4)) => ((Y2 = Y3) | (Y2 = Y4) | (Y3 = Y4))))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj] : (p_s(X5, Y6) => (?[Y7 : obj] : (p_r(X5, Y7) & (?[V8 : dat] : (dp_d(Y7, V8) & (dt_integer(V8) & dt_int_ge1(V8))))))))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : ($false => (![Y11 : obj] : (p_r(X9, Y11) => (![Y12 : obj] : ~(p_r(Y11, Y12) & c_A(Y12)))))))).
tff(ax_4, axiom, (![X13 : obj, V14 : dat] : ~(dp_d(X13, V14) & $false))).
tff(ax_5, axiom, (![X15 : obj, Y16 : obj, Z33 : obj, W34 : dat] : ((named(X15) & named(Y16) & (?[Y17 : obj, Y18 : obj] : (p_s(X15, Y17) & ((?[V19 : dat] : ($false & dt_string(V19))) & (![V20 : dat, V21 : dat] : (($false & dt_string(V20) & $false & dt_string(V21)) => ((V20 = V21))))) & p_s(X15, Y18) & ((?[V22 : dat] : ($false & dt_string(V22))) & (![V23 : dat, V24 : dat] : (($false & dt_string(V23) & $false & dt_string(V24)) => ((V23 = V24))))) & (Y17 != Y18))) & (?[Y25 : obj, Y26 : obj] : (p_s(Y16, Y25) & ((?[V27 : dat] : ($false & dt_string(V27))) & (![V28 : dat, V29 : dat] : (($false & dt_string(V28) & $false & dt_string(V29)) => ((V28 = V29))))) & p_s(Y16, Y26) & ((?[V30 : dat] : ($false & dt_string(V30))) & (![V31 : dat, V32 : dat] : (($false & dt_string(V31) & $false & dt_string(V32)) => ((V31 = V32))))) & (Y25 != Y26))) & named(Z33) & p_r(X15, Z33) & p_r(Y16, Z33) & dp_d(X15, W34) & dp_d(Y16, W34)) => (X15 = Y16)))).
tff(ax_6, axiom, (![X35 : obj, Y36 : obj, Z41 : obj, W42 : dat] : ((named(X35) & named(Y36) & (?[Y37 : obj] : (p_s(Y37, X35) & (![V38 : dat] : ($false => ((V38 = lit_int_0) | (V38 = lit_int_1)))))) & (?[Y39 : obj] : (p_s(Y39, Y36) & (![V40 : dat] : ($false => ((V40 = lit_int_0) | (V40 = lit_int_1)))))) & named(Z41) & p_r(Z41, X35) & p_r(Z41, Y36) & dp_d(X35, W42) & dp_d(Y36, W42)) => (X35 = Y36)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
