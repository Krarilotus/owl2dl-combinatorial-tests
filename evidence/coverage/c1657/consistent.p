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
tff(ax_1, axiom, (![X1 : obj] : (c_B(X1) <=> ((![V2 : dat, V3 : dat, V4 : dat] : ((dp_d(X1, V2) & ((V2 = lit_int_0)) & dp_d(X1, V3) & ((V3 = lit_int_0)) & dp_d(X1, V4) & ((V4 = lit_int_0))) => ((V2 = V3) | (V2 = V4) | (V3 = V4)))) | p_r(X1, i_b))))).
tff(ax_2, axiom, (![X5 : obj] : ~((![V6 : dat, V7 : dat, V8 : dat] : ((dp_d(X5, V6) & ((V6 = lit_int_0)) & dp_d(X5, V7) & ((V7 = lit_int_0)) & dp_d(X5, V8) & ((V8 = lit_int_0))) => ((V6 = V7) | (V6 = V8) | (V7 = V8)))) & p_r(X5, i_b)))).
tff(ax_3, axiom, (![X9 : obj] : $true)).
tff(ax_4, axiom, (![X10 : obj, V11 : dat] : (dp_d(X10, V11) <=> $false))).
tff(ax_5, axiom, (![X12 : obj, Y13 : obj, W22 : dat] : ((named(X12) & named(Y13) & (![Y14 : obj, Y15 : obj] : ((p_s(X12, Y14) & (![Y16 : obj] : (p_s(Y14, Y16) => p_s(Y16, Y16))) & p_s(X12, Y15) & (![Y17 : obj] : (p_s(Y15, Y17) => p_s(Y17, Y17)))) => ((Y14 = Y15)))) & (![Y18 : obj, Y19 : obj] : ((p_s(Y13, Y18) & (![Y20 : obj] : (p_s(Y18, Y20) => p_s(Y20, Y20))) & p_s(Y13, Y19) & (![Y21 : obj] : (p_s(Y19, Y21) => p_s(Y21, Y21)))) => ((Y18 = Y19)))) & dp_d(X12, W22) & dp_d(Y13, W22)) => (X12 = Y13)))).
tff(ax_6, axiom, (![X23 : obj, Y24 : obj, Z45 : obj, W46 : dat] : ((named(X23) & named(Y24) & ((?[Y25 : obj, Y26 : obj] : (p_r(Y25, X23) & (?[Y27 : obj] : (p_s(Y27, Y25) & dp_d(Y27, lit_int_0))) & p_r(Y26, X23) & (?[Y28 : obj] : (p_s(Y28, Y26) & dp_d(Y28, lit_int_0))) & (Y25 != Y26))) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y29, X23) & (?[Y32 : obj] : (p_s(Y32, Y29) & dp_d(Y32, lit_int_0))) & p_r(Y30, X23) & (?[Y33 : obj] : (p_s(Y33, Y30) & dp_d(Y33, lit_int_0))) & p_r(Y31, X23) & (?[Y34 : obj] : (p_s(Y34, Y31) & dp_d(Y34, lit_int_0)))) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31))))) & ((?[Y35 : obj, Y36 : obj] : (p_r(Y35, Y24) & (?[Y37 : obj] : (p_s(Y37, Y35) & dp_d(Y37, lit_int_0))) & p_r(Y36, Y24) & (?[Y38 : obj] : (p_s(Y38, Y36) & dp_d(Y38, lit_int_0))) & (Y35 != Y36))) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_r(Y39, Y24) & (?[Y42 : obj] : (p_s(Y42, Y39) & dp_d(Y42, lit_int_0))) & p_r(Y40, Y24) & (?[Y43 : obj] : (p_s(Y43, Y40) & dp_d(Y43, lit_int_0))) & p_r(Y41, Y24) & (?[Y44 : obj] : (p_s(Y44, Y41) & dp_d(Y44, lit_int_0)))) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41))))) & named(Z45) & p_s(Z45, X23) & p_s(Z45, Y24) & dp_d(X23, W46) & dp_d(Y24, W46)) => (X23 = Y24)))).
tff(ax_7, axiom, ~($true)).
