% Question: consistency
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_s(X1, Y2) & p_s(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => (![Y5 : obj] : ($false => ((?[V6 : dat] : (dp_d(Y5, V6) & (dt_integer(V6) & dt_int_le0(V6)))) & (![V7 : dat, V8 : dat] : ((dp_d(Y5, V7) & (dt_integer(V7) & dt_int_le0(V7)) & dp_d(Y5, V8) & (dt_integer(V8) & dt_int_le0(V8))) => ((V7 = V8)))))))))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : (p_s(Y10, X9) => ((?[Y11 : obj] : (p_r(Y11, X9) & (![V12 : dat] : ~(dp_d(Y11, V12) & dt_string(V12))))) & (![Y13 : obj, Y14 : obj] : ((p_r(Y13, X9) & (![V15 : dat] : ~(dp_d(Y13, V15) & dt_string(V15))) & p_r(Y14, X9) & (![V16 : dat] : ~(dp_d(Y14, V16) & dt_string(V16)))) => ((Y13 = Y14)))))))).
tff(ax_4, axiom, (![X17 : obj, X18 : obj, Y19 : obj] : ((p_s(Y19, X17) & p_s(Y19, X18)) => (X17 = X18)))).
tff(ax_5, axiom, (![X20 : obj, Y21 : obj, Z42 : obj, W43 : dat] : ((named(X20) & named(Y21) & ((?[Y22 : obj, Y23 : obj] : (p_s(X20, Y22) & (?[Y24 : obj] : (p_s(Y24, Y22) & p_s(Y24, Y24))) & p_s(X20, Y23) & (?[Y25 : obj] : (p_s(Y25, Y23) & p_s(Y25, Y25))) & (Y22 != Y23))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_s(X20, Y26) & (?[Y29 : obj] : (p_s(Y29, Y26) & p_s(Y29, Y29))) & p_s(X20, Y27) & (?[Y30 : obj] : (p_s(Y30, Y27) & p_s(Y30, Y30))) & p_s(X20, Y28) & (?[Y31 : obj] : (p_s(Y31, Y28) & p_s(Y31, Y31)))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28))))) & ((?[Y32 : obj, Y33 : obj] : (p_s(Y21, Y32) & (?[Y34 : obj] : (p_s(Y34, Y32) & p_s(Y34, Y34))) & p_s(Y21, Y33) & (?[Y35 : obj] : (p_s(Y35, Y33) & p_s(Y35, Y35))) & (Y32 != Y33))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_s(Y21, Y36) & (?[Y39 : obj] : (p_s(Y39, Y36) & p_s(Y39, Y39))) & p_s(Y21, Y37) & (?[Y40 : obj] : (p_s(Y40, Y37) & p_s(Y40, Y40))) & p_s(Y21, Y38) & (?[Y41 : obj] : (p_s(Y41, Y38) & p_s(Y41, Y41)))) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38))))) & named(Z42) & p_r(X20, Z42) & p_r(Y21, Z42) & dp_d(X20, W43) & dp_d(Y21, W43)) => (X20 = Y21)))).
tff(ax_6, axiom, ~($true)).
