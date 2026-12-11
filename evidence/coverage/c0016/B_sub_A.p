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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => (![Y3 : obj, Y4 : obj, Y5 : obj] : ((p_s(X1, Y3) & (![Y6 : obj, Y7 : obj, Y8 : obj] : ((p_r(Y6, Y3) & $false & p_r(Y7, Y3) & $false & p_r(Y8, Y3) & $false) => ((Y6 = Y7) | (Y6 = Y8) | (Y7 = Y8)))) & p_s(X1, Y4) & (![Y9 : obj, Y10 : obj, Y11 : obj] : ((p_r(Y9, Y4) & $false & p_r(Y10, Y4) & $false & p_r(Y11, Y4) & $false) => ((Y9 = Y10) | (Y9 = Y11) | (Y10 = Y11)))) & p_s(X1, Y5) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_r(Y12, Y5) & $false & p_r(Y13, Y5) & $false & p_r(Y14, Y5) & $false) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14))))) => ((Y3 = Y4) | (Y3 = Y5) | (Y4 = Y5))))))).
tff(ax_2, axiom, (![X15 : obj, V16 : dat] : (dp_d(X15, V16) => ((dt_integer(V16) & dt_int_le0(V16)) & dt_string(V16))))).
tff(ax_3, axiom, (![X17 : obj, V18 : dat, V19 : dat] : (($false & $false) => (V18 = V19)))).
tff(ax_4, axiom, (![X20 : obj, Y21 : obj, Z30 : obj] : ((named(X20) & named(Y21) & (?[Y22 : obj, Y23 : obj] : (p_s(Y22, X20) & (?[Y24 : obj] : (p_r(Y22, Y24) & p_r(Y24, i_b))) & p_s(Y23, X20) & (?[Y25 : obj] : (p_r(Y23, Y25) & p_r(Y25, i_b))) & (Y22 != Y23))) & (?[Y26 : obj, Y27 : obj] : (p_s(Y26, Y21) & (?[Y28 : obj] : (p_r(Y26, Y28) & p_r(Y28, i_b))) & p_s(Y27, Y21) & (?[Y29 : obj] : (p_r(Y27, Y29) & p_r(Y29, i_b))) & (Y26 != Y27))) & named(Z30) & p_r(Z30, X20) & p_r(Z30, Y21)) => (X20 = Y21)))).
tff(ax_5, axiom, (![X31 : obj, Y32 : obj, Z33 : obj] : ((named(X31) & named(Y32) & $true & $true & named(Z33) & p_r(Z33, X31) & p_r(Z33, Y32)) => (X31 = Y32)))).
tff(ax_6, axiom, (![X34 : obj, Y35 : obj, Z52 : obj] : ((named(X34) & named(Y35) & (?[Y36 : obj, Y37 : obj] : (p_r(X34, Y36) & (![V38 : dat, V39 : dat, V40 : dat] : ((dp_d(Y36, V38) & ((V38 = lit_int_1)) & dp_d(Y36, V39) & ((V39 = lit_int_1)) & dp_d(Y36, V40) & ((V40 = lit_int_1))) => ((V38 = V39) | (V38 = V40) | (V39 = V40)))) & p_r(X34, Y37) & (![V41 : dat, V42 : dat, V43 : dat] : ((dp_d(Y37, V41) & ((V41 = lit_int_1)) & dp_d(Y37, V42) & ((V42 = lit_int_1)) & dp_d(Y37, V43) & ((V43 = lit_int_1))) => ((V41 = V42) | (V41 = V43) | (V42 = V43)))) & (Y36 != Y37))) & (?[Y44 : obj, Y45 : obj] : (p_r(Y35, Y44) & (![V46 : dat, V47 : dat, V48 : dat] : ((dp_d(Y44, V46) & ((V46 = lit_int_1)) & dp_d(Y44, V47) & ((V47 = lit_int_1)) & dp_d(Y44, V48) & ((V48 = lit_int_1))) => ((V46 = V47) | (V46 = V48) | (V47 = V48)))) & p_r(Y35, Y45) & (![V49 : dat, V50 : dat, V51 : dat] : ((dp_d(Y45, V49) & ((V49 = lit_int_1)) & dp_d(Y45, V50) & ((V50 = lit_int_1)) & dp_d(Y45, V51) & ((V51 = lit_int_1))) => ((V49 = V50) | (V49 = V51) | (V50 = V51)))) & (Y44 != Y45))) & named(Z52) & $true & $true) => (X34 = Y35)))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
