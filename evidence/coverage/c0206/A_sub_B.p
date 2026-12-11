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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_r(Y2, X1) => p_s(X1, Y2)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj, Z65 : obj] : ((named(X3) & named(Y4) & ((?[Y5 : obj, Y6 : obj] : (p_s(Y5, X3) & ((?[Y7 : obj, Y8 : obj] : (p_r(Y5, Y7) & p_s(i_a, Y7) & p_r(Y5, Y8) & p_s(i_a, Y8) & (Y7 != Y8))) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(Y5, Y9) & p_s(i_a, Y9) & p_r(Y5, Y10) & p_s(i_a, Y10) & p_r(Y5, Y11) & p_s(i_a, Y11)) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11))))) & p_s(Y6, X3) & ((?[Y12 : obj, Y13 : obj] : (p_r(Y6, Y12) & p_s(i_a, Y12) & p_r(Y6, Y13) & p_s(i_a, Y13) & (Y12 != Y13))) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_r(Y6, Y14) & p_s(i_a, Y14) & p_r(Y6, Y15) & p_s(i_a, Y15) & p_r(Y6, Y16) & p_s(i_a, Y16)) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16))))) & (Y5 != Y6))) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y17, X3) & ((?[Y20 : obj, Y21 : obj] : (p_r(Y17, Y20) & p_s(i_a, Y20) & p_r(Y17, Y21) & p_s(i_a, Y21) & (Y20 != Y21))) & (![Y22 : obj, Y23 : obj, Y24 : obj] : ((p_r(Y17, Y22) & p_s(i_a, Y22) & p_r(Y17, Y23) & p_s(i_a, Y23) & p_r(Y17, Y24) & p_s(i_a, Y24)) => ((Y22 = Y23) | (Y22 = Y24) | (Y23 = Y24))))) & p_s(Y18, X3) & ((?[Y25 : obj, Y26 : obj] : (p_r(Y18, Y25) & p_s(i_a, Y25) & p_r(Y18, Y26) & p_s(i_a, Y26) & (Y25 != Y26))) & (![Y27 : obj, Y28 : obj, Y29 : obj] : ((p_r(Y18, Y27) & p_s(i_a, Y27) & p_r(Y18, Y28) & p_s(i_a, Y28) & p_r(Y18, Y29) & p_s(i_a, Y29)) => ((Y27 = Y28) | (Y27 = Y29) | (Y28 = Y29))))) & p_s(Y19, X3) & ((?[Y30 : obj, Y31 : obj] : (p_r(Y19, Y30) & p_s(i_a, Y30) & p_r(Y19, Y31) & p_s(i_a, Y31) & (Y30 != Y31))) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_r(Y19, Y32) & p_s(i_a, Y32) & p_r(Y19, Y33) & p_s(i_a, Y33) & p_r(Y19, Y34) & p_s(i_a, Y34)) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34)))))) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19))))) & ((?[Y35 : obj, Y36 : obj] : (p_s(Y35, Y4) & ((?[Y37 : obj, Y38 : obj] : (p_r(Y35, Y37) & p_s(i_a, Y37) & p_r(Y35, Y38) & p_s(i_a, Y38) & (Y37 != Y38))) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_r(Y35, Y39) & p_s(i_a, Y39) & p_r(Y35, Y40) & p_s(i_a, Y40) & p_r(Y35, Y41) & p_s(i_a, Y41)) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41))))) & p_s(Y36, Y4) & ((?[Y42 : obj, Y43 : obj] : (p_r(Y36, Y42) & p_s(i_a, Y42) & p_r(Y36, Y43) & p_s(i_a, Y43) & (Y42 != Y43))) & (![Y44 : obj, Y45 : obj, Y46 : obj] : ((p_r(Y36, Y44) & p_s(i_a, Y44) & p_r(Y36, Y45) & p_s(i_a, Y45) & p_r(Y36, Y46) & p_s(i_a, Y46)) => ((Y44 = Y45) | (Y44 = Y46) | (Y45 = Y46))))) & (Y35 != Y36))) & (![Y47 : obj, Y48 : obj, Y49 : obj] : ((p_s(Y47, Y4) & ((?[Y50 : obj, Y51 : obj] : (p_r(Y47, Y50) & p_s(i_a, Y50) & p_r(Y47, Y51) & p_s(i_a, Y51) & (Y50 != Y51))) & (![Y52 : obj, Y53 : obj, Y54 : obj] : ((p_r(Y47, Y52) & p_s(i_a, Y52) & p_r(Y47, Y53) & p_s(i_a, Y53) & p_r(Y47, Y54) & p_s(i_a, Y54)) => ((Y52 = Y53) | (Y52 = Y54) | (Y53 = Y54))))) & p_s(Y48, Y4) & ((?[Y55 : obj, Y56 : obj] : (p_r(Y48, Y55) & p_s(i_a, Y55) & p_r(Y48, Y56) & p_s(i_a, Y56) & (Y55 != Y56))) & (![Y57 : obj, Y58 : obj, Y59 : obj] : ((p_r(Y48, Y57) & p_s(i_a, Y57) & p_r(Y48, Y58) & p_s(i_a, Y58) & p_r(Y48, Y59) & p_s(i_a, Y59)) => ((Y57 = Y58) | (Y57 = Y59) | (Y58 = Y59))))) & p_s(Y49, Y4) & ((?[Y60 : obj, Y61 : obj] : (p_r(Y49, Y60) & p_s(i_a, Y60) & p_r(Y49, Y61) & p_s(i_a, Y61) & (Y60 != Y61))) & (![Y62 : obj, Y63 : obj, Y64 : obj] : ((p_r(Y49, Y62) & p_s(i_a, Y62) & p_r(Y49, Y63) & p_s(i_a, Y63) & p_r(Y49, Y64) & p_s(i_a, Y64)) => ((Y62 = Y63) | (Y62 = Y64) | (Y63 = Y64)))))) => ((Y47 = Y48) | (Y47 = Y49) | (Y48 = Y49))))) & named(Z65) & p_s(X3, Z65) & p_s(Y4, Z65)) => (X3 = Y4)))).
tff(ax_3, axiom, (![X66 : obj, Y67 : obj, Z72 : obj, W73 : dat] : ((named(X66) & named(Y67) & (?[Y68 : obj] : (p_s(X66, Y68) & (![V69 : dat] : (dp_d(Y68, V69) => ((V69 = lit_int_1)))))) & (?[Y70 : obj] : (p_s(Y67, Y70) & (![V71 : dat] : (dp_d(Y70, V71) => ((V71 = lit_int_1)))))) & named(Z72) & p_s(X66, Z72) & p_s(Y67, Z72) & dp_d(X66, W73) & dp_d(Y67, W73)) => (X66 = Y67)))).
tff(ax_4, axiom, $true).
tff(ax_5, axiom, dp_d(i_b, lit_int_1)).
tff(ax_6, axiom, (i_a = i_b)).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
