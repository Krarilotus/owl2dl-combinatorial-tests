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
tff(ax_1, axiom, (![X1 : obj, X2 : obj, X3 : obj] : (($true & p_r(X2, X3)) => p_s(X3, X1)))).
tff(ax_2, axiom, (![X4 : obj, Y5 : obj] : (p_s(X4, Y5) => (?[Y6 : obj] : (p_s(X4, Y6) & (?[V7 : dat, V8 : dat] : ($false & (dt_integer(V7) & dt_int_ge1(V7)) & $false & (dt_integer(V8) & dt_int_ge1(V8)) & (V7 != V8)))))))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : (p_r(Y10, X9) => ~(p_r(X9, Y10))))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj, Z25 : obj] : ((named(X11) & named(Y12) & ((?[Y13 : obj] : (p_r(X11, Y13) & (?[V14 : dat] : (dp_d(Y13, V14) & (dt_integer(V14) & dt_int_le0(V14)))))) & (![Y15 : obj, Y16 : obj] : ((p_r(X11, Y15) & (?[V17 : dat] : (dp_d(Y15, V17) & (dt_integer(V17) & dt_int_le0(V17)))) & p_r(X11, Y16) & (?[V18 : dat] : (dp_d(Y16, V18) & (dt_integer(V18) & dt_int_le0(V18))))) => ((Y15 = Y16))))) & ((?[Y19 : obj] : (p_r(Y12, Y19) & (?[V20 : dat] : (dp_d(Y19, V20) & (dt_integer(V20) & dt_int_le0(V20)))))) & (![Y21 : obj, Y22 : obj] : ((p_r(Y12, Y21) & (?[V23 : dat] : (dp_d(Y21, V23) & (dt_integer(V23) & dt_int_le0(V23)))) & p_r(Y12, Y22) & (?[V24 : dat] : (dp_d(Y22, V24) & (dt_integer(V24) & dt_int_le0(V24))))) => ((Y21 = Y22))))) & named(Z25) & $true & $true) => (X11 = Y12)))).
tff(ax_5, axiom, (![X26 : obj, Y27 : obj, Z38 : obj, W39 : dat] : ((named(X26) & named(Y27) & ((?[V28 : dat, V29 : dat] : (dp_d(X26, V28) & (~((dt_integer(V28) & dt_int_ge1(V28)))) & dp_d(X26, V29) & (~((dt_integer(V29) & dt_int_ge1(V29)))) & (V28 != V29))) & (![V30 : dat, V31 : dat, V32 : dat] : ((dp_d(X26, V30) & (~((dt_integer(V30) & dt_int_ge1(V30)))) & dp_d(X26, V31) & (~((dt_integer(V31) & dt_int_ge1(V31)))) & dp_d(X26, V32) & (~((dt_integer(V32) & dt_int_ge1(V32))))) => ((V30 = V31) | (V30 = V32) | (V31 = V32))))) & ((?[V33 : dat, V34 : dat] : (dp_d(Y27, V33) & (~((dt_integer(V33) & dt_int_ge1(V33)))) & dp_d(Y27, V34) & (~((dt_integer(V34) & dt_int_ge1(V34)))) & (V33 != V34))) & (![V35 : dat, V36 : dat, V37 : dat] : ((dp_d(Y27, V35) & (~((dt_integer(V35) & dt_int_ge1(V35)))) & dp_d(Y27, V36) & (~((dt_integer(V36) & dt_int_ge1(V36)))) & dp_d(Y27, V37) & (~((dt_integer(V37) & dt_int_ge1(V37))))) => ((V35 = V36) | (V35 = V37) | (V36 = V37))))) & named(Z38) & $true & $true & dp_d(X26, W39) & dp_d(Y27, W39)) => (X26 = Y27)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
