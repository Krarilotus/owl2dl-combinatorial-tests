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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => p_s(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, V4 : dat] : (dp_d(X3, V4) => $true))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat, V7 : dat] : ((dp_d(X5, V6) & dp_d(X5, V7)) => (V6 = V7)))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z50 : obj] : ((named(X8) & named(Y9) & ((?[Y10 : obj, Y11 : obj] : (p_s(X8, Y10) & ((?[Y12 : obj] : (p_r(Y12, Y10) & p_r(Y12, Y12))) & (![Y13 : obj, Y14 : obj] : ((p_r(Y13, Y10) & p_r(Y13, Y13) & p_r(Y14, Y10) & p_r(Y14, Y14)) => ((Y13 = Y14))))) & p_s(X8, Y11) & ((?[Y15 : obj] : (p_r(Y15, Y11) & p_r(Y15, Y15))) & (![Y16 : obj, Y17 : obj] : ((p_r(Y16, Y11) & p_r(Y16, Y16) & p_r(Y17, Y11) & p_r(Y17, Y17)) => ((Y16 = Y17))))) & (Y10 != Y11))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(X8, Y18) & ((?[Y21 : obj] : (p_r(Y21, Y18) & p_r(Y21, Y21))) & (![Y22 : obj, Y23 : obj] : ((p_r(Y22, Y18) & p_r(Y22, Y22) & p_r(Y23, Y18) & p_r(Y23, Y23)) => ((Y22 = Y23))))) & p_s(X8, Y19) & ((?[Y24 : obj] : (p_r(Y24, Y19) & p_r(Y24, Y24))) & (![Y25 : obj, Y26 : obj] : ((p_r(Y25, Y19) & p_r(Y25, Y25) & p_r(Y26, Y19) & p_r(Y26, Y26)) => ((Y25 = Y26))))) & p_s(X8, Y20) & ((?[Y27 : obj] : (p_r(Y27, Y20) & p_r(Y27, Y27))) & (![Y28 : obj, Y29 : obj] : ((p_r(Y28, Y20) & p_r(Y28, Y28) & p_r(Y29, Y20) & p_r(Y29, Y29)) => ((Y28 = Y29)))))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20))))) & ((?[Y30 : obj, Y31 : obj] : (p_s(Y9, Y30) & ((?[Y32 : obj] : (p_r(Y32, Y30) & p_r(Y32, Y32))) & (![Y33 : obj, Y34 : obj] : ((p_r(Y33, Y30) & p_r(Y33, Y33) & p_r(Y34, Y30) & p_r(Y34, Y34)) => ((Y33 = Y34))))) & p_s(Y9, Y31) & ((?[Y35 : obj] : (p_r(Y35, Y31) & p_r(Y35, Y35))) & (![Y36 : obj, Y37 : obj] : ((p_r(Y36, Y31) & p_r(Y36, Y36) & p_r(Y37, Y31) & p_r(Y37, Y37)) => ((Y36 = Y37))))) & (Y30 != Y31))) & (![Y38 : obj, Y39 : obj, Y40 : obj] : ((p_s(Y9, Y38) & ((?[Y41 : obj] : (p_r(Y41, Y38) & p_r(Y41, Y41))) & (![Y42 : obj, Y43 : obj] : ((p_r(Y42, Y38) & p_r(Y42, Y42) & p_r(Y43, Y38) & p_r(Y43, Y43)) => ((Y42 = Y43))))) & p_s(Y9, Y39) & ((?[Y44 : obj] : (p_r(Y44, Y39) & p_r(Y44, Y44))) & (![Y45 : obj, Y46 : obj] : ((p_r(Y45, Y39) & p_r(Y45, Y45) & p_r(Y46, Y39) & p_r(Y46, Y46)) => ((Y45 = Y46))))) & p_s(Y9, Y40) & ((?[Y47 : obj] : (p_r(Y47, Y40) & p_r(Y47, Y47))) & (![Y48 : obj, Y49 : obj] : ((p_r(Y48, Y40) & p_r(Y48, Y48) & p_r(Y49, Y40) & p_r(Y49, Y49)) => ((Y48 = Y49)))))) => ((Y38 = Y39) | (Y38 = Y40) | (Y39 = Y40))))) & named(Z50) & p_r(Z50, X8) & p_r(Z50, Y9)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X51 : obj, Y52 : obj, Z57 : obj] : ((named(X51) & named(Y52) & (![Y53 : obj] : (p_r(X51, Y53) => (?[Y54 : obj] : (p_r(Y54, Y53) & $false)))) & (![Y55 : obj] : (p_r(Y52, Y55) => (?[Y56 : obj] : (p_r(Y56, Y55) & $false)))) & named(Z57) & p_r(Z57, X51) & p_r(Z57, Y52)) => (X51 = Y52)))).
tff(ax_6, axiom, (![X58 : obj, Y59 : obj, Z66 : obj] : ((named(X58) & named(Y59) & (~((![Y60 : obj, Y61 : obj, Y62 : obj] : ((p_r(X58, Y60) & $false & p_r(X58, Y61) & $false & p_r(X58, Y62) & $false) => ((Y60 = Y61) | (Y60 = Y62) | (Y61 = Y62)))))) & (~((![Y63 : obj, Y64 : obj, Y65 : obj] : ((p_r(Y59, Y63) & $false & p_r(Y59, Y64) & $false & p_r(Y59, Y65) & $false) => ((Y63 = Y64) | (Y63 = Y65) | (Y64 = Y65)))))) & named(Z66) & p_s(Z66, X58) & p_s(Z66, Y59)) => (X58 = Y59)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
