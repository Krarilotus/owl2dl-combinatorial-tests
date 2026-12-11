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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ~(p_r(X1, Y2) & p_r(Y2, X1)))).
tff(ax_2, axiom, (![X3 : obj, Y4 : obj] : ($true => (![Y5 : obj, Y6 : obj, Y7 : obj] : ((p_r(Y5, X3) & (?[Y8 : obj, Y9 : obj] : (p_r(Y8, Y5) & p_s(Y8, i_a) & p_r(Y9, Y5) & p_s(Y9, i_a) & (Y8 != Y9))) & p_r(Y6, X3) & (?[Y10 : obj, Y11 : obj] : (p_r(Y10, Y6) & p_s(Y10, i_a) & p_r(Y11, Y6) & p_s(Y11, i_a) & (Y10 != Y11))) & p_r(Y7, X3) & (?[Y12 : obj, Y13 : obj] : (p_r(Y12, Y7) & p_s(Y12, i_a) & p_r(Y13, Y7) & p_s(Y13, i_a) & (Y12 != Y13)))) => ((Y5 = Y6) | (Y5 = Y7) | (Y6 = Y7))))))).
tff(ax_3, axiom, (![X14 : obj, Y15 : obj] : (p_r(Y15, X14) => ((?[Y16 : obj] : (p_r(Y16, Y15) & (![V17 : dat, V18 : dat, V19 : dat] : (($false & dt_integer(V17) & $false & dt_integer(V18) & $false & dt_integer(V19)) => ((V17 = V18) | (V17 = V19) | (V18 = V19)))))) & (![Y20 : obj, Y21 : obj] : ((p_r(Y20, Y15) & (![V22 : dat, V23 : dat, V24 : dat] : (($false & dt_integer(V22) & $false & dt_integer(V23) & $false & dt_integer(V24)) => ((V22 = V23) | (V22 = V24) | (V23 = V24)))) & p_r(Y21, Y15) & (![V25 : dat, V26 : dat, V27 : dat] : (($false & dt_integer(V25) & $false & dt_integer(V26) & $false & dt_integer(V27)) => ((V25 = V26) | (V25 = V27) | (V26 = V27))))) => ((Y20 = Y21)))))))).
tff(ax_4, axiom, (![X28 : obj, Y29 : obj, W36 : dat] : ((named(X28) & named(Y29) & ($true & (![Y30 : obj] : ~(p_s(Y30, X28) & (?[Y31 : obj, Y32 : obj] : (p_r(Y30, Y31) & p_s(Y31, Y31) & p_r(Y30, Y32) & p_s(Y32, Y32) & (Y31 != Y32)))))) & ($true & (![Y33 : obj] : ~(p_s(Y33, Y29) & (?[Y34 : obj, Y35 : obj] : (p_r(Y33, Y34) & p_s(Y34, Y34) & p_r(Y33, Y35) & p_s(Y35, Y35) & (Y34 != Y35)))))) & dp_d(X28, W36) & dp_d(Y29, W36)) => (X28 = Y29)))).
tff(ax_5, axiom, (![X37 : obj, Y38 : obj, Z45 : obj, W46 : dat] : ((named(X37) & named(Y38) & (![V39 : dat, V40 : dat, V41 : dat] : (($false & (~((dt_integer(V39) & dt_int_le0(V39)))) & $false & (~((dt_integer(V40) & dt_int_le0(V40)))) & $false & (~((dt_integer(V41) & dt_int_le0(V41))))) => ((V39 = V40) | (V39 = V41) | (V40 = V41)))) & (![V42 : dat, V43 : dat, V44 : dat] : (($false & (~((dt_integer(V42) & dt_int_le0(V42)))) & $false & (~((dt_integer(V43) & dt_int_le0(V43)))) & $false & (~((dt_integer(V44) & dt_int_le0(V44))))) => ((V42 = V43) | (V42 = V44) | (V43 = V44)))) & named(Z45) & p_r(X37, Z45) & p_r(Y38, Z45) & dp_d(X37, W46) & dp_d(Y38, W46)) => (X37 = Y38)))).
tff(ax_6, axiom, (![Y47 : obj] : ~(p_s(i_b, Y47) & (![V48 : dat] : ($false => dt_string(V48)))))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
