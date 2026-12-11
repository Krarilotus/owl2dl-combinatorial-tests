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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : ($true => (?[Y3 : obj] : ($false & (![V4 : dat, V5 : dat, V6 : dat] : ((dp_d(Y3, V4) & (dt_integer(V4) & dt_int_ge1(V4)) & dp_d(Y3, V5) & (dt_integer(V5) & dt_int_ge1(V5)) & dp_d(Y3, V6) & (dt_integer(V6) & dt_int_ge1(V6))) => ((V4 = V5) | (V4 = V6) | (V5 = V6))))))))).
tff(ax_2, axiom, (![X7 : obj, Y8 : obj] : ($false => (![Y9 : obj] : (p_s(Y9, X7) => ((?[V10 : dat] : ($false & (dt_integer(V10) & dt_int_ge1(V10)))) & (![V11 : dat, V12 : dat] : (($false & (dt_integer(V11) & dt_int_ge1(V11)) & $false & (dt_integer(V12) & dt_int_ge1(V12))) => ((V11 = V12)))))))))).
tff(ax_3, axiom, (![X13 : obj, Y14 : obj] : (p_r(Y14, X13) => p_r(X13, Y14)))).
tff(ax_4, axiom, (![X15 : obj, Y16 : obj, Z17 : obj] : (($true & $true) => $true))).
tff(ax_5, axiom, (![X18 : obj, V19 : dat] : (dp_d(X18, V19) => $true))).
tff(ax_6, axiom, (![X20 : obj, Y21 : obj, Z52 : obj] : ((named(X20) & named(Y21) & ((?[Y22 : obj, Y23 : obj] : (p_s(Y22, X20) & (?[V24 : dat, V25 : dat] : (dp_d(Y22, V24) & ((V24 = lit_int_1)) & dp_d(Y22, V25) & ((V25 = lit_int_1)) & (V24 != V25))) & p_s(Y23, X20) & (?[V26 : dat, V27 : dat] : (dp_d(Y23, V26) & ((V26 = lit_int_1)) & dp_d(Y23, V27) & ((V27 = lit_int_1)) & (V26 != V27))) & (Y22 != Y23))) & (![Y28 : obj, Y29 : obj, Y30 : obj] : ((p_s(Y28, X20) & (?[V31 : dat, V32 : dat] : (dp_d(Y28, V31) & ((V31 = lit_int_1)) & dp_d(Y28, V32) & ((V32 = lit_int_1)) & (V31 != V32))) & p_s(Y29, X20) & (?[V33 : dat, V34 : dat] : (dp_d(Y29, V33) & ((V33 = lit_int_1)) & dp_d(Y29, V34) & ((V34 = lit_int_1)) & (V33 != V34))) & p_s(Y30, X20) & (?[V35 : dat, V36 : dat] : (dp_d(Y30, V35) & ((V35 = lit_int_1)) & dp_d(Y30, V36) & ((V36 = lit_int_1)) & (V35 != V36)))) => ((Y28 = Y29) | (Y28 = Y30) | (Y29 = Y30))))) & ((?[Y37 : obj, Y38 : obj] : (p_s(Y37, Y21) & (?[V39 : dat, V40 : dat] : (dp_d(Y37, V39) & ((V39 = lit_int_1)) & dp_d(Y37, V40) & ((V40 = lit_int_1)) & (V39 != V40))) & p_s(Y38, Y21) & (?[V41 : dat, V42 : dat] : (dp_d(Y38, V41) & ((V41 = lit_int_1)) & dp_d(Y38, V42) & ((V42 = lit_int_1)) & (V41 != V42))) & (Y37 != Y38))) & (![Y43 : obj, Y44 : obj, Y45 : obj] : ((p_s(Y43, Y21) & (?[V46 : dat, V47 : dat] : (dp_d(Y43, V46) & ((V46 = lit_int_1)) & dp_d(Y43, V47) & ((V47 = lit_int_1)) & (V46 != V47))) & p_s(Y44, Y21) & (?[V48 : dat, V49 : dat] : (dp_d(Y44, V48) & ((V48 = lit_int_1)) & dp_d(Y44, V49) & ((V49 = lit_int_1)) & (V48 != V49))) & p_s(Y45, Y21) & (?[V50 : dat, V51 : dat] : (dp_d(Y45, V50) & ((V50 = lit_int_1)) & dp_d(Y45, V51) & ((V51 = lit_int_1)) & (V50 != V51)))) => ((Y43 = Y44) | (Y43 = Y45) | (Y44 = Y45))))) & named(Z52) & $true & $true) => (X20 = Y21)))).
