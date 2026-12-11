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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> ($false | (![Y2 : obj] : ~(p_s(Y2, X1) & $false)))))).
tff(ax_2, axiom, (![X3 : obj] : ~($false & (![Y4 : obj] : ~(p_s(Y4, X3) & $false))))).
tff(ax_3, axiom, (![X5 : obj, Y6 : obj] : ~(p_r(Y6, X5) & p_s(Y6, X5)))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, W21 : dat] : ((named(X7) & named(Y8) & (?[Y9 : obj] : ($false & ((?[Y10 : obj, Y11 : obj] : (p_s(Y10, Y9) & c_A(Y10) & p_s(Y11, Y9) & c_A(Y11) & (Y10 != Y11))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, Y9) & c_A(Y12) & p_s(Y13, Y9) & c_A(Y13) & p_s(Y14, Y9) & c_A(Y14)) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))))) & (?[Y15 : obj] : ($false & ((?[Y16 : obj, Y17 : obj] : (p_s(Y16, Y15) & c_A(Y16) & p_s(Y17, Y15) & c_A(Y17) & (Y16 != Y17))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(Y18, Y15) & c_A(Y18) & p_s(Y19, Y15) & c_A(Y19) & p_s(Y20, Y15) & c_A(Y20)) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))))) & dp_d(X7, W21) & dp_d(Y8, W21)) => (X7 = Y8)))).
tff(ax_5, axiom, (![X22 : obj, Y23 : obj, Z32 : obj, W33 : dat] : ((named(X22) & named(Y23) & (![Y24 : obj, Y25 : obj] : ((p_r(Y24, X22) & ($true & (![Y26 : obj] : ~(p_r(Y26, Y24) & p_r(i_b, Y26)))) & p_r(Y25, X22) & ($true & (![Y27 : obj] : ~(p_r(Y27, Y25) & p_r(i_b, Y27))))) => ((Y24 = Y25)))) & (![Y28 : obj, Y29 : obj] : ((p_r(Y28, Y23) & ($true & (![Y30 : obj] : ~(p_r(Y30, Y28) & p_r(i_b, Y30)))) & p_r(Y29, Y23) & ($true & (![Y31 : obj] : ~(p_r(Y31, Y29) & p_r(i_b, Y31))))) => ((Y28 = Y29)))) & named(Z32) & $true & $true & dp_d(X22, W33) & dp_d(Y23, W33)) => (X22 = Y23)))).
tff(ax_6, axiom, (![X34 : obj, Y35 : obj, Z42 : obj, W43 : dat] : ((named(X34) & named(Y35) & ((?[V36 : dat] : ($false & (~(dt_integer(V36))))) & (![V37 : dat, V38 : dat] : (($false & (~(dt_integer(V37))) & $false & (~(dt_integer(V38)))) => ((V37 = V38))))) & ((?[V39 : dat] : ($false & (~(dt_integer(V39))))) & (![V40 : dat, V41 : dat] : (($false & (~(dt_integer(V40))) & $false & (~(dt_integer(V41)))) => ((V40 = V41))))) & named(Z42) & p_s(Z42, X34) & p_s(Z42, Y35) & dp_d(X34, W43) & dp_d(Y35, W43)) => (X34 = Y35)))).
tff(ax_7, axiom, (i_a != i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
