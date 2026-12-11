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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($false => $false))).
tff(ax_2, axiom, (![X3 : obj, V4 : dat] : (dp_d(X3, V4) <=> $false))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : (dp_d(X5, V6) => (((V6 = lit_int_0)) | $true)))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z39 : obj] : ((named(X7) & named(Y8) & ((?[Y9 : obj, Y10 : obj] : (p_s(X7, Y9) & (![Y11 : obj, Y12 : obj] : ((p_r(Y11, Y9) & c_A(Y11) & p_r(Y12, Y9) & c_A(Y12)) => ((Y11 = Y12)))) & p_s(X7, Y10) & (![Y13 : obj, Y14 : obj] : ((p_r(Y13, Y10) & c_A(Y13) & p_r(Y14, Y10) & c_A(Y14)) => ((Y13 = Y14)))) & (Y9 != Y10))) & (![Y15 : obj, Y16 : obj, Y17 : obj] : ((p_s(X7, Y15) & (![Y18 : obj, Y19 : obj] : ((p_r(Y18, Y15) & c_A(Y18) & p_r(Y19, Y15) & c_A(Y19)) => ((Y18 = Y19)))) & p_s(X7, Y16) & (![Y20 : obj, Y21 : obj] : ((p_r(Y20, Y16) & c_A(Y20) & p_r(Y21, Y16) & c_A(Y21)) => ((Y20 = Y21)))) & p_s(X7, Y17) & (![Y22 : obj, Y23 : obj] : ((p_r(Y22, Y17) & c_A(Y22) & p_r(Y23, Y17) & c_A(Y23)) => ((Y22 = Y23))))) => ((Y15 = Y16) | (Y15 = Y17) | (Y16 = Y17))))) & ((?[Y24 : obj, Y25 : obj] : (p_s(Y8, Y24) & (![Y26 : obj, Y27 : obj] : ((p_r(Y26, Y24) & c_A(Y26) & p_r(Y27, Y24) & c_A(Y27)) => ((Y26 = Y27)))) & p_s(Y8, Y25) & (![Y28 : obj, Y29 : obj] : ((p_r(Y28, Y25) & c_A(Y28) & p_r(Y29, Y25) & c_A(Y29)) => ((Y28 = Y29)))) & (Y24 != Y25))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y8, Y30) & (![Y33 : obj, Y34 : obj] : ((p_r(Y33, Y30) & c_A(Y33) & p_r(Y34, Y30) & c_A(Y34)) => ((Y33 = Y34)))) & p_s(Y8, Y31) & (![Y35 : obj, Y36 : obj] : ((p_r(Y35, Y31) & c_A(Y35) & p_r(Y36, Y31) & c_A(Y36)) => ((Y35 = Y36)))) & p_s(Y8, Y32) & (![Y37 : obj, Y38 : obj] : ((p_r(Y37, Y32) & c_A(Y37) & p_r(Y38, Y32) & c_A(Y38)) => ((Y37 = Y38))))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32))))) & named(Z39) & p_s(Z39, X7) & p_s(Z39, Y8)) => (X7 = Y8)))).
tff(ax_5, axiom, (![X40 : obj, Y41 : obj, Z46 : obj, W47 : dat] : ((named(X40) & named(Y41) & (?[Y42 : obj] : ($false & (?[Y43 : obj] : (p_s(Y42, Y43) & ((Y43 = i_a)))))) & (?[Y44 : obj] : ($false & (?[Y45 : obj] : (p_s(Y44, Y45) & ((Y45 = i_a)))))) & named(Z46) & p_s(Z46, X40) & p_s(Z46, Y41) & dp_d(X40, W47) & dp_d(Y41, W47)) => (X40 = Y41)))).
tff(ax_6, axiom, (![X48 : obj, Y49 : obj, Z62 : obj, W63 : dat] : ((named(X48) & named(Y49) & (![Y50 : obj] : (p_r(X48, Y50) => ((?[Y51 : obj, Y52 : obj] : (p_r(Y51, Y50) & p_s(Y51, Y51) & p_r(Y52, Y50) & p_s(Y52, Y52) & (Y51 != Y52))) & (![Y53 : obj, Y54 : obj, Y55 : obj] : ((p_r(Y53, Y50) & p_s(Y53, Y53) & p_r(Y54, Y50) & p_s(Y54, Y54) & p_r(Y55, Y50) & p_s(Y55, Y55)) => ((Y53 = Y54) | (Y53 = Y55) | (Y54 = Y55))))))) & (![Y56 : obj] : (p_r(Y49, Y56) => ((?[Y57 : obj, Y58 : obj] : (p_r(Y57, Y56) & p_s(Y57, Y57) & p_r(Y58, Y56) & p_s(Y58, Y58) & (Y57 != Y58))) & (![Y59 : obj, Y60 : obj, Y61 : obj] : ((p_r(Y59, Y56) & p_s(Y59, Y59) & p_r(Y60, Y56) & p_s(Y60, Y60) & p_r(Y61, Y56) & p_s(Y61, Y61)) => ((Y59 = Y60) | (Y59 = Y61) | (Y60 = Y61))))))) & named(Z62) & p_s(X48, Z62) & p_s(Y49, Z62) & dp_d(X48, W63) & dp_d(Y49, W63)) => (X48 = Y49)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
