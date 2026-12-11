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
tff(ax_1, axiom, (![X1 : obj, Y2 : obj] : (p_s(X1, Y2) => ~(p_s(Y2, X1))))).
tff(ax_2, axiom, (![X3 : obj, V4 : dat] : ~(dp_d(X3, V4) & $false))).
tff(ax_3, axiom, (![X5 : obj, V6 : dat] : ($false => ($true | dt_string(V6))))).
tff(ax_4, axiom, (![X7 : obj, Y8 : obj, Z21 : obj] : ((named(X7) & named(Y8) & ($true & (![Y9 : obj] : ~(p_r(X7, Y9) & ((?[Y10 : obj, Y11 : obj] : (p_s(Y10, Y9) & c_A(Y10) & p_s(Y11, Y9) & c_A(Y11) & (Y10 != Y11))) & (![Y12 : obj, Y13 : obj, Y14 : obj] : ((p_s(Y12, Y9) & c_A(Y12) & p_s(Y13, Y9) & c_A(Y13) & p_s(Y14, Y9) & c_A(Y14)) => ((Y12 = Y13) | (Y12 = Y14) | (Y13 = Y14)))))))) & ($true & (![Y15 : obj] : ~(p_r(Y8, Y15) & ((?[Y16 : obj, Y17 : obj] : (p_s(Y16, Y15) & c_A(Y16) & p_s(Y17, Y15) & c_A(Y17) & (Y16 != Y17))) & (![Y18 : obj, Y19 : obj, Y20 : obj] : ((p_s(Y18, Y15) & c_A(Y18) & p_s(Y19, Y15) & c_A(Y19) & p_s(Y20, Y15) & c_A(Y20)) => ((Y18 = Y19) | (Y18 = Y20) | (Y19 = Y20)))))))) & named(Z21) & p_s(Z21, X7) & p_s(Z21, Y8)) => (X7 = Y8)))).
tff(ax_5, axiom, (![X22 : obj, Y23 : obj, Z36 : obj] : ((named(X22) & named(Y23) & (![Y24 : obj, Y25 : obj, Y26 : obj] : ((p_s(Y24, X22) & ($true & (![Y27 : obj] : ~(p_s(Y24, Y27) & $false))) & p_s(Y25, X22) & ($true & (![Y28 : obj] : ~(p_s(Y25, Y28) & $false))) & p_s(Y26, X22) & ($true & (![Y29 : obj] : ~(p_s(Y26, Y29) & $false)))) => ((Y24 = Y25) | (Y24 = Y26) | (Y25 = Y26)))) & (![Y30 : obj, Y31 : obj, Y32 : obj] : ((p_s(Y30, Y23) & ($true & (![Y33 : obj] : ~(p_s(Y30, Y33) & $false))) & p_s(Y31, Y23) & ($true & (![Y34 : obj] : ~(p_s(Y31, Y34) & $false))) & p_s(Y32, Y23) & ($true & (![Y35 : obj] : ~(p_s(Y32, Y35) & $false)))) => ((Y30 = Y31) | (Y30 = Y32) | (Y31 = Y32)))) & named(Z36) & p_s(X22, Z36) & p_s(Y23, Z36)) => (X22 = Y23)))).
tff(ax_6, axiom, (![X37 : obj, Y38 : obj, Z63 : obj, W64 : dat] : ((named(X37) & named(Y38) & (![Y39 : obj, Y40 : obj, Y41 : obj] : ((p_r(Y39, X37) & ((?[V42 : dat] : ($false & ((V42 = lit_int_0)))) & (![V43 : dat, V44 : dat] : (($false & ((V43 = lit_int_0)) & $false & ((V44 = lit_int_0))) => ((V43 = V44))))) & p_r(Y40, X37) & ((?[V45 : dat] : ($false & ((V45 = lit_int_0)))) & (![V46 : dat, V47 : dat] : (($false & ((V46 = lit_int_0)) & $false & ((V47 = lit_int_0))) => ((V46 = V47))))) & p_r(Y41, X37) & ((?[V48 : dat] : ($false & ((V48 = lit_int_0)))) & (![V49 : dat, V50 : dat] : (($false & ((V49 = lit_int_0)) & $false & ((V50 = lit_int_0))) => ((V49 = V50)))))) => ((Y39 = Y40) | (Y39 = Y41) | (Y40 = Y41)))) & (![Y51 : obj, Y52 : obj, Y53 : obj] : ((p_r(Y51, Y38) & ((?[V54 : dat] : ($false & ((V54 = lit_int_0)))) & (![V55 : dat, V56 : dat] : (($false & ((V55 = lit_int_0)) & $false & ((V56 = lit_int_0))) => ((V55 = V56))))) & p_r(Y52, Y38) & ((?[V57 : dat] : ($false & ((V57 = lit_int_0)))) & (![V58 : dat, V59 : dat] : (($false & ((V58 = lit_int_0)) & $false & ((V59 = lit_int_0))) => ((V58 = V59))))) & p_r(Y53, Y38) & ((?[V60 : dat] : ($false & ((V60 = lit_int_0)))) & (![V61 : dat, V62 : dat] : (($false & ((V61 = lit_int_0)) & $false & ((V62 = lit_int_0))) => ((V61 = V62)))))) => ((Y51 = Y52) | (Y51 = Y53) | (Y52 = Y53)))) & named(Z63) & $true & $true & dp_d(X37, W64) & dp_d(Y38, W64)) => (X37 = Y38)))).
tff(query, axiom, (?[XQ : obj] : (c_A(XQ) & ~c_B(XQ)))).
