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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(Y2, X1) => ((?[Y3 : obj, Y4 : obj] : (p_s(Y2, Y3) & ((?[Y5 : obj] : (p_r(Y5, Y3) & $true)) & (![Y6 : obj, Y7 : obj] : ((p_r(Y6, Y3) & $true & p_r(Y7, Y3) & $true) => ((Y6 = Y7))))) & p_s(Y2, Y4) & ((?[Y8 : obj] : (p_r(Y8, Y4) & $true)) & (![Y9 : obj, Y10 : obj] : ((p_r(Y9, Y4) & $true & p_r(Y10, Y4) & $true) => ((Y9 = Y10))))) & (Y3 != Y4))) & (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(Y2, Y11) & ((?[Y14 : obj] : (p_r(Y14, Y11) & $true)) & (![Y15 : obj, Y16 : obj] : ((p_r(Y15, Y11) & $true & p_r(Y16, Y11) & $true) => ((Y15 = Y16))))) & p_s(Y2, Y12) & ((?[Y17 : obj] : (p_r(Y17, Y12) & $true)) & (![Y18 : obj, Y19 : obj] : ((p_r(Y18, Y12) & $true & p_r(Y19, Y12) & $true) => ((Y18 = Y19))))) & p_s(Y2, Y13) & ((?[Y20 : obj] : (p_r(Y20, Y13) & $true)) & (![Y21 : obj, Y22 : obj] : ((p_r(Y21, Y13) & $true & p_r(Y22, Y13) & $true) => ((Y21 = Y22)))))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13)))))))).
tff(ax_2, axiom, (![X23 : obj, Y24 : obj, Y25 : obj] : ((p_r(X23, Y24) & p_r(X23, Y25)) => (Y24 = Y25)))).
tff(ax_3, axiom, (![X26 : obj, V27 : dat] : ~(dp_d(X26, V27) & $false))).
tff(ax_4, axiom, (![X28 : obj, Y29 : obj, W42 : dat] : ((named(X28) & named(Y29) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(X28, Y30) & (?[Y33 : obj] : (p_s(Y30, Y33) & ((Y33 = i_b)))) & p_r(X28, Y31) & (?[Y34 : obj] : (p_s(Y31, Y34) & ((Y34 = i_b)))) & p_r(X28, Y32) & (?[Y35 : obj] : (p_s(Y32, Y35) & ((Y35 = i_b))))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(Y29, Y36) & (?[Y39 : obj] : (p_s(Y36, Y39) & ((Y39 = i_b)))) & p_r(Y29, Y37) & (?[Y40 : obj] : (p_s(Y37, Y40) & ((Y40 = i_b)))) & p_r(Y29, Y38) & (?[Y41 : obj] : (p_s(Y38, Y41) & ((Y41 = i_b))))) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))) & dp_d(X28, W42) & dp_d(Y29, W42)) => (X28 = Y29)))).
tff(ax_5, axiom, (![X43 : obj, Y44 : obj, Z53 : obj] : ((named(X43) & named(Y44) & (![Y45 : obj, Y46 : obj] : ((p_r(X43, Y45) & (![V47 : dat] : ~(dp_d(Y45, V47) & ((V47 = lit_int_0) | (V47 = lit_int_1)))) & p_r(X43, Y46) & (![V48 : dat] : ~(dp_d(Y46, V48) & ((V48 = lit_int_0) | (V48 = lit_int_1))))) => ((Y45 = Y46)))) & (![Y49 : obj, Y50 : obj] : ((p_r(Y44, Y49) & (![V51 : dat] : ~(dp_d(Y49, V51) & ((V51 = lit_int_0) | (V51 = lit_int_1)))) & p_r(Y44, Y50) & (![V52 : dat] : ~(dp_d(Y50, V52) & ((V52 = lit_int_0) | (V52 = lit_int_1))))) => ((Y49 = Y50)))) & named(Z53) & p_s(X43, Z53) & p_s(Y44, Z53)) => (X43 = Y44)))).
tff(ax_6, axiom, $false).
