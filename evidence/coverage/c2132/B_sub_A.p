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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (dp_d(Y2, lit_int_1) | $false)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Y5 : obj] : ((p_s(Y4, X3) & p_s(Y5, X3)) => (Y4 = Y5)))).
tff(ax_3, axiom, (![X6 : obj, V7 : dat] : (dp_d(X6, V7) => ((dt_integer(V7) & dt_int_ge1(V7)) | dt_string(V7))))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z18 : obj, W19 : dat] : ((named(X8) & named(Y9) & ($true & (![Y10 : obj] : ~(p_s(Y10, X8) & ((?[Y11 : obj] : (p_s(Y10, Y11) & c_A(Y11))) & (![Y12 : obj, Y13 : obj] : ((p_s(Y10, Y12) & c_A(Y12) & p_s(Y10, Y13) & c_A(Y13)) => ((Y12 = Y13)))))))) & ($true & (![Y14 : obj] : ~(p_s(Y14, Y9) & ((?[Y15 : obj] : (p_s(Y14, Y15) & c_A(Y15))) & (![Y16 : obj, Y17 : obj] : ((p_s(Y14, Y16) & c_A(Y16) & p_s(Y14, Y17) & c_A(Y17)) => ((Y16 = Y17)))))))) & named(Z18) & p_r(Z18, X8) & p_r(Z18, Y9) & dp_d(X8, W19) & dp_d(Y9, W19)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X20 : obj, Y21 : obj, Z30 : obj, W31 : dat] : ((named(X20) & named(Y21) & (?[Y22 : obj] : (p_s(X20, Y22) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_s(Y23, Y22) & c_A(Y23) & p_s(Y24, Y22) & c_A(Y24) & p_s(Y25, Y22) & c_A(Y25)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25)))))) & (?[Y26 : obj] : (p_s(Y21, Y26) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_s(Y27, Y26) & c_A(Y27) & p_s(Y28, Y26) & c_A(Y28) & p_s(Y29, Y26) & c_A(Y29)) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29)))))) & named(Z30) & p_r(X20, Z30) & p_r(Y21, Z30) & dp_d(X20, W31) & dp_d(Y21, W31)) => (X20 = Y21)))).
tff(ax_6, axiom, (![X32 : obj, Y33 : obj, Z38 : obj, W39 : dat] : ((named(X32) & named(Y33) & (![Y34 : obj] : (p_r(Y34, X32) => (?[V35 : dat] : (dp_d(Y34, V35) & dt_string(V35))))) & (![Y36 : obj] : (p_r(Y36, Y33) => (?[V37 : dat] : (dp_d(Y36, V37) & dt_string(V37))))) & named(Z38) & p_r(X32, Z38) & p_r(Y33, Z38) & dp_d(X32, W39) & dp_d(Y33, W39)) => (X32 = Y33)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
