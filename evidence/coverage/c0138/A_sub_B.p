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
tff(ax_1, axiom, (![X1 : obj] : ($false <=> (?[Y2 : obj] : (p_r(X1, Y2) & $false))))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => (p_r(i_b, Y4) & $true)))).
tff(ax_3, axiom, (![X5 : obj, X6 : obj, Y7 : obj] : ((p_r(Y7, X5) & p_r(Y7, X6)) => (X5 = X6)))).
tff(ax_4, axiom, (![X8 : obj, Y9 : obj, Z18 : obj] : ((named(X8) & named(Y9) & (![Y10 : obj] : (p_r(Y10, X8) => ((?[Y11 : obj] : (p_r(Y11, Y10) & c_B(Y11))) & (![Y12 : obj, Y13 : obj] : ((p_r(Y12, Y10) & c_B(Y12) & p_r(Y13, Y10) & c_B(Y13)) => ((Y12 = Y13))))))) & (![Y14 : obj] : (p_r(Y14, Y9) => ((?[Y15 : obj] : (p_r(Y15, Y14) & c_B(Y15))) & (![Y16 : obj, Y17 : obj] : ((p_r(Y16, Y14) & c_B(Y16) & p_r(Y17, Y14) & c_B(Y17)) => ((Y16 = Y17))))))) & named(Z18) & p_s(X8, Z18) & p_s(Y9, Z18)) => (X8 = Y9)))).
tff(ax_5, axiom, (![X19 : obj, Y20 : obj, Z33 : obj] : ((named(X19) & named(Y20) & ($true & (![Y21 : obj] : ~(p_r(X19, Y21) & ((?[Y22 : obj, Y23 : obj] : (p_r(Y21, Y22) & dp_d(Y22, lit_int_1) & p_r(Y21, Y23) & dp_d(Y23, lit_int_1) & (Y22 != Y23))) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_r(Y21, Y24) & dp_d(Y24, lit_int_1) & p_r(Y21, Y25) & dp_d(Y25, lit_int_1) & p_r(Y21, Y26) & dp_d(Y26, lit_int_1)) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))))))) & ($true & (![Y27 : obj] : ~(p_r(Y20, Y27) & ((?[Y28 : obj, Y29 : obj] : (p_r(Y27, Y28) & dp_d(Y28, lit_int_1) & p_r(Y27, Y29) & dp_d(Y29, lit_int_1) & (Y28 != Y29))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y27, Y30) & dp_d(Y30, lit_int_1) & p_r(Y27, Y31) & dp_d(Y31, lit_int_1) & p_r(Y27, Y32) & dp_d(Y32, lit_int_1)) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))))))) & named(Z33) & p_s(Z33, X19) & p_s(Z33, Y20)) => (X19 = Y20)))).
tff(ax_6, axiom, (![X34 : obj, Y35 : obj, Z48 : obj] : ((named(X34) & named(Y35) & (![Y36 : obj, Y37 : obj, Y38 : obj] : ((p_r(X34, Y36) & (![V39 : dat] : ~($false & dt_integer(V39))) & p_r(X34, Y37) & (![V40 : dat] : ~($false & dt_integer(V40))) & p_r(X34, Y38) & (![V41 : dat] : ~($false & dt_integer(V41)))) => ((Y36 = Y37) | (Y36 = Y38) | (Y37 = Y38)))) & (![Y42 : obj, Y43 : obj, Y44 : obj] : ((p_r(Y35, Y42) & (![V45 : dat] : ~($false & dt_integer(V45))) & p_r(Y35, Y43) & (![V46 : dat] : ~($false & dt_integer(V46))) & p_r(Y35, Y44) & (![V47 : dat] : ~($false & dt_integer(V47)))) => ((Y42 = Y43) | (Y42 = Y44) | (Y43 = Y44)))) & named(Z48) & p_r(X34, Z48) & p_r(Y35, Z48)) => (X34 = Y35)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
