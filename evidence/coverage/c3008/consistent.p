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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) <=> p_s(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => (![Y5 : obj] : ~(p_r(Y5, X3) & (![Y6 : obj] : (p_r(Y6, Y5) => $true))))))).
tff(ax_3, axiom, (![X7 : obj] : $false)).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z18 : obj, W19 : dat] : ((named(X8) & named(Y9) & (?[Y10 : obj, Y11 : obj] : (p_s(X8, Y10) & (![Y12 : obj] : ~(p_r(Y12, Y10) & p_r(Y12, i_b))) & p_s(X8, Y11) & (![Y13 : obj] : ~(p_r(Y13, Y11) & p_r(Y13, i_b))) & (Y10 != Y11))) & (?[Y14 : obj, Y15 : obj] : (p_s(Y9, Y14) & (![Y16 : obj] : ~(p_r(Y16, Y14) & p_r(Y16, i_b))) & p_s(Y9, Y15) & (![Y17 : obj] : ~(p_r(Y17, Y15) & p_r(Y17, i_b))) & (Y14 != Y15))) & named(Z18) & $true & $true & dp_d(X8, W19) & dp_d(Y9, W19)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X20 : obj, Y21 : obj, Z38 : obj] : ((named(X20) & named(Y21) & (?[Y22 : obj, Y23 : obj] : (p_s(X20, Y22) & ((?[Y24 : obj] : (p_s(Y22, Y24) & p_s(Y24, Y24))) & (![Y25 : obj, Y26 : obj] : ((p_s(Y22, Y25) & p_s(Y25, Y25) & p_s(Y22, Y26) & p_s(Y26, Y26)) => ((Y25 = Y26))))) & p_s(X20, Y23) & ((?[Y27 : obj] : (p_s(Y23, Y27) & p_s(Y27, Y27))) & (![Y28 : obj, Y29 : obj] : ((p_s(Y23, Y28) & p_s(Y28, Y28) & p_s(Y23, Y29) & p_s(Y29, Y29)) => ((Y28 = Y29))))) & (Y22 != Y23))) & (?[Y30 : obj, Y31 : obj] : (p_s(Y21, Y30) & ((?[Y32 : obj] : (p_s(Y30, Y32) & p_s(Y32, Y32))) & (![Y33 : obj, Y34 : obj] : ((p_s(Y30, Y33) & p_s(Y33, Y33) & p_s(Y30, Y34) & p_s(Y34, Y34)) => ((Y33 = Y34))))) & p_s(Y21, Y31) & ((?[Y35 : obj] : (p_s(Y31, Y35) & p_s(Y35, Y35))) & (![Y36 : obj, Y37 : obj] : ((p_s(Y31, Y36) & p_s(Y36, Y36) & p_s(Y31, Y37) & p_s(Y37, Y37)) => ((Y36 = Y37))))) & (Y30 != Y31))) & named(Z38) & $true & $true) => (X20 = Y21)))).
tff(ax_6, axiom, ~($false)).
