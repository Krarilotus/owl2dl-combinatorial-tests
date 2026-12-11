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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(X1, Y2) <=> p_s(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_s(Y4, X3) => (![Y5 : obj, Y6 : obj] : ((p_s(Y5, X3) & (![Y7 : obj] : ~(p_r(Y7, Y5) & ((Y7 = i_b)))) & p_s(Y6, X3) & (![Y8 : obj] : ~(p_r(Y8, Y6) & ((Y8 = i_b))))) => ((Y5 = Y6))))))).
tff(ax_3, axiom, (![X9 : obj, V10 : dat] : (dp_d(X9, V10) <=> $false))).
tff(ax_4, axiom, (![V11 : dat] : (dt_def_dt(V11) <=> (((V11 = lit_int_0) | (V11 = lit_int_1)) | (dt_integer(V11) & dt_int_ge1(V11)))))).
tff(ax_5, axiom, (![X12 : obj, Y13 : obj, Z38 : obj, W39 : dat] : ((named(X12) & named(Y13) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y14, X12) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_r(Y17, Y14) & c_B(Y17) & p_r(Y18, Y14) & c_B(Y18) & p_r(Y19, Y14) & c_B(Y19)) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))) & p_s(Y15, X12) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_r(Y20, Y15) & c_B(Y20) & p_r(Y21, Y15) & c_B(Y21) & p_r(Y22, Y15) & c_B(Y22)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22)))) & p_s(Y16, X12) & (![Y23 : obj, Y24 : obj, Y25 : obj] : ((p_r(Y23, Y16) & c_B(Y23) & p_r(Y24, Y16) & c_B(Y24) & p_r(Y25, Y16) & c_B(Y25)) => ((Y23 = Y24) | (Y23 = Y25) | (Y24 = Y25))))) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16)))) & (![Y26 : obj, Y27 : obj, Y28 : obj] : ((p_s(Y26, Y13) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_r(Y29, Y26) & c_B(Y29) & p_r(Y30, Y26) & c_B(Y30) & p_r(Y31, Y26) & c_B(Y31)) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))) & p_s(Y27, Y13) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(Y32, Y27) & c_B(Y32) & p_r(Y33, Y27) & c_B(Y33) & p_r(Y34, Y27) & c_B(Y34)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34)))) & p_s(Y28, Y13) & (![Y35 : obj, Y36 : obj, Y37 : obj] : ((p_r(Y35, Y28) & c_B(Y35) & p_r(Y36, Y28) & c_B(Y36) & p_r(Y37, Y28) & c_B(Y37)) => ((Y35 = Y36) | (Y35 = Y37) | (Y36 = Y37))))) => ((Y26 = Y27) | (Y26 = Y28) | (Y27 = Y28)))) & named(Z38) & p_r(X12, Z38) & p_r(Y13, Z38) & dp_d(X12, W39) & dp_d(Y13, W39)) => (X12 = Y13)))).
tff(ax_6, axiom, (![X40 : obj, Y41 : obj, Z44 : obj] : ((named(X40) & named(Y41) & (?[Y42 : obj] : (p_s(X40, Y42) & $true)) & (?[Y43 : obj] : (p_s(Y41, Y43) & $true)) & named(Z44) & p_r(X40, Z44) & p_r(Y41, Z44)) => (X40 = Y41)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
