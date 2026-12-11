% Question: A_sub_B
% Format: tff
tff(sort_obj, type, obj : $tType).
tff(sort_dat, type, dat : $tType).
tff(t_named, type, named : obj > $o).
tff(t_c_A, type, c_A : obj > $o).
tff(t_c_B, type, c_B : obj > $o).
tff(t_p_r, type, p_r : (obj * obj) > $o).
tff(t_p_s, type, p_s : (obj * obj) > $o).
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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_r(X1, Y2) & p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : (p_r(Y4, X3) => (?[Y5 : obj] : (p_r(Y5, X3) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_r(Y6, Y5) & $false & p_r(Y7, Y5) & $false & p_r(Y8, Y5) & $false) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8))))))))).
tff(ax_3, axiom, (![X9 : obj, Y10 : obj] : (p_s(X9, Y10) => (![Y11 : obj, Y12 : obj, Y13 : obj] : ((p_s(Y10, Y11) & (![Y14 : obj, Y15 : obj, Y16 : obj] : ((p_s(Y11, Y14) & p_r(Y14, Y14) & p_s(Y11, Y15) & p_r(Y15, Y15) & p_s(Y11, Y16) & p_r(Y16, Y16)) => ((Y14 = Y15) | (Y14 = Y16) | (Y15 = Y16)))) & p_s(Y10, Y12) & (![Y17 : obj, Y18 : obj, Y19 : obj] : ((p_s(Y12, Y17) & p_r(Y17, Y17) & p_s(Y12, Y18) & p_r(Y18, Y18) & p_s(Y12, Y19) & p_r(Y19, Y19)) => ((Y17 = Y18) | (Y17 = Y19) | (Y18 = Y19)))) & p_s(Y10, Y13) & (![Y20 : obj, Y21 : obj, Y22 : obj] : ((p_s(Y13, Y20) & p_r(Y20, Y20) & p_s(Y13, Y21) & p_r(Y21, Y21) & p_s(Y13, Y22) & p_r(Y22, Y22)) => ((Y20 = Y21) | (Y20 = Y22) | (Y21 = Y22))))) => ((Y11 = Y12) | (Y11 = Y13) | (Y12 = Y13))))))).
tff(ax_4, axiom, (![X23 : obj, Y24 : obj] : (p_r(Y24, X23) => ~(p_r(X23, Y24))))).
tff(ax_5, axiom, (![X25 : obj, Y26 : obj, Z29 : obj] : ((named(X25) & named(Y26) & (~((![Y27 : obj] : ~(p_s(X25, Y27) & p_r(Y27, i_b))))) & (~((![Y28 : obj] : ~(p_s(Y26, Y28) & p_r(Y28, i_b))))) & named(Z29) & p_r(X25, Z29) & p_r(Y26, Z29)) => (X25 = Y26)))).
tff(ax_6, axiom, (![X30 : obj, Y31 : obj, Z48 : obj] : ((named(X30) & named(Y31) & (![Y32 : obj, Y33 : obj] : ((p_r(X30, Y32) & ((?[V34 : dat] : ($false & (dt_integer(V34) & dt_int_le0(V34)))) & (![V35 : dat, V36 : dat] : (($false & (dt_integer(V35) & dt_int_le0(V35)) & $false & (dt_integer(V36) & dt_int_le0(V36))) => ((V35 = V36))))) & p_r(X30, Y33) & ((?[V37 : dat] : ($false & (dt_integer(V37) & dt_int_le0(V37)))) & (![V38 : dat, V39 : dat] : (($false & (dt_integer(V38) & dt_int_le0(V38)) & $false & (dt_integer(V39) & dt_int_le0(V39))) => ((V38 = V39)))))) => ((Y32 = Y33)))) & (![Y40 : obj, Y41 : obj] : ((p_r(Y31, Y40) & ((?[V42 : dat] : ($false & (dt_integer(V42) & dt_int_le0(V42)))) & (![V43 : dat, V44 : dat] : (($false & (dt_integer(V43) & dt_int_le0(V43)) & $false & (dt_integer(V44) & dt_int_le0(V44))) => ((V43 = V44))))) & p_r(Y31, Y41) & ((?[V45 : dat] : ($false & (dt_integer(V45) & dt_int_le0(V45)))) & (![V46 : dat, V47 : dat] : (($false & (dt_integer(V46) & dt_int_le0(V46)) & $false & (dt_integer(V47) & dt_int_le0(V47))) => ((V46 = V47)))))) => ((Y40 = Y41)))) & named(Z48) & p_r(X30, Z48) & p_r(Y31, Z48)) => (X30 = Y31)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
