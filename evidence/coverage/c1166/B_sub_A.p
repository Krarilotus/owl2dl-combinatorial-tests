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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => (dp_d(X1, lit_int_1) & $true)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($false => ($true & (![Y5 : obj] : ~(p_s(Y4, Y5) & ((?[Y6 : obj] : (p_r(Y6, Y5) & $false)) & (![Y7 : obj, Y8 : obj] : ((p_r(Y7, Y5) & $false & p_r(Y8, Y5) & $false) => ((Y7 = Y8))))))))))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : (p_s(Y10, X9) => ~(p_s(X9, Y10))))).
tff(ax_4, axiom, (![X11 : obj, Y12 : obj, Z21 : obj, W22 : dat] : ((named(X11) & named(Y12) & (![Y13 : obj, Y14 : obj] : ((p_r(Y13, X11) & (![V15 : dat] : ($false => $true)) & p_r(Y14, X11) & (![V16 : dat] : ($false => $true))) => ((Y13 = Y14)))) & (![Y17 : obj, Y18 : obj] : ((p_r(Y17, Y12) & (![V19 : dat] : ($false => $true)) & p_r(Y18, Y12) & (![V20 : dat] : ($false => $true))) => ((Y17 = Y18)))) & named(Z21) & $true & $true & dp_d(X11, W22) & dp_d(Y12, W22)) => (X11 = Y12)))).
tff(ax_5, axiom, (![X23 : obj, Y24 : obj, Z43 : obj] : ((named(X23) & named(Y24) & (![Y25 : obj, Y26 : obj, Y27 : obj] : ((p_r(Y25, X23) & (![V28 : dat, V29 : dat] : ((dp_d(Y25, V28) & dt_string(V28) & dp_d(Y25, V29) & dt_string(V29)) => ((V28 = V29)))) & p_r(Y26, X23) & (![V30 : dat, V31 : dat] : ((dp_d(Y26, V30) & dt_string(V30) & dp_d(Y26, V31) & dt_string(V31)) => ((V30 = V31)))) & p_r(Y27, X23) & (![V32 : dat, V33 : dat] : ((dp_d(Y27, V32) & dt_string(V32) & dp_d(Y27, V33) & dt_string(V33)) => ((V32 = V33))))) => ((Y25 = Y26) | (Y25 = Y27) | (Y26 = Y27)))) & (![Y34 : obj, Y35 : obj, Y36 : obj] : ((p_r(Y34, Y24) & (![V37 : dat, V38 : dat] : ((dp_d(Y34, V37) & dt_string(V37) & dp_d(Y34, V38) & dt_string(V38)) => ((V37 = V38)))) & p_r(Y35, Y24) & (![V39 : dat, V40 : dat] : ((dp_d(Y35, V39) & dt_string(V39) & dp_d(Y35, V40) & dt_string(V40)) => ((V39 = V40)))) & p_r(Y36, Y24) & (![V41 : dat, V42 : dat] : ((dp_d(Y36, V41) & dt_string(V41) & dp_d(Y36, V42) & dt_string(V42)) => ((V41 = V42))))) => ((Y34 = Y35) | (Y34 = Y36) | (Y35 = Y36)))) & named(Z43) & p_r(X23, Z43) & p_r(Y24, Z43)) => (X23 = Y24)))).
tff(ax_6, axiom, (![Y44 : obj] : ~(p_s(Y44, i_a) & (?[Y45 : obj] : (p_s(Y44, Y45) & dp_d(Y45, lit_int_1)))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
