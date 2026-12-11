% Question: B_sub_A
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
tff(ax_1, axiom, (![X1 : obj] : (c_A(X1) <=> (c_A(X1) | ((?[V2 : dat, V3 : dat] : ($false & ((V2 = lit_int_0) | (V2 = lit_int_1)) & $false & ((V3 = lit_int_0) | (V3 = lit_int_1)) & (V2 != V3))) & (![V4 : dat, V5 : dat, V6 : dat] : (($false & ((V4 = lit_int_0) | (V4 = lit_int_1)) & $false & ((V5 = lit_int_0) | (V5 = lit_int_1)) & $false & ((V6 = lit_int_0) | (V6 = lit_int_1))) => ((V4 = V5) | (V4 = V6) | (V5 = V6))))))))).
tff(ax_2, axiom, (![X7 : obj] : ~(c_A(X7) & ((?[V8 : dat, V9 : dat] : ($false & ((V8 = lit_int_0) | (V8 = lit_int_1)) & $false & ((V9 = lit_int_0) | (V9 = lit_int_1)) & (V8 != V9))) & (![V10 : dat, V11 : dat, V12 : dat] : (($false & ((V10 = lit_int_0) | (V10 = lit_int_1)) & $false & ((V11 = lit_int_0) | (V11 = lit_int_1)) & $false & ((V12 = lit_int_0) | (V12 = lit_int_1))) => ((V10 = V11) | (V10 = V12) | (V11 = V12)))))))).
tff(ax_3, axiom, (![X13 : obj, Y14 : obj, Z15 : obj] : (($false & $false) => $false))).
tff(ax_4, axiom, (![X16 : obj, Y17 : obj, Z42 : obj] : ((named(X16) & named(Y17) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_r(X16, Y18) & (![V21 : dat, V22 : dat, V23 : dat] : (($false & dt_string(V21) & $false & dt_string(V22) & $false & dt_string(V23)) => ((V21 = V22) | (V21 = V23) | (V22 = V23)))) & p_r(X16, Y19) & (![V24 : dat, V25 : dat, V26 : dat] : (($false & dt_string(V24) & $false & dt_string(V25) & $false & dt_string(V26)) => ((V24 = V25) | (V24 = V26) | (V25 = V26)))) & p_r(X16, Y20) & (![V27 : dat, V28 : dat, V29 : dat] : (($false & dt_string(V27) & $false & dt_string(V28) & $false & dt_string(V29)) => ((V27 = V28) | (V27 = V29) | (V28 = V29))))) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20)))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_r(Y17, Y30) & (![V33 : dat, V34 : dat, V35 : dat] : (($false & dt_string(V33) & $false & dt_string(V34) & $false & dt_string(V35)) => ((V33 = V34) | (V33 = V35) | (V34 = V35)))) & p_r(Y17, Y31) & (![V36 : dat, V37 : dat, V38 : dat] : (($false & dt_string(V36) & $false & dt_string(V37) & $false & dt_string(V38)) => ((V36 = V37) | (V36 = V38) | (V37 = V38)))) & p_r(Y17, Y32) & (![V39 : dat, V40 : dat, V41 : dat] : (($false & dt_string(V39) & $false & dt_string(V40) & $false & dt_string(V41)) => ((V39 = V40) | (V39 = V41) | (V40 = V41))))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))) & named(Z42) & p_r(X16, Z42) & p_r(Y17, Z42)) => (X16 = Y17)))).
tff(ax_5, axiom, (![X43 : obj, Y44 : obj, Z49 : obj] : ((named(X43) & named(Y44) & (?[V45 : dat, V46 : dat] : ($false & (~(((V45 = lit_int_0)))) & $false & (~(((V46 = lit_int_0)))) & (V45 != V46))) & (?[V47 : dat, V48 : dat] : ($false & (~(((V47 = lit_int_0)))) & $false & (~(((V48 = lit_int_0)))) & (V47 != V48))) & named(Z49) & p_r(X43, Z49) & p_r(Y44, Z49)) => (X43 = Y44)))).
tff(ax_6, axiom, (?[Y50 : obj] : (p_s(i_b, Y50) & ($true & (![Y51 : obj] : ~(p_s(Y51, Y50) & p_s(i_a, Y51))))))).
tff(query, axiom, (?[XQ : obj] : (c_B(XQ) & ~c_A(XQ)))).
