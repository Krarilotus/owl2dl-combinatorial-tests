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
tff(t_dt_def_dt, type, dt_def_dt : dat > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_s(Y3, X1) & (?[Y6 : obj, Y7 : obj] : (p_r(Y6, Y3) & dp_d(Y6, lit_int_1) & p_r(Y7, Y3) & dp_d(Y7, lit_int_1) & (Y6 != Y7))) & p_s(Y4, X1) & (?[Y8 : obj, Y9 : obj] : (p_r(Y8, Y4) & dp_d(Y8, lit_int_1) & p_r(Y9, Y4) & dp_d(Y9, lit_int_1) & (Y8 != Y9))) & p_s(Y5, X1) & (?[Y10 : obj, Y11 : obj] : (p_r(Y10, Y5) & dp_d(Y10, lit_int_1) & p_r(Y11, Y5) & dp_d(Y11, lit_int_1) & (Y10 != Y11)))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X12 : obj, Y13 : obj] : (p_s(Y13, X12) => ~(p_s(X12, Y13))))).
tff(ax_3, axiom, (![V14 : dat] : (dt_def_dt(V14) <=> ((dt_integer(V14) & dt_int_le0(V14)) & dt_integer(V14))))).
tff(ax_4, axiom, (![X15 : obj, Y16 : obj, Z37 : obj] : ((named(X15) & named(Y16) & ((?[Y17 : obj, Y18 : obj] : (p_r(X15, Y17) & ($true & (![Y19 : obj] : ~(p_r(Y19, Y17) & $false))) & p_r(X15, Y18) & ($true & (![Y20 : obj] : ~(p_r(Y20, Y18) & $false))) & (Y17 != Y18))) & (![Y21 : obj, Y22 : obj, Y23 : obj] : ((p_r(X15, Y21) & ($true & (![Y24 : obj] : ~(p_r(Y24, Y21) & $false))) & p_r(X15, Y22) & ($true & (![Y25 : obj] : ~(p_r(Y25, Y22) & $false))) & p_r(X15, Y23) & ($true & (![Y26 : obj] : ~(p_r(Y26, Y23) & $false)))) => ((Y21 = Y22) | (Y21 = Y23) | (Y22 = Y23))))) & ((?[Y27 : obj, Y28 : obj] : (p_r(Y16, Y27) & ($true & (![Y29 : obj] : ~(p_r(Y29, Y27) & $false))) & p_r(Y16, Y28) & ($true & (![Y30 : obj] : ~(p_r(Y30, Y28) & $false))) & (Y27 != Y28))) & (![Y31 : obj, Y32 : obj, Y33 : obj] : ((p_r(Y16, Y31) & ($true & (![Y34 : obj] : ~(p_r(Y34, Y31) & $false))) & p_r(Y16, Y32) & ($true & (![Y35 : obj] : ~(p_r(Y35, Y32) & $false))) & p_r(Y16, Y33) & ($true & (![Y36 : obj] : ~(p_r(Y36, Y33) & $false)))) => ((Y31 = Y32) | (Y31 = Y33) | (Y32 = Y33))))) & named(Z37) & p_r(X15, Z37) & p_r(Y16, Z37)) => (X15 = Y16)))).
tff(ax_5, axiom, ~($false)).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
