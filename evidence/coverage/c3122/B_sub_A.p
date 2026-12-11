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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) <=> p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => (![Y5 : obj] : ~(p_r(Y5, X3) & (?[Y6 : obj] : (p_r(Y6, Y5) & dp_d(Y6, lit_int_0)))))))).
tff(ax_3, axiom, (![X7 : obj, X8 : obj, Y9 : obj] : ((p_s(X7, Y9) & p_s(X8, Y9)) => (X7 = X8)))).
tff(ax_4, axiom, (![X10 : obj] : p_s(X10, X10))).
tff(ax_5, axiom, (![X11 : obj, Y12 : obj, Z17 : obj] : ((named(X11) & named(Y12) & (![Y13 : obj] : ~(p_s(X11, Y13) & (?[Y14 : obj] : ($true & c_B(Y14))))) & (![Y15 : obj] : ~(p_s(Y12, Y15) & (?[Y16 : obj] : ($true & c_B(Y16))))) & named(Z17) & p_r(Z17, X11) & p_r(Z17, Y12)) => (X11 = Y12)))).
tff(ax_6, axiom, (![X18 : obj, Y19 : obj, Z38 : obj] : ((named(X18) & named(Y19) & ((?[Y20 : obj] : (p_r(X18, Y20) & (![Y21 : obj, Y22 : obj] : ((p_s(Y20, Y21) & dp_d(Y21, lit_int_0) & p_s(Y20, Y22) & dp_d(Y22, lit_int_0)) => ((Y21 = Y22)))))) & (![Y23 : obj, Y24 : obj] : ((p_r(X18, Y23) & (![Y25 : obj, Y26 : obj] : ((p_s(Y23, Y25) & dp_d(Y25, lit_int_0) & p_s(Y23, Y26) & dp_d(Y26, lit_int_0)) => ((Y25 = Y26)))) & p_r(X18, Y24) & (![Y27 : obj, Y28 : obj] : ((p_s(Y24, Y27) & dp_d(Y27, lit_int_0) & p_s(Y24, Y28) & dp_d(Y28, lit_int_0)) => ((Y27 = Y28))))) => ((Y23 = Y24))))) & ((?[Y29 : obj] : (p_r(Y19, Y29) & (![Y30 : obj, Y31 : obj] : ((p_s(Y29, Y30) & dp_d(Y30, lit_int_0) & p_s(Y29, Y31) & dp_d(Y31, lit_int_0)) => ((Y30 = Y31)))))) & (![Y32 : obj, Y33 : obj] : ((p_r(Y19, Y32) & (![Y34 : obj, Y35 : obj] : ((p_s(Y32, Y34) & dp_d(Y34, lit_int_0) & p_s(Y32, Y35) & dp_d(Y35, lit_int_0)) => ((Y34 = Y35)))) & p_r(Y19, Y33) & (![Y36 : obj, Y37 : obj] : ((p_s(Y33, Y36) & dp_d(Y36, lit_int_0) & p_s(Y33, Y37) & dp_d(Y37, lit_int_0)) => ((Y36 = Y37))))) => ((Y32 = Y33))))) & named(Z38) & p_r(Z38, X18) & p_r(Z38, Y19)) => (X18 = Y19)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
