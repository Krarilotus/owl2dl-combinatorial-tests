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
tff(ax_1, axiom, (![X1 : obj] : ~((![V2 : dat, V3 : dat, V4 : dat] : ((dp_d(X1, V2) & (dt_integer(V2) & dt_int_le0(V2)) & dp_d(X1, V3) & (dt_integer(V3) & dt_int_le0(V3)) & dp_d(X1, V4) & (dt_integer(V4) & dt_int_le0(V4))) => ((V2 = V3) | (V2 = V4) | (V3 = V4)))) & ((X1 = i_b))))).
tff(ax_2, axiom, (![X5 : obj, Y6 : obj, Y7 : obj] : ((p_r(Y6, X5) & p_r(Y7, X5)) => (Y6 = Y7)))).
tff(ax_3, axiom, (![X8 : obj] : ~(p_r(X8, X8)))).
tff(ax_4, axiom, (![X9 : obj, Y10 : obj, Z35 : obj] : ((named(X9) & named(Y10) & ((?[Y11 : obj] : (p_s(Y11, X9) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, Y11) & $false & p_s(Y13, Y11) & $false & p_s(Y14, Y11) & $false) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))))) & (![Y15 : obj, Y16 : obj] : ((p_s(Y15, X9) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y17, Y15) & $false & p_s(Y18, Y15) & $false & p_s(Y19, Y15) & $false) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))) & p_s(Y16, X9) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y20, Y16) & $false & p_s(Y21, Y16) & $false & p_s(Y22, Y16) & $false) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) => ((Y15 = Y16))))) & ((?[Y23 : obj] : (p_s(Y23, Y10) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y24, Y23) & $false & p_s(Y25, Y23) & $false & p_s(Y26, Y23) & $false) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))))) & (![Y27 : obj, Y28 : obj] : ((p_s(Y27, Y10) & (![Y29 : obj, Y30 : obj, Y31 : obj] : ((p_s(Y29, Y27) & $false & p_s(Y30, Y27) & $false & p_s(Y31, Y27) & $false) => ((Y29 = Y30) | (Y29 = Y31) | (Y30 = Y31)))) & p_s(Y28, Y10) & (![Y32 : obj, Y33 : obj, Y34 : obj] : ((p_s(Y32, Y28) & $false & p_s(Y33, Y28) & $false & p_s(Y34, Y28) & $false) => ((Y32 = Y33) | (Y32 = Y34) | (Y33 = Y34))))) => ((Y27 = Y28))))) & named(Z35) & p_r(X9, Z35) & p_r(Y10, Z35)) => (X9 = Y10)))).
tff(ax_5, axiom, (![X36 : obj, Y37 : obj, Z50 : obj, W51 : dat] : ((named(X36) & named(Y37) & ((?[Y38 : obj] : (p_s(X36, Y38) & (![Y39 : obj] : ($false => ((Y39 = i_a)))))) & (![Y40 : obj, Y41 : obj] : ((p_s(X36, Y40) & (![Y42 : obj] : ($false => ((Y42 = i_a)))) & p_s(X36, Y41) & (![Y43 : obj] : ($false => ((Y43 = i_a))))) => ((Y40 = Y41))))) & ((?[Y44 : obj] : (p_s(Y37, Y44) & (![Y45 : obj] : ($false => ((Y45 = i_a)))))) & (![Y46 : obj, Y47 : obj] : ((p_s(Y37, Y46) & (![Y48 : obj] : ($false => ((Y48 = i_a)))) & p_s(Y37, Y47) & (![Y49 : obj] : ($false => ((Y49 = i_a))))) => ((Y46 = Y47))))) & named(Z50) & p_r(X36, Z50) & p_r(Y37, Z50) & dp_d(X36, W51) & dp_d(Y37, W51)) => (X36 = Y37)))).
tff(ax_6, axiom, (![X52 : obj, Y53 : obj, Z78 : obj] : ((named(X52) & named(Y53) & (![Y54 : obj, Y55 : obj] : ((p_s(Y54, X52) & ((?[V56 : dat, V57 : dat] : ($false & (dt_integer(V56) & dt_int_le0(V56)) & $false & (dt_integer(V57) & dt_int_le0(V57)) & (V56 != V57))) & (![V58 : dat, V59 : dat, V60 : dat] : (($false & (dt_integer(V58) & dt_int_le0(V58)) & $false & (dt_integer(V59) & dt_int_le0(V59)) & $false & (dt_integer(V60) & dt_int_le0(V60))) => ((V58 = V59) | (V58 = V60) | (V59 = V60))))) & p_s(Y55, X52) & ((?[V61 : dat, V62 : dat] : ($false & (dt_integer(V61) & dt_int_le0(V61)) & $false & (dt_integer(V62) & dt_int_le0(V62)) & (V61 != V62))) & (![V63 : dat, V64 : dat, V65 : dat] : (($false & (dt_integer(V63) & dt_int_le0(V63)) & $false & (dt_integer(V64) & dt_int_le0(V64)) & $false & (dt_integer(V65) & dt_int_le0(V65))) => ((V63 = V64) | (V63 = V65) | (V64 = V65)))))) => ((Y54 = Y55)))) & (![Y66 : obj, Y67 : obj] : ((p_s(Y66, Y53) & ((?[V68 : dat, V69 : dat] : ($false & (dt_integer(V68) & dt_int_le0(V68)) & $false & (dt_integer(V69) & dt_int_le0(V69)) & (V68 != V69))) & (![V70 : dat, V71 : dat, V72 : dat] : (($false & (dt_integer(V70) & dt_int_le0(V70)) & $false & (dt_integer(V71) & dt_int_le0(V71)) & $false & (dt_integer(V72) & dt_int_le0(V72))) => ((V70 = V71) | (V70 = V72) | (V71 = V72))))) & p_s(Y67, Y53) & ((?[V73 : dat, V74 : dat] : ($false & (dt_integer(V73) & dt_int_le0(V73)) & $false & (dt_integer(V74) & dt_int_le0(V74)) & (V73 != V74))) & (![V75 : dat, V76 : dat, V77 : dat] : (($false & (dt_integer(V75) & dt_int_le0(V75)) & $false & (dt_integer(V76) & dt_int_le0(V76)) & $false & (dt_integer(V77) & dt_int_le0(V77))) => ((V75 = V76) | (V75 = V77) | (V76 = V77)))))) => ((Y66 = Y67)))) & named(Z78) & p_r(Z78, X52) & p_r(Z78, Y53)) => (X52 = Y53)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
